; ModuleID = '/src/src/battle/btl_ai_seq.c'
source_filename = "/src/src/battle/btl_ai_seq.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlAiVec = type { float, float, float, float }
%struct.BtlAiSeqStep = type { i8, i8, [2 x i8], i16, i16, i32, i32, i32 }
%struct.BtlAiWork = type { i32, i32, i32, i32, [2 x i32], i32, [2 x i32], i32, %struct.BtlAiSeq, %struct.BtlAiMoveWork, %struct.BtlAiOutput, %struct.BtlAiStatus, %struct.BtlAiPlan }
%struct.BtlAiSeq = type { i32, i32, i32, i32, i32, [8 x %struct.BtlAiSeqEntry], i32, i32, [3 x i32], i32, [2 x i32], float, float, i32, i32, i32, i32, [3 x i32] }
%struct.BtlAiSeqEntry = type { i32, i8, [3 x i8] }
%struct.BtlAiMoveWork = type { [5 x float], [12 x i8], %struct.BtlAiMovePath, [12 x i8], i32, i32, [8 x i8], %struct.BtlAiVec, float, i32, i32, i32, [20 x i8], i32, [48 x i8] }
%struct.BtlAiMovePath = type { [16 x %struct.BtlAiMovePoint], i32 }
%struct.BtlAiMovePoint = type { float, float, float, float }
%struct.BtlAiOutput = type { i32, float, float, [14 x i32], i32, i32, i32, i32, i32 }
%struct.BtlAiStatus = type { i64, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.BtlAiPlan = type { i32, i32, i32, i32, i32, [8 x %struct.anon], i32, [14 x i8], [62 x i8], i32, i8, i8, i8, i8, [392 x i8], [4 x i8] }
%struct.anon = type { i32, i32 }

@gBtlAi = external local_unnamed_addr global i32, align 4
@gPortTarget = external local_unnamed_addr global [0 x i32], align 4
@gBtlAiPickFuncs = external local_unnamed_addr global [16 x i32], align 16
@gBtlAiStepFuncs = external local_unnamed_addr global [24 x i32], align 16
@__const.BtlAiPick_LevelDelay.tbl = private unnamed_addr constant [5 x float] [float 4.500000e+01, float 3.375000e+01, float 2.250000e+01, float 1.125000e+01, float 0.000000e+00], align 16
@__const.BtlAiStep_Unk21.near = private unnamed_addr constant [5 x i32] [i32 15, i32 7, i32 5, i32 3, i32 3], align 16
@__const.BtlAiStep_Unk21.far = private unnamed_addr constant [5 x i32] [i32 15, i32 10, i32 7, i32 5, i32 3], align 16
@gBtlAiStateFuncs = external local_unnamed_addr global [4 x i32], align 16
@.str = private unnamed_addr constant [22 x i8] c"training_cpu_behavior\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [19 x i8] c"training_refill_ki\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [23 x i8] c"training_refill_stocks\00", align 1, !dbg !12
@switch.table.BtlAiPick_GuardMode = private unnamed_addr constant [3 x i32] [i32 0, i32 15, i32 -1], align 4
@switch.table.BtlAiStep_Unk23 = private unnamed_addr constant [20 x i32] [i32 1, i32 poison, i32 2, i32 poison, i32 6, i32 poison, i32 poison, i32 3, i32 4, i32 5, i32 poison, i32 0, i32 0, i32 poison, i32 poison, i32 poison, i32 7, i32 poison, i32 poison, i32 8], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSeq_IsInterrupted(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !322 {
    #dbg_value(ptr %0, !326, !DIExpression(), !334)
    #dbg_value(i32 %1, !327, !DIExpression(), !334)
  %3 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !335
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !336
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 164, !dbg !337
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !337
    #dbg_value(ptr addrspace(271) %6, !328, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !334)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 648, !dbg !338
  %8 = getelementptr inbounds i16, ptr addrspace(271) %7, i32 %1, !dbg !339
  %9 = load i16, ptr addrspace(271) %8, align 2, !dbg !340
    #dbg_value(i16 %9, !330, !DIExpression(), !334)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 904, !dbg !341
  %11 = load i32, ptr %0, align 8, !dbg !342
  %12 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %11) #11, !dbg !343
  %13 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 %12, !dbg !344
  %14 = load i8, ptr addrspace(271) %13, align 1, !dbg !345
    #dbg_value(i8 %14, !331, !DIExpression(), !334)
  %15 = load i32, ptr %0, align 8, !dbg !346
  %16 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %15) #11, !dbg !347
    #dbg_value(i32 %16, !332, !DIExpression(), !334)
    #dbg_value(ptr addrspace(271) poison, !333, !DIExpression(), !334)
  %17 = zext i16 %9 to i32, !dbg !348
  %18 = and i16 %9, 1, !dbg !350
  %19 = icmp eq i16 %18, 0, !dbg !351
  br i1 %19, label %30, label %20, !dbg !352

20:                                               ; preds = %2
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !353
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !354
    #dbg_value(ptr addrspace(271) %22, !333, !DIExpression(), !334)
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !355
  %24 = and i32 %23, 1024, !dbg !356
  %25 = icmp eq i32 %24, 0, !dbg !357
  %26 = sext i8 %14 to i32
  %27 = add nsw i32 %26, -1
  %28 = icmp ult i32 %27, 7
  %29 = select i1 %25, i1 %28, i1 false, !dbg !358
  br i1 %29, label %45, label %30, !dbg !358

30:                                               ; preds = %20, %2
  %31 = and i32 %17, 8, !dbg !359
  %32 = icmp eq i32 %31, 0, !dbg !361
  br i1 %32, label %39, label %33, !dbg !362

33:                                               ; preds = %30
  %34 = icmp eq i8 %14, 32, !dbg !363
  br i1 %34, label %45, label %35, !dbg !366

35:                                               ; preds = %33
  %36 = load i32, ptr %0, align 8, !dbg !367
  %37 = tail call i32 @BtlCharApi_IsInClashA(i32 noundef %36) #11, !dbg !368
  %38 = icmp eq i32 %37, 0, !dbg !369
  br i1 %38, label %39, label %45, !dbg !370

39:                                               ; preds = %35, %30
  %40 = and i32 %17, 16, !dbg !371
  %41 = icmp ne i32 %40, 0, !dbg !373
  %42 = icmp ne i32 %16, -1
  %43 = select i1 %41, i1 %42, i1 false, !dbg !374
  %44 = zext i1 %43 to i32, !dbg !334
  br label %45, !dbg !334

45:                                               ; preds = %39, %33, %35, %20
  %46 = phi i32 [ 1, %20 ], [ %44, %39 ], [ 1, %33 ], [ 1, %35 ], !dbg !334
  ret i32 %46, !dbg !375
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !376 dso_local i32 @BtlCharApi_GetUnk974(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !379 dso_local i32 @BtlCharApi_GetOppSkillKind(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !380 dso_local i32 @BtlCharApi_IsInClashA(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSeq_CheckHeight(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !381 {
  %3 = alloca %struct.BtlAiVec, align 8, !DIAssignID !389
    #dbg_assign(i1 poison, !385, !DIExpression(), !389, ptr %3, !DIExpression(), !390)
    #dbg_value(ptr %0, !383, !DIExpression(), !390)
    #dbg_value(i32 %1, !384, !DIExpression(), !390)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !391
  %4 = load i32, ptr %0, align 8, !dbg !392
  %5 = tail call float @BtlCharApi_GetAltitude(i32 noundef %4) #11, !dbg !393
    #dbg_value(float %5, !386, !DIExpression(), !390)
  %6 = load i32, ptr %0, align 8, !dbg !394
  %7 = tail call float @BtlCharApi_GetHeight(i32 noundef %6) #11, !dbg !395
    #dbg_value(float %7, !387, !DIExpression(), !390)
  %8 = tail call float @BtlStage_GetTop() #11, !dbg !396
    #dbg_value(float poison, !388, !DIExpression(), !390)
  %9 = load i32, ptr %0, align 8, !dbg !397
  call void @BtlCharApi_GetPos(i32 noundef %9, ptr noundef nonnull %3) #11, !dbg !398
  switch i32 %1, label %27 [
    i32 0, label %10
    i32 1, label %16
  ], !dbg !399

10:                                               ; preds = %2
  %11 = fadd float %7, %8, !dbg !400
  %12 = fadd float %11, 1.000000e+01, !dbg !401
    #dbg_value(float %12, !388, !DIExpression(), !390)
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !402
  %14 = load float, ptr %13, align 4, !dbg !402
  %15 = fcmp olt float %14, %12, !dbg !405
  br i1 %15, label %28, label %27, !dbg !406

16:                                               ; preds = %2
  %17 = call i32 @BtlChar_IsStage4Or27() #11, !dbg !407
  %18 = icmp eq i32 %17, 0, !dbg !409
  br i1 %18, label %25, label %19, !dbg !410

19:                                               ; preds = %16
  %20 = load i32, ptr %0, align 8, !dbg !411
  %21 = call i32 @BtlCharApi_TestPoseBit80(i32 noundef %20, i32 noundef 1) #11, !dbg !412
  %22 = icmp eq i32 %21, 0, !dbg !413
  %23 = fcmp olt float %5, 1.000000e+01
  %24 = select i1 %22, i1 true, i1 %23, !dbg !414
  br i1 %24, label %28, label %27, !dbg !414

25:                                               ; preds = %16
  %26 = fcmp olt float %5, 1.000000e+01, !dbg !415
  br i1 %26, label %28, label %27, !dbg !417

27:                                               ; preds = %19, %25, %10, %2
  br label %28, !dbg !418

28:                                               ; preds = %25, %19, %10, %27
  %29 = phi i32 [ 0, %27 ], [ 1, %19 ], [ 1, %10 ], [ 1, %25 ], !dbg !390
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !419
  ret i32 %29, !dbg !420
}

; Function Attrs: noimplicitfloat
declare !dbg !421 dso_local float @BtlCharApi_GetAltitude(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !424 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !425 dso_local float @BtlStage_GetTop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !428 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !432 dso_local i32 @BtlChar_IsStage4Or27() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !435 dso_local i32 @BtlCharApi_TestPoseBit80(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSeq_CheckStageAbort(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !438 {
  %3 = alloca %struct.BtlAiVec, align 8, !DIAssignID !449
  %4 = alloca %struct.BtlAiVec, align 8, !DIAssignID !450
    #dbg_assign(i1 poison, !448, !DIExpression(), !450, ptr %4, !DIExpression(), !451)
    #dbg_value(ptr %0, !440, !DIExpression(), !451)
    #dbg_value(i32 %1, !441, !DIExpression(), !451)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !452
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !453
    #dbg_value(ptr addrspace(271) %6, !442, !DIExpression(), !451)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !454
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !455
    #dbg_value(ptr addrspace(271) %8, !443, !DIExpression(), !451)
  %9 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !456
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !457
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 164, !dbg !458
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !458
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 904, !dbg !459
  %14 = load i32, ptr %0, align 8, !dbg !460
  %15 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %14) #11, !dbg !461
  %16 = getelementptr inbounds i8, ptr addrspace(271) %13, i32 %15, !dbg !462
  %17 = load i8, ptr addrspace(271) %16, align 1, !dbg !463
    #dbg_value(i8 %17, !445, !DIExpression(), !451)
  %18 = tail call i32 @BtlChar_IsStage4Or27() #11, !dbg !464
    #dbg_value(i32 %18, !446, !DIExpression(), !451)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !465
  %19 = load i32, ptr %0, align 8, !dbg !466
  %20 = tail call i32 @BtlCharApi_TestPoseBit80(i32 noundef %19, i32 noundef 1) #11, !dbg !467
    #dbg_value(i32 %20, !447, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !451)
  %21 = load i32, ptr %0, align 8, !dbg !468
  %22 = sext i32 %21 to i64, !dbg !469
  %23 = getelementptr inbounds i32, ptr @gPortTarget, i64 %22, !dbg !469
  %24 = load i32, ptr %23, align 4, !dbg !469
  %25 = tail call i32 @BtlCharApi_TestPoseBit80(i32 noundef %24, i32 noundef 1) #11, !dbg !470
    #dbg_value(i32 %25, !447, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !451)
  %26 = load i32, ptr %0, align 8, !dbg !471
  call void @BtlCharApi_GetPos(i32 noundef %26, ptr noundef nonnull %4) #11, !dbg !472
  switch i32 %1, label %77 [
    i32 9, label %27
    i32 11, label %27
    i32 21, label %27
    i32 13, label %35
    i32 15, label %39
    i32 16, label %44
    i32 17, label %56
    i32 29, label %59
  ], !dbg !473

27:                                               ; preds = %2, %2, %2
  %28 = icmp eq i32 %18, 0, !dbg !474
  br i1 %28, label %77, label %29, !dbg !477

29:                                               ; preds = %27
  %30 = icmp eq i32 %20, 0, !dbg !478
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %32 = load float, ptr %31, align 4
  %33 = fcmp ogt float %32, -8.000000e+01
  %34 = select i1 %30, i1 true, i1 %33, !dbg !481
  br i1 %34, label %78, label %77, !dbg !481

35:                                               ; preds = %2
  %36 = icmp ne i32 %18, 0, !dbg !482
  %37 = icmp eq i32 %25, 0
  %38 = select i1 %36, i1 %37, i1 false, !dbg !484
  br i1 %38, label %78, label %77, !dbg !484

39:                                               ; preds = %2
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !485
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !485
  %42 = call i32 @BtlAiSeq_CheckHeight(ptr noundef nonnull %0, i32 noundef %41) #13, !dbg !487
  %43 = icmp eq i32 %42, 0, !dbg !488
  br i1 %43, label %77, label %78, !dbg !489

44:                                               ; preds = %2
    #dbg_assign(i1 poison, !385, !DIExpression(), !449, ptr %3, !DIExpression(), !490)
    #dbg_value(ptr %0, !383, !DIExpression(), !490)
    #dbg_value(i32 0, !384, !DIExpression(), !490)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !493
  %45 = load i32, ptr %0, align 8, !dbg !494
  %46 = call float @BtlCharApi_GetAltitude(i32 noundef %45) #11, !dbg !495
    #dbg_value(float %46, !386, !DIExpression(), !490)
  %47 = load i32, ptr %0, align 8, !dbg !496
  %48 = call float @BtlCharApi_GetHeight(i32 noundef %47) #11, !dbg !497
    #dbg_value(float %48, !387, !DIExpression(), !490)
  %49 = call float @BtlStage_GetTop() #11, !dbg !498
    #dbg_value(float poison, !388, !DIExpression(), !490)
  %50 = load i32, ptr %0, align 8, !dbg !499
  call void @BtlCharApi_GetPos(i32 noundef %50, ptr noundef nonnull %3) #11, !dbg !500
  %51 = fadd float %48, %49, !dbg !501
  %52 = fadd float %51, 1.000000e+01, !dbg !502
    #dbg_value(float %52, !388, !DIExpression(), !490)
  %53 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !503
  %54 = load float, ptr %53, align 4, !dbg !503
  %55 = fcmp olt float %54, %52, !dbg !504
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !505
  br i1 %55, label %78, label %77, !dbg !506

56:                                               ; preds = %2
  %57 = call i32 @BtlAiSeq_CheckHeight(ptr noundef nonnull %0, i32 noundef 1) #13, !dbg !507
  %58 = icmp eq i32 %57, 0, !dbg !509
  br i1 %58, label %77, label %78, !dbg !510

59:                                               ; preds = %2
  %60 = icmp eq i32 %18, 0, !dbg !511
  br i1 %60, label %77, label %61, !dbg !513

61:                                               ; preds = %59
  %62 = icmp eq i32 %20, 0, !dbg !514
  br i1 %62, label %78, label %63, !dbg !517

63:                                               ; preds = %61
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !518
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !518
  %66 = icmp eq i32 %65, 1, !dbg !520
  %67 = icmp eq i8 %17, 12
  %68 = select i1 %66, i1 %67, i1 false, !dbg !521
  br i1 %68, label %69, label %78, !dbg !521

69:                                               ; preds = %63
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 84, !dbg !522
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !522
  %72 = icmp sgt i32 %71, 0, !dbg !524
  br i1 %72, label %78, label %73, !dbg !525

73:                                               ; preds = %69
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 640, !dbg !526
  %75 = load i32, ptr %74, align 4, !dbg !527
  %76 = and i32 %75, -5, !dbg !528
  store i32 %76, ptr %74, align 4, !dbg !529
  br label %77, !dbg !530

77:                                               ; preds = %44, %29, %59, %73, %56, %39, %35, %27, %2
  br label %78, !dbg !531

78:                                               ; preds = %44, %69, %63, %61, %56, %39, %35, %29, %77
  %79 = phi i32 [ 0, %77 ], [ 0, %63 ], [ 1, %29 ], [ 0, %69 ], [ 1, %35 ], [ 1, %39 ], [ 1, %61 ], [ 1, %56 ], [ 1, %44 ], !dbg !451
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !532
  ret i32 %79, !dbg !533
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiSeq_PhaseInit(ptr noundef %0) local_unnamed_addr #0 !dbg !534 {
    #dbg_value(ptr %0, !536, !DIExpression(), !543)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !544
    #dbg_value(ptr addrspace(271) poison, !537, !DIExpression(), !543)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !545
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !546
    #dbg_value(ptr addrspace(271) %4, !538, !DIExpression(), !543)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !547
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !547
  %7 = shl i32 %6, 3, !dbg !548
  %8 = getelementptr inbounds i8, ptr addrspace(271) %4, i32 %7, !dbg !549
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !550
    #dbg_value(ptr addrspace(271) %9, !539, !DIExpression(), !543)
  %10 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !551
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 8, !dbg !552
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 164, !dbg !553
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !553
    #dbg_value(ptr addrspace(271) %13, !540, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !543)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 648, !dbg !554
  %15 = load i32, ptr addrspace(271) %9, align 4, !dbg !555
  %16 = getelementptr inbounds nuw i16, ptr addrspace(271) %14, i32 %15, !dbg !556
  %17 = load i16, ptr addrspace(271) %16, align 2, !dbg !557
    #dbg_value(i16 %17, !541, !DIExpression(), !543)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 904, !dbg !558
  %19 = load i32, ptr %0, align 8, !dbg !559
  %20 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %19) #11, !dbg !560
  %21 = getelementptr inbounds i8, ptr addrspace(271) %18, i32 %20, !dbg !561
  %22 = load i8, ptr addrspace(271) %21, align 1, !dbg !562
    #dbg_value(i8 %22, !542, !DIExpression(), !543)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !563
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !564
  tail call void @BtlAiPad_Clear(ptr noundef nonnull %2, i32 noundef 0) #11, !dbg !565
  %24 = load i32, ptr addrspace(271) %9, align 4, !dbg !566
    #dbg_value(ptr %0, !326, !DIExpression(), !568)
    #dbg_value(i32 %24, !327, !DIExpression(), !568)
  %25 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !570
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 8, !dbg !571
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 164, !dbg !572
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !572
    #dbg_value(ptr addrspace(271) %28, !328, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !568)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 648, !dbg !573
  %30 = getelementptr inbounds i16, ptr addrspace(271) %29, i32 %24, !dbg !574
  %31 = load i16, ptr addrspace(271) %30, align 2, !dbg !575
    #dbg_value(i16 %31, !330, !DIExpression(), !568)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 904, !dbg !576
  %33 = load i32, ptr %0, align 8, !dbg !577
  %34 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %33) #11, !dbg !578
  %35 = getelementptr inbounds i8, ptr addrspace(271) %32, i32 %34, !dbg !579
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !580
    #dbg_value(i8 %36, !331, !DIExpression(), !568)
  %37 = load i32, ptr %0, align 8, !dbg !581
  %38 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %37) #11, !dbg !582
    #dbg_value(i32 %38, !332, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) poison, !333, !DIExpression(), !568)
  %39 = zext i16 %31 to i32, !dbg !583
  %40 = and i16 %31, 1, !dbg !584
  %41 = icmp eq i16 %40, 0, !dbg !585
  br i1 %41, label %50, label %42, !dbg !586

42:                                               ; preds = %1
    #dbg_value(ptr addrspace(271) %4, !333, !DIExpression(), !568)
  %43 = load i32, ptr addrspace(271) %4, align 4, !dbg !587
  %44 = and i32 %43, 1024, !dbg !588
  %45 = icmp eq i32 %44, 0, !dbg !589
  %46 = sext i8 %36 to i32
  %47 = add nsw i32 %46, -1
  %48 = icmp ult i32 %47, 7
  %49 = select i1 %45, i1 %48, i1 false, !dbg !590
  br i1 %49, label %64, label %50, !dbg !590

50:                                               ; preds = %42, %1
  %51 = and i32 %39, 8, !dbg !591
  %52 = icmp eq i32 %51, 0, !dbg !592
  br i1 %52, label %59, label %53, !dbg !593

53:                                               ; preds = %50
  %54 = icmp eq i8 %36, 32, !dbg !594
  br i1 %54, label %64, label %55, !dbg !595

55:                                               ; preds = %53
  %56 = load i32, ptr %0, align 8, !dbg !596
  %57 = tail call i32 @BtlCharApi_IsInClashA(i32 noundef %56) #11, !dbg !597
  %58 = icmp eq i32 %57, 0, !dbg !598
  br i1 %58, label %59, label %64, !dbg !599

59:                                               ; preds = %50, %55
  %60 = and i32 %39, 16, !dbg !600
  %61 = icmp eq i32 %60, 0, !dbg !601
  %62 = icmp eq i32 %38, -1
  %63 = select i1 %61, i1 true, i1 %62, !dbg !602
  br i1 %63, label %66, label %64, !dbg !603

64:                                               ; preds = %55, %53, %42, %59
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !604
  store i32 3, ptr addrspace(271) %65, align 4, !dbg !606
  br label %76, !dbg !607

66:                                               ; preds = %59
  %67 = and i16 %17, 2, !dbg !608
  %68 = icmp ne i16 %67, 0, !dbg !610
  %69 = icmp ne i8 %22, 0
  %70 = select i1 %68, i1 %69, i1 false, !dbg !611
  br i1 %70, label %71, label %74, !dbg !611

71:                                               ; preds = %66
  %72 = icmp eq i8 %22, 10, !dbg !612
  br i1 %72, label %73, label %76, !dbg !617

73:                                               ; preds = %71
  tail call void @BtlAiPad_Clear(ptr noundef nonnull %2, i32 noundef 1) #11, !dbg !618
  tail call void @BtlAiPad_Set(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 2, i32 noundef 0, i16 noundef 0, float noundef 0.000000e+00, float noundef 0.000000e+00) #11, !dbg !620
  br label %76, !dbg !621

74:                                               ; preds = %66
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !622
  store i32 1, ptr addrspace(271) %75, align 4, !dbg !623
  tail call void @BtlAiSeq_PhaseStart(ptr noundef nonnull %0) #13, !dbg !624
  br label %76, !dbg !625

76:                                               ; preds = %71, %73, %74, %64
  ret void, !dbg !626
}

; Function Attrs: noimplicitfloat
declare !dbg !627 dso_local void @BtlAiPad_Clear(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !631 dso_local void @BtlAiPad_Set(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i16 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiSeq_PhaseStart(ptr noundef %0) local_unnamed_addr #0 !dbg !634 {
    #dbg_value(ptr %0, !636, !DIExpression(), !649)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !650
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !651
    #dbg_value(ptr addrspace(271) %3, !637, !DIExpression(), !649)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !652
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !653
    #dbg_value(ptr addrspace(271) %5, !638, !DIExpression(), !649)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !654
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !654
  %8 = shl i32 %7, 3, !dbg !655
  %9 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %8, !dbg !656
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !657
    #dbg_value(ptr addrspace(271) %10, !640, !DIExpression(), !649)
  %11 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !658
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 8, !dbg !659
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 164, !dbg !660
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !661
    #dbg_value(ptr addrspace(271) %14, !641, !DIExpression(), !649)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !662
    #dbg_value(ptr addrspace(271) %15, !642, !DIExpression(), !649)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !663
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !663
  %18 = load i32, ptr addrspace(271) %10, align 4, !dbg !664
  %19 = getelementptr inbounds nuw i16, ptr addrspace(271) %15, i32 %18, !dbg !665
  %20 = load i16, ptr addrspace(271) %19, align 2, !dbg !665
  %21 = zext i16 %20 to i32, !dbg !666
  %22 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %17, i32 %21, !dbg !666
    #dbg_value(ptr addrspace(271) %22, !643, !DIExpression(), !649)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 264, !dbg !667
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 %18, !dbg !668
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !669
    #dbg_value(i8 %25, !644, !DIExpression(), !649)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 392, !dbg !670
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 %18, !dbg !671
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !672
    #dbg_value(i8 %28, !645, !DIExpression(), !649)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !673
  tail call void @BtlAiPad_Clear(ptr noundef nonnull %29, i32 noundef 0) #11, !dbg !674
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !675
  store i32 0, ptr addrspace(271) %30, align 4, !dbg !676
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88, !dbg !677
  store i32 0, ptr addrspace(271) %31, align 4, !dbg !678
  %32 = load i32, ptr addrspace(271) %3, align 4, !dbg !679
  %33 = and i32 %32, -7745, !dbg !680
  store i32 %33, ptr addrspace(271) %3, align 4, !dbg !681
  %34 = load i32, ptr %0, align 8, !dbg !682
  %35 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %34) #11, !dbg !683
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !684
  store i32 %35, ptr addrspace(271) %36, align 4, !dbg !685
  %37 = load i32, ptr %0, align 8, !dbg !686
  %38 = tail call float @BtlCharApi_GetChargeRate(i32 noundef %37) #11, !dbg !687
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !688
  store float %38, ptr addrspace(271) %39, align 8, !dbg !689
  %40 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !690
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !691
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !692
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !693
  store float %42, ptr addrspace(271) %43, align 4, !dbg !694
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 116, !dbg !695
  store float 0.000000e+00, ptr addrspace(271) %44, align 4, !dbg !696
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 120, !dbg !697
  store float 0.000000e+00, ptr addrspace(271) %45, align 8, !dbg !698
    #dbg_value(i32 0, !646, !DIExpression(), !649)
    #dbg_value(i32 0, !647, !DIExpression(), !649)
  %46 = zext i8 %25 to i32
  %47 = icmp eq i8 %25, 0, !dbg !699
  br i1 %47, label %113, label %48, !dbg !701

48:                                               ; preds = %1
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12
  %50 = load i32, ptr addrspace(271) %49, align 4
  %51 = and i32 %46, 3, !dbg !702
  %52 = icmp ult i8 %25, 4, !dbg !702
  br i1 %52, label %92, label %53, !dbg !702

53:                                               ; preds = %48
  %54 = and i32 %46, 252, !dbg !701
  br label %55, !dbg !701

55:                                               ; preds = %55, %53
  %56 = phi i32 [ 0, %53 ], [ %86, %55 ]
  %57 = phi i32 [ 0, %53 ], [ %87, %55 ]
  %58 = phi i32 [ 0, %53 ], [ %88, %55 ]
    #dbg_value(i32 %56, !646, !DIExpression(), !649)
    #dbg_value(i32 %57, !647, !DIExpression(), !649)
  %59 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %22, i32 %57, !dbg !703
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 1, !dbg !706
  %61 = load i8, ptr addrspace(271) %60, align 1, !dbg !706
  %62 = sext i8 %61 to i32, !dbg !703
  %63 = icmp eq i32 %50, %62, !dbg !707
  %64 = zext i1 %63 to i32, !dbg !708
  %65 = add nuw nsw i32 %56, %64, !dbg !708
    #dbg_value(i32 %65, !646, !DIExpression(), !649)
    #dbg_value(i32 %57, !647, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !649)
  %66 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %22, i32 %57, !dbg !703
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 21, !dbg !706
  %68 = load i8, ptr addrspace(271) %67, align 1, !dbg !706
  %69 = sext i8 %68 to i32, !dbg !703
  %70 = icmp eq i32 %50, %69, !dbg !709
  %71 = zext i1 %70 to i32, !dbg !710
  %72 = add nuw nsw i32 %65, %71, !dbg !710
    #dbg_value(i32 %72, !646, !DIExpression(), !649)
    #dbg_value(i32 %57, !647, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !649)
  %73 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %22, i32 %57, !dbg !703
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 41, !dbg !706
  %75 = load i8, ptr addrspace(271) %74, align 1, !dbg !706
  %76 = sext i8 %75 to i32, !dbg !703
  %77 = icmp eq i32 %50, %76, !dbg !711
  %78 = zext i1 %77 to i32, !dbg !712
  %79 = add nuw nsw i32 %72, %78, !dbg !712
    #dbg_value(i32 %79, !646, !DIExpression(), !649)
    #dbg_value(i32 %57, !647, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !649)
  %80 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %22, i32 %57, !dbg !703
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 61, !dbg !706
  %82 = load i8, ptr addrspace(271) %81, align 1, !dbg !706
  %83 = sext i8 %82 to i32, !dbg !703
  %84 = icmp eq i32 %50, %83, !dbg !713
  %85 = zext i1 %84 to i32, !dbg !714
  %86 = add nuw nsw i32 %79, %85, !dbg !714
    #dbg_value(i32 %86, !646, !DIExpression(), !649)
  %87 = add nuw nsw i32 %57, 4, !dbg !715
    #dbg_value(i32 %87, !647, !DIExpression(), !649)
  %88 = add i32 %58, 4, !dbg !716
  %89 = icmp eq i32 %88, %54, !dbg !716
  br i1 %89, label %90, label %55, !dbg !716, !llvm.loop !717

90:                                               ; preds = %55
  %91 = icmp eq i32 %51, 0, !dbg !702
  br i1 %91, label %110, label %92, !dbg !702

92:                                               ; preds = %90, %48
  %93 = phi i32 [ 0, %48 ], [ %86, %90 ]
  %94 = phi i32 [ 0, %48 ], [ %87, %90 ]
  %95 = icmp ne i32 %51, 0, !dbg !719
  tail call void @llvm.assume(i1 %95), !dbg !719
  br label %96, !dbg !719

96:                                               ; preds = %96, %92
  %97 = phi i32 [ %93, %92 ], [ %106, %96 ]
  %98 = phi i32 [ %94, %92 ], [ %107, %96 ]
  %99 = phi i32 [ 0, %92 ], [ %108, %96 ]
    #dbg_value(i32 %97, !646, !DIExpression(), !649)
    #dbg_value(i32 %98, !647, !DIExpression(), !649)
  %100 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %22, i32 %98, !dbg !703
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 1, !dbg !706
  %102 = load i8, ptr addrspace(271) %101, align 1, !dbg !706
  %103 = sext i8 %102 to i32, !dbg !703
  %104 = icmp eq i32 %50, %103, !dbg !720
  %105 = zext i1 %104 to i32, !dbg !721
  %106 = add nuw nsw i32 %97, %105, !dbg !721
    #dbg_value(i32 %106, !646, !DIExpression(), !649)
  %107 = add nuw nsw i32 %98, 1, !dbg !722
    #dbg_value(i32 %107, !647, !DIExpression(), !649)
  %108 = add i32 %99, 1, !dbg !723
  %109 = icmp eq i32 %108, %51, !dbg !723
  br i1 %109, label %110, label %96, !dbg !723, !llvm.loop !724

110:                                              ; preds = %96, %90
  %111 = phi i32 [ %86, %90 ], [ %106, %96 ], !dbg !708
  %112 = icmp eq i32 %111, 0, !dbg !726
  br i1 %112, label %113, label %115, !dbg !728

113:                                              ; preds = %1, %110
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !729
  store i32 3, ptr addrspace(271) %114, align 4, !dbg !731
  br label %163, !dbg !732

115:                                              ; preds = %110
  %116 = sext i8 %28 to i64, !dbg !733
  %117 = getelementptr inbounds ptr addrspace(271), ptr @gBtlAiPickFuncs, i64 %116, !dbg !733
  %118 = load ptr addrspace(271), ptr %117, align 4, !dbg !733
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !734
  %120 = load i8, ptr addrspace(271) %119, align 4, !dbg !734
  %121 = sext i8 %120 to i32, !dbg !735
  %p32fix.1 = addrspacecast ptr addrspace(271) %118 to ptr
  %122 = tail call i32 %p32fix.1(ptr noundef nonnull %0, i32 noundef %111, i32 noundef %121) #11, !dbg !736
    #dbg_value(i32 %122, !648, !DIExpression(), !649)
  %123 = icmp slt i32 %122, 0, !dbg !737
  br i1 %123, label %127, label %124, !dbg !739

124:                                              ; preds = %115
    #dbg_value(i32 0, !646, !DIExpression(), !649)
    #dbg_value(i32 0, !647, !DIExpression(), !649)
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12
  %126 = load i32, ptr addrspace(271) %125, align 4
  br label %129, !dbg !740

127:                                              ; preds = %115
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !741
  store i32 3, ptr addrspace(271) %128, align 4, !dbg !743
  br label %163, !dbg !744

129:                                              ; preds = %124, %143
  %130 = phi i32 [ 0, %124 ], [ %144, %143 ]
  %131 = phi i32 [ 0, %124 ], [ %145, %143 ]
    #dbg_value(i32 %130, !646, !DIExpression(), !649)
    #dbg_value(i32 %131, !647, !DIExpression(), !649)
  %132 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %22, i32 %131, !dbg !745
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 1, !dbg !749
  %134 = load i8, ptr addrspace(271) %133, align 1, !dbg !749
  %135 = sext i8 %134 to i32, !dbg !745
  %136 = icmp eq i32 %126, %135, !dbg !750
  br i1 %136, label %137, label %143, !dbg !751

137:                                              ; preds = %129
  %138 = icmp eq i32 %122, %130, !dbg !752
  br i1 %138, label %139, label %141, !dbg !755

139:                                              ; preds = %137
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !756
  store i32 %131, ptr addrspace(271) %140, align 4, !dbg !758
  br label %147, !dbg !759

141:                                              ; preds = %137
  %142 = add nsw i32 %130, 1, !dbg !760
    #dbg_value(i32 %142, !646, !DIExpression(), !649)
  br label %143, !dbg !761

143:                                              ; preds = %129, %141
  %144 = phi i32 [ %142, %141 ], [ %130, %129 ], !dbg !649
    #dbg_value(i32 %144, !646, !DIExpression(), !649)
  %145 = add nuw nsw i32 %131, 1, !dbg !762
    #dbg_value(i32 %145, !647, !DIExpression(), !649)
  %146 = icmp eq i32 %145, %46, !dbg !763
  br i1 %146, label %147, label %129, !dbg !764, !llvm.loop !765

147:                                              ; preds = %143, %139
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !768
  store i32 2, ptr addrspace(271) %148, align 4, !dbg !769
  %149 = load i32, ptr addrspace(271) %10, align 4, !dbg !770
  %150 = icmp eq i32 %149, 10, !dbg !772
  br i1 %150, label %151, label %159, !dbg !773

151:                                              ; preds = %147
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !774
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !774
  %154 = icmp eq i32 %153, 0, !dbg !777
  br i1 %154, label %155, label %162, !dbg !778

155:                                              ; preds = %151
  %156 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !779
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 4, !dbg !781
  %158 = load float, ptr addrspace(271) %157, align 4, !dbg !782
  br label %159, !dbg !783

159:                                              ; preds = %147, %155
  %160 = phi float [ %158, %155 ], [ 0.000000e+00, %147 ]
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !784
  store float %160, ptr addrspace(271) %161, align 4, !dbg !784
  br label %162, !dbg !785

162:                                              ; preds = %159, %151
  tail call void @BtlAiSeq_PhaseRun(ptr noundef nonnull %0) #13, !dbg !785
  br label %163, !dbg !786

163:                                              ; preds = %162, %127, %113
  ret void, !dbg !787
}

; Function Attrs: noimplicitfloat
declare !dbg !788 dso_local float @BtlCharApi_GetChargeRate(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiSeq_PhaseRun(ptr noundef %0) local_unnamed_addr #0 !dbg !789 {
    #dbg_value(ptr %0, !791, !DIExpression(), !801)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !802
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !803
    #dbg_value(ptr addrspace(271) %3, !792, !DIExpression(), !801)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !804
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !804
  %6 = shl i32 %5, 3, !dbg !805
  %7 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %6, !dbg !806
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !807
    #dbg_value(ptr addrspace(271) %8, !793, !DIExpression(), !801)
  %9 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !808
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !809
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 164, !dbg !810
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !811
    #dbg_value(ptr addrspace(271) %12, !794, !DIExpression(), !801)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !812
    #dbg_value(ptr addrspace(271) %13, !795, !DIExpression(), !801)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 520, !dbg !813
  %15 = load i32, ptr addrspace(271) %8, align 4, !dbg !814
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 %15, !dbg !815
  %17 = load i8, ptr addrspace(271) %16, align 1, !dbg !816
    #dbg_value(i8 %17, !796, !DIExpression(), !801)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !817
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !817
  %20 = getelementptr inbounds nuw i16, ptr addrspace(271) %13, i32 %15, !dbg !818
  %21 = load i16, ptr addrspace(271) %20, align 2, !dbg !818
  %22 = zext i16 %21 to i32, !dbg !819
  %23 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %19, i32 %22, !dbg !819
    #dbg_value(ptr addrspace(271) %23, !797, !DIExpression(), !801)
  %24 = load i32, ptr %0, align 8, !dbg !820
  %25 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %24) #11, !dbg !821
    #dbg_value(i32 %25, !798, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !801)
  %26 = load i32, ptr %0, align 8, !dbg !822
  %27 = sext i32 %26 to i64, !dbg !823
  %28 = getelementptr inbounds i32, ptr @gPortTarget, i64 %27, !dbg !823
  %29 = load i32, ptr %28, align 4, !dbg !823
  %30 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %29) #11, !dbg !824
    #dbg_value(i32 %30, !798, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !801)
    #dbg_value(i8 poison, !799, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !801)
    #dbg_value(i8 poison, !799, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !801)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !825
  %32 = load i32, ptr addrspace(271) %31, align 8, !dbg !825
  %33 = getelementptr inbounds %struct.BtlAiSeqStep, ptr addrspace(271) %23, i32 %32, !dbg !826
    #dbg_value(ptr addrspace(271) %33, !797, !DIExpression(), !801)
  %34 = load i32, ptr addrspace(271) %3, align 8, !dbg !827
  %35 = and i32 %34, 64, !dbg !829
  %36 = icmp eq i32 %35, 0, !dbg !830
  br i1 %36, label %37, label %51, !dbg !831

37:                                               ; preds = %1
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 904, !dbg !832
  %39 = getelementptr inbounds i8, ptr addrspace(271) %38, i32 %25, !dbg !833
  %40 = load i8, ptr addrspace(271) %39, align 1, !dbg !834
    #dbg_value(i8 %40, !799, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !801)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 6, !dbg !835
  %42 = load i16, ptr addrspace(271) %41, align 2, !dbg !835
  %43 = sext i8 %40 to i16, !dbg !836
  %44 = icmp eq i16 %42, %43, !dbg !836
  br i1 %44, label %45, label %51, !dbg !837

45:                                               ; preds = %37
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !838
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !838
  %48 = icmp eq i32 %47, %25, !dbg !839
  br i1 %48, label %51, label %49, !dbg !840

49:                                               ; preds = %45
  %50 = or disjoint i32 %34, 64, !dbg !841
  store i32 %50, ptr addrspace(271) %3, align 4, !dbg !843
  br label %51, !dbg !844

51:                                               ; preds = %49, %45, %37, %1
  %52 = load i8, ptr addrspace(271) %33, align 4, !dbg !845
  %53 = sext i8 %52 to i64, !dbg !847
  %54 = getelementptr inbounds ptr addrspace(271), ptr @gBtlAiStepFuncs, i64 %53, !dbg !847
  %55 = load ptr addrspace(271), ptr %54, align 4, !dbg !847
  %p32fix.2 = addrspacecast ptr addrspace(271) %55 to ptr
  %56 = tail call i32 %p32fix.2(ptr noundef nonnull %0) #11, !dbg !848
  %57 = icmp eq i32 %56, 0, !dbg !849
  br i1 %57, label %63, label %58, !dbg !850

58:                                               ; preds = %51
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !851
  store i32 1, ptr addrspace(271) %59, align 4, !dbg !853
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !854
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !855
  %62 = add nsw i32 %61, 1, !dbg !856
  store i32 %62, ptr addrspace(271) %60, align 4, !dbg !857
  br label %147, !dbg !858

63:                                               ; preds = %51
  %64 = load i32, ptr addrspace(271) %8, align 4, !dbg !859
    #dbg_value(ptr %0, !326, !DIExpression(), !861)
    #dbg_value(i32 %64, !327, !DIExpression(), !861)
  %65 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !863
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 8, !dbg !864
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 164, !dbg !865
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !865
    #dbg_value(ptr addrspace(271) %68, !328, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !861)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 648, !dbg !866
  %70 = getelementptr inbounds i16, ptr addrspace(271) %69, i32 %64, !dbg !867
  %71 = load i16, ptr addrspace(271) %70, align 2, !dbg !868
    #dbg_value(i16 %71, !330, !DIExpression(), !861)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 904, !dbg !869
  %73 = load i32, ptr %0, align 8, !dbg !870
  %74 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %73) #11, !dbg !871
  %75 = getelementptr inbounds i8, ptr addrspace(271) %72, i32 %74, !dbg !872
  %76 = load i8, ptr addrspace(271) %75, align 1, !dbg !873
    #dbg_value(i8 %76, !331, !DIExpression(), !861)
  %77 = load i32, ptr %0, align 8, !dbg !874
  %78 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %77) #11, !dbg !875
    #dbg_value(i32 %78, !332, !DIExpression(), !861)
    #dbg_value(ptr addrspace(271) poison, !333, !DIExpression(), !861)
  %79 = zext i16 %71 to i32, !dbg !876
  %80 = and i16 %71, 1, !dbg !877
  %81 = icmp eq i16 %80, 0, !dbg !878
  br i1 %81, label %90, label %82, !dbg !879

82:                                               ; preds = %63
    #dbg_value(ptr addrspace(271) %3, !333, !DIExpression(), !861)
  %83 = load i32, ptr addrspace(271) %3, align 4, !dbg !880
  %84 = and i32 %83, 1024, !dbg !881
  %85 = icmp eq i32 %84, 0, !dbg !882
  %86 = sext i8 %76 to i32
  %87 = add nsw i32 %86, -1
  %88 = icmp ult i32 %87, 7
  %89 = select i1 %85, i1 %88, i1 false, !dbg !883
  br i1 %89, label %104, label %90, !dbg !883

90:                                               ; preds = %82, %63
  %91 = and i32 %79, 8, !dbg !884
  %92 = icmp eq i32 %91, 0, !dbg !885
  br i1 %92, label %99, label %93, !dbg !886

93:                                               ; preds = %90
  %94 = icmp eq i8 %76, 32, !dbg !887
  br i1 %94, label %104, label %95, !dbg !888

95:                                               ; preds = %93
  %96 = load i32, ptr %0, align 8, !dbg !889
  %97 = tail call i32 @BtlCharApi_IsInClashA(i32 noundef %96) #11, !dbg !890
  %98 = icmp eq i32 %97, 0, !dbg !891
  br i1 %98, label %99, label %104, !dbg !892

99:                                               ; preds = %90, %95
  %100 = and i32 %79, 16, !dbg !893
  %101 = icmp eq i32 %100, 0, !dbg !894
  %102 = icmp eq i32 %78, -1
  %103 = select i1 %101, i1 true, i1 %102, !dbg !895
  br i1 %103, label %106, label %104, !dbg !896

104:                                              ; preds = %95, %93, %82, %99
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !897
  store i32 3, ptr addrspace(271) %105, align 4, !dbg !899
  br label %147, !dbg !900

106:                                              ; preds = %99
  %107 = sext i8 %17 to i32, !dbg !901
  %108 = icmp sgt i8 %17, 0, !dbg !903
  br i1 %108, label %109, label %127, !dbg !904

109:                                              ; preds = %106
  %110 = load i32, ptr addrspace(271) %3, align 4, !dbg !905
  %111 = and i32 %110, 64, !dbg !906
  %112 = icmp eq i32 %111, 0, !dbg !907
  br i1 %112, label %113, label %127, !dbg !908

113:                                              ; preds = %109
  %114 = load i32, ptr %0, align 8, !dbg !909
  %115 = tail call i32 @Port_AiPairHasFlag128(i32 noundef %114) #11, !dbg !912
  %116 = icmp eq i32 %115, 0, !dbg !913
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88
  %118 = load i32, ptr addrspace(271) %117, align 8, !dbg !914
  br i1 %116, label %119, label %121, !dbg !915

119:                                              ; preds = %113
  %120 = add nsw i32 %118, 1, !dbg !916
  store i32 %120, ptr addrspace(271) %117, align 4, !dbg !918
  br label %121, !dbg !919

121:                                              ; preds = %113, %119
  %122 = phi i32 [ %120, %119 ], [ %118, %113 ], !dbg !920
  %123 = mul nuw nsw i32 %107, 30, !dbg !922
  %124 = icmp slt i32 %123, %122, !dbg !923
  br i1 %124, label %125, label %127, !dbg !924

125:                                              ; preds = %121
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !925
  store i32 3, ptr addrspace(271) %126, align 4, !dbg !927
  br label %147, !dbg !928

127:                                              ; preds = %121, %109, %106
  %128 = load i32, ptr addrspace(271) %8, align 4, !dbg !929
  %129 = tail call i32 @BtlAiSeq_CheckStageAbort(ptr noundef nonnull %0, i32 noundef %128) #13, !dbg !931
  %130 = icmp eq i32 %129, 0, !dbg !932
  br i1 %130, label %133, label %131, !dbg !933

131:                                              ; preds = %127
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !934
  store i32 3, ptr addrspace(271) %132, align 4, !dbg !936
  br label %147, !dbg !937

133:                                              ; preds = %127
  %134 = load i32, ptr addrspace(271) %3, align 4, !dbg !938
  %135 = and i32 %134, 2048, !dbg !940
  %136 = icmp eq i32 %135, 0, !dbg !941
  br i1 %136, label %138, label %137, !dbg !942

137:                                              ; preds = %133
  tail call void @BtlAiPad_Set(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i16 noundef 0, float noundef 0.000000e+00, float noundef 0.000000e+00) #11, !dbg !943
  br label %147, !dbg !945

138:                                              ; preds = %133
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 8, !dbg !946
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !946
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !948
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !948
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !949
  %144 = load i32, ptr addrspace(271) %143, align 4, !dbg !949
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !950
  %146 = load i16, ptr addrspace(271) %145, align 4, !dbg !950
  tail call void @BtlAiPad_Set(ptr noundef nonnull %0, i32 noundef %140, i32 noundef %142, i32 noundef %144, i16 noundef %146, float noundef 0.000000e+00, float noundef 0.000000e+00) #11, !dbg !951
  br label %147

147:                                              ; preds = %137, %138, %131, %125, %104, %58
  ret void, !dbg !952
}

; Function Attrs: noimplicitfloat
declare !dbg !953 dso_local i32 @Port_AiPairHasFlag128(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiSeq_RollPowerUpChain(ptr noundef %0) local_unnamed_addr #0 !dbg !954 {
    #dbg_value(ptr %0, !956, !DIExpression(), !959)
    #dbg_value(ptr addrspace(271) poison, !957, !DIExpression(), !959)
  %2 = load i32, ptr %0, align 8, !dbg !960
  %3 = tail call i32 @BtlCharApi_GetUnkD74Diff(i32 noundef %2) #11, !dbg !961
    #dbg_value(i32 %3, !958, !DIExpression(), !959)
  %4 = load i32, ptr %0, align 8, !dbg !962
  %5 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %4) #11, !dbg !964
  %6 = icmp eq i32 %5, 0, !dbg !965
  br i1 %6, label %17, label %7, !dbg !966

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !967
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !968
    #dbg_value(ptr addrspace(271) %9, !957, !DIExpression(), !959)
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !969
  switch i32 %10, label %17 [
    i32 45, label %11
    i32 46, label %11
    i32 34, label %13
    i32 36, label %13
    i32 38, label %13
    i32 41, label %13
    i32 42, label %13
    i32 43, label %13
    i32 50, label %13
    i32 53, label %13
  ], !dbg !970

11:                                               ; preds = %7, %7
  %12 = icmp eq i32 %3, 0, !dbg !971
  br i1 %12, label %13, label %17, !dbg !974

13:                                               ; preds = %7, %7, %7, %7, %7, %7, %7, %7, %11
  %14 = tail call i32 @AiThink_RollActRate(ptr noundef nonnull %0, i32 noundef 76) #11, !dbg !975
  %15 = icmp ne i32 %14, 0, !dbg !976
  %16 = zext i1 %15 to i32, !dbg !977
  br label %17, !dbg !978

17:                                               ; preds = %7, %11, %1, %13
  %18 = phi i32 [ %16, %13 ], [ 0, %11 ], [ 0, %1 ], [ 0, %7 ], !dbg !959
  ret i32 %18, !dbg !979
}

; Function Attrs: noimplicitfloat
declare !dbg !980 dso_local i32 @BtlCharApi_GetUnkD74Diff(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !981 dso_local i32 @BtlSide_IsPoweredUp(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !982 dso_local i32 @AiThink_RollActRate(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiSeq_PhaseEnd(ptr noundef %0) local_unnamed_addr #0 !dbg !983 {
    #dbg_value(ptr %0, !985, !DIExpression(), !989)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !990
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !991
    #dbg_value(ptr addrspace(271) %3, !986, !DIExpression(), !989)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !992
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !993
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 164, !dbg !994
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !994
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 904, !dbg !995
  %9 = load i32, ptr %0, align 8, !dbg !996
  %10 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %9) #11, !dbg !997
  %11 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %10, !dbg !998
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !999
    #dbg_value(i8 %12, !987, !DIExpression(), !989)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1000
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !988, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 3, DW_OP_shl, DW_OP_plus, DW_OP_plus_uconst, 12, DW_OP_stack_value), !989)
  %14 = icmp eq i8 %12, 10, !dbg !1001
  %15 = load i32, ptr addrspace(271) %13, align 4, !dbg !1003
  br i1 %14, label %16, label %24, !dbg !1004

16:                                               ; preds = %1
    #dbg_value(!DIArgList(ptr addrspace(271) %3, i32 %15), !988, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 3, DW_OP_shl, DW_OP_plus, DW_OP_plus_uconst, 12, DW_OP_stack_value), !989)
  %17 = shl i32 %15, 3, !dbg !1005
    #dbg_value(!DIArgList(ptr addrspace(271) %3, i32 %17), !988, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_plus_uconst, 12, DW_OP_stack_value), !989)
  %18 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %17, !dbg !1006
    #dbg_value(ptr addrspace(271) %18, !988, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !989)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !1007
    #dbg_value(ptr addrspace(271) %19, !988, !DIExpression(), !989)
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1008
  %21 = icmp eq i32 %20, 14, !dbg !1009
  br i1 %21, label %24, label %22, !dbg !1010

22:                                               ; preds = %16
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !1011
  tail call void @BtlAiPad_Clear(ptr noundef nonnull %23, i32 noundef 1) #11, !dbg !1013
  tail call void @BtlAiPad_Set(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 2, i32 noundef 0, i16 noundef 0, float noundef 0.000000e+00, float noundef 0.000000e+00) #11, !dbg !1014
  br label %53, !dbg !1015

24:                                               ; preds = %16, %1
  %25 = add nsw i32 %15, -1, !dbg !1016
  store i32 %25, ptr addrspace(271) %13, align 4, !dbg !1017
  %26 = icmp slt i32 %15, 2, !dbg !1018
  br i1 %26, label %27, label %51, !dbg !1020

27:                                               ; preds = %24
    #dbg_value(ptr %0, !956, !DIExpression(), !1021)
    #dbg_value(ptr addrspace(271) poison, !957, !DIExpression(), !1021)
  %28 = load i32, ptr %0, align 8, !dbg !1025
  %29 = tail call i32 @BtlCharApi_GetUnkD74Diff(i32 noundef %28) #11, !dbg !1026
    #dbg_value(i32 %29, !958, !DIExpression(), !1021)
  %30 = load i32, ptr %0, align 8, !dbg !1027
  %31 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %30) #11, !dbg !1028
  %32 = icmp eq i32 %31, 0, !dbg !1029
  br i1 %32, label %48, label %33, !dbg !1030

33:                                               ; preds = %27
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1031
  %35 = addrspacecast ptr %34 to ptr addrspace(271), !dbg !1032
    #dbg_value(ptr addrspace(271) %35, !957, !DIExpression(), !1021)
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1033
  switch i32 %36, label %48 [
    i32 45, label %37
    i32 46, label %37
    i32 34, label %39
    i32 36, label %39
    i32 38, label %39
    i32 41, label %39
    i32 42, label %39
    i32 43, label %39
    i32 50, label %39
    i32 53, label %39
  ], !dbg !1034

37:                                               ; preds = %33, %33
  %38 = icmp eq i32 %29, 0, !dbg !1035
  br i1 %38, label %39, label %48, !dbg !1036

39:                                               ; preds = %33, %33, %33, %33, %33, %33, %33, %33, %37
  %40 = tail call i32 @AiThink_RollActRate(ptr noundef nonnull %0, i32 noundef 76) #11, !dbg !1037
  %41 = icmp eq i32 %40, 0, !dbg !1038
  br i1 %41, label %48, label %42, !dbg !1039

42:                                               ; preds = %39
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1040
  store i32 0, ptr addrspace(271) %43, align 4, !dbg !1042
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1043
    #dbg_value(ptr addrspace(271) %44, !988, !DIExpression(), !989)
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1044
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 124, !dbg !1045
  store i32 %45, ptr addrspace(271) %46, align 4, !dbg !1046
  store i32 67, ptr addrspace(271) %44, align 4, !dbg !1047
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !1048
  store i8 0, ptr addrspace(271) %47, align 4, !dbg !1049
  store i32 1, ptr addrspace(271) %13, align 4, !dbg !1050
  br label %53, !dbg !1051

48:                                               ; preds = %33, %27, %37, %39
  %49 = load i32, ptr addrspace(271) %3, align 4, !dbg !1052
  %50 = and i32 %49, -129, !dbg !1053
  store i32 %50, ptr addrspace(271) %3, align 4, !dbg !1054
  br label %51, !dbg !1055

51:                                               ; preds = %48, %24
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1056
  store i32 0, ptr addrspace(271) %52, align 4, !dbg !1057
  br label %53, !dbg !1058

53:                                               ; preds = %51, %42, %22
  ret void, !dbg !1059
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAiPick_Random(ptr noundef readnone captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1060 {
    #dbg_value(ptr %0, !1062, !DIExpression(), !1065)
    #dbg_value(i32 %1, !1063, !DIExpression(), !1065)
    #dbg_value(i32 %2, !1064, !DIExpression(), !1065)
  %4 = tail call i32 @Rand_Range(i32 noundef %1) #11, !dbg !1066
  ret i32 %4, !dbg !1067
}

; Function Attrs: noimplicitfloat
declare !dbg !1068 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 -2147483648, 2147483647) i32 @BtlAiPick_ByArg(ptr noundef readnone captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 !dbg !1072 {
    #dbg_value(ptr %0, !1074, !DIExpression(), !1077)
    #dbg_value(i32 %1, !1075, !DIExpression(), !1077)
    #dbg_value(i32 %2, !1076, !DIExpression(), !1077)
  %4 = icmp slt i32 %2, %1, !dbg !1078
  %5 = select i1 %4, i32 %2, i32 -1, !dbg !1077
  ret i32 %5, !dbg !1080
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -2147483648, 2147483647) i32 @BtlAiPick_ArgSeconds(ptr noundef writeonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1081 {
    #dbg_value(ptr %0, !1083, !DIExpression(), !1088)
    #dbg_value(i32 %1, !1084, !DIExpression(), !1088)
    #dbg_value(i32 %2, !1085, !DIExpression(), !1088)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1089
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1090
    #dbg_value(ptr addrspace(271) %5, !1086, !DIExpression(), !1088)
  %6 = tail call i32 @llvm.abs.i32(i32 %2, i1 true), !dbg !1091
  %7 = urem i32 %6, 10, !dbg !1093
    #dbg_value(i32 %7, !1087, !DIExpression(), !1088)
  %8 = icmp eq i32 %7, 9, !dbg !1094
  br i1 %8, label %9, label %11, !dbg !1096

9:                                                ; preds = %3
    #dbg_value(ptr %0, !1062, !DIExpression(), !1097)
    #dbg_value(i32 %1, !1063, !DIExpression(), !1097)
    #dbg_value(i32 0, !1064, !DIExpression(), !1097)
  %10 = tail call i32 @Rand_Range(i32 noundef %1) #11, !dbg !1100
    #dbg_value(i32 %10, !1087, !DIExpression(), !1088)
  br label %11, !dbg !1101

11:                                               ; preds = %9, %3
  %12 = phi i32 [ %10, %9 ], [ %7, %3 ], !dbg !1088
    #dbg_value(i32 %12, !1087, !DIExpression(), !1088)
  %13 = icmp slt i32 %12, %1, !dbg !1102
  br i1 %13, label %14, label %18, !dbg !1104

14:                                               ; preds = %11
  %15 = sdiv i32 %2, 10, !dbg !1105
  %16 = mul nsw i32 %15, 30, !dbg !1106
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !1107
  store i32 %16, ptr addrspace(271) %17, align 4, !dbg !1108
  br label %18, !dbg !1109

18:                                               ; preds = %11, %14
  %19 = phi i32 [ %12, %14 ], [ -1, %11 ], !dbg !1088
  ret i32 %19, !dbg !1110
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAiPick_ArgFrames(ptr noundef writeonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1111 {
    #dbg_value(ptr %0, !1113, !DIExpression(), !1120)
    #dbg_value(i32 %1, !1114, !DIExpression(), !1120)
    #dbg_value(i32 %2, !1115, !DIExpression(), !1120)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1121
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1122
    #dbg_value(ptr addrspace(271) %5, !1116, !DIExpression(), !1120)
  %6 = icmp slt i32 %2, 0, !dbg !1123
  %7 = sub nsw i32 0, %2, !dbg !1125
  %8 = select i1 %6, i32 %7, i32 %2, !dbg !1125
  %9 = urem i32 %8, 10, !dbg !1126
    #dbg_value(i32 %9, !1117, !DIExpression(), !1120)
  br i1 %6, label %10, label %14, !dbg !1127

10:                                               ; preds = %3
  %11 = udiv i32 %7, 10, !dbg !1129
  %12 = tail call i32 @Rand_Range(i32 noundef %11) #11, !dbg !1131
  %13 = add i32 %12, 1, !dbg !1132
    #dbg_value(i32 %13, !1118, !DIExpression(), !1120)
  br label %16, !dbg !1133

14:                                               ; preds = %3
  %15 = udiv i32 %2, 10, !dbg !1134
    #dbg_value(i32 %15, !1118, !DIExpression(), !1120)
  br label %16

16:                                               ; preds = %14, %10
  %17 = phi i32 [ %13, %10 ], [ %15, %14 ], !dbg !1136
    #dbg_value(i32 %17, !1118, !DIExpression(), !1120)
  %18 = tail call i32 @Rand_Range(i32 noundef 100) #11, !dbg !1137
    #dbg_value(i32 %18, !1119, !DIExpression(), !1120)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !1138
  store i32 %17, ptr addrspace(271) %19, align 4, !dbg !1139
  %20 = icmp eq i32 %1, 5, !dbg !1140
  br i1 %20, label %21, label %38, !dbg !1142

21:                                               ; preds = %16
  %22 = icmp eq i32 %9, 8, !dbg !1143
  br i1 %22, label %23, label %29, !dbg !1145

23:                                               ; preds = %21
  %24 = icmp slt i32 %18, 30, !dbg !1146
  br i1 %24, label %34, label %25, !dbg !1149

25:                                               ; preds = %23
  %26 = icmp samesign ult i32 %18, 60, !dbg !1150
  br i1 %26, label %34, label %27, !dbg !1152

27:                                               ; preds = %25
  %28 = tail call i32 @Rand_Range(i32 noundef 10) #11, !dbg !1153
  br label %34

29:                                               ; preds = %21
  %30 = and i32 %9, 14, !dbg !1155
  %31 = icmp eq i32 %30, 8, !dbg !1155
  %32 = icmp eq i32 %9, 5
  %33 = or i1 %32, %31, !dbg !1157
  br i1 %33, label %36, label %38, !dbg !1157

34:                                               ; preds = %25, %23, %27
  %35 = phi i32 [ -1, %23 ], [ %28, %27 ], [ 10, %25 ]
  store i32 %35, ptr addrspace(271) %19, align 4, !dbg !1158
  br label %36, !dbg !1159

36:                                               ; preds = %34, %29
    #dbg_value(ptr %0, !1062, !DIExpression(), !1162)
    #dbg_value(i32 5, !1063, !DIExpression(), !1162)
    #dbg_value(i32 0, !1064, !DIExpression(), !1162)
  %37 = tail call i32 @Rand_Range(i32 noundef 5) #11, !dbg !1159
    #dbg_value(i32 %37, !1117, !DIExpression(), !1120)
  br label %38, !dbg !1163

38:                                               ; preds = %36, %29, %16
  %39 = phi i32 [ 0, %16 ], [ %37, %36 ], [ %9, %29 ], !dbg !1120
  ret i32 %39, !dbg !1164
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef i32 @BtlAiPick_KiTarget(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #4 !dbg !1165 {
    #dbg_value(ptr %0, !1167, !DIExpression(), !1171)
    #dbg_value(i32 %1, !1168, !DIExpression(), !1171)
    #dbg_value(i32 %2, !1169, !DIExpression(), !1171)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1172
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1173
    #dbg_value(ptr addrspace(271) %5, !1170, !DIExpression(), !1171)
  switch i32 %2, label %16 [
    i32 0, label %13
    i32 1, label %6
    i32 2, label %7
    i32 3, label %10
  ], !dbg !1174

6:                                                ; preds = %3
  br label %13, !dbg !1175

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1177
  %9 = load i32, ptr %8, align 4, !dbg !1178
  br label %13, !dbg !1179

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1180
  %12 = load i32, ptr %11, align 8, !dbg !1181
  br label %13, !dbg !1182

13:                                               ; preds = %3, %6, %7, %10
  %14 = phi i32 [ %12, %10 ], [ %9, %7 ], [ 101, %6 ], [ 100, %3 ]
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !1183
  store i32 %14, ptr addrspace(271) %15, align 4, !dbg !1183
  br label %16, !dbg !1184

16:                                               ; preds = %13, %3
  ret i32 0, !dbg !1184
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAiPick_SkillCharge(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1185 {
    #dbg_value(ptr %0, !1187, !DIExpression(), !1194)
    #dbg_value(i32 %1, !1188, !DIExpression(), !1194)
    #dbg_value(i32 %2, !1189, !DIExpression(), !1194)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !1195
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1196
    #dbg_value(ptr addrspace(271) %5, !1191, !DIExpression(), !1194)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1197
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1198
    #dbg_value(ptr addrspace(271) %7, !1190, !DIExpression(), !1194)
  %8 = tail call i32 @Rand_Range(i32 noundef 100) #11, !dbg !1199
    #dbg_value(i32 %8, !1193, !DIExpression(), !1194)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1200
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1200
  switch i32 %10, label %11 [
    i32 -1, label %21
    i32 2, label %21
  ], !dbg !1202

11:                                               ; preds = %3
  %12 = icmp slt i32 %8, 30, !dbg !1203
  br i1 %12, label %17, label %13, !dbg !1205

13:                                               ; preds = %11
  %14 = icmp samesign ult i32 %8, 60, !dbg !1206
  br i1 %14, label %17, label %15, !dbg !1208

15:                                               ; preds = %13
  %16 = tail call i32 @Rand_Range(i32 noundef 100) #11, !dbg !1209
  br label %17

17:                                               ; preds = %13, %11, %15
  %18 = phi i32 [ 100, %11 ], [ %16, %15 ], [ 0, %13 ]
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 84, !dbg !1211
  store i32 %18, ptr addrspace(271) %19, align 4, !dbg !1211
  %20 = load i32, ptr addrspace(271) %9, align 4, !dbg !1212
  br label %21, !dbg !1213

21:                                               ; preds = %3, %3, %17
  %22 = phi i32 [ %20, %17 ], [ -1, %3 ], [ -1, %3 ], !dbg !1194
  ret i32 %22, !dbg !1214
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlAiPick_LevelDelay(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1215 {
    #dbg_assign(i1 poison, !1220, !DIExpression(), !1225, ptr @__const.BtlAiPick_LevelDelay.tbl, !DIExpression(), !1226)
    #dbg_value(ptr %0, !1217, !DIExpression(), !1226)
    #dbg_value(i32 %1, !1218, !DIExpression(), !1226)
    #dbg_value(i32 %2, !1219, !DIExpression(), !1226)
    #dbg_assign(i1 poison, !1220, !DIExpression(), !1227, ptr @__const.BtlAiPick_LevelDelay.tbl, !DIExpression(), !1226)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1228
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1229
    #dbg_value(ptr addrspace(271) %5, !1221, !DIExpression(), !1226)
  %6 = tail call i32 @Rand_Range(i32 noundef 100) #11, !dbg !1230
    #dbg_value(float poison, !1222, !DIExpression(), !1226)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1231
  %8 = load i32, ptr %7, align 8, !dbg !1232
    #dbg_value(i32 %8, !1223, !DIExpression(), !1226)
  %9 = icmp slt i32 %8, 0, !dbg !1233
    #dbg_value(float poison, !1224, !DIExpression(), !1226)
  switch i32 %2, label %32 [
    i32 1, label %10
    i32 2, label %22
  ], !dbg !1234

10:                                               ; preds = %3
  %11 = udiv i32 %8, 6, !dbg !1235
  %12 = select i1 %9, i32 0, i32 %11, !dbg !1235
  %13 = zext nneg i32 %12 to i64, !dbg !1235
  %14 = sitofp i32 %6 to float, !dbg !1236
  %15 = fmul float %14, 0x3F847AE140000000, !dbg !1237
    #dbg_value(float %15, !1222, !DIExpression(), !1226)
  %16 = getelementptr inbounds nuw float, ptr @__const.BtlAiPick_LevelDelay.tbl, i64 %13, !dbg !1238
  %17 = load float, ptr %16, align 4, !dbg !1238
  %18 = fmul float %17, 5.000000e-01, !dbg !1239
    #dbg_value(float %18, !1224, !DIExpression(), !1226)
  %19 = fmul float %15, %18, !dbg !1240
  %20 = fadd float %18, %19, !dbg !1242
  %21 = fptosi float %20 to i32, !dbg !1243
  br label %29, !dbg !1244

22:                                               ; preds = %3
  br i1 %9, label %29, label %23, !dbg !1245

23:                                               ; preds = %22
  %24 = sub nsw i32 29, %8, !dbg !1247
  %25 = sitofp i32 %24 to float, !dbg !1249
  %26 = fmul float %25, 0x3FE611A7A0000000, !dbg !1250
  %27 = fadd float %26, 1.000000e+01, !dbg !1251
  %28 = fptosi float %27 to i32, !dbg !1252
  br label %29

29:                                               ; preds = %22, %10, %23
  %30 = phi i32 [ %21, %10 ], [ %28, %23 ], [ 0, %22 ]
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !1253
  store i32 %30, ptr addrspace(271) %31, align 4, !dbg !1253
  br label %32, !dbg !1254

32:                                               ; preds = %29, %3
  ret i32 0, !dbg !1254
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 3) i32 @BtlAiPick_ComboBranch(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1255 {
    #dbg_value(ptr %0, !1257, !DIExpression(), !1270)
    #dbg_value(i32 %1, !1258, !DIExpression(), !1270)
    #dbg_value(i32 %2, !1259, !DIExpression(), !1270)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1271
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1272
    #dbg_value(ptr addrspace(271) %5, !1262, !DIExpression(), !1270)
    #dbg_value(i32 0, !1263, !DIExpression(), !1270)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !1273
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1274
    #dbg_value(ptr addrspace(271) %7, !1261, !DIExpression(), !1270)
  %8 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1275
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !1276
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 200, !dbg !1277
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1278
  %12 = load i32, ptr %11, align 4, !dbg !1278
  %13 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %10, i32 %12, !dbg !1279
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1280
    #dbg_value(ptr addrspace(271) %14, !1264, !DIExpression(), !1270)
  %15 = tail call i32 @AiThink_GetBlastStep(ptr noundef %0) #11, !dbg !1281
    #dbg_value(i32 %15, !1265, !DIExpression(), !1270)
  %16 = tail call i32 @Rand_Range(i32 noundef 100) #11, !dbg !1282
    #dbg_value(i32 %16, !1260, !DIExpression(), !1270)
  %17 = icmp eq i32 %1, 1, !dbg !1283
  br i1 %17, label %18, label %21, !dbg !1285

18:                                               ; preds = %3
  %19 = load i32, ptr addrspace(271) %5, align 4, !dbg !1286
  %20 = and i32 %19, -257, !dbg !1288
  br label %94, !dbg !1289

21:                                               ; preds = %3
    #dbg_value(i32 0, !1268, !DIExpression(), !1270)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 348, !dbg !1290
    #dbg_value(ptr addrspace(271) %22, !1267, !DIExpression(), !1270)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1052, !dbg !1291
    #dbg_value(ptr addrspace(271) %23, !1266, !DIExpression(), !1270)
  %24 = mul nsw i32 %15, 3, !dbg !1292
  %25 = add nsw i32 %24, 16, !dbg !1293
    #dbg_value(i32 %25, !1269, !DIExpression(), !1270)
    #dbg_value(i32 0, !1263, !DIExpression(), !1270)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %27 = load i32, ptr %26, align 8
  %28 = tail call i32 @llvm.smax.i32(i32 %27, i32 0)
  %29 = uitofp nneg i32 %28 to float
  %30 = getelementptr inbounds i8, ptr addrspace(271) %22, i32 %25, !dbg !1294
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !1294
  %32 = zext i8 %31 to i32, !dbg !1294
  %33 = getelementptr inbounds i8, ptr addrspace(271) %23, i32 %25, !dbg !1297
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !1297
  %35 = zext i8 %34 to i32, !dbg !1297
    #dbg_value(i32 %32, !1298, !DIExpression(), !1305)
    #dbg_value(i32 %35, !1304, !DIExpression(), !1305)
    #dbg_value(i32 %28, !1303, !DIExpression(), !1305)
  %36 = sub nsw i32 %35, %32, !dbg !1307
  %37 = sitofp i32 %36 to float, !dbg !1308
  %38 = fdiv float %37, 2.900000e+01, !dbg !1309
  %39 = fmul float %38, %29, !dbg !1310
  %40 = fadd float %39, 0x3F847AE140000000, !dbg !1311
  %41 = fptosi float %40 to i32, !dbg !1312
  %42 = add i32 %32, %41, !dbg !1313
    #dbg_value(i32 %42, !1263, !DIExpression(), !1270)
    #dbg_value(i32 %24, !1269, !DIExpression(DW_OP_plus_uconst, 17, DW_OP_stack_value), !1270)
  %43 = icmp slt i32 %16, %42, !dbg !1314
  br i1 %43, label %97, label %54, !dbg !1316

44:                                               ; preds = %76
  %45 = icmp eq i32 %15, 0, !dbg !1317
  br i1 %45, label %46, label %97, !dbg !1320

46:                                               ; preds = %44
  %47 = load i32, ptr addrspace(271) %5, align 4, !dbg !1321
  %48 = or i32 %47, 256, !dbg !1323
  br label %94, !dbg !1324

49:                                               ; preds = %78
  %50 = load i64, ptr addrspace(271) %7, align 8, !dbg !1326
  %51 = and i64 %50, 2305843009213693952, !dbg !1327
  %52 = icmp eq i64 %51, 0, !dbg !1328
  %53 = select i1 %52, i32 2, i32 0, !dbg !1329
  br label %97, !dbg !1329

54:                                               ; preds = %21
  %55 = add nsw i32 %24, 17, !dbg !1330
    #dbg_value(i32 %55, !1269, !DIExpression(), !1270)
  %56 = icmp eq i32 %15, 1
    #dbg_value(i32 %55, !1269, !DIExpression(), !1270)
    #dbg_value(i32 1, !1268, !DIExpression(), !1270)
    #dbg_value(i32 %42, !1263, !DIExpression(), !1270)
  %57 = getelementptr inbounds i8, ptr addrspace(271) %22, i32 %55, !dbg !1294
  %58 = load i8, ptr addrspace(271) %57, align 1, !dbg !1294
  %59 = zext i8 %58 to i32, !dbg !1294
  %60 = getelementptr inbounds i8, ptr addrspace(271) %23, i32 %55, !dbg !1297
  %61 = load i8, ptr addrspace(271) %60, align 1, !dbg !1297
  %62 = zext i8 %61 to i32, !dbg !1297
    #dbg_value(i32 %59, !1298, !DIExpression(), !1305)
    #dbg_value(i32 %62, !1304, !DIExpression(), !1305)
    #dbg_value(i32 %28, !1303, !DIExpression(), !1305)
  %63 = sub nsw i32 %62, %59, !dbg !1307
  %64 = sitofp i32 %63 to float, !dbg !1308
  %65 = fdiv float %64, 2.900000e+01, !dbg !1309
  %66 = fmul float %65, %29, !dbg !1310
  %67 = fadd float %66, 0x3F847AE140000000, !dbg !1311
  %68 = fptosi float %67 to i32, !dbg !1312
  %69 = add i32 %42, %59, !dbg !1331
  %70 = add i32 %69, %68, !dbg !1332
    #dbg_value(i32 %70, !1263, !DIExpression(), !1270)
  %71 = add nsw i32 %24, 18, !dbg !1333
    #dbg_value(i32 %71, !1269, !DIExpression(), !1270)
  br i1 %56, label %72, label %76, !dbg !1334

72:                                               ; preds = %54
  %73 = load i32, ptr addrspace(271) %5, align 4, !dbg !1336
  %74 = and i32 %73, 256, !dbg !1337
  %75 = icmp eq i32 %74, 0, !dbg !1338
  br i1 %75, label %76, label %97, !dbg !1339

76:                                               ; preds = %72, %54
  %77 = icmp slt i32 %16, %70, !dbg !1340
  br i1 %77, label %44, label %78, !dbg !1341

78:                                               ; preds = %76
    #dbg_value(i32 %71, !1269, !DIExpression(), !1270)
    #dbg_value(i32 2, !1268, !DIExpression(), !1270)
    #dbg_value(i32 %70, !1263, !DIExpression(), !1270)
  %79 = getelementptr inbounds i8, ptr addrspace(271) %22, i32 %71, !dbg !1294
  %80 = load i8, ptr addrspace(271) %79, align 1, !dbg !1294
  %81 = zext i8 %80 to i32, !dbg !1294
  %82 = getelementptr inbounds i8, ptr addrspace(271) %23, i32 %71, !dbg !1297
  %83 = load i8, ptr addrspace(271) %82, align 1, !dbg !1297
  %84 = zext i8 %83 to i32, !dbg !1297
    #dbg_value(i32 %81, !1298, !DIExpression(), !1305)
    #dbg_value(i32 %84, !1304, !DIExpression(), !1305)
    #dbg_value(i32 %28, !1303, !DIExpression(), !1305)
  %85 = sub nsw i32 %84, %81, !dbg !1307
  %86 = sitofp i32 %85 to float, !dbg !1308
  %87 = fdiv float %86, 2.900000e+01, !dbg !1309
  %88 = fmul float %87, %29, !dbg !1310
  %89 = fadd float %88, 0x3F847AE140000000, !dbg !1311
  %90 = fptosi float %89 to i32, !dbg !1312
  %91 = add i32 %70, %81, !dbg !1342
  %92 = add i32 %91, %90, !dbg !1343
    #dbg_value(i32 %92, !1263, !DIExpression(), !1270)
    #dbg_value(i32 %24, !1269, !DIExpression(DW_OP_plus_uconst, 19, DW_OP_stack_value), !1270)
  %93 = icmp slt i32 %16, %92, !dbg !1344
  br i1 %93, label %49, label %97, !dbg !1345

94:                                               ; preds = %18, %46
  %95 = phi i32 [ %48, %46 ], [ %20, %18 ]
  %96 = phi i32 [ 1, %46 ], [ 0, %18 ]
  store i32 %95, ptr addrspace(271) %5, align 4, !dbg !1270
  br label %97, !dbg !1346

97:                                               ; preds = %49, %94, %44, %72, %78, %21
  %98 = phi i32 [ 0, %78 ], [ %96, %94 ], [ 1, %44 ], [ %53, %49 ], [ 0, %72 ], [ 0, %21 ], !dbg !1270
  ret i32 %98, !dbg !1346
}

; Function Attrs: noimplicitfloat
declare !dbg !1347 dso_local i32 @AiThink_GetBlastStep(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @BtlAi_ScaleByLevel(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 !dbg !1299 {
    #dbg_value(i32 %0, !1303, !DIExpression(), !1348)
    #dbg_value(i32 %1, !1298, !DIExpression(), !1348)
    #dbg_value(i32 %2, !1304, !DIExpression(), !1348)
  %4 = tail call i32 @llvm.smax.i32(i32 %0, i32 0), !dbg !1349
    #dbg_value(i32 %4, !1303, !DIExpression(), !1348)
  %5 = sub nsw i32 %2, %1, !dbg !1351
  %6 = sitofp i32 %5 to float, !dbg !1352
  %7 = fdiv float %6, 2.900000e+01, !dbg !1353
  %8 = uitofp nneg i32 %4 to float, !dbg !1354
  %9 = fmul float %7, %8, !dbg !1355
  %10 = fadd float %9, 0x3F847AE140000000, !dbg !1356
  %11 = fptosi float %10 to i32, !dbg !1357
  %12 = add nsw i32 %1, %11, !dbg !1358
  ret i32 %12, !dbg !1359
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAiPick_FusionSlot(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1360 {
    #dbg_value(ptr %0, !1362, !DIExpression(), !1366)
    #dbg_value(i32 %1, !1363, !DIExpression(), !1366)
    #dbg_value(i32 %2, !1364, !DIExpression(), !1366)
  %4 = load i32, ptr %0, align 8, !dbg !1367
  %5 = tail call i32 @BtlCharApi_PickFusionSlot(i32 noundef %4) #11, !dbg !1368
    #dbg_value(i32 %5, !1365, !DIExpression(), !1366)
  %6 = icmp eq i32 %5, -1, !dbg !1369
  %7 = select i1 %6, i32 0, i32 %5, !dbg !1371
    #dbg_value(i32 %7, !1365, !DIExpression(), !1366)
  ret i32 %7, !dbg !1372
}

; Function Attrs: noimplicitfloat
declare !dbg !1373 dso_local i32 @BtlCharApi_PickFusionSlot(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAiPick_TransformSlot(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1374 {
    #dbg_value(ptr %0, !1376, !DIExpression(), !1380)
    #dbg_value(i32 %1, !1377, !DIExpression(), !1380)
    #dbg_value(i32 %2, !1378, !DIExpression(), !1380)
  %4 = load i32, ptr %0, align 8, !dbg !1381
  %5 = tail call i32 @BtlCharApi_PickTransformSlot(i32 noundef %4) #11, !dbg !1382
    #dbg_value(i32 %5, !1379, !DIExpression(), !1380)
  %6 = icmp eq i32 %5, -1, !dbg !1383
  %7 = select i1 %6, i32 0, i32 %5, !dbg !1385
    #dbg_value(i32 %7, !1379, !DIExpression(), !1380)
  ret i32 %7, !dbg !1386
}

; Function Attrs: noimplicitfloat
declare !dbg !1387 dso_local i32 @BtlCharApi_PickTransformSlot(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAiPick_SwitchMember(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1388 {
  %4 = alloca [8 x i32], align 16, !DIAssignID !1411
    #dbg_assign(i1 poison, !1393, !DIExpression(), !1411, ptr %4, !DIExpression(), !1412)
  %5 = alloca [8 x i32], align 16, !DIAssignID !1413
    #dbg_assign(i1 poison, !1395, !DIExpression(), !1413, ptr %5, !DIExpression(), !1412)
    #dbg_value(ptr %0, !1390, !DIExpression(), !1412)
    #dbg_value(i32 %1, !1391, !DIExpression(), !1412)
    #dbg_value(i32 %2, !1392, !DIExpression(), !1412)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1414
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1415
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1416
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1417
    #dbg_value(ptr addrspace(271) %7, !1396, !DIExpression(), !1412)
    #dbg_value(i32 0, !1397, !DIExpression(), !1412)
  %8 = load i32, ptr %0, align 8, !dbg !1418
  %9 = tail call i32 @BtlCharApi_GetActiveMember(i32 noundef %8) #11, !dbg !1419
    #dbg_value(i32 %9, !1398, !DIExpression(), !1412)
  %10 = tail call i32 @Rand_Range(i32 noundef 100) #11, !dbg !1420
    #dbg_value(i32 %10, !1399, !DIExpression(), !1412)
  %11 = load i32, ptr %0, align 8, !dbg !1421
  %12 = tail call i32 @BtlCharApi_GetMemberCount(i32 noundef %11) #11, !dbg !1422
    #dbg_value(i32 %12, !1400, !DIExpression(), !1412)
    #dbg_value(i32 0, !1401, !DIExpression(), !1412)
  %13 = icmp sgt i32 %12, 0, !dbg !1423
  br i1 %13, label %14, label %109, !dbg !1424

14:                                               ; preds = %3, %38
  %15 = phi i32 [ %39, %38 ], [ 0, %3 ]
  %16 = phi i32 [ %40, %38 ], [ 0, %3 ]
    #dbg_value(i32 %15, !1397, !DIExpression(), !1412)
    #dbg_value(i32 %16, !1401, !DIExpression(), !1412)
  %17 = icmp eq i32 %9, %16, !dbg !1425
  br i1 %17, label %38, label %18, !dbg !1426

18:                                               ; preds = %14
  %19 = load i32, ptr %0, align 8, !dbg !1427
  %20 = tail call i32 @BtlCharApi_GetMemberHpPercent(i32 noundef %19, i32 noundef %16) #11, !dbg !1428
  %21 = icmp eq i32 %20, 0, !dbg !1429
  br i1 %21, label %38, label %22, !dbg !1430

22:                                               ; preds = %18
  %23 = load i32, ptr %0, align 8, !dbg !1431
  %24 = tail call i32 @BtlCharApi_GetMemberHpPercent(i32 noundef %23, i32 noundef %16) #11, !dbg !1432
    #dbg_value(i32 %24, !1405, !DIExpression(), !1433)
  %25 = load i32, ptr %0, align 8, !dbg !1434
  %26 = tail call i32 @BtlCharApi_GetMemberKiPercent(i32 noundef %25, i32 noundef %16) #11, !dbg !1435
    #dbg_value(i32 %26, !1410, !DIExpression(), !1433)
  %27 = sitofp i32 %24 to float, !dbg !1436
  %28 = fmul float %27, 0x3FE6666660000000, !dbg !1437
  %29 = fptosi float %28 to i32, !dbg !1438
  %30 = sitofp i32 %26 to float, !dbg !1439
  %31 = fmul float %30, 0x3FD3333320000000, !dbg !1440
  %32 = fptosi float %31 to i32, !dbg !1441
  %33 = add nsw i32 %32, %29, !dbg !1442
  %34 = sext i32 %15 to i64, !dbg !1443
  %35 = getelementptr inbounds i32, ptr %4, i64 %34, !dbg !1443
  store i32 %33, ptr %35, align 4, !dbg !1444
  %36 = getelementptr inbounds i32, ptr %5, i64 %34, !dbg !1445
  store i32 %16, ptr %36, align 4, !dbg !1446
  %37 = add nsw i32 %15, 1, !dbg !1447
    #dbg_value(i32 %37, !1397, !DIExpression(), !1412)
  br label %38, !dbg !1448

38:                                               ; preds = %14, %18, %22
  %39 = phi i32 [ %37, %22 ], [ %15, %18 ], [ %15, %14 ], !dbg !1412
    #dbg_value(i32 %39, !1397, !DIExpression(), !1412)
  %40 = add nuw nsw i32 %16, 1, !dbg !1449
    #dbg_value(i32 %40, !1401, !DIExpression(), !1412)
  %41 = icmp eq i32 %40, %12, !dbg !1450
  br i1 %41, label %42, label %14, !dbg !1451, !llvm.loop !1452

42:                                               ; preds = %38
  %43 = icmp eq i32 %39, 1, !dbg !1455
  br i1 %43, label %52, label %44, !dbg !1457

44:                                               ; preds = %42
    #dbg_value(i32 0, !1401, !DIExpression(), !1412)
  %45 = icmp sgt i32 %39, 1, !dbg !1458
  br i1 %45, label %46, label %77, !dbg !1460

46:                                               ; preds = %44
  %47 = add nsw i32 %39, -1
  %48 = zext nneg i32 %39 to i64, !dbg !1461
  %49 = add nsw i64 %48, -1, !dbg !1461
  %50 = zext nneg i32 %47 to i64, !dbg !1462
  %51 = getelementptr inbounds nuw i32, ptr %4, i64 %49
  br label %55, !dbg !1461

52:                                               ; preds = %42
  %53 = load i32, ptr %5, align 16, !dbg !1463
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 84, !dbg !1465
  store i32 %53, ptr addrspace(271) %54, align 4, !dbg !1466
  br label %113, !dbg !1467

55:                                               ; preds = %46, %74
  %56 = phi i64 [ 0, %46 ], [ %75, %74 ]
    #dbg_value(i64 %56, !1401, !DIExpression(), !1412)
    #dbg_value(i32 %47, !1402, !DIExpression(), !1412)
  %57 = load i32, ptr %51, align 4, !dbg !1468
  br label %58, !dbg !1473

58:                                               ; preds = %55, %71
  %59 = phi i32 [ %57, %55 ], [ %72, %71 ], !dbg !1468
  %60 = phi i64 [ %49, %55 ], [ %61, %71 ]
    #dbg_value(i64 %60, !1402, !DIExpression(), !1412)
  %61 = add nsw i64 %60, -1, !dbg !1474
  %62 = getelementptr inbounds i32, ptr %4, i64 %61, !dbg !1475
  %63 = load i32, ptr %62, align 4, !dbg !1475
  %64 = icmp sgt i32 %59, %63, !dbg !1476
  br i1 %64, label %65, label %71, !dbg !1477

65:                                               ; preds = %58
  %66 = getelementptr inbounds i32, ptr %4, i64 %60, !dbg !1468
    #dbg_value(i32 %59, !1403, !DIExpression(), !1412)
  store i32 %63, ptr %66, align 4, !dbg !1478
  store i32 %59, ptr %62, align 4, !dbg !1480
  %67 = getelementptr inbounds i32, ptr %5, i64 %60, !dbg !1481
  %68 = load i32, ptr %67, align 4, !dbg !1482
    #dbg_value(i32 %68, !1403, !DIExpression(), !1412)
  %69 = getelementptr inbounds i32, ptr %5, i64 %61, !dbg !1483
  %70 = load i32, ptr %69, align 4, !dbg !1484
  store i32 %70, ptr %67, align 4, !dbg !1485
  store i32 %68, ptr %69, align 4, !dbg !1486
  br label %71, !dbg !1487

71:                                               ; preds = %58, %65
  %72 = phi i32 [ %63, %58 ], [ %59, %65 ]
    #dbg_value(i64 %61, !1402, !DIExpression(), !1412)
  %73 = icmp sgt i64 %61, %56, !dbg !1488
  br i1 %73, label %58, label %74, !dbg !1489, !llvm.loop !1490

74:                                               ; preds = %71
  %75 = add nuw nsw i64 %56, 1, !dbg !1493
    #dbg_value(i64 %75, !1401, !DIExpression(), !1412)
  %76 = icmp eq i64 %75, %50, !dbg !1462
  br i1 %76, label %77, label %55, !dbg !1494, !llvm.loop !1495

77:                                               ; preds = %74, %44
  switch i32 %39, label %109 [
    i32 2, label %78
    i32 3, label %85
    i32 4, label %97
  ], !dbg !1497

78:                                               ; preds = %77
  %79 = icmp slt i32 %10, 60, !dbg !1498
  br i1 %79, label %80, label %82, !dbg !1501

80:                                               ; preds = %78
  %81 = load i32, ptr %5, align 16, !dbg !1502
    #dbg_value(i32 %81, !1404, !DIExpression(), !1412)
  br label %109, !dbg !1504

82:                                               ; preds = %78
  %83 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1505
  %84 = load i32, ptr %83, align 4, !dbg !1507
    #dbg_value(i32 %84, !1404, !DIExpression(), !1412)
  br label %109

85:                                               ; preds = %77
  %86 = icmp slt i32 %10, 50, !dbg !1508
  br i1 %86, label %87, label %89, !dbg !1510

87:                                               ; preds = %85
  %88 = load i32, ptr %5, align 16, !dbg !1511
    #dbg_value(i32 %88, !1404, !DIExpression(), !1412)
  br label %109, !dbg !1513

89:                                               ; preds = %85
  %90 = icmp samesign ult i32 %10, 85, !dbg !1514
  br i1 %90, label %91, label %94, !dbg !1516

91:                                               ; preds = %89
  %92 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1517
  %93 = load i32, ptr %92, align 4, !dbg !1519
    #dbg_value(i32 %93, !1404, !DIExpression(), !1412)
  br label %109, !dbg !1520

94:                                               ; preds = %89
  %95 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1521
  %96 = load i32, ptr %95, align 8, !dbg !1523
    #dbg_value(i32 %96, !1404, !DIExpression(), !1412)
  br label %109

97:                                               ; preds = %77
  %98 = icmp slt i32 %10, 40, !dbg !1524
  br i1 %98, label %99, label %101, !dbg !1526

99:                                               ; preds = %97
  %100 = load i32, ptr %5, align 16, !dbg !1527
    #dbg_value(i32 %100, !1404, !DIExpression(), !1412)
  br label %109, !dbg !1529

101:                                              ; preds = %97
  %102 = icmp samesign ult i32 %10, 70, !dbg !1530
  br i1 %102, label %103, label %106, !dbg !1532

103:                                              ; preds = %101
  %104 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1533
  %105 = load i32, ptr %104, align 4, !dbg !1535
    #dbg_value(i32 %105, !1404, !DIExpression(), !1412)
  br label %109, !dbg !1536

106:                                              ; preds = %101
  %107 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1537
  %108 = load i32, ptr %107, align 8, !dbg !1539
    #dbg_value(i32 %108, !1404, !DIExpression(), !1412)
  br label %109

109:                                              ; preds = %3, %77, %99, %106, %103, %87, %94, %91, %80, %82
  %110 = phi i32 [ %108, %106 ], [ %81, %80 ], [ %84, %82 ], [ %88, %87 ], [ %93, %91 ], [ %96, %94 ], [ %100, %99 ], [ %105, %103 ], [ 0, %77 ], [ 0, %3 ], !dbg !1540
    #dbg_value(i32 %110, !1404, !DIExpression(), !1412)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 84, !dbg !1541
  store i32 %110, ptr addrspace(271) %111, align 4, !dbg !1542
    #dbg_value(ptr %0, !1062, !DIExpression(), !1543)
    #dbg_value(i32 %1, !1063, !DIExpression(), !1543)
    #dbg_value(i32 0, !1064, !DIExpression(), !1543)
  %112 = tail call i32 @Rand_Range(i32 noundef %1) #11, !dbg !1545
  br label %113, !dbg !1546

113:                                              ; preds = %109, %52
  %114 = phi i32 [ 0, %52 ], [ %112, %109 ], !dbg !1412
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1547
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1547
  ret i32 %114, !dbg !1548
}

; Function Attrs: noimplicitfloat
declare !dbg !1549 dso_local i32 @BtlCharApi_GetActiveMember(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1550 dso_local i32 @BtlCharApi_GetMemberCount(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1551 dso_local i32 @BtlCharApi_GetMemberHpPercent(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1552 dso_local i32 @BtlCharApi_GetMemberKiPercent(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2147483646) i32 @BtlAiPick_DummyMode(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #5 !dbg !1553 {
    #dbg_value(ptr %0, !1555, !DIExpression(), !1559)
    #dbg_value(i32 %1, !1556, !DIExpression(), !1559)
    #dbg_value(i32 %2, !1557, !DIExpression(), !1559)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1560
  %5 = load i32, ptr %4, align 8, !dbg !1561
    #dbg_value(i32 %5, !1558, !DIExpression(), !1559)
  %6 = icmp slt i32 %5, -1, !dbg !1562
  %7 = sub nuw nsw i32 -2, %5, !dbg !1564
  %8 = select i1 %6, i32 %7, i32 0, !dbg !1564
  ret i32 %8, !dbg !1565
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 5) i32 @BtlAiPick_PromptButton(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1566 {
    #dbg_value(ptr %0, !1568, !DIExpression(), !1572)
    #dbg_value(i32 %1, !1569, !DIExpression(), !1572)
    #dbg_value(i32 %2, !1570, !DIExpression(), !1572)
  %4 = load i32, ptr %0, align 8, !dbg !1573
  %5 = tail call i32 @BtlCharApi_GetPromptButtons(i32 noundef %4) #11, !dbg !1574
    #dbg_value(i32 %5, !1571, !DIExpression(), !1572)
  %6 = and i32 %5, 16, !dbg !1575
  %7 = icmp eq i32 %6, 0, !dbg !1577
  br i1 %7, label %8, label %21, !dbg !1578

8:                                                ; preds = %3
  %9 = and i32 %5, 32, !dbg !1579
  %10 = icmp eq i32 %9, 0, !dbg !1581
  br i1 %10, label %11, label %21, !dbg !1582

11:                                               ; preds = %8
  %12 = and i32 %5, 64, !dbg !1583
  %13 = icmp eq i32 %12, 0, !dbg !1585
  br i1 %13, label %14, label %21, !dbg !1586

14:                                               ; preds = %11
  %15 = and i32 %5, 128, !dbg !1587
  %16 = icmp eq i32 %15, 0, !dbg !1589
  br i1 %16, label %17, label %21, !dbg !1590

17:                                               ; preds = %14
  %18 = and i32 %5, 4, !dbg !1591
  %19 = icmp eq i32 %18, 0, !dbg !1593
  %20 = select i1 %19, i32 -1, i32 4, !dbg !1572
  br label %21, !dbg !1572

21:                                               ; preds = %17, %14, %11, %8, %3
  %22 = phi i32 [ 3, %14 ], [ 0, %3 ], [ 1, %8 ], [ 2, %11 ], [ %20, %17 ], !dbg !1572
  ret i32 %22, !dbg !1594
}

; Function Attrs: noimplicitfloat
declare !dbg !1595 dso_local i32 @BtlCharApi_GetPromptButtons(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local range(i32 -1, 1) i32 @BtlAiPick_GuardMode(ptr noundef writeonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #6 !dbg !1596 {
    #dbg_value(ptr %0, !1598, !DIExpression(), !1602)
    #dbg_value(i32 %1, !1599, !DIExpression(), !1602)
    #dbg_value(i32 %2, !1600, !DIExpression(), !1602)
    #dbg_value(ptr addrspace(271) poison, !1601, !DIExpression(), !1602)
  %4 = add i32 %2, -1, !dbg !1603
  %5 = icmp ult i32 %4, 3, !dbg !1603
  br i1 %5, label %6, label %13, !dbg !1603

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1604
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1605
    #dbg_value(ptr addrspace(271) %8, !1601, !DIExpression(), !1602)
  %9 = zext nneg i32 %4 to i64, !dbg !1603
  %10 = getelementptr inbounds nuw i32, ptr @switch.table.BtlAiPick_GuardMode, i64 %9, !dbg !1603
  %11 = load i32, ptr %10, align 4, !dbg !1603
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 84, !dbg !1606
  store i32 %11, ptr addrspace(271) %12, align 4, !dbg !1606
  br label %13, !dbg !1608

13:                                               ; preds = %3, %6
  %14 = phi i32 [ -1, %3 ], [ 0, %6 ], !dbg !1602
  ret i32 %14, !dbg !1608
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -2147483648, 2147483647) i32 @BtlAiPick_Direction(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1609 {
  %4 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1629
    #dbg_assign(i1 poison, !1614, !DIExpression(), !1629, ptr %4, !DIExpression(), !1630)
  %5 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1631
    #dbg_assign(i1 poison, !1615, !DIExpression(), !1631, ptr %5, !DIExpression(), !1630)
  %6 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1632
    #dbg_assign(i1 poison, !1616, !DIExpression(), !1632, ptr %6, !DIExpression(), !1630)
  %7 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1633
    #dbg_assign(i1 poison, !1617, !DIExpression(), !1633, ptr %7, !DIExpression(), !1630)
    #dbg_value(ptr %0, !1611, !DIExpression(), !1630)
    #dbg_value(i32 %1, !1612, !DIExpression(), !1630)
    #dbg_value(i32 %2, !1613, !DIExpression(), !1630)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1634
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1635
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1636
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !1637
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1638
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1639
    #dbg_value(ptr addrspace(271) %9, !1618, !DIExpression(), !1630)
  %10 = tail call i32 @llvm.abs.i32(i32 %2, i1 true), !dbg !1640
  %11 = urem i32 %10, 10, !dbg !1641
    #dbg_value(i32 %11, !1619, !DIExpression(), !1630)
    #dbg_value(i32 0, !1620, !DIExpression(), !1630)
  %12 = tail call i32 @BtlChar_IsStage4Or27() #11, !dbg !1642
    #dbg_value(i32 %12, !1621, !DIExpression(), !1630)
  %13 = icmp eq i32 %1, 1, !dbg !1643
  br i1 %13, label %84, label %14, !dbg !1645

14:                                               ; preds = %3
  %15 = icmp eq i32 %1, 8, !dbg !1646
  switch i32 %1, label %77 [
    i32 8, label %16
    i32 4, label %16
  ], !dbg !1648

16:                                               ; preds = %14, %14
    #dbg_value(i32 -2, !1622, !DIExpression(), !1630)
  %17 = tail call float @BtlStage_GetInnerRadius() #11, !dbg !1649
    #dbg_value(float %17, !1626, !DIExpression(), !1630)
  %18 = mul nuw nsw i32 %1, 10, !dbg !1651
    #dbg_value(i32 %18, !1625, !DIExpression(), !1630)
  %19 = load i32, ptr %0, align 8, !dbg !1652
  call void @BtlCharApi_GetPos(i32 noundef %19, ptr noundef nonnull %4) #11, !dbg !1653
  %20 = call float @Vec3_Length(ptr noundef nonnull %4) #11, !dbg !1654
    #dbg_value(float %20, !1628, !DIExpression(), !1630)
    #dbg_value(float 0.000000e+00, !1627, !DIExpression(), !1630)
  %21 = fmul float %17, 5.000000e-01, !dbg !1655
  %22 = fcmp olt float %21, %20, !dbg !1657
  %23 = icmp ne i32 %12, 0
  %24 = select i1 %22, i1 true, i1 %23, !dbg !1658
  br i1 %24, label %25, label %47, !dbg !1658

25:                                               ; preds = %16
  %26 = load i32, ptr %0, align 8, !dbg !1659
  call void @BtlCharApi_GetRot(i32 noundef %26, ptr noundef nonnull %5) #11, !dbg !1661
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1662
  %28 = load float, ptr %27, align 4, !dbg !1662
  %29 = call float @Port_sinf(float noundef %28) #11, !dbg !1663
  store float %29, ptr %6, align 8, !dbg !1664, !DIAssignID !1665
    #dbg_assign(float %29, !1616, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1665, ptr %6, !DIExpression(), !1630)
  %30 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1666
  store float 0.000000e+00, ptr %30, align 4, !dbg !1667, !DIAssignID !1668
    #dbg_assign(float 0.000000e+00, !1616, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1668, ptr %30, !DIExpression(), !1630)
  %31 = load float, ptr %27, align 4, !dbg !1669
  %32 = call float @Port_cosf(float noundef %31) #11, !dbg !1670
  %33 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1671
  store float %32, ptr %33, align 8, !dbg !1672, !DIAssignID !1673
    #dbg_assign(float %32, !1616, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1673, ptr %33, !DIExpression(), !1630)
  %34 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1674
  store float 0.000000e+00, ptr %34, align 4, !dbg !1675, !DIAssignID !1676
    #dbg_assign(float 0.000000e+00, !1616, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1676, ptr %34, !DIExpression(), !1630)
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #11, !dbg !1677
    #dbg_value(i32 0, !1624, !DIExpression(), !1630)
    #dbg_value(float 0.000000e+00, !1627, !DIExpression(), !1630)
    #dbg_value(i32 -2, !1622, !DIExpression(), !1630)
  br label %35, !dbg !1678

35:                                               ; preds = %25, %35
  %36 = phi float [ %42, %35 ], [ 0.000000e+00, %25 ]
  %37 = phi i32 [ %43, %35 ], [ 0, %25 ]
  %38 = phi i32 [ %41, %35 ], [ -2, %25 ]
    #dbg_value(float %36, !1627, !DIExpression(), !1630)
    #dbg_value(i32 %37, !1624, !DIExpression(), !1630)
    #dbg_value(i32 %38, !1622, !DIExpression(), !1630)
  call void @Vec3_Scale(ptr noundef nonnull %7, ptr noundef nonnull %6, float noundef 1.500000e+01) #11, !dbg !1679
  call void @Vec3_Add(ptr noundef nonnull %7, ptr noundef nonnull %4, ptr noundef nonnull %7) #11, !dbg !1682
  %39 = call float @Vec3_Length(ptr noundef nonnull %7) #11, !dbg !1683
    #dbg_value(float %39, !1628, !DIExpression(), !1630)
  %40 = fcmp olt float %36, %39, !dbg !1684
  %41 = select i1 %40, i32 %37, i32 %38, !dbg !1686
  %42 = select i1 %40, float %39, float %36, !dbg !1686
    #dbg_value(float %42, !1627, !DIExpression(), !1630)
    #dbg_value(i32 %41, !1622, !DIExpression(), !1630)
  call void @Vec3_RotateY(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef 0x3FE921FB20000000) #11, !dbg !1687
  %43 = add nuw nsw i32 %37, 1, !dbg !1688
    #dbg_value(i32 %43, !1624, !DIExpression(), !1630)
  %44 = icmp eq i32 %43, %1, !dbg !1689
  br i1 %44, label %45, label %35, !dbg !1690, !llvm.loop !1691

45:                                               ; preds = %35
  %46 = select i1 %15, i32 59, i32 33, !dbg !1693
    #dbg_value(i32 %46, !1625, !DIExpression(), !1630)
  br label %47, !dbg !1694

47:                                               ; preds = %45, %16
  %48 = phi i32 [ %41, %45 ], [ -2, %16 ], !dbg !1695
  %49 = phi i32 [ %46, %45 ], [ %18, %16 ], !dbg !1696
    #dbg_value(i32 %49, !1625, !DIExpression(), !1630)
    #dbg_value(i32 %48, !1622, !DIExpression(), !1630)
  %50 = call i32 @Rand_Range(i32 noundef %49) #11, !dbg !1697
    #dbg_value(i32 %50, !1623, !DIExpression(), !1630)
    #dbg_value(i32 0, !1624, !DIExpression(), !1630)
    #dbg_value(i32 0, !1620, !DIExpression(), !1630)
  %51 = icmp eq i32 %48, -2
  %52 = add nsw i32 %48, 1
  %53 = srem i32 %52, 8
  %54 = add nsw i32 %48, 7
  %55 = srem i32 %54, 8
  br label %56, !dbg !1698

56:                                               ; preds = %47, %74
  %57 = phi i32 [ 0, %47 ], [ %75, %74 ]
  %58 = phi i32 [ 0, %47 ], [ %72, %74 ]
    #dbg_value(i32 %57, !1624, !DIExpression(), !1630)
    #dbg_value(i32 %58, !1620, !DIExpression(), !1630)
  br i1 %15, label %59, label %67, !dbg !1699

59:                                               ; preds = %56
  br i1 %51, label %66, label %60, !dbg !1703

60:                                               ; preds = %59
  %61 = icmp eq i32 %48, %57, !dbg !1706
  %62 = icmp eq i32 %53, %57
  %63 = select i1 %61, i1 true, i1 %62, !dbg !1707
  %64 = icmp eq i32 %55, %57
  %65 = select i1 %63, i1 true, i1 %64, !dbg !1707
  br i1 %65, label %70, label %66, !dbg !1707

66:                                               ; preds = %60, %59
    #dbg_value(i32 %72, !1620, !DIExpression(), !1630)
  br label %70

67:                                               ; preds = %56
  %68 = icmp eq i32 %48, %57, !dbg !1708
    #dbg_value(i32 %72, !1620, !DIExpression(), !1630)
    #dbg_value(i32 %72, !1620, !DIExpression(), !1630)
  %69 = select i1 %68, i32 3, i32 10
  br label %70

70:                                               ; preds = %67, %60, %66
  %71 = phi i32 [ %69, %67 ], [ 3, %60 ], [ 10, %66 ]
  %72 = add nuw nsw i32 %58, %71, !dbg !1711
    #dbg_value(i32 %72, !1620, !DIExpression(), !1630)
  %73 = icmp slt i32 %50, %72, !dbg !1712
  br i1 %73, label %77, label %74, !dbg !1714

74:                                               ; preds = %70
  %75 = add nuw nsw i32 %57, 1, !dbg !1715
    #dbg_value(i32 %75, !1624, !DIExpression(), !1630)
    #dbg_value(i32 %72, !1620, !DIExpression(), !1630)
  %76 = icmp eq i32 %75, %1, !dbg !1716
  br i1 %76, label %77, label %56, !dbg !1717, !llvm.loop !1718

77:                                               ; preds = %74, %70, %14
  %78 = phi i32 [ %11, %14 ], [ %11, %74 ], [ %57, %70 ], !dbg !1630
    #dbg_value(i32 %78, !1619, !DIExpression(), !1630)
  %79 = icmp slt i32 %78, %1, !dbg !1721
  br i1 %79, label %80, label %84, !dbg !1723

80:                                               ; preds = %77
  %81 = sdiv i32 %2, 10, !dbg !1724
  %82 = mul nsw i32 %81, 30, !dbg !1725
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84, !dbg !1726
  store i32 %82, ptr addrspace(271) %83, align 4, !dbg !1727
  br label %84, !dbg !1728

84:                                               ; preds = %77, %3, %80
  %85 = phi i32 [ %78, %80 ], [ 0, %3 ], [ -1, %77 ], !dbg !1630
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1729
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1729
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1729
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1729
  ret i32 %85, !dbg !1730
}

; Function Attrs: noimplicitfloat
declare !dbg !1731 dso_local float @BtlStage_GetInnerRadius() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1732 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1735 dso_local void @BtlCharApi_GetRot(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1736 dso_local float @Port_sinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1739 dso_local float @Port_cosf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1740 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1743 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1746 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1749 dso_local void @Vec3_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local noundef i32 @BtlAiPick_SetTimer(ptr noundef writeonly captures(none) initializes((124, 128)) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #6 !dbg !1750 {
    #dbg_value(ptr %0, !1752, !DIExpression(), !1755)
    #dbg_value(i32 %1, !1753, !DIExpression(), !1755)
    #dbg_value(i32 %2, !1754, !DIExpression(), !1755)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !1756
  store i32 %2, ptr %4, align 4, !dbg !1757
  ret i32 0, !dbg !1758
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_ReachClass(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1759 {
    #dbg_value(ptr %0, !1761, !DIExpression(), !1770)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1771
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1772
    #dbg_value(ptr addrspace(271) %3, !1762, !DIExpression(), !1770)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1773
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1773
  %6 = shl i32 %5, 3, !dbg !1774
  %7 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %6, !dbg !1775
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1776
    #dbg_value(ptr addrspace(271) %8, !1763, !DIExpression(), !1770)
  %9 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1777
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !1778
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 164, !dbg !1779
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1780
    #dbg_value(ptr addrspace(271) %12, !1764, !DIExpression(), !1770)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !1781
    #dbg_value(ptr addrspace(271) %13, !1765, !DIExpression(), !1770)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !1782
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1782
  %16 = load i32, ptr addrspace(271) %8, align 4, !dbg !1783
  %17 = getelementptr inbounds nuw i16, ptr addrspace(271) %13, i32 %16, !dbg !1784
  %18 = load i16, ptr addrspace(271) %17, align 2, !dbg !1784
  %19 = zext i16 %18 to i32, !dbg !1785
  %20 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %15, i32 %19, !dbg !1785
    #dbg_value(ptr addrspace(271) %20, !1766, !DIExpression(), !1770)
  %21 = load i32, ptr %0, align 8, !dbg !1786
  %22 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %21) #11, !dbg !1787
    #dbg_value(i32 %22, !1767, !DIExpression(), !1770)
    #dbg_value(i8 poison, !1768, !DIExpression(), !1770)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1416, !dbg !1788
  %24 = getelementptr inbounds i8, ptr addrspace(271) %23, i32 %22, !dbg !1789
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !1790
    #dbg_value(i8 %25, !1769, !DIExpression(), !1770)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 6, !dbg !1791
  %27 = load i16, ptr addrspace(271) %26, align 2, !dbg !1791
  %28 = icmp eq i16 %27, -1, !dbg !1793
  br i1 %28, label %57, label %29, !dbg !1794

29:                                               ; preds = %1
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 904, !dbg !1795
  %31 = getelementptr inbounds i8, ptr addrspace(271) %30, i32 %22, !dbg !1796
  %32 = load i8, ptr addrspace(271) %31, align 1, !dbg !1797
    #dbg_value(i8 %32, !1768, !DIExpression(), !1770)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !1798
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1798
  %35 = icmp eq i32 %34, %22, !dbg !1800
  %36 = icmp ne i8 %32, 0
  %37 = select i1 %35, i1 %36, i1 false, !dbg !1801
  br i1 %37, label %57, label %38, !dbg !1801

38:                                               ; preds = %29
  %39 = load i32, ptr addrspace(271) %8, align 4, !dbg !1802
  %40 = icmp eq i32 %39, 46, !dbg !1804
  br i1 %40, label %41, label %45, !dbg !1805

41:                                               ; preds = %38
  %42 = load i32, ptr addrspace(271) %3, align 4, !dbg !1806
  %43 = and i32 %42, 64, !dbg !1807
  %44 = icmp eq i32 %43, 0, !dbg !1808
  br i1 %44, label %45, label %57, !dbg !1809

45:                                               ; preds = %41, %38
  %46 = and i8 %25, 2, !dbg !1810
  %47 = icmp eq i8 %46, 0, !dbg !1812
  br i1 %47, label %48, label %57, !dbg !1813

48:                                               ; preds = %45
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1814
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !1814
  %51 = getelementptr inbounds %struct.BtlAiSeqStep, ptr addrspace(271) %20, i32 %50, !dbg !1815
    #dbg_value(ptr addrspace(271) %51, !1766, !DIExpression(), !1770)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 6, !dbg !1816
  %53 = load i16, ptr addrspace(271) %52, align 2, !dbg !1816
  %54 = sext i8 %32 to i16, !dbg !1817
  %55 = icmp eq i16 %53, %54, !dbg !1817
  %56 = zext i1 %55 to i32, !dbg !1818
  br label %57, !dbg !1819

57:                                               ; preds = %45, %41, %29, %1, %48
  %58 = phi i32 [ %56, %48 ], [ 1, %1 ], [ 0, %29 ], [ 1, %41 ], [ 0, %45 ], !dbg !1770
  ret i32 %58, !dbg !1820
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_ChargeKi(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1821 {
    #dbg_value(ptr %0, !1823, !DIExpression(), !1827)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1828
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1829
    #dbg_value(ptr addrspace(271) %3, !1824, !DIExpression(), !1827)
  %4 = load i32, ptr %0, align 8, !dbg !1830
  %5 = tail call i32 @BtlSide_GetKi(i32 noundef %4) #11, !dbg !1831
    #dbg_value(i32 %5, !1825, !DIExpression(), !1827)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !1832
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1832
  %8 = sitofp i32 %7 to float, !dbg !1833
  %9 = fdiv float %8, 1.000000e+02, !dbg !1834
  %10 = fmul float %9, 1.000000e+05, !dbg !1835
  %11 = fptosi float %10 to i32, !dbg !1836
    #dbg_value(i32 %11, !1826, !DIExpression(), !1827)
  %12 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1837
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !1839
  %14 = load i32, ptr %0, align 8, !dbg !1840
  %15 = sext i32 %14 to i64, !dbg !1841
  %16 = getelementptr inbounds i32, ptr @gPortTarget, i64 %15, !dbg !1841
  %17 = load i32, ptr %16, align 4, !dbg !1841
  %18 = getelementptr inbounds %struct.BtlAiWork, ptr addrspace(271) %13, i32 %17, !dbg !1837
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1842
  %20 = tail call i32 @BtlAiSense_IsBehindOpponent(ptr noundef %19) #11, !dbg !1843
  %21 = icmp eq i32 %20, 0, !dbg !1844
  br i1 %21, label %22, label %32, !dbg !1845

22:                                               ; preds = %1
  %23 = load i32, ptr addrspace(271) %6, align 4, !dbg !1846
  %24 = icmp eq i32 %23, 101, !dbg !1848
  br i1 %24, label %25, label %29, !dbg !1849

25:                                               ; preds = %22
  %26 = load i32, ptr %0, align 8, !dbg !1850
  %27 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %26) #11, !dbg !1853
  %28 = icmp eq i32 %27, 0, !dbg !1854
  br i1 %28, label %31, label %32, !dbg !1855

29:                                               ; preds = %22
  %30 = icmp slt i32 %5, %11, !dbg !1856
  br i1 %30, label %31, label %32, !dbg !1858

31:                                               ; preds = %29, %25
  br label %32, !dbg !1859

32:                                               ; preds = %29, %25, %1, %31
  %33 = phi i32 [ 1, %25 ], [ 1, %1 ], [ 0, %31 ], [ 1, %29 ], !dbg !1827
  ret i32 %33, !dbg !1860
}

; Function Attrs: noimplicitfloat
declare !dbg !1861 dso_local i32 @BtlSide_GetKi(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1862 dso_local i32 @BtlAiSense_IsBehindOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAiStep_UntilBlocked(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !1863 {
    #dbg_value(ptr %0, !1865, !DIExpression(), !1871)
    #dbg_value(ptr addrspace(271) poison, !1866, !DIExpression(), !1871)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1872
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !1873
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !1874
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1875
    #dbg_value(ptr addrspace(271) %5, !1867, !DIExpression(), !1871)
  %6 = load i32, ptr %0, align 8, !dbg !1876
  %7 = tail call i32 @BtlCharApi_IsBlockedByOpponent(i32 noundef %6) #11, !dbg !1877
    #dbg_value(i32 %7, !1868, !DIExpression(), !1871)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !1878
  %9 = load i32, ptr %0, align 8, !dbg !1879
  %10 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %9) #11, !dbg !1880
  %11 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %10, !dbg !1881
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !1882
    #dbg_value(i8 %12, !1869, !DIExpression(), !1871)
  %13 = load i32, ptr %0, align 8, !dbg !1883
  %14 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %13) #11, !dbg !1884
    #dbg_value(i64 %14, !1870, !DIExpression(DW_OP_constu, 536870912, DW_OP_and, DW_OP_stack_value), !1871)
  %15 = icmp eq i8 %12, 0, !dbg !1885
  br i1 %15, label %26, label %16, !dbg !1887

16:                                               ; preds = %1
  %17 = and i64 %14, 536870912, !dbg !1888
    #dbg_value(i64 %17, !1870, !DIExpression(), !1871)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1889
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !1890
    #dbg_value(ptr addrspace(271) %19, !1866, !DIExpression(), !1871)
  %20 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1891
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !1892
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !1893
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 100, !dbg !1894
  store float %22, ptr addrspace(271) %23, align 4, !dbg !1895
  %24 = icmp eq i64 %17, 0, !dbg !1896
  %25 = select i1 %24, i32 %7, i32 1, !dbg !1871
  br label %26, !dbg !1871

26:                                               ; preds = %16, %1
  %27 = phi i32 [ 1, %1 ], [ %25, %16 ], !dbg !1871
  ret i32 %27, !dbg !1898
}

; Function Attrs: noimplicitfloat
declare !dbg !1899 dso_local i32 @BtlCharApi_IsBlockedByOpponent(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1900 dso_local i64 @BtlCharApi_GetUnk1288(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_Countdown(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !1903 {
    #dbg_value(ptr %0, !1905, !DIExpression(), !1907)
    #dbg_value(ptr addrspace(271) poison, !1906, !DIExpression(), !1907)
  %2 = load i32, ptr %0, align 8, !dbg !1908
  %3 = tail call i32 @Port_AiPairHasFlag128(i32 noundef %2) #11, !dbg !1910
  %4 = icmp eq i32 %3, 0, !dbg !1911
  br i1 %4, label %5, label %13, !dbg !1912

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1913
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1914
    #dbg_value(ptr addrspace(271) %7, !1906, !DIExpression(), !1907)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 84, !dbg !1915
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1916
  %10 = add nsw i32 %9, -1, !dbg !1917
  store i32 %10, ptr addrspace(271) %8, align 4, !dbg !1918
  %11 = icmp slt i32 %9, 2, !dbg !1919
  %12 = zext i1 %11 to i32, !dbg !1920
  br label %13, !dbg !1921

13:                                               ; preds = %1, %5
  %14 = phi i32 [ %12, %5 ], [ 0, %1 ], !dbg !1907
  ret i32 %14, !dbg !1922
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_BlockedOrCharged(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !1923 {
    #dbg_value(ptr %0, !1925, !DIExpression(), !1929)
    #dbg_value(ptr %0, !1865, !DIExpression(), !1930)
    #dbg_value(ptr addrspace(271) poison, !1866, !DIExpression(), !1930)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1932
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !1933
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !1934
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1935
    #dbg_value(ptr addrspace(271) %5, !1867, !DIExpression(), !1930)
  %6 = load i32, ptr %0, align 8, !dbg !1936
  %7 = tail call i32 @BtlCharApi_IsBlockedByOpponent(i32 noundef %6) #11, !dbg !1937
    #dbg_value(i32 %7, !1868, !DIExpression(), !1930)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !1938
  %9 = load i32, ptr %0, align 8, !dbg !1939
  %10 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %9) #11, !dbg !1940
  %11 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %10, !dbg !1941
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !1942
    #dbg_value(i8 %12, !1869, !DIExpression(), !1930)
  %13 = load i32, ptr %0, align 8, !dbg !1943
  %14 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %13) #11, !dbg !1944
    #dbg_value(i64 %14, !1870, !DIExpression(DW_OP_constu, 536870912, DW_OP_and, DW_OP_stack_value), !1930)
  %15 = icmp eq i8 %12, 0, !dbg !1945
  br i1 %15, label %27, label %16, !dbg !1946

16:                                               ; preds = %1
  %17 = and i64 %14, 536870912, !dbg !1947
    #dbg_value(i64 %17, !1870, !DIExpression(), !1930)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1948
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !1949
    #dbg_value(ptr addrspace(271) %19, !1866, !DIExpression(), !1930)
  %20 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1950
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !1951
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !1952
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 100, !dbg !1953
  store float %22, ptr addrspace(271) %23, align 4, !dbg !1954
  %24 = icmp ne i64 %17, 0, !dbg !1955
  %25 = icmp ne i32 %7, 0, !dbg !1956
  %26 = select i1 %24, i1 true, i1 %25, !dbg !1956
  br label %27, !dbg !1930

27:                                               ; preds = %1, %16
  %28 = phi i1 [ %26, %16 ], [ true, %1 ], !dbg !1930
    #dbg_value(i32 poison, !1926, !DIExpression(), !1929)
    #dbg_value(ptr %0, !1958, !DIExpression(), !1963)
  %29 = load i32, ptr %0, align 8, !dbg !1965
  %30 = tail call float @BtlCharApi_GetChargeRate(i32 noundef %29) #11, !dbg !1966
    #dbg_value(float %30, !1962, !DIExpression(), !1963)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1967
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !1968
    #dbg_value(ptr addrspace(271) %32, !1961, !DIExpression(), !1963)
  %33 = load i32, ptr addrspace(271) %32, align 8, !dbg !1969
  %34 = and i32 %33, 64, !dbg !1971
  %35 = icmp ne i32 %34, 0, !dbg !1972
  %36 = fcmp oeq float %30, 0.000000e+00
  %37 = select i1 %35, i1 %36, i1 false, !dbg !1973
  br i1 %37, label %58, label %38, !dbg !1973

38:                                               ; preds = %27
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 96, !dbg !1974
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !1974
  %41 = fcmp olt float %30, %40, !dbg !1976
  br i1 %41, label %58, label %42, !dbg !1977

42:                                               ; preds = %38
  store float %30, ptr addrspace(271) %39, align 4, !dbg !1978
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 84, !dbg !1979
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1979
  %45 = icmp eq i32 %44, -1, !dbg !1981
  br i1 %45, label %46, label %54, !dbg !1982

46:                                               ; preds = %42
  %47 = fcmp oeq float %30, 1.000000e+00, !dbg !1983
  br i1 %47, label %48, label %58, !dbg !1986

48:                                               ; preds = %46
  %49 = load i32, ptr addrspace(271) %32, align 4, !dbg !1987
  %50 = and i32 %49, 512, !dbg !1990
  %51 = icmp eq i32 %50, 0, !dbg !1991
  br i1 %51, label %52, label %58, !dbg !1992

52:                                               ; preds = %48
  %53 = or disjoint i32 %49, 512, !dbg !1993
  store i32 %53, ptr addrspace(271) %32, align 4, !dbg !1995
  br label %58, !dbg !1996

54:                                               ; preds = %42
  %55 = sitofp i32 %44 to float, !dbg !1997
  %56 = fmul float %30, 1.000000e+01, !dbg !1999
  %57 = fcmp oge float %56, %55, !dbg !2000
  br label %58, !dbg !1963

58:                                               ; preds = %27, %38, %46, %48, %52, %54
  %59 = phi i1 [ false, %46 ], [ true, %27 ], [ true, %48 ], [ true, %38 ], [ %57, %54 ], [ false, %52 ], !dbg !1963
    #dbg_value(i32 poison, !1927, !DIExpression(), !1929)
    #dbg_value(i32 0, !1928, !DIExpression(), !1929)
  %60 = select i1 %28, i1 true, i1 %59, !dbg !2001
  %61 = zext i1 %60 to i32, !dbg !2001
    #dbg_value(i32 %61, !1928, !DIExpression(), !1929)
  ret i32 %61, !dbg !2002
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_Charged(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !1959 {
    #dbg_value(ptr %0, !1958, !DIExpression(), !2003)
  %2 = load i32, ptr %0, align 8, !dbg !2004
  %3 = tail call float @BtlCharApi_GetChargeRate(i32 noundef %2) #11, !dbg !2005
    #dbg_value(float %3, !1962, !DIExpression(), !2003)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2006
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2007
    #dbg_value(ptr addrspace(271) %5, !1961, !DIExpression(), !2003)
  %6 = load i32, ptr addrspace(271) %5, align 8, !dbg !2008
  %7 = and i32 %6, 64, !dbg !2009
  %8 = icmp ne i32 %7, 0, !dbg !2010
  %9 = fcmp oeq float %3, 0.000000e+00
  %10 = select i1 %8, i1 %9, i1 false, !dbg !2011
  br i1 %10, label %32, label %11, !dbg !2011

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !2012
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !2012
  %14 = fcmp olt float %3, %13, !dbg !2013
  br i1 %14, label %32, label %15, !dbg !2014

15:                                               ; preds = %11
  store float %3, ptr addrspace(271) %12, align 4, !dbg !2015
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !2016
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !2016
  %18 = icmp eq i32 %17, -1, !dbg !2017
  br i1 %18, label %19, label %27, !dbg !2018

19:                                               ; preds = %15
  %20 = fcmp oeq float %3, 1.000000e+00, !dbg !2019
  br i1 %20, label %21, label %32, !dbg !2020

21:                                               ; preds = %19
  %22 = load i32, ptr addrspace(271) %5, align 4, !dbg !2021
  %23 = and i32 %22, 512, !dbg !2022
  %24 = icmp eq i32 %23, 0, !dbg !2023
  br i1 %24, label %25, label %32, !dbg !2024

25:                                               ; preds = %21
  %26 = or disjoint i32 %22, 512, !dbg !2025
  store i32 %26, ptr addrspace(271) %5, align 4, !dbg !2026
  br label %32, !dbg !2027

27:                                               ; preds = %15
  %28 = sitofp i32 %17 to float, !dbg !2028
  %29 = fmul float %3, 1.000000e+01, !dbg !2029
  %30 = fcmp oge float %29, %28, !dbg !2030
  %31 = zext i1 %30 to i32, !dbg !2003
  br label %32, !dbg !2003

32:                                               ; preds = %27, %19, %25, %21, %11, %1
  %33 = phi i32 [ 0, %19 ], [ 1, %1 ], [ 1, %21 ], [ 1, %11 ], [ %31, %27 ], [ 0, %25 ], !dbg !2003
  ret i32 %33, !dbg !2031
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_BlockedAndCharged(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2032 {
    #dbg_value(ptr %0, !2034, !DIExpression(), !2037)
    #dbg_value(ptr %0, !1865, !DIExpression(), !2038)
    #dbg_value(ptr addrspace(271) poison, !1866, !DIExpression(), !2038)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2040
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !2041
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !2042
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2043
    #dbg_value(ptr addrspace(271) %5, !1867, !DIExpression(), !2038)
  %6 = load i32, ptr %0, align 8, !dbg !2044
  %7 = tail call i32 @BtlCharApi_IsBlockedByOpponent(i32 noundef %6) #11, !dbg !2045
    #dbg_value(i32 %7, !1868, !DIExpression(), !2038)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !2046
  %9 = load i32, ptr %0, align 8, !dbg !2047
  %10 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %9) #11, !dbg !2048
  %11 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %10, !dbg !2049
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !2050
    #dbg_value(i8 %12, !1869, !DIExpression(), !2038)
  %13 = load i32, ptr %0, align 8, !dbg !2051
  %14 = tail call i64 @BtlCharApi_GetUnk1288(i32 noundef %13) #11, !dbg !2052
    #dbg_value(i64 %14, !1870, !DIExpression(DW_OP_constu, 536870912, DW_OP_and, DW_OP_stack_value), !2038)
  %15 = icmp eq i8 %12, 0, !dbg !2053
  br i1 %15, label %27, label %16, !dbg !2054

16:                                               ; preds = %1
  %17 = and i64 %14, 536870912, !dbg !2055
    #dbg_value(i64 %17, !1870, !DIExpression(), !2038)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2056
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !2057
    #dbg_value(ptr addrspace(271) %19, !1866, !DIExpression(), !2038)
  %20 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2058
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !2059
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !2060
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 100, !dbg !2061
  store float %22, ptr addrspace(271) %23, align 4, !dbg !2062
  %24 = icmp ne i64 %17, 0, !dbg !2063
  %25 = icmp ne i32 %7, 0, !dbg !2064
  %26 = select i1 %24, i1 true, i1 %25, !dbg !2064
  br label %27, !dbg !2038

27:                                               ; preds = %1, %16
  %28 = phi i1 [ %26, %16 ], [ true, %1 ], !dbg !2038
    #dbg_value(i32 poison, !2035, !DIExpression(), !2037)
    #dbg_value(ptr %0, !1958, !DIExpression(), !2065)
  %29 = load i32, ptr %0, align 8, !dbg !2067
  %30 = tail call float @BtlCharApi_GetChargeRate(i32 noundef %29) #11, !dbg !2068
    #dbg_value(float %30, !1962, !DIExpression(), !2065)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2069
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !2070
    #dbg_value(ptr addrspace(271) %32, !1961, !DIExpression(), !2065)
  %33 = load i32, ptr addrspace(271) %32, align 8, !dbg !2071
  %34 = and i32 %33, 64, !dbg !2072
  %35 = icmp ne i32 %34, 0, !dbg !2073
  %36 = fcmp oeq float %30, 0.000000e+00
  %37 = select i1 %35, i1 %36, i1 false, !dbg !2074
  br i1 %37, label %58, label %38, !dbg !2074

38:                                               ; preds = %27
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 96, !dbg !2075
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !2075
  %41 = fcmp olt float %30, %40, !dbg !2076
  br i1 %41, label %58, label %42, !dbg !2077

42:                                               ; preds = %38
  store float %30, ptr addrspace(271) %39, align 4, !dbg !2078
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 84, !dbg !2079
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !2079
  %45 = icmp eq i32 %44, -1, !dbg !2080
  br i1 %45, label %46, label %54, !dbg !2081

46:                                               ; preds = %42
  %47 = fcmp oeq float %30, 1.000000e+00, !dbg !2082
  br i1 %47, label %48, label %58, !dbg !2083

48:                                               ; preds = %46
  %49 = load i32, ptr addrspace(271) %32, align 4, !dbg !2084
  %50 = and i32 %49, 512, !dbg !2085
  %51 = icmp eq i32 %50, 0, !dbg !2086
  br i1 %51, label %52, label %58, !dbg !2087

52:                                               ; preds = %48
  %53 = or disjoint i32 %49, 512, !dbg !2088
  store i32 %53, ptr addrspace(271) %32, align 4, !dbg !2089
  br label %58, !dbg !2090

54:                                               ; preds = %42
  %55 = sitofp i32 %44 to float, !dbg !2091
  %56 = fmul float %30, 1.000000e+01, !dbg !2092
  %57 = fcmp oge float %56, %55, !dbg !2093
  br label %58, !dbg !2065

58:                                               ; preds = %27, %38, %46, %48, %52, %54
  %59 = phi i1 [ false, %46 ], [ true, %27 ], [ true, %48 ], [ true, %38 ], [ %57, %54 ], [ false, %52 ], !dbg !2065
    #dbg_value(i32 poison, !2036, !DIExpression(), !2037)
  %60 = select i1 %28, i1 %59, i1 false, !dbg !2094
  %61 = zext i1 %60 to i32, !dbg !2095
  ret i32 %61, !dbg !2096
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_NotHit(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2097 {
    #dbg_value(ptr %0, !2099, !DIExpression(), !2101)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2102
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !2103
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !2104
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2104
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 904, !dbg !2105
  %7 = load i32, ptr %0, align 8, !dbg !2106
  %8 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %7) #11, !dbg !2107
  %9 = getelementptr inbounds i8, ptr addrspace(271) %6, i32 %8, !dbg !2108
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !2109
    #dbg_value(i8 %10, !2100, !DIExpression(), !2101)
  %11 = sext i8 %10 to i32, !dbg !2110
  %12 = add nsw i32 %11, -8, !dbg !2112
  %13 = icmp ult i32 %12, -7, !dbg !2112
  %14 = zext i1 %13 to i32, !dbg !2101
  ret i32 %14, !dbg !2113
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_GuardUntilSafe(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2114 {
    #dbg_value(ptr %0, !2116, !DIExpression(), !2129)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2130
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2131
    #dbg_value(ptr addrspace(271) %3, !2117, !DIExpression(), !2129)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2132
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !2133
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 164, !dbg !2134
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2135
    #dbg_value(ptr addrspace(271) %7, !2118, !DIExpression(), !2129)
  %8 = load i32, ptr %0, align 8, !dbg !2136
  %9 = sext i32 %8 to i64, !dbg !2137
  %10 = getelementptr inbounds i32, ptr @gPortTarget, i64 %9, !dbg !2137
  %11 = load i32, ptr %10, align 4, !dbg !2137
  %12 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %11) #11, !dbg !2138
    #dbg_value(i32 %12, !2119, !DIExpression(), !2129)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 904, !dbg !2139
  %14 = getelementptr inbounds i8, ptr addrspace(271) %13, i32 %12, !dbg !2140
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !2141
    #dbg_value(i8 %15, !2120, !DIExpression(), !2129)
  %16 = load i32, ptr %0, align 8, !dbg !2142
  %17 = sext i32 %16 to i64, !dbg !2143
  %18 = getelementptr inbounds i32, ptr @gPortTarget, i64 %17, !dbg !2143
  %19 = load i32, ptr %18, align 4, !dbg !2143
  %20 = tail call i32 @BtlCharApi_CheckUnkCAC(i32 noundef %19) #11, !dbg !2144
    #dbg_value(i32 %20, !2121, !DIExpression(), !2129)
  %21 = load i32, ptr %0, align 8, !dbg !2145
  %22 = tail call i32 @BtlCharApi_IsBlastPassing(i32 noundef %21) #11, !dbg !2146
    #dbg_value(i32 %22, !2122, !DIExpression(), !2129)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2147
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !2147
  %25 = shl i32 %24, 3, !dbg !2148
  %26 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %25, !dbg !2149
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 12, !dbg !2150
    #dbg_value(ptr addrspace(271) %27, !2123, !DIExpression(), !2129)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1416, !dbg !2151
  %29 = getelementptr inbounds i8, ptr addrspace(271) %28, i32 %12, !dbg !2152
  %30 = load i8, ptr addrspace(271) %29, align 1, !dbg !2153
    #dbg_value(i8 %30, !2124, !DIExpression(), !2129)
  %31 = load i32, ptr %0, align 8, !dbg !2154
  %32 = tail call i32 @BtlCharApi_GetOppSkillKind(i32 noundef %31) #11, !dbg !2155
    #dbg_value(i32 %32, !2125, !DIExpression(), !2129)
    #dbg_value(i32 16, !2126, !DIExpression(), !2129)
    #dbg_value(i32 0, !2127, !DIExpression(), !2129)
  %33 = add i32 %32, -3, !dbg !2156
  %34 = icmp ult i32 %33, -2, !dbg !2156
    #dbg_value(i1 %34, !2127, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2129)
  %35 = load i32, ptr addrspace(271) %27, align 4, !dbg !2158
  %36 = icmp eq i32 %35, 69, !dbg !2160
  br i1 %36, label %37, label %43, !dbg !2161

37:                                               ; preds = %1
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2162
  %39 = icmp eq i8 %15, 17, !dbg !2165
  %40 = select i1 %39, i32 2, i32 0, !dbg !2165
  %41 = icmp eq i8 %15, 16, !dbg !2165
  %42 = select i1 %41, i32 1, i32 %40, !dbg !2165
  store i32 %42, ptr addrspace(271) %38, align 4, !dbg !2162
  br label %43, !dbg !2166

43:                                               ; preds = %37, %1
    #dbg_value(i32 0, !2128, !DIExpression(), !2129)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2166
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !2166
  switch i32 %45, label %46 [
    i32 -1, label %53
    i32 0, label %48
  ], !dbg !2168

46:                                               ; preds = %43
  %47 = icmp eq i32 %22, 0, !dbg !2169
  br label %53, !dbg !2172

48:                                               ; preds = %43
  %49 = and i8 %30, 2, !dbg !2173
  %50 = icmp eq i8 %49, 0, !dbg !2175
  %51 = icmp eq i32 %20, 0
  %52 = select i1 %50, i1 %51, i1 false, !dbg !2176
  br label %53, !dbg !2176

53:                                               ; preds = %48, %43, %46
  %54 = phi i1 [ %52, %48 ], [ %47, %46 ], [ %34, %43 ]
  %55 = zext i1 %54 to i32, !dbg !2129
  ret i32 %55, !dbg !2177
}

; Function Attrs: noimplicitfloat
declare !dbg !2178 dso_local i32 @BtlCharApi_CheckUnkCAC(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2179 dso_local i32 @BtlCharApi_IsBlastPassing(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_GuardCountdown(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2180 {
    #dbg_value(ptr %0, !2182, !DIExpression(), !2186)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2187
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2188
    #dbg_value(ptr addrspace(271) %3, !2183, !DIExpression(), !2186)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2189
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !2190
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 164, !dbg !2191
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2191
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1416, !dbg !2192
  %9 = load i32, ptr %0, align 8, !dbg !2193
  %10 = sext i32 %9 to i64, !dbg !2194
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !2194
  %12 = load i32, ptr %11, align 4, !dbg !2194
  %13 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %12) #11, !dbg !2195
  %14 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %13, !dbg !2196
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !2197
    #dbg_value(i8 %15, !2184, !DIExpression(), !2186)
  %16 = load i32, ptr %0, align 8, !dbg !2198
  %17 = sext i32 %16 to i64, !dbg !2199
  %18 = getelementptr inbounds i32, ptr @gPortTarget, i64 %17, !dbg !2199
  %19 = load i32, ptr %18, align 4, !dbg !2199
  %20 = tail call i32 @BtlCharApi_CheckUnkCAC(i32 noundef %19) #11, !dbg !2200
    #dbg_value(i32 %20, !2185, !DIExpression(), !2186)
  %21 = and i8 %15, 2, !dbg !2201
  %22 = icmp eq i8 %21, 0, !dbg !2203
  br i1 %22, label %23, label %37, !dbg !2204

23:                                               ; preds = %1
  %24 = icmp eq i32 %20, 0, !dbg !2205
  br i1 %24, label %27, label %25, !dbg !2207

25:                                               ; preds = %23
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2208
  store i32 30, ptr addrspace(271) %26, align 4, !dbg !2210
  br label %27, !dbg !2211

27:                                               ; preds = %25, %23
  %28 = load i32, ptr %0, align 8, !dbg !2212
  %29 = tail call i32 @Port_AiPairHasFlag128(i32 noundef %28) #11, !dbg !2214
  %30 = icmp eq i32 %29, 0, !dbg !2215
  br i1 %30, label %31, label %37, !dbg !2216

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2217
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !2218
  %34 = add nsw i32 %33, -1, !dbg !2219
  store i32 %34, ptr addrspace(271) %32, align 4, !dbg !2220
  %35 = icmp slt i32 %33, 1, !dbg !2221
  %36 = zext i1 %35 to i32, !dbg !2186
  br label %37, !dbg !2186

37:                                               ; preds = %31, %27, %1
  %38 = phi i32 [ 0, %27 ], [ 0, %1 ], [ %36, %31 ], !dbg !2186
  ret i32 %38, !dbg !2223
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_ReachClassNoShots(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2224 {
    #dbg_value(ptr %0, !2226, !DIExpression(), !2229)
    #dbg_value(ptr %0, !1761, !DIExpression(), !2230)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2232
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2233
    #dbg_value(ptr addrspace(271) %3, !1762, !DIExpression(), !2230)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2234
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2234
  %6 = shl i32 %5, 3, !dbg !2235
  %7 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %6, !dbg !2236
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !2237
    #dbg_value(ptr addrspace(271) %8, !1763, !DIExpression(), !2230)
  %9 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2238
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !2239
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 164, !dbg !2240
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2241
    #dbg_value(ptr addrspace(271) %12, !1764, !DIExpression(), !2230)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !2242
    #dbg_value(ptr addrspace(271) %13, !1765, !DIExpression(), !2230)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !2243
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2243
  %16 = load i32, ptr addrspace(271) %8, align 4, !dbg !2244
  %17 = getelementptr inbounds nuw i16, ptr addrspace(271) %13, i32 %16, !dbg !2245
  %18 = load i16, ptr addrspace(271) %17, align 2, !dbg !2245
  %19 = zext i16 %18 to i32, !dbg !2246
  %20 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %15, i32 %19, !dbg !2246
    #dbg_value(ptr addrspace(271) %20, !1766, !DIExpression(), !2230)
  %21 = load i32, ptr %0, align 8, !dbg !2247
  %22 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %21) #11, !dbg !2248
    #dbg_value(i32 %22, !1767, !DIExpression(), !2230)
    #dbg_value(i8 poison, !1768, !DIExpression(), !2230)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1416, !dbg !2249
  %24 = getelementptr inbounds i8, ptr addrspace(271) %23, i32 %22, !dbg !2250
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !2251
    #dbg_value(i8 %25, !1769, !DIExpression(), !2230)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 6, !dbg !2252
  %27 = load i16, ptr addrspace(271) %26, align 2, !dbg !2252
  %28 = icmp eq i16 %27, -1, !dbg !2253
  br i1 %28, label %56, label %29, !dbg !2254

29:                                               ; preds = %1
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 904, !dbg !2255
  %31 = getelementptr inbounds i8, ptr addrspace(271) %30, i32 %22, !dbg !2256
  %32 = load i8, ptr addrspace(271) %31, align 1, !dbg !2257
    #dbg_value(i8 %32, !1768, !DIExpression(), !2230)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !2258
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !2258
  %35 = icmp eq i32 %34, %22, !dbg !2259
  %36 = icmp ne i8 %32, 0
  %37 = select i1 %35, i1 %36, i1 false, !dbg !2260
  br i1 %37, label %56, label %38, !dbg !2260

38:                                               ; preds = %29
  %39 = load i32, ptr addrspace(271) %8, align 4, !dbg !2261
  %40 = icmp eq i32 %39, 46, !dbg !2262
  br i1 %40, label %41, label %45, !dbg !2263

41:                                               ; preds = %38
  %42 = load i32, ptr addrspace(271) %3, align 4, !dbg !2264
  %43 = and i32 %42, 64, !dbg !2265
  %44 = icmp eq i32 %43, 0, !dbg !2266
  br i1 %44, label %45, label %56, !dbg !2267

45:                                               ; preds = %41, %38
  %46 = and i8 %25, 2, !dbg !2268
  %47 = icmp eq i8 %46, 0, !dbg !2269
  br i1 %47, label %48, label %56, !dbg !2270

48:                                               ; preds = %45
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2271
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !2271
  %51 = getelementptr inbounds %struct.BtlAiSeqStep, ptr addrspace(271) %20, i32 %50, !dbg !2272
    #dbg_value(ptr addrspace(271) %51, !1766, !DIExpression(), !2230)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 6, !dbg !2273
  %53 = load i16, ptr addrspace(271) %52, align 2, !dbg !2273
  %54 = sext i8 %32 to i16, !dbg !2274
  %55 = icmp eq i16 %53, %54, !dbg !2274
  br label %56, !dbg !2275

56:                                               ; preds = %1, %29, %41, %45, %48
  %57 = phi i1 [ %55, %48 ], [ true, %1 ], [ false, %29 ], [ true, %41 ], [ false, %45 ], !dbg !2230
    #dbg_value(i32 poison, !2227, !DIExpression(), !2229)
  %58 = load i32, ptr %0, align 8, !dbg !2276
  %59 = tail call i32 @BtlCharApi_GetBlastShots(i32 noundef %58) #11, !dbg !2277
    #dbg_value(i32 %59, !2228, !DIExpression(), !2229)
  %60 = icmp eq i32 %59, 0, !dbg !2278
  %61 = select i1 %57, i1 %60, i1 false, !dbg !2278
  %62 = zext i1 %61 to i32, !dbg !2279
  ret i32 %62, !dbg !2280
}

; Function Attrs: noimplicitfloat
declare !dbg !2281 dso_local i32 @BtlCharApi_GetBlastShots(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_OneFrame(ptr noundef captures(none) %0) local_unnamed_addr #4 !dbg !2282 {
    #dbg_value(ptr %0, !2284, !DIExpression(), !2286)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2287
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2288
    #dbg_value(ptr addrspace(271) %3, !2285, !DIExpression(), !2286)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2289
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2289
  %6 = icmp eq i32 %5, -1, !dbg !2291
  br i1 %6, label %8, label %7, !dbg !2292

7:                                                ; preds = %1
  store i32 -1, ptr addrspace(271) %4, align 4, !dbg !2293
  br label %8, !dbg !2294

8:                                                ; preds = %1, %7
  %9 = phi i32 [ 0, %7 ], [ 1, %1 ], !dbg !2286
  ret i32 %9, !dbg !2295
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_FacingOpponent(ptr noundef %0) local_unnamed_addr #0 !dbg !2296 {
  %2 = alloca %struct.BtlAiVec, align 8, !DIAssignID !2305
    #dbg_assign(i1 poison, !2299, !DIExpression(), !2305, ptr %2, !DIExpression(), !2306)
  %3 = alloca %struct.BtlAiVec, align 8, !DIAssignID !2307
    #dbg_assign(i1 poison, !2300, !DIExpression(), !2307, ptr %3, !DIExpression(), !2306)
  %4 = alloca %struct.BtlAiVec, align 8, !DIAssignID !2308
    #dbg_assign(i1 poison, !2301, !DIExpression(), !2308, ptr %4, !DIExpression(), !2306)
  %5 = alloca %struct.BtlAiVec, align 8, !DIAssignID !2309
    #dbg_assign(i1 poison, !2302, !DIExpression(), !2309, ptr %5, !DIExpression(), !2306)
  %6 = alloca %struct.BtlAiVec, align 8, !DIAssignID !2310
    #dbg_assign(i1 poison, !2303, !DIExpression(), !2310, ptr %6, !DIExpression(), !2306)
    #dbg_value(ptr %0, !2298, !DIExpression(), !2306)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !2311
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !2312
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2313
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !2314
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !2315
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2316
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2317
    #dbg_value(ptr addrspace(271) %8, !2304, !DIExpression(), !2306)
  %9 = load i32, ptr %0, align 8, !dbg !2318
  call void @BtlCharApi_GetRot(i32 noundef %9, ptr noundef nonnull %2) #11, !dbg !2319
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2320
  %11 = load float, ptr %10, align 4, !dbg !2320
  %12 = call float @Port_sinf(float noundef %11) #11, !dbg !2321
  store float %12, ptr %3, align 8, !dbg !2322, !DIAssignID !2323
    #dbg_assign(float %12, !2300, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2323, ptr %3, !DIExpression(), !2306)
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2324
  store float 0.000000e+00, ptr %13, align 4, !dbg !2325, !DIAssignID !2326
    #dbg_assign(float 0.000000e+00, !2300, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2326, ptr %13, !DIExpression(), !2306)
  %14 = load float, ptr %10, align 4, !dbg !2327
  %15 = call float @Port_cosf(float noundef %14) #11, !dbg !2328
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2329
  store float %15, ptr %16, align 8, !dbg !2330, !DIAssignID !2331
    #dbg_assign(float %15, !2300, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2331, ptr %16, !DIExpression(), !2306)
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2332
  store float 0.000000e+00, ptr %17, align 4, !dbg !2333, !DIAssignID !2334
    #dbg_assign(float 0.000000e+00, !2300, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2334, ptr %17, !DIExpression(), !2306)
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #11, !dbg !2335
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 116, !dbg !2336
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !2336
  %20 = load float, ptr %3, align 8, !dbg !2338
  %21 = fcmp oeq float %19, %20, !dbg !2339
  %22 = load float, ptr %16, align 8, !dbg !2340
  br i1 %21, label %23, label %31, !dbg !2341

23:                                               ; preds = %1
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 120, !dbg !2342
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !2342
  %26 = fcmp oeq float %25, %22, !dbg !2343
  br i1 %26, label %27, label %31, !dbg !2344

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !2345
  call void @BtlAiPad_Clear(ptr noundef nonnull %28, i32 noundef 0) #11, !dbg !2347
  %29 = load float, ptr %16, align 8, !dbg !2340
  %30 = load float, ptr %3, align 8, !dbg !2348
  br label %31, !dbg !2349

31:                                               ; preds = %27, %23, %1
  %32 = phi float [ %30, %27 ], [ %20, %23 ], [ %20, %1 ], !dbg !2348
  %33 = phi float [ %29, %27 ], [ %22, %23 ], [ %22, %1 ], !dbg !2340
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 120, !dbg !2350
  store float %33, ptr addrspace(271) %34, align 4, !dbg !2351
  store float %32, ptr addrspace(271) %18, align 4, !dbg !2352
  %35 = load i32, ptr %0, align 8, !dbg !2353
  call void @BtlCharApi_GetPos(i32 noundef %35, ptr noundef nonnull %4) #11, !dbg !2354
  %36 = load i32, ptr %0, align 8, !dbg !2355
  %37 = sext i32 %36 to i64, !dbg !2356
  %38 = getelementptr inbounds i32, ptr @gPortTarget, i64 %37, !dbg !2356
  %39 = load i32, ptr %38, align 4, !dbg !2356
  call void @BtlCharApi_GetPos(i32 noundef %39, ptr noundef nonnull %5) #11, !dbg !2357
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef nonnull %5, ptr noundef nonnull %4) #11, !dbg !2358
  store float 0.000000e+00, ptr %10, align 4, !dbg !2359, !DIAssignID !2360
    #dbg_assign(float 0.000000e+00, !2299, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2360, ptr %10, !DIExpression(), !2306)
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %2) #11, !dbg !2361
  %40 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %6) #11, !dbg !2362
  %41 = fcmp ogt float %40, 0.000000e+00, !dbg !2364
  %42 = zext i1 %41 to i32, !dbg !2306
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !2365
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !2365
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2365
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !2365
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !2365
  ret i32 %42, !dbg !2366
}

; Function Attrs: noimplicitfloat
declare !dbg !2367 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2368 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_SwitchQueued(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2371 {
    #dbg_value(ptr %0, !2373, !DIExpression(), !2377)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2378
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2379
    #dbg_value(ptr addrspace(271) %3, !2374, !DIExpression(), !2377)
  %4 = load i32, ptr %0, align 8, !dbg !2380
  %5 = tail call i32 @BtlCharApi_GetSwitchTarget(i32 noundef %4) #11, !dbg !2381
    #dbg_value(i32 %5, !2375, !DIExpression(), !2377)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2382
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2383
    #dbg_value(i32 %7, !2376, !DIExpression(), !2377)
  %8 = icmp eq i32 %7, %5, !dbg !2384
  %9 = zext i1 %8 to i32, !dbg !2385
  ret i32 %9, !dbg !2386
}

; Function Attrs: noimplicitfloat
declare !dbg !2387 dso_local i32 @BtlCharApi_GetSwitchTarget(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_Unk14(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2388 {
    #dbg_value(ptr %0, !2390, !DIExpression(), !2401)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2402
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2403
    #dbg_value(ptr addrspace(271) %3, !2391, !DIExpression(), !2401)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2404
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !2405
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 164, !dbg !2406
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2406
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 904, !dbg !2407
  %9 = load i32, ptr %0, align 8, !dbg !2408
  %10 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %9) #11, !dbg !2409
  %11 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %10, !dbg !2404
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !2410
    #dbg_value(i8 %12, !2393, !DIExpression(), !2401)
  %13 = tail call i32 @Rand_Range(i32 noundef 100) #11, !dbg !2411
    #dbg_value(i32 %13, !2394, !DIExpression(), !2401)
  %14 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2412
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 8, !dbg !2413
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 200, !dbg !2414
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2415
  %18 = load i32, ptr %17, align 4, !dbg !2415
  %19 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %16, i32 %18, !dbg !2412
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !2416
    #dbg_value(ptr addrspace(271) %20, !2395, !DIExpression(), !2401)
    #dbg_value(ptr addrspace(271) %20, !2396, !DIExpression(DW_OP_plus_uconst, 684, DW_OP_stack_value), !2401)
    #dbg_value(ptr addrspace(271) %20, !2397, !DIExpression(DW_OP_plus_uconst, 1388, DW_OP_stack_value), !2401)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2417
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !2418
  switch i32 %22, label %121 [
    i32 1, label %23
    i32 2, label %61
  ], !dbg !2419

23:                                               ; preds = %1
    #dbg_value(ptr addrspace(271) %20, !2397, !DIExpression(DW_OP_plus_uconst, 1388, DW_OP_stack_value), !2401)
    #dbg_value(ptr addrspace(271) %20, !2396, !DIExpression(DW_OP_plus_uconst, 684, DW_OP_stack_value), !2401)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2420
  %25 = load i32, ptr %24, align 8, !dbg !2420
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 688, !dbg !2422
  %27 = load i8, ptr addrspace(271) %26, align 1, !dbg !2422
  %28 = zext i8 %27 to i32, !dbg !2422
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1392, !dbg !2423
  %30 = load i8, ptr addrspace(271) %29, align 1, !dbg !2423
  %31 = zext i8 %30 to i32, !dbg !2423
    #dbg_value(i32 %25, !1303, !DIExpression(), !2424)
    #dbg_value(i32 %28, !1298, !DIExpression(), !2424)
    #dbg_value(i32 %31, !1304, !DIExpression(), !2424)
  %32 = tail call i32 @llvm.smax.i32(i32 %25, i32 0), !dbg !2426
    #dbg_value(i32 %32, !1303, !DIExpression(), !2424)
  %33 = sub nsw i32 %31, %28, !dbg !2427
  %34 = sitofp i32 %33 to float, !dbg !2428
  %35 = fdiv float %34, 2.900000e+01, !dbg !2429
  %36 = uitofp nneg i32 %32 to float, !dbg !2430
  %37 = fmul float %35, %36, !dbg !2431
  %38 = fadd float %37, 0x3F847AE140000000, !dbg !2432
  %39 = fptosi float %38 to i32, !dbg !2433
  %40 = add nsw i32 %39, %28, !dbg !2434
    #dbg_value(i32 %40, !2399, !DIExpression(), !2401)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 687, !dbg !2435
  %42 = load i8, ptr addrspace(271) %41, align 1, !dbg !2435
  %43 = zext i8 %42 to i32, !dbg !2435
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1391, !dbg !2436
  %45 = load i8, ptr addrspace(271) %44, align 1, !dbg !2436
  %46 = zext i8 %45 to i32, !dbg !2436
    #dbg_value(i32 %25, !1303, !DIExpression(), !2437)
    #dbg_value(i32 %43, !1298, !DIExpression(), !2437)
    #dbg_value(i32 %46, !1304, !DIExpression(), !2437)
    #dbg_value(i32 %32, !1303, !DIExpression(), !2437)
  %47 = sub nsw i32 %46, %43, !dbg !2439
  %48 = sitofp i32 %47 to float, !dbg !2440
  %49 = fdiv float %48, 2.900000e+01, !dbg !2441
  %50 = fmul float %49, %36, !dbg !2442
  %51 = fadd float %50, 0x3F847AE140000000, !dbg !2443
  %52 = fptosi float %51 to i32, !dbg !2444
  %53 = add nsw i32 %52, %43, !dbg !2445
    #dbg_value(i32 %53, !2400, !DIExpression(), !2401)
  %54 = load i32, ptr %0, align 8, !dbg !2446
  %55 = tail call i32 @BtlCharApi_GetClashCountB(i32 noundef %54) #11, !dbg !2447
    #dbg_value(i32 %55, !2398, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2401)
  %56 = load i32, ptr %0, align 8, !dbg !2448
  %57 = sext i32 %56 to i64, !dbg !2449
  %58 = getelementptr inbounds i32, ptr @gPortTarget, i64 %57, !dbg !2449
  %59 = load i32, ptr %58, align 4, !dbg !2449
  %60 = tail call i32 @BtlCharApi_GetClashCountB(i32 noundef %59) #11, !dbg !2450
    #dbg_value(i32 %60, !2398, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2401)
  br label %99, !dbg !2451

61:                                               ; preds = %1
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2452
  %63 = load i32, ptr %62, align 8, !dbg !2452
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 690, !dbg !2453
  %65 = load i8, ptr addrspace(271) %64, align 1, !dbg !2453
  %66 = zext i8 %65 to i32, !dbg !2453
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1394, !dbg !2454
  %68 = load i8, ptr addrspace(271) %67, align 1, !dbg !2454
  %69 = zext i8 %68 to i32, !dbg !2454
    #dbg_value(i32 %63, !1303, !DIExpression(), !2455)
    #dbg_value(i32 %66, !1298, !DIExpression(), !2455)
    #dbg_value(i32 %69, !1304, !DIExpression(), !2455)
  %70 = tail call i32 @llvm.smax.i32(i32 %63, i32 0), !dbg !2457
    #dbg_value(i32 %70, !1303, !DIExpression(), !2455)
  %71 = sub nsw i32 %69, %66, !dbg !2458
  %72 = sitofp i32 %71 to float, !dbg !2459
  %73 = fdiv float %72, 2.900000e+01, !dbg !2460
  %74 = uitofp nneg i32 %70 to float, !dbg !2461
  %75 = fmul float %73, %74, !dbg !2462
  %76 = fadd float %75, 0x3F847AE140000000, !dbg !2463
  %77 = fptosi float %76 to i32, !dbg !2464
  %78 = add nsw i32 %77, %66, !dbg !2465
    #dbg_value(i32 %78, !2399, !DIExpression(), !2401)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 689, !dbg !2466
  %80 = load i8, ptr addrspace(271) %79, align 1, !dbg !2466
  %81 = zext i8 %80 to i32, !dbg !2466
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1393, !dbg !2467
  %83 = load i8, ptr addrspace(271) %82, align 1, !dbg !2467
  %84 = zext i8 %83 to i32, !dbg !2467
    #dbg_value(i32 %63, !1303, !DIExpression(), !2468)
    #dbg_value(i32 %81, !1298, !DIExpression(), !2468)
    #dbg_value(i32 %84, !1304, !DIExpression(), !2468)
    #dbg_value(i32 %70, !1303, !DIExpression(), !2468)
  %85 = sub nsw i32 %84, %81, !dbg !2470
  %86 = sitofp i32 %85 to float, !dbg !2471
  %87 = fdiv float %86, 2.900000e+01, !dbg !2472
  %88 = fmul float %87, %74, !dbg !2473
  %89 = fadd float %88, 0x3F847AE140000000, !dbg !2474
  %90 = fptosi float %89 to i32, !dbg !2475
  %91 = add nsw i32 %90, %81, !dbg !2476
    #dbg_value(i32 %91, !2400, !DIExpression(), !2401)
  %92 = load i32, ptr %0, align 8, !dbg !2477
  %93 = tail call i32 @BtlCharApi_GetClashCountA(i32 noundef %92) #11, !dbg !2478
    #dbg_value(i32 %93, !2398, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2401)
  %94 = load i32, ptr %0, align 8, !dbg !2479
  %95 = sext i32 %94 to i64, !dbg !2480
  %96 = getelementptr inbounds i32, ptr @gPortTarget, i64 %95, !dbg !2480
  %97 = load i32, ptr %96, align 4, !dbg !2480
  %98 = tail call i32 @BtlCharApi_GetClashCountA(i32 noundef %97) #11, !dbg !2481
    #dbg_value(i32 %98, !2398, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2401)
  br label %99, !dbg !2482

99:                                               ; preds = %61, %23
  %100 = phi i32 [ %60, %23 ], [ %98, %61 ], !dbg !2483
  %101 = phi i32 [ %55, %23 ], [ %93, %61 ], !dbg !2483
  %102 = phi i32 [ %40, %23 ], [ %78, %61 ], !dbg !2483
  %103 = phi i32 [ %53, %23 ], [ %91, %61 ], !dbg !2483
    #dbg_value(i32 %103, !2400, !DIExpression(), !2401)
    #dbg_value(i32 %102, !2399, !DIExpression(), !2401)
    #dbg_value(i32 %101, !2398, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2401)
    #dbg_value(i32 %100, !2398, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2401)
  %104 = icmp sgt i32 %101, %100, !dbg !2484
  %105 = select i1 %104, i32 %102, i32 %103, !dbg !2486
    #dbg_value(i32 %105, !2399, !DIExpression(), !2401)
  %106 = icmp slt i32 %13, %105, !dbg !2487
  br i1 %106, label %107, label %112, !dbg !2489

107:                                              ; preds = %99
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2490
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !2490
  %110 = add nsw i32 %109, 1, !dbg !2492
  %111 = srem i32 %110, 4, !dbg !2493
  store i32 %111, ptr addrspace(271) %108, align 4, !dbg !2494
  br label %112, !dbg !2495

112:                                              ; preds = %107, %99
  %113 = load i32, ptr addrspace(271) %21, align 4, !dbg !2496
  switch i32 %113, label %121 [
    i32 1, label %114
    i32 2, label %116
  ], !dbg !2497

114:                                              ; preds = %112
  %115 = icmp eq i8 %12, 32, !dbg !2498
  br i1 %115, label %120, label %121, !dbg !2501

116:                                              ; preds = %112
  %117 = load i32, ptr %0, align 8, !dbg !2502
  %118 = tail call i32 @BtlCharApi_IsInClashA(i32 noundef %117) #11, !dbg !2504
  %119 = icmp eq i32 %118, 0, !dbg !2505
  br i1 %119, label %121, label %120, !dbg !2506

120:                                              ; preds = %116, %114
  br label %121, !dbg !2507

121:                                              ; preds = %112, %116, %114, %1, %120
  %122 = phi i32 [ 1, %114 ], [ 1, %116 ], [ 0, %120 ], [ 1, %1 ], [ 0, %112 ], !dbg !2401
  ret i32 %122, !dbg !2508
}

; Function Attrs: noimplicitfloat
declare !dbg !2509 dso_local i32 @BtlCharApi_GetClashCountB(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2510 dso_local i32 @BtlCharApi_GetClashCountA(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_Unk15(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2511 {
    #dbg_value(ptr %0, !2513, !DIExpression(), !2530)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !2531
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2532
    #dbg_value(ptr addrspace(271) %3, !2514, !DIExpression(), !2530)
    #dbg_value(ptr %0, !1761, !DIExpression(), !2533)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2535
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2536
    #dbg_value(ptr addrspace(271) %5, !1762, !DIExpression(), !2533)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !2537
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2537
  %8 = shl i32 %7, 3, !dbg !2538
  %9 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %8, !dbg !2539
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !2540
    #dbg_value(ptr addrspace(271) %10, !1763, !DIExpression(), !2533)
  %11 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2541
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 8, !dbg !2542
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 164, !dbg !2543
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2544
    #dbg_value(ptr addrspace(271) %14, !1764, !DIExpression(), !2533)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !2545
    #dbg_value(ptr addrspace(271) %15, !1765, !DIExpression(), !2533)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !2546
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !2546
  %18 = load i32, ptr addrspace(271) %10, align 4, !dbg !2547
  %19 = getelementptr inbounds nuw i16, ptr addrspace(271) %15, i32 %18, !dbg !2548
  %20 = load i16, ptr addrspace(271) %19, align 2, !dbg !2548
  %21 = zext i16 %20 to i32, !dbg !2549
  %22 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %17, i32 %21, !dbg !2549
    #dbg_value(ptr addrspace(271) %22, !1766, !DIExpression(), !2533)
  %23 = load i32, ptr %0, align 8, !dbg !2550
  %24 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %23) #11, !dbg !2551
    #dbg_value(i32 %24, !1767, !DIExpression(), !2533)
    #dbg_value(i8 poison, !1768, !DIExpression(), !2533)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1416, !dbg !2552
  %26 = getelementptr inbounds i8, ptr addrspace(271) %25, i32 %24, !dbg !2553
  %27 = load i8, ptr addrspace(271) %26, align 1, !dbg !2554
    #dbg_value(i8 %27, !1769, !DIExpression(), !2533)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 6, !dbg !2555
  %29 = load i16, ptr addrspace(271) %28, align 2, !dbg !2555
  %30 = icmp eq i16 %29, -1, !dbg !2556
  br i1 %30, label %58, label %31, !dbg !2557

31:                                               ; preds = %1
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 904, !dbg !2558
  %33 = getelementptr inbounds i8, ptr addrspace(271) %32, i32 %24, !dbg !2559
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !2560
    #dbg_value(i8 %34, !1768, !DIExpression(), !2533)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 92, !dbg !2561
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !2561
  %37 = icmp eq i32 %36, %24, !dbg !2562
  %38 = icmp ne i8 %34, 0
  %39 = select i1 %37, i1 %38, i1 false, !dbg !2563
  br i1 %39, label %58, label %40, !dbg !2563

40:                                               ; preds = %31
  %41 = load i32, ptr addrspace(271) %10, align 4, !dbg !2564
  %42 = icmp eq i32 %41, 46, !dbg !2565
  br i1 %42, label %43, label %47, !dbg !2566

43:                                               ; preds = %40
  %44 = load i32, ptr addrspace(271) %5, align 4, !dbg !2567
  %45 = and i32 %44, 64, !dbg !2568
  %46 = icmp eq i32 %45, 0, !dbg !2569
  br i1 %46, label %47, label %58, !dbg !2570

47:                                               ; preds = %43, %40
  %48 = and i8 %27, 2, !dbg !2571
  %49 = icmp eq i8 %48, 0, !dbg !2572
  br i1 %49, label %50, label %58, !dbg !2573

50:                                               ; preds = %47
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !2574
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !2574
  %53 = getelementptr inbounds %struct.BtlAiSeqStep, ptr addrspace(271) %22, i32 %52, !dbg !2575
    #dbg_value(ptr addrspace(271) %53, !1766, !DIExpression(), !2533)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 6, !dbg !2576
  %55 = load i16, ptr addrspace(271) %54, align 2, !dbg !2576
  %56 = sext i8 %34 to i16, !dbg !2577
  %57 = icmp ne i16 %55, %56, !dbg !2577
  br label %58, !dbg !2578

58:                                               ; preds = %1, %31, %43, %47, %50
  %59 = phi i1 [ %57, %50 ], [ false, %1 ], [ true, %31 ], [ false, %43 ], [ true, %47 ], !dbg !2533
    #dbg_value(i32 poison, !2515, !DIExpression(), !2530)
  %60 = load i32, ptr %0, align 8, !dbg !2579
  %61 = tail call ptr @BtlCharApi_GetMoveTable(i32 noundef %60) #11, !dbg !2580
  %62 = addrspacecast ptr %61 to ptr addrspace(271), !dbg !2581
    #dbg_value(ptr addrspace(271) %62, !2516, !DIExpression(), !2530)
    #dbg_value(ptr addrspace(271) %5, !2529, !DIExpression(), !2530)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !2582
  %64 = load i32, ptr addrspace(271) %63, align 8, !dbg !2583
    #dbg_value(i32 %64, !2528, !DIExpression(), !2530)
  %65 = icmp ult i32 %64, 2, !dbg !2584
  %66 = select i1 %65, i1 %59, i1 false, !dbg !2586
  br i1 %66, label %67, label %85, !dbg !2586

67:                                               ; preds = %58
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 158, !dbg !2587
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 %64, !dbg !2589
  %70 = load i8, ptr addrspace(271) %69, align 1, !dbg !2589
  %71 = icmp eq i8 %70, 4, !dbg !2590
  br i1 %71, label %72, label %75, !dbg !2591

72:                                               ; preds = %67
  %73 = load i32, ptr addrspace(271) %5, align 4, !dbg !2592
  %74 = or i32 %73, 1024, !dbg !2594
  store i32 %74, ptr addrspace(271) %5, align 4, !dbg !2595
  br label %75, !dbg !2596

75:                                               ; preds = %72, %67
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 16, !dbg !2597
  %77 = getelementptr inbounds nuw i16, ptr addrspace(271) %76, i32 %64, !dbg !2598
  %78 = load i16, ptr addrspace(271) %77, align 2, !dbg !2599
  switch i16 %78, label %83 [
    i16 12, label %79
    i16 51, label %79
    i16 55, label %79
  ], !dbg !2600

79:                                               ; preds = %75, %75, %75
  %80 = load i32, ptr %0, align 8, !dbg !2601
  %81 = tail call i32 @BtlCharApi_IsMoveSlotActive(i32 noundef %80, i32 noundef %64) #11, !dbg !2604
  %82 = icmp eq i32 %81, 0, !dbg !2605
  br i1 %82, label %83, label %85, !dbg !2606

83:                                               ; preds = %79, %75
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !2607
  store i32 300, ptr addrspace(271) %84, align 4, !dbg !2608
  br label %85, !dbg !2609

85:                                               ; preds = %79, %58, %83
  %86 = phi i32 [ 1, %79 ], [ 1, %58 ], [ 0, %83 ], !dbg !2530
  ret i32 %86, !dbg !2610
}

; Function Attrs: noimplicitfloat
declare !dbg !2611 dso_local ptr @BtlCharApi_GetMoveTable(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2615 dso_local i32 @BtlCharApi_IsMoveSlotActive(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_WaitNear2(ptr noundef captures(none) %0) local_unnamed_addr #7 !dbg !2618 {
    #dbg_value(ptr %0, !2620, !DIExpression(), !2624)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2625
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2626
    #dbg_value(ptr addrspace(271) %3, !2621, !DIExpression(), !2624)
    #dbg_value(ptr addrspace(271) poison, !2622, !DIExpression(), !2624)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2627
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2628
  %6 = add nsw i32 %5, 1, !dbg !2629
  store i32 %6, ptr addrspace(271) %4, align 4, !dbg !2630
  %7 = icmp sgt i32 %5, 59, !dbg !2631
  br i1 %7, label %19, label %8, !dbg !2633

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !2634
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !2635
    #dbg_value(ptr addrspace(271) %10, !2622, !DIExpression(), !2624)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !2636
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !2636
  %13 = fadd float %12, %12, !dbg !2638
  %14 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2639
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !2640
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !2640
  %17 = fcmp uge float %13, %16, !dbg !2641
  %18 = zext i1 %17 to i32, !dbg !2624
  br label %19, !dbg !2624

19:                                               ; preds = %8, %1
  %20 = phi i32 [ 1, %1 ], [ %18, %8 ], !dbg !2624
  ret i32 %20, !dbg !2642
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_FireSkill(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2643 {
    #dbg_value(ptr %0, !2645, !DIExpression(), !2689)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2690
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2691
    #dbg_value(ptr addrspace(271) %3, !2646, !DIExpression(), !2689)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !2692
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2693
    #dbg_value(ptr addrspace(271) %5, !2647, !DIExpression(), !2689)
  %6 = load i32, ptr %0, align 8, !dbg !2694
  %7 = tail call ptr @BtlCharApi_GetSkillTable(i32 noundef %6) #11, !dbg !2695
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2696
    #dbg_value(ptr addrspace(271) %8, !2648, !DIExpression(), !2689)
  %9 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2697
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !2698
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 164, !dbg !2699
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2700
    #dbg_value(ptr addrspace(271) %12, !2667, !DIExpression(), !2689)
    #dbg_value(ptr %0, !1761, !DIExpression(), !2701)
    #dbg_value(ptr addrspace(271) %3, !1762, !DIExpression(), !2701)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2703
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !2703
  %15 = shl i32 %14, 3, !dbg !2704
  %16 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %15, !dbg !2705
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !2706
    #dbg_value(ptr addrspace(271) %17, !1763, !DIExpression(), !2701)
    #dbg_value(ptr addrspace(271) %12, !1764, !DIExpression(), !2701)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !2707
    #dbg_value(ptr addrspace(271) %18, !1765, !DIExpression(), !2701)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !2708
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !2708
  %21 = load i32, ptr addrspace(271) %17, align 4, !dbg !2709
  %22 = getelementptr inbounds nuw i16, ptr addrspace(271) %18, i32 %21, !dbg !2710
  %23 = load i16, ptr addrspace(271) %22, align 2, !dbg !2710
  %24 = zext i16 %23 to i32, !dbg !2711
  %25 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %20, i32 %24, !dbg !2711
    #dbg_value(ptr addrspace(271) %25, !1766, !DIExpression(), !2701)
  %26 = load i32, ptr %0, align 8, !dbg !2712
  %27 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %26) #11, !dbg !2713
    #dbg_value(i32 %27, !1767, !DIExpression(), !2701)
    #dbg_value(i8 poison, !1768, !DIExpression(), !2701)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1416, !dbg !2714
  %29 = getelementptr inbounds i8, ptr addrspace(271) %28, i32 %27, !dbg !2715
  %30 = load i8, ptr addrspace(271) %29, align 1, !dbg !2716
    #dbg_value(i8 %30, !1769, !DIExpression(), !2701)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 6, !dbg !2717
  %32 = load i16, ptr addrspace(271) %31, align 2, !dbg !2717
  %33 = icmp eq i16 %32, -1, !dbg !2718
  br i1 %33, label %61, label %34, !dbg !2719

34:                                               ; preds = %1
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 904, !dbg !2720
  %36 = getelementptr inbounds i8, ptr addrspace(271) %35, i32 %27, !dbg !2721
  %37 = load i8, ptr addrspace(271) %36, align 1, !dbg !2722
    #dbg_value(i8 %37, !1768, !DIExpression(), !2701)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !2723
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !2723
  %40 = icmp eq i32 %39, %27, !dbg !2724
  %41 = icmp ne i8 %37, 0
  %42 = select i1 %40, i1 %41, i1 false, !dbg !2725
  br i1 %42, label %61, label %43, !dbg !2725

43:                                               ; preds = %34
  %44 = load i32, ptr addrspace(271) %17, align 4, !dbg !2726
  %45 = icmp eq i32 %44, 46, !dbg !2727
  br i1 %45, label %46, label %50, !dbg !2728

46:                                               ; preds = %43
  %47 = load i32, ptr addrspace(271) %3, align 4, !dbg !2729
  %48 = and i32 %47, 64, !dbg !2730
  %49 = icmp eq i32 %48, 0, !dbg !2731
  br i1 %49, label %50, label %61, !dbg !2732

50:                                               ; preds = %46, %43
  %51 = and i8 %30, 2, !dbg !2733
  %52 = icmp eq i8 %51, 0, !dbg !2734
  br i1 %52, label %53, label %61, !dbg !2735

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2736
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !2736
  %56 = getelementptr inbounds %struct.BtlAiSeqStep, ptr addrspace(271) %25, i32 %55, !dbg !2737
    #dbg_value(ptr addrspace(271) %56, !1766, !DIExpression(), !2701)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 6, !dbg !2738
  %58 = load i16, ptr addrspace(271) %57, align 2, !dbg !2738
  %59 = sext i8 %37 to i16, !dbg !2739
  %60 = icmp ne i16 %58, %59, !dbg !2739
  br label %61, !dbg !2740

61:                                               ; preds = %1, %34, %46, %50, %53
  %62 = phi i1 [ %60, %53 ], [ false, %1 ], [ true, %34 ], [ false, %46 ], [ true, %50 ], !dbg !2701
    #dbg_value(i32 poison, !2679, !DIExpression(), !2689)
  %63 = load i32, ptr %0, align 8, !dbg !2741
  %64 = tail call float @BtlCharApi_GetUnkE44B(i32 noundef %63) #11, !dbg !2742
    #dbg_value(float %64, !2680, !DIExpression(), !2689)
  %65 = load i32, ptr addrspace(271) %13, align 4, !dbg !2743
  %66 = shl i32 %65, 3, !dbg !2744
  %67 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %66, !dbg !2745
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 12, !dbg !2745
    #dbg_value(ptr addrspace(271) %68, !2681, !DIExpression(), !2689)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !2746
  %70 = load i32, ptr addrspace(271) %69, align 8, !dbg !2746
  %71 = icmp eq i32 %70, -1, !dbg !2748
  br i1 %71, label %154, label %72, !dbg !2749

72:                                               ; preds = %61
  %73 = load i32, ptr %0, align 8, !dbg !2750
  %74 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %73) #11, !dbg !2751
    #dbg_value(i32 %74, !2683, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2689)
  %75 = load i32, ptr %0, align 8, !dbg !2752
  %76 = sext i32 %75 to i64, !dbg !2753
  %77 = getelementptr inbounds i32, ptr @gPortTarget, i64 %76, !dbg !2753
  %78 = load i32, ptr %77, align 4, !dbg !2753
  %79 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %78) #11, !dbg !2754
    #dbg_value(i32 %79, !2683, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2689)
    #dbg_value(ptr addrspace(271) %12, !2685, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2689)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 904, !dbg !2755
  %81 = getelementptr inbounds i8, ptr addrspace(271) %80, i32 %74, !dbg !2756
  %82 = load i8, ptr addrspace(271) %81, align 1, !dbg !2757
    #dbg_value(i8 %82, !2684, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !2689)
  %83 = getelementptr inbounds i8, ptr addrspace(271) %80, i32 %79, !dbg !2758
  %84 = load i8, ptr addrspace(271) %83, align 1, !dbg !2759
    #dbg_value(i8 %84, !2684, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !2689)
  %85 = load i32, ptr addrspace(271) %3, align 8, !dbg !2760
  %86 = and i32 %85, 4096
  %87 = icmp eq i32 %86, 0
  %88 = select i1 %62, i1 %87, i1 false, !dbg !2763
  br i1 %88, label %89, label %104, !dbg !2763

89:                                               ; preds = %72
  %90 = and i32 %85, 64, !dbg !2764
  %91 = icmp eq i32 %90, 0, !dbg !2767
  br i1 %91, label %154, label %92, !dbg !2768

92:                                               ; preds = %89
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 412, !dbg !2769
  %94 = load i32, ptr addrspace(271) %69, align 4, !dbg !2772
  %95 = getelementptr inbounds i32, ptr addrspace(271) %93, i32 %94, !dbg !2773
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !2773
  %97 = load i32, ptr %0, align 8, !dbg !2774
  %98 = tail call i32 @BtlSide_GetKi(i32 noundef %97) #11, !dbg !2775
  %99 = icmp sgt i32 %96, %98, !dbg !2776
  br i1 %99, label %154, label %100, !dbg !2777

100:                                              ; preds = %92
  %101 = load i32, ptr addrspace(271) %3, align 4, !dbg !2778
  %102 = and i32 %101, -65, !dbg !2779
  %103 = xor i32 %102, 2048, !dbg !2779
  store i32 %103, ptr addrspace(271) %3, align 4, !dbg !2780
  br label %154, !dbg !2781

104:                                              ; preds = %72
  %105 = or i32 %85, 4096, !dbg !2782
  store i32 %105, ptr addrspace(271) %3, align 4, !dbg !2783
  %106 = load i32, ptr addrspace(271) %68, align 4, !dbg !2784
  %107 = icmp eq i32 %106, 63, !dbg !2786
  br i1 %107, label %154, label %108, !dbg !2787

108:                                              ; preds = %104
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88, !dbg !2788
  store i32 0, ptr addrspace(271) %109, align 4, !dbg !2789
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 357, !dbg !2790
  %111 = load i32, ptr addrspace(271) %69, align 4, !dbg !2792
  %112 = getelementptr inbounds i8, ptr addrspace(271) %110, i32 %111, !dbg !2793
  %113 = load i8, ptr addrspace(271) %112, align 1, !dbg !2793
  %114 = icmp eq i8 %113, 5, !dbg !2794
  br i1 %114, label %115, label %128, !dbg !2795

115:                                              ; preds = %108
  %116 = tail call i32 @BtlChar_IsStage4Or27() #11, !dbg !2796
  %117 = icmp eq i32 %116, 0, !dbg !2797
  br i1 %117, label %118, label %120, !dbg !2798

118:                                              ; preds = %115
  %119 = load i32, ptr addrspace(271) %69, align 4, !dbg !2799
  br label %128, !dbg !2798

120:                                              ; preds = %115
  %121 = icmp eq i8 %82, 22, !dbg !2800
  br i1 %121, label %122, label %154, !dbg !2802

122:                                              ; preds = %120
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2803
  store i32 3, ptr addrspace(271) %123, align 4, !dbg !2804
  %124 = load i32, ptr %0, align 8, !dbg !2805
  %125 = tail call i32 @BtlCharApi_TestPoseBit80(i32 noundef %124, i32 noundef 1) #11, !dbg !2807
  %126 = icmp eq i32 %125, 0, !dbg !2808
  br i1 %126, label %127, label %154, !dbg !2809

127:                                              ; preds = %122
  store i32 2, ptr addrspace(271) %123, align 4, !dbg !2810
  br label %154, !dbg !2812

128:                                              ; preds = %118, %108
  %129 = phi i32 [ %119, %118 ], [ %111, %108 ], !dbg !2799
    #dbg_label(!2688, !2813)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 318, !dbg !2814
  %131 = getelementptr inbounds i8, ptr addrspace(271) %130, i32 %129, !dbg !2815
  %132 = load i8, ptr addrspace(271) %131, align 1, !dbg !2816
    #dbg_value(i8 %132, !2686, !DIExpression(), !2689)
  %133 = icmp eq i8 %132, 2, !dbg !2817
  br i1 %133, label %134, label %149, !dbg !2819

134:                                              ; preds = %128
  %135 = icmp eq i8 %82, 22, !dbg !2820
  br i1 %135, label %136, label %154, !dbg !2823

136:                                              ; preds = %134
    #dbg_value(i8 %84, !2687, !DIExpression(), !2689)
  switch i8 %84, label %137 [
    i8 2, label %154
    i8 28, label %149
  ], !dbg !2824

137:                                              ; preds = %136
  %138 = add i8 %84, -24, !dbg !2826
  %139 = icmp ult i8 %138, -2, !dbg !2826
  br i1 %139, label %140, label %149, !dbg !2826

140:                                              ; preds = %137
  %141 = add i8 %84, -15, !dbg !2830
  %142 = icmp ult i8 %141, 11, !dbg !2830
  br i1 %142, label %150, label %143, !dbg !2830

143:                                              ; preds = %150, %140
  %144 = fmul float %64, 1.000000e+02, !dbg !2833
  %145 = fptosi float %144 to i32, !dbg !2835
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2836
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !2836
  %148 = icmp sgt i32 %147, %145, !dbg !2837
  br i1 %148, label %154, label %149, !dbg !2838

149:                                              ; preds = %136, %143, %137, %128
  br label %154, !dbg !2839

150:                                              ; preds = %140
  %151 = zext nneg i8 %141 to i16, !dbg !2830
  %152 = lshr i16 1543, %151, !dbg !2830
  %153 = trunc i16 %152 to i1, !dbg !2830
  br i1 %153, label %154, label %143, !dbg !2830

154:                                              ; preds = %150, %143, %136, %134, %100, %89, %122, %120, %104, %92, %61, %149, %127
  %155 = phi i32 [ 1, %61 ], [ 1, %92 ], [ 1, %104 ], [ 0, %127 ], [ 1, %120 ], [ 0, %100 ], [ 1, %134 ], [ 0, %136 ], [ 0, %143 ], [ 0, %122 ], [ 0, %89 ], [ 1, %149 ], [ 1, %150 ], !dbg !2689
  ret i32 %155, !dbg !2840
}

; Function Attrs: noimplicitfloat
declare !dbg !2841 dso_local ptr @BtlCharApi_GetSkillTable(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2845 dso_local float @BtlCharApi_GetUnkE44B(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_Unk18(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2846 {
    #dbg_assign(i1 poison, !2849, !DIExpression(), !2855, ptr @__const.BtlAiStep_Unk21.near, !DIExpression(), !2856)
    #dbg_assign(i1 poison, !2851, !DIExpression(), !2857, ptr @__const.BtlAiStep_Unk21.far, !DIExpression(), !2856)
    #dbg_value(ptr %0, !2848, !DIExpression(), !2856)
    #dbg_assign(i1 poison, !2849, !DIExpression(), !2858, ptr @__const.BtlAiStep_Unk21.near, !DIExpression(), !2856)
    #dbg_assign(i1 poison, !2851, !DIExpression(), !2859, ptr @__const.BtlAiStep_Unk21.far, !DIExpression(), !2856)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2860
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2861
    #dbg_value(ptr addrspace(271) %3, !2852, !DIExpression(), !2856)
  %4 = load i32, ptr %0, align 8, !dbg !2862
  %5 = tail call i32 @BtlCharApi_GetHp(i32 noundef %4) #11, !dbg !2863
    #dbg_value(i32 %5, !2853, !DIExpression(), !2856)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2864
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2865
    #dbg_value(i32 %7, !2854, !DIExpression(), !2856)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2866
  store i32 1, ptr addrspace(271) %8, align 8, !dbg !2867
  %9 = add nsw i32 %7, -1, !dbg !2868
  store i32 %9, ptr addrspace(271) %6, align 4, !dbg !2869
  %10 = add i32 %7, -17, !dbg !2870
  %11 = icmp ult i32 %10, -15, !dbg !2870
  br i1 %11, label %12, label %23, !dbg !2872

12:                                               ; preds = %1
  %13 = icmp slt i32 %5, 10000, !dbg !2873
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2876
  %15 = load i32, ptr %14, align 8, !dbg !2876
  %16 = icmp slt i32 %15, 0, !dbg !2876
  %17 = udiv i32 %15, 6, !dbg !2876
  %18 = select i1 %16, i32 0, i32 %17, !dbg !2876
  %19 = zext nneg i32 %18 to i64, !dbg !2876
  %20 = select i1 %13, ptr @__const.BtlAiStep_Unk21.near, ptr @__const.BtlAiStep_Unk21.far
  %21 = getelementptr inbounds nuw i32, ptr %20, i64 %19, !dbg !2876
  %22 = load i32, ptr %21, align 4, !dbg !2876
  store i32 %22, ptr addrspace(271) %6, align 4, !dbg !2876
  store i32 0, ptr addrspace(271) %8, align 8, !dbg !2877
  br label %23, !dbg !2878

23:                                               ; preds = %12, %1
    #dbg_value(ptr %0, !2099, !DIExpression(), !2879)
  %24 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2881
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 8, !dbg !2882
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 164, !dbg !2883
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !2883
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 904, !dbg !2884
  %29 = load i32, ptr %0, align 8, !dbg !2885
  %30 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %29) #11, !dbg !2886
  %31 = getelementptr inbounds i8, ptr addrspace(271) %28, i32 %30, !dbg !2887
  %32 = load i8, ptr addrspace(271) %31, align 1, !dbg !2888
    #dbg_value(i8 %32, !2100, !DIExpression(), !2879)
  %33 = sext i8 %32 to i32, !dbg !2889
  %34 = add nsw i32 %33, -8, !dbg !2890
  %35 = icmp ult i32 %34, -7, !dbg !2890
  %36 = zext i1 %35 to i32, !dbg !2879
  ret i32 %36, !dbg !2891
}

; Function Attrs: noimplicitfloat
declare !dbg !2892 dso_local i32 @BtlCharApi_GetHp(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_Unk19(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2893 {
    #dbg_assign(i1 poison, !2896, !DIExpression(), !2901, ptr @__const.BtlAiStep_Unk21.near, !DIExpression(), !2902)
    #dbg_assign(i1 poison, !2897, !DIExpression(), !2903, ptr @__const.BtlAiStep_Unk21.far, !DIExpression(), !2902)
    #dbg_value(ptr %0, !2895, !DIExpression(), !2902)
    #dbg_assign(i1 poison, !2896, !DIExpression(), !2904, ptr @__const.BtlAiStep_Unk21.near, !DIExpression(), !2902)
    #dbg_assign(i1 poison, !2897, !DIExpression(), !2905, ptr @__const.BtlAiStep_Unk21.far, !DIExpression(), !2902)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2906
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2907
    #dbg_value(ptr addrspace(271) %3, !2898, !DIExpression(), !2902)
  %4 = load i32, ptr %0, align 8, !dbg !2908
  %5 = tail call i32 @BtlCharApi_GetHp(i32 noundef %4) #11, !dbg !2909
    #dbg_value(i32 %5, !2899, !DIExpression(), !2902)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2910
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2911
    #dbg_value(i32 %7, !2900, !DIExpression(), !2902)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2912
  store i32 1, ptr addrspace(271) %8, align 8, !dbg !2913
  %9 = add nsw i32 %7, -1, !dbg !2914
  store i32 %9, ptr addrspace(271) %6, align 4, !dbg !2915
  %10 = add i32 %7, -17, !dbg !2916
  %11 = icmp ult i32 %10, -15, !dbg !2916
  br i1 %11, label %12, label %23, !dbg !2918

12:                                               ; preds = %1
  %13 = icmp slt i32 %5, 10000, !dbg !2919
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2922
  %15 = load i32, ptr %14, align 8, !dbg !2922
  %16 = icmp slt i32 %15, 0, !dbg !2922
  %17 = udiv i32 %15, 6, !dbg !2922
  %18 = select i1 %16, i32 0, i32 %17, !dbg !2922
  %19 = zext nneg i32 %18 to i64, !dbg !2922
  %20 = select i1 %13, ptr @__const.BtlAiStep_Unk21.near, ptr @__const.BtlAiStep_Unk21.far
  %21 = getelementptr inbounds nuw i32, ptr %20, i64 %19, !dbg !2922
  %22 = load i32, ptr %21, align 4, !dbg !2922
  store i32 %22, ptr addrspace(271) %6, align 4, !dbg !2922
  store i32 0, ptr addrspace(271) %8, align 8, !dbg !2923
  br label %23, !dbg !2924

23:                                               ; preds = %12, %1
  %24 = load i32, ptr %0, align 8, !dbg !2925
  %25 = tail call i32 @BtlCharApi_GetStunTimer(i32 noundef %24) #11, !dbg !2926
  %26 = icmp slt i32 %25, 1, !dbg !2927
  %27 = zext i1 %26 to i32, !dbg !2928
  ret i32 %27, !dbg !2929
}

; Function Attrs: noimplicitfloat
declare !dbg !2930 dso_local i32 @BtlCharApi_GetStunTimer(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_Unk20(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2931 {
    #dbg_value(ptr %0, !2933, !DIExpression(), !2934)
  %2 = load i32, ptr %0, align 8, !dbg !2935
  %3 = tail call i32 @BtlCharApi_IsOppSkillFlag4(i32 noundef %2) #11, !dbg !2936
  %4 = icmp eq i32 %3, 0, !dbg !2937
  %5 = zext i1 %4 to i32, !dbg !2938
  ret i32 %5, !dbg !2939
}

; Function Attrs: noimplicitfloat
declare !dbg !2940 dso_local i32 @BtlCharApi_IsOppSkillFlag4(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_Unk21(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2941 {
    #dbg_assign(i1 poison, !2944, !DIExpression(), !2949, ptr @__const.BtlAiStep_Unk21.near, !DIExpression(), !2950)
    #dbg_assign(i1 poison, !2945, !DIExpression(), !2951, ptr @__const.BtlAiStep_Unk21.far, !DIExpression(), !2950)
    #dbg_value(ptr %0, !2943, !DIExpression(), !2950)
    #dbg_assign(i1 poison, !2944, !DIExpression(), !2952, ptr @__const.BtlAiStep_Unk21.near, !DIExpression(), !2950)
    #dbg_assign(i1 poison, !2945, !DIExpression(), !2953, ptr @__const.BtlAiStep_Unk21.far, !DIExpression(), !2950)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2954
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2955
    #dbg_value(ptr addrspace(271) %3, !2946, !DIExpression(), !2950)
  %4 = load i32, ptr %0, align 8, !dbg !2956
  %5 = tail call i32 @BtlCharApi_GetHp(i32 noundef %4) #11, !dbg !2957
    #dbg_value(i32 %5, !2947, !DIExpression(), !2950)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2958
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2959
    #dbg_value(i32 %7, !2948, !DIExpression(), !2950)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2960
  store i32 1, ptr addrspace(271) %8, align 8, !dbg !2961
  %9 = add nsw i32 %7, -1, !dbg !2962
  store i32 %9, ptr addrspace(271) %6, align 4, !dbg !2963
  %10 = add i32 %7, -17, !dbg !2964
  %11 = icmp ult i32 %10, -15, !dbg !2964
  br i1 %11, label %12, label %23, !dbg !2966

12:                                               ; preds = %1
  %13 = icmp slt i32 %5, 10000, !dbg !2967
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2970
  %15 = load i32, ptr %14, align 8, !dbg !2970
  %16 = icmp slt i32 %15, 0, !dbg !2970
  %17 = udiv i32 %15, 6, !dbg !2970
  %18 = select i1 %16, i32 0, i32 %17, !dbg !2970
  %19 = zext nneg i32 %18 to i64, !dbg !2970
  %20 = select i1 %13, ptr @__const.BtlAiStep_Unk21.near, ptr @__const.BtlAiStep_Unk21.far
  %21 = getelementptr inbounds nuw i32, ptr %20, i64 %19, !dbg !2970
  %22 = load i32, ptr %21, align 4, !dbg !2970
  store i32 %22, ptr addrspace(271) %6, align 4, !dbg !2970
  store i32 0, ptr addrspace(271) %8, align 8, !dbg !2971
  br label %23, !dbg !2972

23:                                               ; preds = %12, %1
  %24 = load i32, ptr %0, align 8, !dbg !2973
  %25 = tail call i32 @BtlCharApi_TestFlagBE(i32 noundef %24) #11, !dbg !2974
  %26 = icmp eq i32 %25, 0, !dbg !2975
  %27 = zext i1 %26 to i32, !dbg !2976
  ret i32 %27, !dbg !2977
}

; Function Attrs: noimplicitfloat
declare !dbg !2978 dso_local i32 @BtlCharApi_TestFlagBE(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_WaitNear3(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2979 {
    #dbg_value(ptr %0, !2981, !DIExpression(), !2984)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2985
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2986
    #dbg_value(ptr addrspace(271) %3, !2982, !DIExpression(), !2984)
    #dbg_value(ptr addrspace(271) poison, !2983, !DIExpression(), !2984)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2987
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2988
  %6 = add nsw i32 %5, 1, !dbg !2989
  store i32 %6, ptr addrspace(271) %4, align 4, !dbg !2990
  %7 = icmp sgt i32 %5, 59, !dbg !2991
  br i1 %7, label %71, label %8, !dbg !2993

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !2994
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !2995
    #dbg_value(ptr addrspace(271) %10, !2983, !DIExpression(), !2984)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !2996
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !2996
  %13 = fmul float %12, 3.000000e+00, !dbg !2998
  %14 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2999
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !3000
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !3000
  %17 = fcmp olt float %13, %16, !dbg !3001
  br i1 %17, label %71, label %18, !dbg !3002

18:                                               ; preds = %8
    #dbg_value(ptr %0, !1761, !DIExpression(), !3003)
    #dbg_value(ptr addrspace(271) %3, !1762, !DIExpression(), !3003)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !3005
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !3005
  %21 = shl i32 %20, 3, !dbg !3006
  %22 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %21, !dbg !3007
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !3008
    #dbg_value(ptr addrspace(271) %23, !1763, !DIExpression(), !3003)
  %24 = load ptr addrspace(271), ptr addrspace(271) %14, align 8, !dbg !3009
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 164, !dbg !3010
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !3011
    #dbg_value(ptr addrspace(271) %26, !1764, !DIExpression(), !3003)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 8, !dbg !3012
    #dbg_value(ptr addrspace(271) %27, !1765, !DIExpression(), !3003)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4, !dbg !3013
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !3013
  %30 = load i32, ptr addrspace(271) %23, align 4, !dbg !3014
  %31 = getelementptr inbounds nuw i16, ptr addrspace(271) %27, i32 %30, !dbg !3015
  %32 = load i16, ptr addrspace(271) %31, align 2, !dbg !3015
  %33 = zext i16 %32 to i32, !dbg !3016
  %34 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %29, i32 %33, !dbg !3016
    #dbg_value(ptr addrspace(271) %34, !1766, !DIExpression(), !3003)
  %35 = load i32, ptr %0, align 8, !dbg !3017
  %36 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %35) #11, !dbg !3018
    #dbg_value(i32 %36, !1767, !DIExpression(), !3003)
    #dbg_value(i8 poison, !1768, !DIExpression(), !3003)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 1416, !dbg !3019
  %38 = getelementptr inbounds i8, ptr addrspace(271) %37, i32 %36, !dbg !3020
  %39 = load i8, ptr addrspace(271) %38, align 1, !dbg !3021
    #dbg_value(i8 %39, !1769, !DIExpression(), !3003)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 6, !dbg !3022
  %41 = load i16, ptr addrspace(271) %40, align 2, !dbg !3022
  %42 = icmp eq i16 %41, -1, !dbg !3023
  br i1 %42, label %71, label %43, !dbg !3024

43:                                               ; preds = %18
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 904, !dbg !3025
  %45 = getelementptr inbounds i8, ptr addrspace(271) %44, i32 %36, !dbg !3026
  %46 = load i8, ptr addrspace(271) %45, align 1, !dbg !3027
    #dbg_value(i8 %46, !1768, !DIExpression(), !3003)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !3028
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !3028
  %49 = icmp eq i32 %48, %36, !dbg !3029
  %50 = icmp ne i8 %46, 0
  %51 = select i1 %49, i1 %50, i1 false, !dbg !3030
  br i1 %51, label %71, label %52, !dbg !3030

52:                                               ; preds = %43
  %53 = load i32, ptr addrspace(271) %23, align 4, !dbg !3031
  %54 = icmp eq i32 %53, 46, !dbg !3032
  br i1 %54, label %55, label %59, !dbg !3033

55:                                               ; preds = %52
  %56 = load i32, ptr addrspace(271) %3, align 4, !dbg !3034
  %57 = and i32 %56, 64, !dbg !3035
  %58 = icmp eq i32 %57, 0, !dbg !3036
  br i1 %58, label %59, label %71, !dbg !3037

59:                                               ; preds = %55, %52
  %60 = and i8 %39, 2, !dbg !3038
  %61 = icmp eq i8 %60, 0, !dbg !3039
  br i1 %61, label %62, label %71, !dbg !3040

62:                                               ; preds = %59
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !3041
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !3041
  %65 = getelementptr inbounds %struct.BtlAiSeqStep, ptr addrspace(271) %34, i32 %64, !dbg !3042
    #dbg_value(ptr addrspace(271) %65, !1766, !DIExpression(), !3003)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 6, !dbg !3043
  %67 = load i16, ptr addrspace(271) %66, align 2, !dbg !3043
  %68 = sext i8 %46 to i16, !dbg !3044
  %69 = icmp eq i16 %67, %68, !dbg !3044
  %70 = zext i1 %69 to i32, !dbg !3045
  br label %71, !dbg !3046

71:                                               ; preds = %62, %59, %55, %43, %18, %8, %1
  %72 = phi i32 [ 0, %8 ], [ 1, %1 ], [ %70, %62 ], [ 1, %18 ], [ 0, %43 ], [ 1, %55 ], [ 0, %59 ], !dbg !2984
  ret i32 %72, !dbg !3047
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiStep_Unk23(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !3048 {
    #dbg_value(ptr %0, !3050, !DIExpression(), !3056)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3057
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3058
    #dbg_value(ptr addrspace(271) %3, !3051, !DIExpression(), !3056)
    #dbg_value(ptr %0, !1761, !DIExpression(), !3059)
    #dbg_value(ptr addrspace(271) %3, !1762, !DIExpression(), !3059)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !3061
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !3061
  %6 = shl i32 %5, 3, !dbg !3062
  %7 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %6, !dbg !3063
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !3064
    #dbg_value(ptr addrspace(271) %8, !1763, !DIExpression(), !3059)
  %9 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3065
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !3066
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 164, !dbg !3067
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !3068
    #dbg_value(ptr addrspace(271) %12, !1764, !DIExpression(), !3059)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !3069
    #dbg_value(ptr addrspace(271) %13, !1765, !DIExpression(), !3059)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !3070
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !3070
  %16 = load i32, ptr addrspace(271) %8, align 4, !dbg !3071
  %17 = getelementptr inbounds nuw i16, ptr addrspace(271) %13, i32 %16, !dbg !3072
  %18 = load i16, ptr addrspace(271) %17, align 2, !dbg !3072
  %19 = zext i16 %18 to i32, !dbg !3073
  %20 = getelementptr inbounds nuw %struct.BtlAiSeqStep, ptr addrspace(271) %15, i32 %19, !dbg !3073
    #dbg_value(ptr addrspace(271) %20, !1766, !DIExpression(), !3059)
  %21 = load i32, ptr %0, align 8, !dbg !3074
  %22 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %21) #11, !dbg !3075
    #dbg_value(i32 %22, !1767, !DIExpression(), !3059)
    #dbg_value(i8 poison, !1768, !DIExpression(), !3059)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1416, !dbg !3076
  %24 = getelementptr inbounds i8, ptr addrspace(271) %23, i32 %22, !dbg !3077
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !3078
    #dbg_value(i8 %25, !1769, !DIExpression(), !3059)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 6, !dbg !3079
  %27 = load i16, ptr addrspace(271) %26, align 2, !dbg !3079
  %28 = icmp eq i16 %27, -1, !dbg !3080
  br i1 %28, label %56, label %29, !dbg !3081

29:                                               ; preds = %1
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 904, !dbg !3082
  %31 = getelementptr inbounds i8, ptr addrspace(271) %30, i32 %22, !dbg !3083
  %32 = load i8, ptr addrspace(271) %31, align 1, !dbg !3084
    #dbg_value(i8 %32, !1768, !DIExpression(), !3059)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !3085
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !3085
  %35 = icmp eq i32 %34, %22, !dbg !3086
  %36 = icmp ne i8 %32, 0
  %37 = select i1 %35, i1 %36, i1 false, !dbg !3087
  br i1 %37, label %56, label %38, !dbg !3087

38:                                               ; preds = %29
  %39 = load i32, ptr addrspace(271) %8, align 4, !dbg !3088
  %40 = icmp eq i32 %39, 46, !dbg !3089
  br i1 %40, label %41, label %45, !dbg !3090

41:                                               ; preds = %38
  %42 = load i32, ptr addrspace(271) %3, align 4, !dbg !3091
  %43 = and i32 %42, 64, !dbg !3092
  %44 = icmp eq i32 %43, 0, !dbg !3093
  br i1 %44, label %45, label %56, !dbg !3094

45:                                               ; preds = %41, %38
  %46 = and i8 %25, 2, !dbg !3095
  %47 = icmp eq i8 %46, 0, !dbg !3096
  br i1 %47, label %48, label %56, !dbg !3097

48:                                               ; preds = %45
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !3098
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !3098
  %51 = getelementptr inbounds %struct.BtlAiSeqStep, ptr addrspace(271) %20, i32 %50, !dbg !3099
    #dbg_value(ptr addrspace(271) %51, !1766, !DIExpression(), !3059)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 6, !dbg !3100
  %53 = load i16, ptr addrspace(271) %52, align 2, !dbg !3100
  %54 = sext i8 %32 to i16, !dbg !3101
  %55 = icmp ne i16 %53, %54, !dbg !3101
  br label %56, !dbg !3102

56:                                               ; preds = %1, %29, %41, %45, %48
  %57 = phi i1 [ %55, %48 ], [ false, %1 ], [ true, %29 ], [ false, %41 ], [ true, %45 ], !dbg !3059
    #dbg_value(i32 poison, !3052, !DIExpression(), !3056)
  %58 = load i32, ptr %0, align 8, !dbg !3103
  %59 = tail call ptr @BtlCharApi_GetSkillTable(i32 noundef %58) #11, !dbg !3104
  %60 = addrspacecast ptr %59 to ptr addrspace(271), !dbg !3105
    #dbg_value(ptr addrspace(271) %60, !3053, !DIExpression(), !3056)
  %61 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !3106
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 8, !dbg !3107
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 164, !dbg !3108
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !3108
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 904, !dbg !3109
  %66 = load i32, ptr %0, align 8, !dbg !3110
  %67 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %66) #11, !dbg !3111
  %68 = getelementptr inbounds i8, ptr addrspace(271) %65, i32 %67, !dbg !3106
  %69 = load i8, ptr addrspace(271) %68, align 1, !dbg !3112
    #dbg_value(i8 %69, !3054, !DIExpression(), !3056)
  br i1 %57, label %100, label %70, !dbg !3113

70:                                               ; preds = %56
  %71 = tail call i32 @BtlChar_IsStage4Or27() #11, !dbg !3115
  %72 = icmp eq i32 %71, 0, !dbg !3117
  br i1 %72, label %100, label %73, !dbg !3118

73:                                               ; preds = %70
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 124, !dbg !3119
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !3120
  %76 = add i32 %75, -34, !dbg !3121
  %77 = icmp ult i32 %76, 20, !dbg !3121
  %78 = lshr i32 596885, %76, !dbg !3122
  %79 = trunc i32 %78 to i1, !dbg !3122
  %80 = select i1 %77, i1 %79, i1 false, !dbg !3121
  br i1 %80, label %81, label %100, !dbg !3121

81:                                               ; preds = %73
  %82 = zext nneg i32 %76 to i64, !dbg !3121
  %83 = getelementptr inbounds nuw i32, ptr @switch.table.BtlAiStep_Unk23, i64 %82, !dbg !3121
  %84 = load i32, ptr %83, align 4, !dbg !3121
    #dbg_value(i32 %84, !3055, !DIExpression(), !3056)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 357, !dbg !3123
  %86 = load i32, ptr %0, align 8, !dbg !3125
  %87 = tail call i32 @BtlCharApi_GetParamByte8F(i32 noundef %86, i32 noundef %84) #11, !dbg !3126
  %88 = getelementptr inbounds i8, ptr addrspace(271) %85, i32 %87, !dbg !3127
  %89 = load i8, ptr addrspace(271) %88, align 1, !dbg !3127
  %90 = icmp eq i8 %89, 5, !dbg !3128
  br i1 %90, label %91, label %100, !dbg !3129

91:                                               ; preds = %81
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !3130
  store i32 0, ptr addrspace(271) %92, align 4, !dbg !3131
  %93 = load i32, ptr %0, align 8, !dbg !3132
  %94 = tail call i32 @BtlCharApi_TestPoseBit80(i32 noundef %93, i32 noundef 1) #11, !dbg !3134
  %95 = icmp eq i32 %94, 0, !dbg !3135
  br i1 %95, label %96, label %97, !dbg !3136

96:                                               ; preds = %91
  store i32 1, ptr addrspace(271) %92, align 4, !dbg !3137
  br label %97, !dbg !3139

97:                                               ; preds = %96, %91
  %98 = icmp eq i8 %69, 0, !dbg !3140
  %99 = zext i1 %98 to i32, !dbg !3141
  br label %100, !dbg !3142

100:                                              ; preds = %73, %81, %70, %56, %97
  %101 = phi i32 [ %99, %97 ], [ 0, %56 ], [ 1, %70 ], [ 0, %73 ], [ 1, %81 ], !dbg !3056
  ret i32 %101, !dbg !3143
}

; Function Attrs: noimplicitfloat
declare !dbg !3144 dso_local i32 @BtlCharApi_GetParamByte8F(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAi_RunInstant(ptr noundef %0) local_unnamed_addr #0 !dbg !3145 {
    #dbg_value(ptr %0, !3147, !DIExpression(), !3149)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3150
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3151
    #dbg_value(ptr addrspace(271) %3, !3148, !DIExpression(), !3149)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !3152
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !3152
  %6 = shl i32 %5, 3, !dbg !3153
  %7 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %6, !dbg !3154
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !3155
  %9 = load i8, ptr addrspace(271) %8, align 4, !dbg !3156
  switch i8 %9, label %16 [
    i8 0, label %10
    i8 1, label %12
    i8 2, label %15
  ], !dbg !3157

10:                                               ; preds = %1
  %11 = load i32, ptr %0, align 8, !dbg !3158
  tail call void @BtlCharApi_MarkIncomingBlast(i32 noundef %11) #11, !dbg !3160
  br label %16, !dbg !3161

12:                                               ; preds = %1
  %13 = load i32, ptr addrspace(271) %3, align 4, !dbg !3162
  %14 = or i32 %13, 128, !dbg !3163
  store i32 %14, ptr addrspace(271) %3, align 4, !dbg !3164
  br label %16, !dbg !3165

15:                                               ; preds = %1
  tail call void @BtlAi_NoteOpponent(ptr noundef %0, i32 noundef 131072) #11, !dbg !3166
  br label %16, !dbg !3167

16:                                               ; preds = %1, %15, %12, %10
  ret void, !dbg !3168
}

; Function Attrs: noimplicitfloat
declare !dbg !3169 dso_local void @BtlCharApi_MarkIncomingBlast(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3172 dso_local void @BtlAi_NoteOpponent(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAi_RunSeq(ptr noundef %0) local_unnamed_addr #0 !dbg !3175 {
    #dbg_value(ptr %0, !3177, !DIExpression(), !3180)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !3181
    #dbg_value(ptr addrspace(271) poison, !3178, !DIExpression(), !3180)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3182
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3183
    #dbg_value(ptr addrspace(271) %4, !3179, !DIExpression(), !3180)
  tail call void @BtlAiPad_Clear(ptr noundef nonnull %2, i32 noundef 1) #11, !dbg !3184
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !3185
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !3185
  %7 = icmp sgt i32 %6, 0, !dbg !3187
  br i1 %7, label %8, label %36, !dbg !3188

8:                                                ; preds = %1
  %9 = shl i32 %6, 3, !dbg !3189
  %10 = getelementptr inbounds i8, ptr addrspace(271) %4, i32 %9, !dbg !3191
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !3191
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !3192
  switch i32 %12, label %29 [
    i32 3, label %13
    i32 7, label %25
    i32 25, label %26
    i32 26, label %27
    i32 54, label %28
  ], !dbg !3193

13:                                               ; preds = %8
    #dbg_value(ptr %0, !3147, !DIExpression(), !3194)
    #dbg_value(ptr addrspace(271) %4, !3148, !DIExpression(), !3194)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !3197
  %15 = load i8, ptr addrspace(271) %14, align 4, !dbg !3198
  switch i8 %15, label %22 [
    i8 0, label %16
    i8 1, label %18
    i8 2, label %21
  ], !dbg !3199

16:                                               ; preds = %13
  %17 = load i32, ptr %0, align 8, !dbg !3200
  tail call void @BtlCharApi_MarkIncomingBlast(i32 noundef %17) #11, !dbg !3201
  br label %22, !dbg !3202

18:                                               ; preds = %13
  %19 = load i32, ptr addrspace(271) %4, align 4, !dbg !3203
  %20 = or i32 %19, 128, !dbg !3204
  store i32 %20, ptr addrspace(271) %4, align 4, !dbg !3205
  br label %22, !dbg !3206

21:                                               ; preds = %13
  tail call void @BtlAi_NoteOpponent(ptr noundef nonnull %0, i32 noundef 131072) #11, !dbg !3207
  br label %22, !dbg !3208

22:                                               ; preds = %13, %16, %18, %21
  %23 = load i32, ptr addrspace(271) %5, align 4, !dbg !3209
  %24 = add nsw i32 %23, -1, !dbg !3210
  store i32 %24, ptr addrspace(271) %5, align 4, !dbg !3211
  br label %35, !dbg !3212

25:                                               ; preds = %8
  tail call void @BtlAiMove_Dispatch(ptr noundef nonnull %0) #11, !dbg !3213
  br label %35, !dbg !3214

26:                                               ; preds = %8
  tail call void @BtlAiCombo_Dispatch(ptr noundef nonnull %0) #11, !dbg !3215
  br label %35, !dbg !3216

27:                                               ; preds = %8
  tail call void @BtlAiFollow_Dispatch(ptr noundef nonnull %0) #11, !dbg !3217
  br label %35, !dbg !3218

28:                                               ; preds = %8
  tail call void @BtlAiAct36_Dispatch(ptr noundef nonnull %0) #11, !dbg !3219
  br label %35, !dbg !3220

29:                                               ; preds = %8
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !3221
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !3221
  %32 = sext i32 %31 to i64, !dbg !3222
  %33 = getelementptr inbounds ptr addrspace(271), ptr @gBtlAiStateFuncs, i64 %32, !dbg !3222
  %34 = load ptr addrspace(271), ptr %33, align 4, !dbg !3222
  %p32fix.3 = addrspacecast ptr addrspace(271) %34 to ptr
  tail call void %p32fix.3(ptr noundef nonnull %0) #11, !dbg !3223
  br label %35, !dbg !3224

35:                                               ; preds = %29, %28, %27, %26, %25, %22
  tail call void @BtlAiPad_EndFrame(ptr noundef nonnull %2) #11, !dbg !3225
  br label %36, !dbg !3226

36:                                               ; preds = %35, %1
  ret void, !dbg !3227
}

; Function Attrs: noimplicitfloat
declare !dbg !3228 dso_local void @BtlAiMove_Dispatch(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3229 dso_local void @BtlAiCombo_Dispatch(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3230 dso_local void @BtlAiFollow_Dispatch(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3231 dso_local void @BtlAiAct36_Dispatch(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3232 dso_local void @BtlAiPad_EndFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAi_SendInput(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3235 {
    #dbg_value(ptr %0, !3237, !DIExpression(), !3248)
  %2 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #11, !dbg !3249
    #dbg_value(i32 %2, !3238, !DIExpression(), !3250)
  %3 = tail call i32 @Port_NetActive() #11, !dbg !3251
  %4 = icmp eq i32 %3, 0, !dbg !3252
  br i1 %4, label %5, label %77, !dbg !3253

5:                                                ; preds = %1
  %6 = tail call i32 @BattleReplay_IsActive() #11, !dbg !3254
  %7 = icmp eq i32 %6, 0, !dbg !3255
  br i1 %7, label %8, label %77, !dbg !3256

8:                                                ; preds = %5
  %9 = tail call i32 @Battle_GetMode() #11, !dbg !3257
  %10 = icmp eq i32 %9, 6, !dbg !3258
  br i1 %10, label %14, label %11, !dbg !3259

11:                                               ; preds = %8
  %12 = tail call i32 @Port_ModesFight() #11, !dbg !3260
  %13 = icmp eq i32 %12, 3, !dbg !3261
  br i1 %13, label %14, label %77, !dbg !3262

14:                                               ; preds = %11, %8
  %15 = load i32, ptr %0, align 8, !dbg !3263
  %16 = tail call ptr @BtlChar_Get(i32 noundef %15) #11, !dbg !3264
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !3265
    #dbg_value(ptr addrspace(271) %17, !3240, !DIExpression(), !3266)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !3267
  br i1 %18, label %85, label %19, !dbg !3268

19:                                               ; preds = %14
  %20 = tail call ptr @BtlMember_GetActive(ptr noundef %16) #11, !dbg !3269
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !3270
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 64, !dbg !3271
    #dbg_value(ptr addrspace(271) %22, !3243, !DIExpression(), !3266)
    #dbg_value(i32 0, !3244, !DIExpression(), !3266)
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !3272
  %24 = icmp slt i32 %23, 1, !dbg !3274
  br i1 %24, label %85, label %25, !dbg !3275

25:                                               ; preds = %19
  %26 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.1, i32 noundef 0) #11, !dbg !3276
  %27 = icmp ne i32 %26, 0, !dbg !3278
  %28 = icmp ne i32 %2, 4
  %29 = select i1 %27, i1 %28, i1 false, !dbg !3279
  br i1 %29, label %30, label %34, !dbg !3279

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 80, !dbg !3280
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !3281
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 76, !dbg !3282
  store i32 %32, ptr addrspace(271) %33, align 4, !dbg !3283
  br label %34, !dbg !3282

34:                                               ; preds = %30, %25
  %35 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.2, i32 noundef 0) #11, !dbg !3284
  %36 = icmp eq i32 %35, 0, !dbg !3286
  br i1 %36, label %41, label %37, !dbg !3287

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 88, !dbg !3288
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !3289
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 84, !dbg !3290
  store i32 %39, ptr addrspace(271) %40, align 4, !dbg !3291
  br label %41, !dbg !3290

41:                                               ; preds = %37, %34
  %42 = icmp eq i32 %2, 1, !dbg !3292
  br i1 %42, label %43, label %51, !dbg !3294

43:                                               ; preds = %41
  %44 = load i32, ptr %0, align 8, !dbg !3295
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !3297
  %46 = load i32, ptr %45, align 8, !dbg !3298
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 620, !dbg !3299
  %48 = load float, ptr %47, align 4, !dbg !3299
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 624, !dbg !3300
  %50 = load float, ptr %49, align 8, !dbg !3300
  tail call void @BtlCharApi_SetInjectedInput(i32 noundef %44, i32 noundef %46, float noundef %48, float noundef %50) #11, !dbg !3301
  br label %85, !dbg !3302

51:                                               ; preds = %41
  %52 = icmp sgt i32 %2, 1, !dbg !3303
  br i1 %52, label %53, label %74, !dbg !3304

53:                                               ; preds = %51
  %54 = tail call i32 @BtlAiMgr_GetFrame() #11, !dbg !3305
  %55 = srem i32 %54, 30, !dbg !3306
    #dbg_value(i32 %55, !3245, !DIExpression(), !3307)
  %56 = icmp eq i32 %2, 4, !dbg !3308
  br i1 %56, label %57, label %60, !dbg !3310

57:                                               ; preds = %53
  %58 = tail call i32 @BtlChar_TestFlag(ptr noundef %16, i32 noundef 6) #11, !dbg !3311
  %59 = icmp eq i32 %58, 0, !dbg !3312
  br i1 %59, label %74, label %60, !dbg !3313

60:                                               ; preds = %57, %53
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 76, !dbg !3314
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !3314
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 80, !dbg !3316
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !3316
  %65 = sdiv i32 %64, 2, !dbg !3317
  %66 = icmp slt i32 %62, %65, !dbg !3318
  br i1 %66, label %74, label %67, !dbg !3319

67:                                               ; preds = %60
  %68 = icmp slt i32 %55, 15, !dbg !3320
  br i1 %68, label %69, label %74, !dbg !3322

69:                                               ; preds = %67
  %70 = icmp eq i32 %2, 3, !dbg !3323
  %71 = select i1 %70, i32 514, i32 516, !dbg !3324
  %72 = select i1 %56, i32 32, i32 0, !dbg !3325
  %73 = or disjoint i32 %71, %72, !dbg !3326
    #dbg_value(i32 %73, !3244, !DIExpression(), !3266)
  br label %74, !dbg !3327

74:                                               ; preds = %67, %69, %57, %60, %51
  %75 = phi i32 [ 0, %51 ], [ 512, %57 ], [ %73, %69 ], [ 0, %67 ], [ 512, %60 ], !dbg !3266
    #dbg_value(i32 %75, !3244, !DIExpression(), !3266)
  %76 = load i32, ptr %0, align 8, !dbg !3328
  tail call void @BtlCharApi_SetInjectedInput(i32 noundef %76, i32 noundef %75, float noundef 0.000000e+00, float noundef 0.000000e+00) #11, !dbg !3329
  br label %85, !dbg !3330

77:                                               ; preds = %11, %5, %1
  %78 = load i32, ptr %0, align 8, !dbg !3331
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !3332
  %80 = load i32, ptr %79, align 8, !dbg !3333
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 620, !dbg !3334
  %82 = load float, ptr %81, align 4, !dbg !3334
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 624, !dbg !3335
  %84 = load float, ptr %83, align 8, !dbg !3335
  tail call void @BtlCharApi_SetInjectedInput(i32 noundef %78, i32 noundef %80, float noundef %82, float noundef %84) #11, !dbg !3336
  br label %85, !dbg !3337

85:                                               ; preds = %14, %74, %19, %43, %77
  ret void, !dbg !3338
}

; Function Attrs: noimplicitfloat
declare !dbg !3339 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3344 dso_local i32 @Port_NetActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3347 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3348 dso_local i32 @Battle_GetMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3349 dso_local i32 @Port_ModesFight() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3350 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3354 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3357 dso_local void @BtlCharApi_SetInjectedInput(i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3360 dso_local i32 @BtlAiMgr_GetFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3361 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #9

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #10

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #12 = { nounwind }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!17}
!llvm.module.flags = !{!314, !315, !316, !317, !318, !319, !320}
!llvm.ident = !{!321}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1566, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/battle/btl_ai_seq.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 176, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 22)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1570, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 152, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 19)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1571, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 184, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 23)
!17 = distinct !DICompileUnit(language: DW_LANG_C89, file: !18, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !19, globals: !313, splitDebugInlining: false, nameTableKind: None)
!18 = !DIFile(filename: "/src/src/battle/btl_ai_seq.c", directory: "/src")
!19 = !{!20, !92, !66, !108, !133, !89, !134, !291, !292, !26, !119, !295, !308, !311, !312}
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiSeqData", file: !2, line: 49, baseType: !22)
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiSeqData", file: !2, line: 44, size: 2624, elements: !23)
!23 = !{!24, !31, !82, !87}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !22, file: !2, line: 45, baseType: !25, size: 1312)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 1312, elements: !29)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !27, line: 17, baseType: !28)
!27 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!28 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!29 = !{!30}
!30 = !DISubrange(count: 41)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "act", scope: !22, file: !2, line: 46, baseType: !32, size: 32, offset: 1312)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiSeqActTable", file: !34, line: 43, baseType: !35)
!34 = !DIFile(filename: "include/battle/btl_ai_seq_a.h", directory: "/src")
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiSeqActTable", file: !34, line: 39, size: 15424, elements: !36)
!36 = !{!37, !38, !60}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !35, file: !34, line: 40, baseType: !26, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "steps", scope: !35, file: !34, line: 41, baseType: !39, size: 32, offset: 32)
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiSeqStep", file: !34, line: 23, baseType: !41)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiSeqStep", file: !34, line: 13, size: 160, elements: !42)
!42 = !{!43, !46, !47, !53, !56, !57, !58, !59}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "handler", scope: !41, file: !34, line: 14, baseType: !44, size: 8)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !27, line: 13, baseType: !45)
!45 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "group", scope: !41, file: !34, line: 15, baseType: !44, size: 8, offset: 8)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "pad02", scope: !41, file: !34, line: 17, baseType: !48, size: 16, offset: 16)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 16, elements: !51)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !27, line: 14, baseType: !50)
!50 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!51 = !{!52}
!52 = !DISubrange(count: 2)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "special", scope: !41, file: !34, line: 18, baseType: !54, size: 16, offset: 32)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !27, line: 15, baseType: !55)
!55 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !41, file: !34, line: 19, baseType: !54, size: 16, offset: 48)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !41, file: !34, line: 20, baseType: !26, size: 32, offset: 64)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "press", scope: !41, file: !34, line: 21, baseType: !26, size: 32, offset: 96)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "once", scope: !41, file: !34, line: 22, baseType: !26, size: 32, offset: 128)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !35, file: !34, line: 42, baseType: !61, size: 15360, offset: 64)
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiSeqBody", file: !34, line: 36, baseType: !62)
!62 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiSeqBody", file: !34, line: 26, size: 15360, elements: !63)
!63 = !{!64, !70, !72, !74, !75, !76, !80}
!64 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !62, file: !34, line: 27, baseType: !65, size: 2048)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !66, size: 2048, elements: !68)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !27, line: 16, baseType: !67)
!67 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!68 = !{!69}
!69 = !DISubrange(count: 128)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !62, file: !34, line: 28, baseType: !71, size: 1024, offset: 2048)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 1024, elements: !68)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "pick", scope: !62, file: !34, line: 29, baseType: !73, size: 1024, offset: 3072)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 1024, elements: !68)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "timeout", scope: !62, file: !34, line: 30, baseType: !73, size: 1024, offset: 4096)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !62, file: !34, line: 32, baseType: !65, size: 2048, offset: 5120)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "stateClass", scope: !62, file: !34, line: 33, baseType: !77, size: 4096, offset: 7168)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 4096, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 512)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "stateFlags", scope: !62, file: !34, line: 34, baseType: !81, size: 4096, offset: 11264)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 4096, elements: !78)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "rules", scope: !22, file: !2, line: 47, baseType: !83, size: 256, offset: 1344)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !84, size: 256, elements: !85)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!85 = !{!86}
!86 = !DISubrange(count: 8)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !22, file: !2, line: 48, baseType: !88, size: 1024, offset: 1600)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !89, size: 1024, elements: !90)
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 32)
!90 = !{!91}
!91 = !DISubrange(count: 32)
!92 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 32)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiSeqA", file: !34, line: 85, baseType: !94)
!94 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiSeqA", file: !34, line: 62, size: 1216, elements: !95)
!95 = !{!96, !97, !98, !99, !100, !101, !115, !116, !117, !118, !121, !122, !123, !125, !126, !127, !128, !129, !130, !131}
!96 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !94, file: !34, line: 63, baseType: !26, size: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !94, file: !34, line: 64, baseType: !26, size: 32, offset: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !94, file: !34, line: 65, baseType: !26, size: 32, offset: 64)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "group", scope: !94, file: !34, line: 66, baseType: !26, size: 32, offset: 96)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !94, file: !34, line: 68, baseType: !26, size: 32, offset: 128)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "stack", scope: !94, file: !34, line: 69, baseType: !102, size: 512, offset: 160)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !103, size: 512, elements: !85)
!103 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiSeqEntry", file: !104, line: 38, baseType: !105)
!104 = !DIFile(filename: "include/battle/btl_ai.h", directory: "/src")
!105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiSeqEntry", file: !104, line: 33, size: 64, elements: !106)
!106 = !{!107, !110, !111}
!107 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !105, file: !104, line: 34, baseType: !108, size: 32)
!108 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !27, line: 18, baseType: !109)
!109 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !105, file: !104, line: 36, baseType: !44, size: 8, offset: 32)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "pad05", scope: !105, file: !104, line: 37, baseType: !112, size: 24, offset: 40)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 24, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 3)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !94, file: !34, line: 70, baseType: !26, size: 32, offset: 672)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "waitTimer", scope: !94, file: !34, line: 72, baseType: !26, size: 32, offset: 704)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "startState", scope: !94, file: !34, line: 73, baseType: !26, size: 32, offset: 736)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "charge", scope: !94, file: !34, line: 74, baseType: !119, size: 32, offset: 768)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !27, line: 21, baseType: !120)
!120 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "startDist", scope: !94, file: !34, line: 75, baseType: !119, size: 32, offset: 800)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "ruleSet", scope: !94, file: !34, line: 76, baseType: !26, size: 32, offset: 832)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !94, file: !34, line: 77, baseType: !124, size: 64, offset: 864)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 64, elements: !51)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "dirX", scope: !94, file: !34, line: 78, baseType: !119, size: 32, offset: 928)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "dirZ", scope: !94, file: !34, line: 79, baseType: !119, size: 32, offset: 960)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "prevId", scope: !94, file: !34, line: 80, baseType: !26, size: 32, offset: 992)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !94, file: !34, line: 81, baseType: !26, size: 32, offset: 1024)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !94, file: !34, line: 82, baseType: !26, size: 32, offset: 1056)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "threshold", scope: !94, file: !34, line: 83, baseType: !26, size: 32, offset: 1088)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unk8C", scope: !94, file: !34, line: 84, baseType: !132, size: 96, offset: 1120)
!132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 96, elements: !113)
!133 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 32)
!134 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !135, size: 32)
!135 = !DISubroutineType(types: !136)
!136 = !{!26, !137, !26, !26}
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 64)
!138 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiWork", file: !104, line: 162, baseType: !139)
!139 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiWork", file: !104, line: 148, size: 10496, elements: !140)
!140 = !{!141, !142, !143, !144, !145, !146, !147, !148, !149, !171, !225, !241, !256}
!141 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !139, file: !104, line: 149, baseType: !26, size: 32)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !139, file: !104, line: 150, baseType: !26, size: 32, offset: 32)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !139, file: !104, line: 151, baseType: !26, size: 32, offset: 64)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !139, file: !104, line: 152, baseType: !26, size: 32, offset: 96)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !139, file: !104, line: 153, baseType: !124, size: 64, offset: 128)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !139, file: !104, line: 154, baseType: !89, size: 32, offset: 192)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !139, file: !104, line: 155, baseType: !124, size: 64, offset: 224)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !139, file: !104, line: 156, baseType: !26, size: 32, offset: 288)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !139, file: !104, line: 157, baseType: !150, size: 1216, offset: 320)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiSeq", file: !104, line: 63, baseType: !151)
!151 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiSeq", file: !104, line: 41, size: 1216, elements: !152)
!152 = !{!153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170}
!153 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !151, file: !104, line: 42, baseType: !26, size: 32)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !151, file: !104, line: 44, baseType: !26, size: 32, offset: 32)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !151, file: !104, line: 46, baseType: !26, size: 32, offset: 64)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "stepCount", scope: !151, file: !104, line: 47, baseType: !26, size: 32, offset: 96)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !151, file: !104, line: 48, baseType: !26, size: 32, offset: 128)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "stack", scope: !151, file: !104, line: 50, baseType: !102, size: 512, offset: 160)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !151, file: !104, line: 51, baseType: !26, size: 32, offset: 672)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !151, file: !104, line: 52, baseType: !26, size: 32, offset: 704)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !151, file: !104, line: 53, baseType: !132, size: 96, offset: 736)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "ruleSet", scope: !151, file: !104, line: 54, baseType: !26, size: 32, offset: 832)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !151, file: !104, line: 55, baseType: !124, size: 64, offset: 864)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "dirX", scope: !151, file: !104, line: 56, baseType: !119, size: 32, offset: 928)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "dirZ", scope: !151, file: !104, line: 57, baseType: !119, size: 32, offset: 960)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "unk7C", scope: !151, file: !104, line: 58, baseType: !26, size: 32, offset: 992)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !151, file: !104, line: 59, baseType: !26, size: 32, offset: 1024)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !151, file: !104, line: 60, baseType: !26, size: 32, offset: 1056)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "threshold", scope: !151, file: !104, line: 61, baseType: !26, size: 32, offset: 1088)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "unk8C", scope: !151, file: !104, line: 62, baseType: !132, size: 96, offset: 1120)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !139, file: !104, line: 158, baseType: !172, size: 3392, offset: 1536)
!172 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiMoveWork", file: !104, line: 95, baseType: !173)
!173 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiMoveWork", file: !104, line: 77, size: 3392, elements: !174)
!174 = !{!175, !179, !183, !199, !200, !201, !202, !204, !212, !213, !214, !215, !216, !220, !221}
!175 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !173, file: !104, line: 78, baseType: !176, size: 160)
!176 = !DICompositeType(tag: DW_TAG_array_type, baseType: !119, size: 160, elements: !177)
!177 = !{!178}
!178 = !DISubrange(count: 5)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "unk014", scope: !173, file: !104, line: 81, baseType: !180, size: 96, offset: 160)
!180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 96, elements: !181)
!181 = !{!182}
!182 = !DISubrange(count: 12)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "path", scope: !173, file: !104, line: 82, baseType: !184, size: 2080, offset: 256)
!184 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiMovePath", file: !104, line: 74, baseType: !185)
!185 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiMovePath", file: !104, line: 71, size: 2080, elements: !186)
!186 = !{!187, !198}
!187 = !DIDerivedType(tag: DW_TAG_member, name: "pts", scope: !185, file: !104, line: 72, baseType: !188, size: 2048)
!188 = !DICompositeType(tag: DW_TAG_array_type, baseType: !189, size: 2048, elements: !196)
!189 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiMovePoint", file: !104, line: 30, baseType: !190)
!190 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiMovePoint", file: !104, line: 25, size: 128, elements: !191)
!191 = !{!192, !193, !194, !195}
!192 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !190, file: !104, line: 26, baseType: !119, size: 32)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !190, file: !104, line: 27, baseType: !119, size: 32, offset: 32)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !190, file: !104, line: 28, baseType: !119, size: 32, offset: 64)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !190, file: !104, line: 29, baseType: !119, size: 32, offset: 96)
!196 = !{!197}
!197 = !DISubrange(count: 16)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !185, file: !104, line: 73, baseType: !26, size: 32, offset: 2048)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "unk124", scope: !173, file: !104, line: 83, baseType: !180, size: 96, offset: 2336)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "pathTimer", scope: !173, file: !104, line: 84, baseType: !26, size: 32, offset: 2432)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !173, file: !104, line: 85, baseType: !26, size: 32, offset: 2464)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "unk138", scope: !173, file: !104, line: 86, baseType: !203, size: 64, offset: 2496)
!203 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 64, elements: !85)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !173, file: !104, line: 87, baseType: !205, size: 128, align: 64, offset: 2560)
!205 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiVec", file: !104, line: 21, baseType: !206)
!206 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiVec", file: !104, line: 16, size: 128, align: 64, elements: !207)
!207 = !{!208, !209, !210, !211}
!208 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !206, file: !104, line: 17, baseType: !119, size: 32)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !206, file: !104, line: 18, baseType: !119, size: 32, offset: 32)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !206, file: !104, line: 19, baseType: !119, size: 32, offset: 64)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !206, file: !104, line: 20, baseType: !119, size: 32, offset: 96)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "remain", scope: !173, file: !104, line: 88, baseType: !119, size: 32, offset: 2688)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !173, file: !104, line: 89, baseType: !26, size: 32, offset: 2720)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !173, file: !104, line: 90, baseType: !26, size: 32, offset: 2752)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !173, file: !104, line: 91, baseType: !26, size: 32, offset: 2784)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "unk160", scope: !173, file: !104, line: 92, baseType: !217, size: 160, offset: 2816)
!217 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 160, elements: !218)
!218 = !{!219}
!219 = !DISubrange(count: 20)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "stuckTimer", scope: !173, file: !104, line: 93, baseType: !26, size: 32, offset: 2976)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "unk178", scope: !173, file: !104, line: 94, baseType: !222, size: 384, offset: 3008)
!222 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 384, elements: !223)
!223 = !{!224}
!224 = !DISubrange(count: 48)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "out", scope: !139, file: !104, line: 159, baseType: !226, size: 704, offset: 4928)
!226 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiOutput", file: !104, line: 109, baseType: !227)
!227 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiOutput", file: !104, line: 99, size: 704, elements: !228)
!228 = !{!229, !230, !231, !232, !236, !237, !238, !239, !240}
!229 = !DIDerivedType(tag: DW_TAG_member, name: "buttons", scope: !227, file: !104, line: 100, baseType: !108, size: 32)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "stickX", scope: !227, file: !104, line: 101, baseType: !119, size: 32, offset: 32)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "stickY", scope: !227, file: !104, line: 102, baseType: !119, size: 32, offset: 64)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "toggle", scope: !227, file: !104, line: 103, baseType: !233, size: 448, offset: 96)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 448, elements: !234)
!234 = !{!235}
!235 = !DISubrange(count: 14)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "toggle44", scope: !227, file: !104, line: 104, baseType: !26, size: 32, offset: 544)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !227, file: !104, line: 105, baseType: !26, size: 32, offset: 576)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !227, file: !104, line: 106, baseType: !26, size: 32, offset: 608)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !227, file: !104, line: 107, baseType: !26, size: 32, offset: 640)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !227, file: !104, line: 108, baseType: !26, size: 32, offset: 672)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !139, file: !104, line: 160, baseType: !242, size: 320, offset: 5632)
!242 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiStatus", file: !104, line: 122, baseType: !243)
!243 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiStatus", file: !104, line: 112, size: 320, elements: !244)
!244 = !{!245, !248, !249, !250, !251, !252, !253, !254, !255}
!245 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !243, file: !104, line: 113, baseType: !246, size: 64)
!246 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !27, line: 20, baseType: !247)
!247 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !243, file: !104, line: 114, baseType: !26, size: 32, offset: 64)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "oppClass", scope: !243, file: !104, line: 115, baseType: !26, size: 32, offset: 96)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "oppAction", scope: !243, file: !104, line: 116, baseType: !26, size: 32, offset: 128)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "react", scope: !243, file: !104, line: 117, baseType: !26, size: 32, offset: 160)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "timer18", scope: !243, file: !104, line: 118, baseType: !26, size: 32, offset: 192)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "timer1C", scope: !243, file: !104, line: 119, baseType: !26, size: 32, offset: 224)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "timer20", scope: !243, file: !104, line: 120, baseType: !26, size: 32, offset: 256)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !243, file: !104, line: 121, baseType: !26, size: 32, offset: 288)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "plan", scope: !139, file: !104, line: 161, baseType: !257, size: 4544, offset: 5952)
!257 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiPlan", file: !104, line: 145, baseType: !258)
!258 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiPlan", file: !104, line: 125, size: 4544, elements: !259)
!259 = !{!260, !261, !262, !263, !264, !265, !271, !272, !274, !278, !279, !280, !281, !282, !283, !287}
!260 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !258, file: !104, line: 126, baseType: !26, size: 32)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !258, file: !104, line: 127, baseType: !26, size: 32, offset: 32)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !258, file: !104, line: 128, baseType: !26, size: 32, offset: 64)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "cond", scope: !258, file: !104, line: 129, baseType: !26, size: 32, offset: 96)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "condNo", scope: !258, file: !104, line: 130, baseType: !26, size: 32, offset: 128)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "rolls", scope: !258, file: !104, line: 134, baseType: !266, size: 512, offset: 160)
!266 = !DICompositeType(tag: DW_TAG_array_type, baseType: !267, size: 512, elements: !85)
!267 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !258, file: !104, line: 131, size: 64, elements: !268)
!268 = !{!269, !270}
!269 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !267, file: !104, line: 132, baseType: !26, size: 32)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !267, file: !104, line: 133, baseType: !26, size: 32, offset: 32)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !258, file: !104, line: 135, baseType: !26, size: 32, offset: 672)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !258, file: !104, line: 136, baseType: !273, size: 112, offset: 704)
!273 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 112, elements: !234)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "unk66", scope: !258, file: !104, line: 137, baseType: !275, size: 496, offset: 816)
!275 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 496, elements: !276)
!276 = !{!277}
!277 = !DISubrange(count: 62)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "cooldown", scope: !258, file: !104, line: 138, baseType: !26, size: 32, offset: 1312)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "ruleNo", scope: !258, file: !104, line: 139, baseType: !49, size: 8, offset: 1344)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "unkA9", scope: !258, file: !104, line: 140, baseType: !49, size: 8, offset: 1352)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "unkAA", scope: !258, file: !104, line: 141, baseType: !49, size: 8, offset: 1360)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "unkAB", scope: !258, file: !104, line: 142, baseType: !49, size: 8, offset: 1368)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "scratch", scope: !258, file: !104, line: 143, baseType: !284, size: 3136, offset: 1376)
!284 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 3136, elements: !285)
!285 = !{!286}
!286 = !DISubrange(count: 392)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "unk234", scope: !258, file: !104, line: 144, baseType: !288, size: 32, offset: 4512)
!288 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 32, elements: !289)
!289 = !{!290}
!290 = !DISubrange(count: 4)
!291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 32)
!292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !293, size: 32)
!293 = !DISubroutineType(types: !294)
!294 = !{!26, !137}
!295 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !296, size: 32)
!296 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiActBody", file: !297, line: 33, baseType: !298)
!297 = !DIFile(filename: "include/battle/btl_ai_int.h", directory: "/src")
!298 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiActBody", file: !297, line: 30, size: 7176, elements: !299)
!299 = !{!300, !304}
!300 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !298, file: !297, line: 31, baseType: !301, size: 7168)
!301 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 7168, elements: !302)
!302 = !{!303}
!303 = !DISubrange(count: 896)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "actClass", scope: !298, file: !297, line: 32, baseType: !305, size: 8, offset: 7168)
!305 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 8, elements: !306)
!306 = !{!307}
!307 = !DISubrange(count: 1)
!308 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !309, size: 32)
!309 = !DISubroutineType(types: !310)
!310 = !{null, !137}
!311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 32)
!312 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!313 = !{!0, !7, !12}
!314 = !{i32 7, !"Dwarf Version", i32 4}
!315 = !{i32 2, !"Debug Info Version", i32 3}
!316 = !{i32 1, !"wchar_size", i32 2}
!317 = !{i32 8, !"PIC Level", i32 2}
!318 = !{i32 7, !"uwtable", i32 2}
!319 = !{i32 1, !"MaxTLSAlign", i32 65536}
!320 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!321 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!322 = distinct !DISubprogram(name: "BtlAiSeq_IsInterrupted", scope: !2, file: !2, line: 104, type: !323, scopeLine: 104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !325, keyInstructions: true)
!323 = !DISubroutineType(types: !324)
!324 = !{!26, !137, !26}
!325 = !{!326, !327, !328, !330, !331, !332, !333}
!326 = !DILocalVariable(name: "ai", arg: 1, scope: !322, file: !2, line: 104, type: !137)
!327 = !DILocalVariable(name: "id", arg: 2, scope: !322, file: !2, line: 104, type: !26)
!328 = !DILocalVariable(name: "body", scope: !322, file: !2, line: 105, type: !329)
!329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 32)
!330 = !DILocalVariable(name: "flags", scope: !322, file: !2, line: 106, type: !66)
!331 = !DILocalVariable(name: "cls", scope: !322, file: !2, line: 107, type: !44)
!332 = !DILocalVariable(name: "kind", scope: !322, file: !2, line: 108, type: !26)
!333 = !DILocalVariable(name: "seq", scope: !322, file: !2, line: 109, type: !92)
!334 = !DILocation(line: 0, scope: !322)
!335 = !DILocation(line: 105, column: 76, scope: !322)
!336 = !DILocation(line: 105, column: 84, scope: !322)
!337 = !DILocation(line: 105, column: 91, scope: !322)
!338 = !DILocation(line: 106, column: 23, scope: !322)
!339 = !DILocation(line: 106, column: 17, scope: !322)
!340 = !DILocation(line: 106, column: 17, scope: !322, atomGroup: 2, atomRank: 2)
!341 = !DILocation(line: 107, column: 20, scope: !322)
!342 = !DILocation(line: 107, column: 56, scope: !322)
!343 = !DILocation(line: 107, column: 31, scope: !322)
!344 = !DILocation(line: 107, column: 14, scope: !322)
!345 = !DILocation(line: 107, column: 14, scope: !322, atomGroup: 3, atomRank: 2)
!346 = !DILocation(line: 108, column: 47, scope: !322)
!347 = !DILocation(line: 108, column: 16, scope: !322, atomGroup: 4, atomRank: 2)
!348 = !DILocation(line: 111, column: 15, scope: !349)
!349 = distinct !DILexicalBlock(scope: !322, file: !2, line: 111, column: 9)
!350 = !DILocation(line: 111, column: 21, scope: !349)
!351 = !DILocation(line: 111, column: 9, scope: !349, atomGroup: 6, atomRank: 2)
!352 = !DILocation(line: 111, column: 29, scope: !349, atomGroup: 6, atomRank: 1)
!353 = !DILocation(line: 109, column: 75, scope: !322, atomGroup: 5, atomRank: 3)
!354 = !DILocation(line: 109, column: 39, scope: !322, atomGroup: 5, atomRank: 2)
!355 = !DILocation(line: 111, column: 39, scope: !349)
!356 = !DILocation(line: 111, column: 45, scope: !349)
!357 = !DILocation(line: 111, column: 45, scope: !349, atomGroup: 7, atomRank: 2)
!358 = !DILocation(line: 111, column: 54, scope: !349, atomGroup: 7, atomRank: 1)
!359 = !DILocation(line: 114, column: 15, scope: !360)
!360 = distinct !DILexicalBlock(scope: !322, file: !2, line: 114, column: 9)
!361 = !DILocation(line: 114, column: 15, scope: !360, atomGroup: 10, atomRank: 2)
!362 = !DILocation(line: 114, column: 15, scope: !360, atomGroup: 10, atomRank: 1)
!363 = !DILocation(line: 115, column: 17, scope: !364, atomGroup: 11, atomRank: 2)
!364 = distinct !DILexicalBlock(scope: !365, file: !2, line: 115, column: 13)
!365 = distinct !DILexicalBlock(scope: !360, file: !2, line: 114, column: 23)
!366 = !DILocation(line: 115, column: 25, scope: !364, atomGroup: 11, atomRank: 1)
!367 = !DILocation(line: 115, column: 54, scope: !364)
!368 = !DILocation(line: 115, column: 28, scope: !364)
!369 = !DILocation(line: 115, column: 61, scope: !364, atomGroup: 12, atomRank: 2)
!370 = !DILocation(line: 115, column: 25, scope: !364, atomGroup: 12, atomRank: 1)
!371 = !DILocation(line: 119, column: 16, scope: !372)
!372 = distinct !DILexicalBlock(scope: !322, file: !2, line: 119, column: 9)
!373 = !DILocation(line: 119, column: 16, scope: !372, atomGroup: 14, atomRank: 2)
!374 = !DILocation(line: 119, column: 24, scope: !372, atomGroup: 14, atomRank: 1)
!375 = !DILocation(line: 123, column: 1, scope: !322, atomGroup: 18, atomRank: 1)
!376 = !DISubprogram(name: "BtlCharApi_GetUnk974", scope: !297, file: !297, line: 38, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!377 = !DISubroutineType(types: !378)
!378 = !{!26, !26}
!379 = !DISubprogram(name: "BtlCharApi_GetOppSkillKind", scope: !297, file: !297, line: 57, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!380 = !DISubprogram(name: "BtlCharApi_IsInClashA", scope: !297, file: !297, line: 47, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!381 = distinct !DISubprogram(name: "BtlAiSeq_CheckHeight", scope: !2, file: !2, line: 127, type: !323, scopeLine: 127, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !382, keyInstructions: true)
!382 = !{!383, !384, !385, !386, !387, !388}
!383 = !DILocalVariable(name: "ai", arg: 1, scope: !381, file: !2, line: 127, type: !137)
!384 = !DILocalVariable(name: "mode", arg: 2, scope: !381, file: !2, line: 127, type: !26)
!385 = !DILocalVariable(name: "pos", scope: !381, file: !2, line: 128, type: !205)
!386 = !DILocalVariable(name: "alt", scope: !381, file: !2, line: 129, type: !119)
!387 = !DILocalVariable(name: "height", scope: !381, file: !2, line: 130, type: !119)
!388 = !DILocalVariable(name: "limit", scope: !381, file: !2, line: 131, type: !119)
!389 = distinct !DIAssignID()
!390 = !DILocation(line: 0, scope: !381)
!391 = !DILocation(line: 128, column: 5, scope: !381)
!392 = !DILocation(line: 129, column: 42, scope: !381)
!393 = !DILocation(line: 129, column: 15, scope: !381, atomGroup: 1, atomRank: 2)
!394 = !DILocation(line: 130, column: 43, scope: !381)
!395 = !DILocation(line: 130, column: 18, scope: !381, atomGroup: 2, atomRank: 2)
!396 = !DILocation(line: 131, column: 17, scope: !381)
!397 = !DILocation(line: 133, column: 27, scope: !381)
!398 = !DILocation(line: 133, column: 5, scope: !381)
!399 = !DILocation(line: 134, column: 5, scope: !381, atomGroup: 4, atomRank: 1)
!400 = !DILocation(line: 131, column: 35, scope: !381)
!401 = !DILocation(line: 131, column: 44, scope: !381, atomGroup: 3, atomRank: 2)
!402 = !DILocation(line: 136, column: 17, scope: !403)
!403 = distinct !DILexicalBlock(scope: !404, file: !2, line: 136, column: 13)
!404 = distinct !DILexicalBlock(scope: !381, file: !2, line: 134, column: 19)
!405 = !DILocation(line: 136, column: 19, scope: !403, atomGroup: 5, atomRank: 2)
!406 = !DILocation(line: 136, column: 19, scope: !403, atomGroup: 5, atomRank: 1)
!407 = !DILocation(line: 141, column: 13, scope: !408)
!408 = distinct !DILexicalBlock(scope: !404, file: !2, line: 141, column: 13)
!409 = !DILocation(line: 141, column: 36, scope: !408, atomGroup: 8, atomRank: 2)
!410 = !DILocation(line: 141, column: 41, scope: !408, atomGroup: 8, atomRank: 1)
!411 = !DILocation(line: 141, column: 73, scope: !408)
!412 = !DILocation(line: 141, column: 44, scope: !408)
!413 = !DILocation(line: 141, column: 83, scope: !408, atomGroup: 9, atomRank: 2)
!414 = !DILocation(line: 141, column: 41, scope: !408, atomGroup: 9, atomRank: 1)
!415 = !DILocation(line: 144, column: 17, scope: !416, atomGroup: 11, atomRank: 2)
!416 = distinct !DILexicalBlock(scope: !404, file: !2, line: 144, column: 13)
!417 = !DILocation(line: 144, column: 17, scope: !416, atomGroup: 11, atomRank: 1)
!418 = !DILocation(line: 149, column: 5, scope: !381, atomGroup: 14, atomRank: 1)
!419 = !DILocation(line: 150, column: 1, scope: !381)
!420 = !DILocation(line: 150, column: 1, scope: !381, atomGroup: 15, atomRank: 1)
!421 = !DISubprogram(name: "BtlCharApi_GetAltitude", scope: !2, file: !2, line: 62, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!422 = !DISubroutineType(types: !423)
!423 = !{!119, !26}
!424 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !2, file: !2, line: 63, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!425 = !DISubprogram(name: "BtlStage_GetTop", scope: !2, file: !2, line: 64, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!426 = !DISubroutineType(types: !427)
!427 = !{!119}
!428 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !2, file: !2, line: 66, type: !429, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!429 = !DISubroutineType(types: !430)
!430 = !{null, !26, !431}
!431 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !205, size: 64)
!432 = !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !297, file: !297, line: 36, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!433 = !DISubroutineType(types: !434)
!434 = !{!26}
!435 = !DISubprogram(name: "BtlCharApi_TestPoseBit80", scope: !297, file: !297, line: 67, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!436 = !DISubroutineType(types: !437)
!437 = !{!26, !26, !26}
!438 = distinct !DISubprogram(name: "BtlAiSeq_CheckStageAbort", scope: !2, file: !2, line: 160, type: !323, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !439, keyInstructions: true)
!439 = !{!440, !441, !442, !443, !445, !446, !447, !448}
!440 = !DILocalVariable(name: "ai", arg: 1, scope: !438, file: !2, line: 160, type: !137)
!441 = !DILocalVariable(name: "id", arg: 2, scope: !438, file: !2, line: 160, type: !26)
!442 = !DILocalVariable(name: "seq", scope: !438, file: !2, line: 161, type: !92)
!443 = !DILocalVariable(name: "out", scope: !438, file: !2, line: 162, type: !444)
!444 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !226, size: 32)
!445 = !DILocalVariable(name: "cls", scope: !438, file: !2, line: 163, type: !44)
!446 = !DILocalVariable(name: "special", scope: !438, file: !2, line: 164, type: !26)
!447 = !DILocalVariable(name: "pose", scope: !438, file: !2, line: 165, type: !124)
!448 = !DILocalVariable(name: "pos", scope: !438, file: !2, line: 166, type: !205)
!449 = distinct !DIAssignID()
!450 = distinct !DIAssignID()
!451 = !DILocation(line: 0, scope: !438)
!452 = !DILocation(line: 161, column: 75, scope: !438, atomGroup: 1, atomRank: 3)
!453 = !DILocation(line: 161, column: 39, scope: !438, atomGroup: 1, atomRank: 2)
!454 = !DILocation(line: 162, column: 45, scope: !438, atomGroup: 2, atomRank: 3)
!455 = !DILocation(line: 162, column: 40, scope: !438, atomGroup: 2, atomRank: 2)
!456 = !DILocation(line: 163, column: 47, scope: !438)
!457 = !DILocation(line: 163, column: 55, scope: !438)
!458 = !DILocation(line: 163, column: 62, scope: !438)
!459 = !DILocation(line: 163, column: 72, scope: !438)
!460 = !DILocation(line: 163, column: 108, scope: !438)
!461 = !DILocation(line: 163, column: 83, scope: !438)
!462 = !DILocation(line: 163, column: 14, scope: !438)
!463 = !DILocation(line: 163, column: 14, scope: !438, atomGroup: 3, atomRank: 2)
!464 = !DILocation(line: 164, column: 19, scope: !438, atomGroup: 4, atomRank: 2)
!465 = !DILocation(line: 166, column: 5, scope: !438)
!466 = !DILocation(line: 168, column: 44, scope: !438)
!467 = !DILocation(line: 168, column: 15, scope: !438, atomGroup: 5, atomRank: 2)
!468 = !DILocation(line: 169, column: 57, scope: !438)
!469 = !DILocation(line: 169, column: 41, scope: !438)
!470 = !DILocation(line: 169, column: 15, scope: !438, atomGroup: 6, atomRank: 2)
!471 = !DILocation(line: 170, column: 27, scope: !438)
!472 = !DILocation(line: 170, column: 5, scope: !438)
!473 = !DILocation(line: 171, column: 5, scope: !438, atomGroup: 7, atomRank: 1)
!474 = !DILocation(line: 175, column: 21, scope: !475, atomGroup: 8, atomRank: 2)
!475 = distinct !DILexicalBlock(scope: !476, file: !2, line: 175, column: 13)
!476 = distinct !DILexicalBlock(scope: !438, file: !2, line: 171, column: 17)
!477 = !DILocation(line: 175, column: 21, scope: !475, atomGroup: 8, atomRank: 1)
!478 = !DILocation(line: 176, column: 25, scope: !479, atomGroup: 9, atomRank: 2)
!479 = distinct !DILexicalBlock(scope: !480, file: !2, line: 176, column: 17)
!480 = distinct !DILexicalBlock(scope: !475, file: !2, line: 175, column: 27)
!481 = !DILocation(line: 176, column: 25, scope: !479, atomGroup: 9, atomRank: 1)
!482 = !DILocation(line: 185, column: 21, scope: !483, atomGroup: 14, atomRank: 2)
!483 = distinct !DILexicalBlock(scope: !476, file: !2, line: 185, column: 13)
!484 = !DILocation(line: 185, column: 21, scope: !483, atomGroup: 14, atomRank: 1)
!485 = !DILocation(line: 192, column: 43, scope: !486)
!486 = distinct !DILexicalBlock(scope: !476, file: !2, line: 192, column: 13)
!487 = !DILocation(line: 192, column: 13, scope: !486)
!488 = !DILocation(line: 192, column: 49, scope: !486, atomGroup: 18, atomRank: 2)
!489 = !DILocation(line: 192, column: 49, scope: !486, atomGroup: 18, atomRank: 1)
!490 = !DILocation(line: 0, scope: !381, inlinedAt: !491)
!491 = distinct !DILocation(line: 197, column: 13, scope: !492)
!492 = distinct !DILexicalBlock(scope: !476, file: !2, line: 197, column: 13)
!493 = !DILocation(line: 128, column: 5, scope: !381, inlinedAt: !491)
!494 = !DILocation(line: 129, column: 42, scope: !381, inlinedAt: !491)
!495 = !DILocation(line: 129, column: 15, scope: !381, inlinedAt: !491, atomGroup: 1, atomRank: 2)
!496 = !DILocation(line: 130, column: 43, scope: !381, inlinedAt: !491)
!497 = !DILocation(line: 130, column: 18, scope: !381, inlinedAt: !491, atomGroup: 2, atomRank: 2)
!498 = !DILocation(line: 131, column: 17, scope: !381, inlinedAt: !491)
!499 = !DILocation(line: 133, column: 27, scope: !381, inlinedAt: !491)
!500 = !DILocation(line: 133, column: 5, scope: !381, inlinedAt: !491)
!501 = !DILocation(line: 131, column: 35, scope: !381, inlinedAt: !491)
!502 = !DILocation(line: 131, column: 44, scope: !381, inlinedAt: !491, atomGroup: 3, atomRank: 2)
!503 = !DILocation(line: 136, column: 17, scope: !403, inlinedAt: !491)
!504 = !DILocation(line: 136, column: 19, scope: !403, inlinedAt: !491, atomGroup: 5, atomRank: 2)
!505 = !DILocation(line: 150, column: 1, scope: !381, inlinedAt: !491)
!506 = !DILocation(line: 136, column: 19, scope: !403, inlinedAt: !491, atomGroup: 5, atomRank: 1)
!507 = !DILocation(line: 202, column: 13, scope: !508)
!508 = distinct !DILexicalBlock(scope: !476, file: !2, line: 202, column: 13)
!509 = !DILocation(line: 202, column: 41, scope: !508, atomGroup: 24, atomRank: 2)
!510 = !DILocation(line: 202, column: 41, scope: !508, atomGroup: 24, atomRank: 1)
!511 = !DILocation(line: 207, column: 21, scope: !512, atomGroup: 27, atomRank: 2)
!512 = distinct !DILexicalBlock(scope: !476, file: !2, line: 207, column: 13)
!513 = !DILocation(line: 207, column: 21, scope: !512, atomGroup: 27, atomRank: 1)
!514 = !DILocation(line: 208, column: 25, scope: !515, atomGroup: 28, atomRank: 2)
!515 = distinct !DILexicalBlock(scope: !516, file: !2, line: 208, column: 17)
!516 = distinct !DILexicalBlock(scope: !512, file: !2, line: 207, column: 27)
!517 = !DILocation(line: 208, column: 25, scope: !515, atomGroup: 28, atomRank: 1)
!518 = !DILocation(line: 211, column: 22, scope: !519)
!519 = distinct !DILexicalBlock(scope: !516, file: !2, line: 211, column: 17)
!520 = !DILocation(line: 211, column: 28, scope: !519, atomGroup: 30, atomRank: 2)
!521 = !DILocation(line: 211, column: 28, scope: !519, atomGroup: 30, atomRank: 1)
!522 = !DILocation(line: 217, column: 22, scope: !523)
!523 = distinct !DILexicalBlock(scope: !516, file: !2, line: 217, column: 17)
!524 = !DILocation(line: 217, column: 28, scope: !523, atomGroup: 34, atomRank: 2)
!525 = !DILocation(line: 217, column: 28, scope: !523, atomGroup: 34, atomRank: 1)
!526 = !DILocation(line: 220, column: 13, scope: !516)
!527 = !DILocation(line: 220, column: 31, scope: !516)
!528 = !DILocation(line: 220, column: 31, scope: !516, atomGroup: 36, atomRank: 2)
!529 = !DILocation(line: 220, column: 31, scope: !516, atomGroup: 36, atomRank: 1)
!530 = !DILocation(line: 221, column: 9, scope: !516)
!531 = !DILocation(line: 224, column: 5, scope: !438, atomGroup: 38, atomRank: 1)
!532 = !DILocation(line: 225, column: 1, scope: !438)
!533 = !DILocation(line: 225, column: 1, scope: !438, atomGroup: 39, atomRank: 1)
!534 = distinct !DISubprogram(name: "BtlAiSeq_PhaseInit", scope: !2, file: !2, line: 232, type: !309, scopeLine: 232, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !535, keyInstructions: true)
!535 = !{!536, !537, !538, !539, !540, !541, !542}
!536 = !DILocalVariable(name: "ai", arg: 1, scope: !534, file: !2, line: 232, type: !137)
!537 = !DILocalVariable(name: "out", scope: !534, file: !2, line: 233, type: !444)
!538 = !DILocalVariable(name: "seq", scope: !534, file: !2, line: 234, type: !92)
!539 = !DILocalVariable(name: "top", scope: !534, file: !2, line: 235, type: !133)
!540 = !DILocalVariable(name: "body", scope: !534, file: !2, line: 236, type: !329)
!541 = !DILocalVariable(name: "flags", scope: !534, file: !2, line: 237, type: !66)
!542 = !DILocalVariable(name: "cls", scope: !534, file: !2, line: 238, type: !44)
!543 = !DILocation(line: 0, scope: !534)
!544 = !DILocation(line: 233, column: 45, scope: !534, atomGroup: 1, atomRank: 3)
!545 = !DILocation(line: 234, column: 75, scope: !534, atomGroup: 2, atomRank: 3)
!546 = !DILocation(line: 234, column: 39, scope: !534, atomGroup: 2, atomRank: 2)
!547 = !DILocation(line: 235, column: 117, scope: !534)
!548 = !DILocation(line: 235, column: 123, scope: !534)
!549 = !DILocation(line: 235, column: 44, scope: !534)
!550 = !DILocation(line: 235, column: 44, scope: !534, atomGroup: 3, atomRank: 2)
!551 = !DILocation(line: 236, column: 76, scope: !534)
!552 = !DILocation(line: 236, column: 84, scope: !534)
!553 = !DILocation(line: 236, column: 91, scope: !534)
!554 = !DILocation(line: 237, column: 23, scope: !534)
!555 = !DILocation(line: 237, column: 34, scope: !534)
!556 = !DILocation(line: 237, column: 17, scope: !534)
!557 = !DILocation(line: 237, column: 17, scope: !534, atomGroup: 5, atomRank: 2)
!558 = !DILocation(line: 238, column: 20, scope: !534)
!559 = !DILocation(line: 238, column: 56, scope: !534)
!560 = !DILocation(line: 238, column: 31, scope: !534)
!561 = !DILocation(line: 238, column: 14, scope: !534)
!562 = !DILocation(line: 238, column: 14, scope: !534, atomGroup: 6, atomRank: 2)
!563 = !DILocation(line: 240, column: 10, scope: !534)
!564 = !DILocation(line: 240, column: 16, scope: !534, atomGroup: 7, atomRank: 1)
!565 = !DILocation(line: 241, column: 5, scope: !534)
!566 = !DILocation(line: 242, column: 41, scope: !567)
!567 = distinct !DILexicalBlock(scope: !534, file: !2, line: 242, column: 9)
!568 = !DILocation(line: 0, scope: !322, inlinedAt: !569)
!569 = distinct !DILocation(line: 242, column: 9, scope: !567)
!570 = !DILocation(line: 105, column: 76, scope: !322, inlinedAt: !569)
!571 = !DILocation(line: 105, column: 84, scope: !322, inlinedAt: !569)
!572 = !DILocation(line: 105, column: 91, scope: !322, inlinedAt: !569)
!573 = !DILocation(line: 106, column: 23, scope: !322, inlinedAt: !569)
!574 = !DILocation(line: 106, column: 17, scope: !322, inlinedAt: !569)
!575 = !DILocation(line: 106, column: 17, scope: !322, inlinedAt: !569, atomGroup: 2, atomRank: 2)
!576 = !DILocation(line: 107, column: 20, scope: !322, inlinedAt: !569)
!577 = !DILocation(line: 107, column: 56, scope: !322, inlinedAt: !569)
!578 = !DILocation(line: 107, column: 31, scope: !322, inlinedAt: !569)
!579 = !DILocation(line: 107, column: 14, scope: !322, inlinedAt: !569)
!580 = !DILocation(line: 107, column: 14, scope: !322, inlinedAt: !569, atomGroup: 3, atomRank: 2)
!581 = !DILocation(line: 108, column: 47, scope: !322, inlinedAt: !569)
!582 = !DILocation(line: 108, column: 16, scope: !322, inlinedAt: !569, atomGroup: 4, atomRank: 2)
!583 = !DILocation(line: 111, column: 15, scope: !349, inlinedAt: !569)
!584 = !DILocation(line: 111, column: 21, scope: !349, inlinedAt: !569)
!585 = !DILocation(line: 111, column: 9, scope: !349, inlinedAt: !569, atomGroup: 6, atomRank: 2)
!586 = !DILocation(line: 111, column: 29, scope: !349, inlinedAt: !569, atomGroup: 6, atomRank: 1)
!587 = !DILocation(line: 111, column: 39, scope: !349, inlinedAt: !569)
!588 = !DILocation(line: 111, column: 45, scope: !349, inlinedAt: !569)
!589 = !DILocation(line: 111, column: 45, scope: !349, inlinedAt: !569, atomGroup: 7, atomRank: 2)
!590 = !DILocation(line: 111, column: 54, scope: !349, inlinedAt: !569, atomGroup: 7, atomRank: 1)
!591 = !DILocation(line: 114, column: 15, scope: !360, inlinedAt: !569)
!592 = !DILocation(line: 114, column: 15, scope: !360, inlinedAt: !569, atomGroup: 10, atomRank: 2)
!593 = !DILocation(line: 114, column: 15, scope: !360, inlinedAt: !569, atomGroup: 10, atomRank: 1)
!594 = !DILocation(line: 115, column: 17, scope: !364, inlinedAt: !569, atomGroup: 11, atomRank: 2)
!595 = !DILocation(line: 115, column: 25, scope: !364, inlinedAt: !569, atomGroup: 11, atomRank: 1)
!596 = !DILocation(line: 115, column: 54, scope: !364, inlinedAt: !569)
!597 = !DILocation(line: 115, column: 28, scope: !364, inlinedAt: !569)
!598 = !DILocation(line: 115, column: 61, scope: !364, inlinedAt: !569, atomGroup: 12, atomRank: 2)
!599 = !DILocation(line: 115, column: 25, scope: !364, inlinedAt: !569, atomGroup: 12, atomRank: 1)
!600 = !DILocation(line: 119, column: 16, scope: !372, inlinedAt: !569)
!601 = !DILocation(line: 119, column: 16, scope: !372, inlinedAt: !569, atomGroup: 14, atomRank: 2)
!602 = !DILocation(line: 242, column: 45, scope: !567, atomGroup: 8, atomRank: 2)
!603 = !DILocation(line: 242, column: 45, scope: !567, atomGroup: 8, atomRank: 1)
!604 = !DILocation(line: 243, column: 14, scope: !605)
!605 = distinct !DILexicalBlock(scope: !567, file: !2, line: 242, column: 51)
!606 = !DILocation(line: 243, column: 20, scope: !605, atomGroup: 9, atomRank: 1)
!607 = !DILocation(line: 244, column: 9, scope: !605, atomGroup: 10, atomRank: 1)
!608 = !DILocation(line: 246, column: 15, scope: !609)
!609 = distinct !DILexicalBlock(scope: !534, file: !2, line: 246, column: 9)
!610 = !DILocation(line: 246, column: 15, scope: !609, atomGroup: 11, atomRank: 2)
!611 = !DILocation(line: 246, column: 15, scope: !609, atomGroup: 11, atomRank: 1)
!612 = !DILocation(line: 248, column: 21, scope: !613, atomGroup: 13, atomRank: 2)
!613 = distinct !DILexicalBlock(scope: !614, file: !2, line: 248, column: 17)
!614 = distinct !DILexicalBlock(scope: !615, file: !2, line: 247, column: 23)
!615 = distinct !DILexicalBlock(scope: !616, file: !2, line: 247, column: 13)
!616 = distinct !DILexicalBlock(scope: !609, file: !2, line: 246, column: 23)
!617 = !DILocation(line: 248, column: 21, scope: !613, atomGroup: 13, atomRank: 1)
!618 = !DILocation(line: 249, column: 17, scope: !619)
!619 = distinct !DILexicalBlock(scope: !613, file: !2, line: 248, column: 28)
!620 = !DILocation(line: 250, column: 17, scope: !619)
!621 = !DILocation(line: 251, column: 13, scope: !619)
!622 = !DILocation(line: 255, column: 10, scope: !534)
!623 = !DILocation(line: 255, column: 16, scope: !534, atomGroup: 15, atomRank: 1)
!624 = !DILocation(line: 256, column: 5, scope: !534)
!625 = !DILocation(line: 257, column: 1, scope: !534)
!626 = !DILocation(line: 257, column: 1, scope: !534, atomGroup: 16, atomRank: 1)
!627 = !DISubprogram(name: "BtlAiPad_Clear", scope: !297, file: !297, line: 41, type: !628, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!628 = !DISubroutineType(types: !629)
!629 = !{null, !630, !26}
!630 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !226, size: 64)
!631 = !DISubprogram(name: "BtlAiPad_Set", scope: !2, file: !2, line: 58, type: !632, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!632 = !DISubroutineType(types: !633)
!633 = !{null, !137, !26, !26, !26, !54, !119, !119}
!634 = distinct !DISubprogram(name: "BtlAiSeq_PhaseStart", scope: !2, file: !2, line: 264, type: !309, scopeLine: 264, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !635, keyInstructions: true)
!635 = !{!636, !637, !638, !640, !641, !642, !643, !644, !645, !646, !647, !648}
!636 = !DILocalVariable(name: "ai", arg: 1, scope: !634, file: !2, line: 264, type: !137)
!637 = !DILocalVariable(name: "seq", scope: !634, file: !2, line: 265, type: !92)
!638 = !DILocalVariable(name: "status", scope: !634, file: !2, line: 266, type: !639)
!639 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !242, size: 32)
!640 = !DILocalVariable(name: "top", scope: !634, file: !2, line: 267, type: !133)
!641 = !DILocalVariable(name: "act", scope: !634, file: !2, line: 268, type: !32)
!642 = !DILocalVariable(name: "body", scope: !634, file: !2, line: 269, type: !329)
!643 = !DILocalVariable(name: "steps", scope: !634, file: !2, line: 270, type: !39)
!644 = !DILocalVariable(name: "count", scope: !634, file: !2, line: 271, type: !49)
!645 = !DILocalVariable(name: "pick", scope: !634, file: !2, line: 272, type: !44)
!646 = !DILocalVariable(name: "n", scope: !634, file: !2, line: 273, type: !26)
!647 = !DILocalVariable(name: "i", scope: !634, file: !2, line: 274, type: !26)
!648 = !DILocalVariable(name: "sel", scope: !634, file: !2, line: 275, type: !26)
!649 = !DILocation(line: 0, scope: !634)
!650 = !DILocation(line: 265, column: 75, scope: !634, atomGroup: 1, atomRank: 3)
!651 = !DILocation(line: 265, column: 39, scope: !634, atomGroup: 1, atomRank: 2)
!652 = !DILocation(line: 266, column: 48, scope: !634, atomGroup: 2, atomRank: 3)
!653 = !DILocation(line: 266, column: 43, scope: !634, atomGroup: 2, atomRank: 2)
!654 = !DILocation(line: 267, column: 117, scope: !634)
!655 = !DILocation(line: 267, column: 123, scope: !634)
!656 = !DILocation(line: 267, column: 44, scope: !634)
!657 = !DILocation(line: 267, column: 44, scope: !634, atomGroup: 3, atomRank: 2)
!658 = !DILocation(line: 268, column: 78, scope: !634)
!659 = !DILocation(line: 268, column: 86, scope: !634)
!660 = !DILocation(line: 268, column: 93, scope: !634)
!661 = !DILocation(line: 268, column: 93, scope: !634, atomGroup: 4, atomRank: 2)
!662 = !DILocation(line: 269, column: 48, scope: !634, atomGroup: 5, atomRank: 2)
!663 = !DILocation(line: 270, column: 49, scope: !634)
!664 = !DILocation(line: 270, column: 72, scope: !634)
!665 = !DILocation(line: 270, column: 55, scope: !634)
!666 = !DILocation(line: 270, column: 44, scope: !634, atomGroup: 6, atomRank: 2)
!667 = !DILocation(line: 271, column: 22, scope: !634)
!668 = !DILocation(line: 271, column: 16, scope: !634)
!669 = !DILocation(line: 271, column: 16, scope: !634, atomGroup: 7, atomRank: 2)
!670 = !DILocation(line: 272, column: 21, scope: !634)
!671 = !DILocation(line: 272, column: 15, scope: !634)
!672 = !DILocation(line: 272, column: 15, scope: !634, atomGroup: 8, atomRank: 2)
!673 = !DILocation(line: 277, column: 25, scope: !634)
!674 = !DILocation(line: 277, column: 5, scope: !634)
!675 = !DILocation(line: 278, column: 10, scope: !634)
!676 = !DILocation(line: 278, column: 16, scope: !634, atomGroup: 9, atomRank: 1)
!677 = !DILocation(line: 279, column: 10, scope: !634)
!678 = !DILocation(line: 279, column: 20, scope: !634, atomGroup: 10, atomRank: 1)
!679 = !DILocation(line: 280, column: 16, scope: !634)
!680 = !DILocation(line: 280, column: 16, scope: !634, atomGroup: 11, atomRank: 2)
!681 = !DILocation(line: 280, column: 16, scope: !634, atomGroup: 11, atomRank: 1)
!682 = !DILocation(line: 281, column: 48, scope: !634)
!683 = !DILocation(line: 281, column: 23, scope: !634, atomGroup: 12, atomRank: 2)
!684 = !DILocation(line: 281, column: 10, scope: !634)
!685 = !DILocation(line: 281, column: 21, scope: !634, atomGroup: 12, atomRank: 1)
!686 = !DILocation(line: 282, column: 48, scope: !634)
!687 = !DILocation(line: 282, column: 19, scope: !634, atomGroup: 13, atomRank: 2)
!688 = !DILocation(line: 282, column: 10, scope: !634)
!689 = !DILocation(line: 282, column: 17, scope: !634, atomGroup: 13, atomRank: 1)
!690 = !DILocation(line: 283, column: 22, scope: !634)
!691 = !DILocation(line: 283, column: 30, scope: !634)
!692 = !DILocation(line: 283, column: 30, scope: !634, atomGroup: 14, atomRank: 2)
!693 = !DILocation(line: 283, column: 10, scope: !634)
!694 = !DILocation(line: 283, column: 20, scope: !634, atomGroup: 14, atomRank: 1)
!695 = !DILocation(line: 284, column: 10, scope: !634)
!696 = !DILocation(line: 284, column: 15, scope: !634, atomGroup: 15, atomRank: 1)
!697 = !DILocation(line: 285, column: 10, scope: !634)
!698 = !DILocation(line: 285, column: 15, scope: !634, atomGroup: 16, atomRank: 1)
!699 = !DILocation(line: 287, column: 19, scope: !700, atomGroup: 62, atomRank: 1)
!700 = distinct !DILexicalBlock(scope: !634, file: !2, line: 287, column: 5)
!701 = !DILocation(line: 287, column: 5, scope: !634, atomGroup: 63, atomRank: 1)
!702 = !DILocation(line: 287, column: 5, scope: !634)
!703 = !DILocation(line: 288, column: 27, scope: !704)
!704 = distinct !DILexicalBlock(scope: !705, file: !2, line: 288, column: 13)
!705 = distinct !DILexicalBlock(scope: !700, file: !2, line: 287, column: 33)
!706 = !DILocation(line: 288, column: 36, scope: !704)
!707 = !DILocation(line: 288, column: 24, scope: !704, atomGroup: 21, atomRank: 2)
!708 = !DILocation(line: 288, column: 24, scope: !704, atomGroup: 21, atomRank: 1)
!709 = !DILocation(line: 288, column: 24, scope: !704, atomGroup: 110, atomRank: 2)
!710 = !DILocation(line: 288, column: 24, scope: !704, atomGroup: 110, atomRank: 1)
!711 = !DILocation(line: 288, column: 24, scope: !704, atomGroup: 114, atomRank: 2)
!712 = !DILocation(line: 288, column: 24, scope: !704, atomGroup: 114, atomRank: 1)
!713 = !DILocation(line: 288, column: 24, scope: !704, atomGroup: 118, atomRank: 2)
!714 = !DILocation(line: 288, column: 24, scope: !704, atomGroup: 118, atomRank: 1)
!715 = !DILocation(line: 287, column: 29, scope: !700, atomGroup: 119, atomRank: 2)
!716 = !DILocation(line: 287, column: 5, scope: !634, atomGroup: 121, atomRank: 1)
!717 = distinct !{!717, !702, !718}
!718 = !DILocation(line: 291, column: 5, scope: !634)
!719 = !DILocation(line: 287, column: 5, scope: !634, atomGroup: 20, atomRank: 1)
!720 = !DILocation(line: 288, column: 24, scope: !704, atomGroup: 106, atomRank: 2)
!721 = !DILocation(line: 288, column: 24, scope: !704, atomGroup: 106, atomRank: 1)
!722 = !DILocation(line: 287, column: 29, scope: !700, atomGroup: 107, atomRank: 2)
!723 = !DILocation(line: 287, column: 5, scope: !634, atomGroup: 109, atomRank: 1)
!724 = distinct !{!724, !725}
!725 = !{!"llvm.loop.unroll.disable"}
!726 = !DILocation(line: 292, column: 11, scope: !727, atomGroup: 25, atomRank: 2)
!727 = distinct !DILexicalBlock(scope: !634, file: !2, line: 292, column: 9)
!728 = !DILocation(line: 292, column: 11, scope: !727, atomGroup: 25, atomRank: 1)
!729 = !DILocation(line: 293, column: 14, scope: !730)
!730 = distinct !DILexicalBlock(scope: !727, file: !2, line: 292, column: 17)
!731 = !DILocation(line: 293, column: 20, scope: !730, atomGroup: 26, atomRank: 1)
!732 = !DILocation(line: 294, column: 9, scope: !730, atomGroup: 27, atomRank: 1)
!733 = !DILocation(line: 296, column: 53, scope: !634)
!734 = !DILocation(line: 296, column: 89, scope: !634)
!735 = !DILocation(line: 296, column: 84, scope: !634)
!736 = !DILocation(line: 296, column: 11, scope: !634, atomGroup: 28, atomRank: 2)
!737 = !DILocation(line: 297, column: 13, scope: !738, atomGroup: 29, atomRank: 2)
!738 = distinct !DILexicalBlock(scope: !634, file: !2, line: 297, column: 9)
!739 = !DILocation(line: 297, column: 13, scope: !738, atomGroup: 29, atomRank: 1)
!740 = !DILocation(line: 302, column: 5, scope: !634, atomGroup: 65, atomRank: 1)
!741 = !DILocation(line: 298, column: 14, scope: !742)
!742 = distinct !DILexicalBlock(scope: !738, file: !2, line: 297, column: 18)
!743 = !DILocation(line: 298, column: 20, scope: !742, atomGroup: 30, atomRank: 1)
!744 = !DILocation(line: 299, column: 9, scope: !742, atomGroup: 31, atomRank: 1)
!745 = !DILocation(line: 303, column: 27, scope: !746)
!746 = distinct !DILexicalBlock(scope: !747, file: !2, line: 303, column: 13)
!747 = distinct !DILexicalBlock(scope: !748, file: !2, line: 302, column: 33)
!748 = distinct !DILexicalBlock(scope: !634, file: !2, line: 302, column: 5)
!749 = !DILocation(line: 303, column: 36, scope: !746)
!750 = !DILocation(line: 303, column: 24, scope: !746, atomGroup: 36, atomRank: 2)
!751 = !DILocation(line: 303, column: 24, scope: !746, atomGroup: 36, atomRank: 1)
!752 = !DILocation(line: 304, column: 21, scope: !753, atomGroup: 37, atomRank: 2)
!753 = distinct !DILexicalBlock(scope: !754, file: !2, line: 304, column: 17)
!754 = distinct !DILexicalBlock(scope: !746, file: !2, line: 303, column: 43)
!755 = !DILocation(line: 304, column: 21, scope: !753, atomGroup: 37, atomRank: 1)
!756 = !DILocation(line: 305, column: 22, scope: !757)
!757 = distinct !DILexicalBlock(scope: !753, file: !2, line: 304, column: 27)
!758 = !DILocation(line: 305, column: 27, scope: !757, atomGroup: 38, atomRank: 1)
!759 = !DILocation(line: 306, column: 17, scope: !757, atomGroup: 39, atomRank: 1)
!760 = !DILocation(line: 308, column: 14, scope: !754, atomGroup: 40, atomRank: 2)
!761 = !DILocation(line: 309, column: 9, scope: !754)
!762 = !DILocation(line: 302, column: 29, scope: !748, atomGroup: 41, atomRank: 2)
!763 = !DILocation(line: 302, column: 19, scope: !748, atomGroup: 34, atomRank: 1)
!764 = !DILocation(line: 302, column: 5, scope: !634, atomGroup: 35, atomRank: 1)
!765 = distinct !{!765, !766, !767}
!766 = !DILocation(line: 302, column: 5, scope: !634)
!767 = !DILocation(line: 310, column: 5, scope: !634)
!768 = !DILocation(line: 311, column: 10, scope: !634)
!769 = !DILocation(line: 311, column: 16, scope: !634, atomGroup: 43, atomRank: 1)
!770 = !DILocation(line: 312, column: 14, scope: !771)
!771 = distinct !DILexicalBlock(scope: !634, file: !2, line: 312, column: 9)
!772 = !DILocation(line: 312, column: 17, scope: !771, atomGroup: 44, atomRank: 2)
!773 = !DILocation(line: 312, column: 17, scope: !771, atomGroup: 44, atomRank: 1)
!774 = !DILocation(line: 313, column: 18, scope: !775)
!775 = distinct !DILexicalBlock(scope: !776, file: !2, line: 313, column: 13)
!776 = distinct !DILexicalBlock(scope: !771, file: !2, line: 312, column: 24)
!777 = !DILocation(line: 313, column: 23, scope: !775, atomGroup: 45, atomRank: 2)
!778 = !DILocation(line: 313, column: 23, scope: !775, atomGroup: 45, atomRank: 1)
!779 = !DILocation(line: 314, column: 54, scope: !780)
!780 = distinct !DILexicalBlock(scope: !775, file: !2, line: 313, column: 29)
!781 = !DILocation(line: 314, column: 62, scope: !780)
!782 = !DILocation(line: 314, column: 62, scope: !780, atomGroup: 46, atomRank: 2)
!783 = !DILocation(line: 315, column: 9, scope: !780)
!784 = !DILocation(line: 0, scope: !771)
!785 = !DILocation(line: 319, column: 5, scope: !634)
!786 = !DILocation(line: 320, column: 1, scope: !634)
!787 = !DILocation(line: 320, column: 1, scope: !634, atomGroup: 48, atomRank: 1)
!788 = !DISubprogram(name: "BtlCharApi_GetChargeRate", scope: !2, file: !2, line: 68, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!789 = distinct !DISubprogram(name: "BtlAiSeq_PhaseRun", scope: !2, file: !2, line: 330, type: !309, scopeLine: 330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !790, keyInstructions: true)
!790 = !{!791, !792, !793, !794, !795, !796, !797, !798, !799}
!791 = !DILocalVariable(name: "ai", arg: 1, scope: !789, file: !2, line: 330, type: !137)
!792 = !DILocalVariable(name: "seq", scope: !789, file: !2, line: 331, type: !92)
!793 = !DILocalVariable(name: "top", scope: !789, file: !2, line: 332, type: !133)
!794 = !DILocalVariable(name: "act", scope: !789, file: !2, line: 333, type: !32)
!795 = !DILocalVariable(name: "body", scope: !789, file: !2, line: 334, type: !329)
!796 = !DILocalVariable(name: "timeout", scope: !789, file: !2, line: 335, type: !44)
!797 = !DILocalVariable(name: "step", scope: !789, file: !2, line: 336, type: !39)
!798 = !DILocalVariable(name: "state", scope: !789, file: !2, line: 337, type: !124)
!799 = !DILocalVariable(name: "cls", scope: !789, file: !2, line: 338, type: !800)
!800 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 16, elements: !51)
!801 = !DILocation(line: 0, scope: !789)
!802 = !DILocation(line: 331, column: 75, scope: !789, atomGroup: 1, atomRank: 3)
!803 = !DILocation(line: 331, column: 39, scope: !789, atomGroup: 1, atomRank: 2)
!804 = !DILocation(line: 332, column: 117, scope: !789)
!805 = !DILocation(line: 332, column: 123, scope: !789)
!806 = !DILocation(line: 332, column: 44, scope: !789)
!807 = !DILocation(line: 332, column: 44, scope: !789, atomGroup: 2, atomRank: 2)
!808 = !DILocation(line: 333, column: 78, scope: !789)
!809 = !DILocation(line: 333, column: 86, scope: !789)
!810 = !DILocation(line: 333, column: 93, scope: !789)
!811 = !DILocation(line: 333, column: 93, scope: !789, atomGroup: 3, atomRank: 2)
!812 = !DILocation(line: 334, column: 48, scope: !789, atomGroup: 4, atomRank: 2)
!813 = !DILocation(line: 335, column: 24, scope: !789)
!814 = !DILocation(line: 335, column: 37, scope: !789)
!815 = !DILocation(line: 335, column: 18, scope: !789)
!816 = !DILocation(line: 335, column: 18, scope: !789, atomGroup: 5, atomRank: 2)
!817 = !DILocation(line: 336, column: 48, scope: !789)
!818 = !DILocation(line: 336, column: 54, scope: !789)
!819 = !DILocation(line: 336, column: 43, scope: !789, atomGroup: 6, atomRank: 2)
!820 = !DILocation(line: 340, column: 41, scope: !789)
!821 = !DILocation(line: 340, column: 16, scope: !789, atomGroup: 7, atomRank: 2)
!822 = !DILocation(line: 341, column: 54, scope: !789)
!823 = !DILocation(line: 341, column: 38, scope: !789)
!824 = !DILocation(line: 341, column: 16, scope: !789, atomGroup: 8, atomRank: 2)
!825 = !DILocation(line: 344, column: 23, scope: !789)
!826 = !DILocation(line: 344, column: 13, scope: !789, atomGroup: 11, atomRank: 2)
!827 = !DILocation(line: 345, column: 16, scope: !828)
!828 = distinct !DILexicalBlock(scope: !789, file: !2, line: 345, column: 9)
!829 = !DILocation(line: 345, column: 22, scope: !828)
!830 = !DILocation(line: 345, column: 22, scope: !828, atomGroup: 12, atomRank: 2)
!831 = !DILocation(line: 345, column: 30, scope: !828, atomGroup: 12, atomRank: 1)
!832 = !DILocation(line: 342, column: 20, scope: !789)
!833 = !DILocation(line: 342, column: 14, scope: !789)
!834 = !DILocation(line: 342, column: 14, scope: !789, atomGroup: 9, atomRank: 2)
!835 = !DILocation(line: 345, column: 49, scope: !828)
!836 = !DILocation(line: 345, column: 40, scope: !828, atomGroup: 13, atomRank: 2)
!837 = !DILocation(line: 345, column: 53, scope: !828, atomGroup: 13, atomRank: 1)
!838 = !DILocation(line: 345, column: 61, scope: !828)
!839 = !DILocation(line: 345, column: 72, scope: !828, atomGroup: 14, atomRank: 2)
!840 = !DILocation(line: 345, column: 53, scope: !828, atomGroup: 14, atomRank: 1)
!841 = !DILocation(line: 346, column: 20, scope: !842, atomGroup: 15, atomRank: 2)
!842 = distinct !DILexicalBlock(scope: !828, file: !2, line: 345, column: 85)
!843 = !DILocation(line: 346, column: 20, scope: !842, atomGroup: 15, atomRank: 1)
!844 = !DILocation(line: 347, column: 5, scope: !842)
!845 = !DILocation(line: 348, column: 82, scope: !846)
!846 = distinct !DILexicalBlock(scope: !789, file: !2, line: 348, column: 9)
!847 = !DILocation(line: 348, column: 60, scope: !846)
!848 = !DILocation(line: 348, column: 9, scope: !846)
!849 = !DILocation(line: 348, column: 97, scope: !846, atomGroup: 16, atomRank: 2)
!850 = !DILocation(line: 348, column: 97, scope: !846, atomGroup: 16, atomRank: 1)
!851 = !DILocation(line: 349, column: 14, scope: !852)
!852 = distinct !DILexicalBlock(scope: !846, file: !2, line: 348, column: 103)
!853 = !DILocation(line: 349, column: 20, scope: !852, atomGroup: 17, atomRank: 1)
!854 = !DILocation(line: 350, column: 14, scope: !852)
!855 = !DILocation(line: 350, column: 19, scope: !852)
!856 = !DILocation(line: 350, column: 19, scope: !852, atomGroup: 18, atomRank: 2)
!857 = !DILocation(line: 350, column: 19, scope: !852, atomGroup: 18, atomRank: 1)
!858 = !DILocation(line: 351, column: 9, scope: !852, atomGroup: 19, atomRank: 1)
!859 = !DILocation(line: 353, column: 41, scope: !860)
!860 = distinct !DILexicalBlock(scope: !789, file: !2, line: 353, column: 9)
!861 = !DILocation(line: 0, scope: !322, inlinedAt: !862)
!862 = distinct !DILocation(line: 353, column: 9, scope: !860)
!863 = !DILocation(line: 105, column: 76, scope: !322, inlinedAt: !862)
!864 = !DILocation(line: 105, column: 84, scope: !322, inlinedAt: !862)
!865 = !DILocation(line: 105, column: 91, scope: !322, inlinedAt: !862)
!866 = !DILocation(line: 106, column: 23, scope: !322, inlinedAt: !862)
!867 = !DILocation(line: 106, column: 17, scope: !322, inlinedAt: !862)
!868 = !DILocation(line: 106, column: 17, scope: !322, inlinedAt: !862, atomGroup: 2, atomRank: 2)
!869 = !DILocation(line: 107, column: 20, scope: !322, inlinedAt: !862)
!870 = !DILocation(line: 107, column: 56, scope: !322, inlinedAt: !862)
!871 = !DILocation(line: 107, column: 31, scope: !322, inlinedAt: !862)
!872 = !DILocation(line: 107, column: 14, scope: !322, inlinedAt: !862)
!873 = !DILocation(line: 107, column: 14, scope: !322, inlinedAt: !862, atomGroup: 3, atomRank: 2)
!874 = !DILocation(line: 108, column: 47, scope: !322, inlinedAt: !862)
!875 = !DILocation(line: 108, column: 16, scope: !322, inlinedAt: !862, atomGroup: 4, atomRank: 2)
!876 = !DILocation(line: 111, column: 15, scope: !349, inlinedAt: !862)
!877 = !DILocation(line: 111, column: 21, scope: !349, inlinedAt: !862)
!878 = !DILocation(line: 111, column: 9, scope: !349, inlinedAt: !862, atomGroup: 6, atomRank: 2)
!879 = !DILocation(line: 111, column: 29, scope: !349, inlinedAt: !862, atomGroup: 6, atomRank: 1)
!880 = !DILocation(line: 111, column: 39, scope: !349, inlinedAt: !862)
!881 = !DILocation(line: 111, column: 45, scope: !349, inlinedAt: !862)
!882 = !DILocation(line: 111, column: 45, scope: !349, inlinedAt: !862, atomGroup: 7, atomRank: 2)
!883 = !DILocation(line: 111, column: 54, scope: !349, inlinedAt: !862, atomGroup: 7, atomRank: 1)
!884 = !DILocation(line: 114, column: 15, scope: !360, inlinedAt: !862)
!885 = !DILocation(line: 114, column: 15, scope: !360, inlinedAt: !862, atomGroup: 10, atomRank: 2)
!886 = !DILocation(line: 114, column: 15, scope: !360, inlinedAt: !862, atomGroup: 10, atomRank: 1)
!887 = !DILocation(line: 115, column: 17, scope: !364, inlinedAt: !862, atomGroup: 11, atomRank: 2)
!888 = !DILocation(line: 115, column: 25, scope: !364, inlinedAt: !862, atomGroup: 11, atomRank: 1)
!889 = !DILocation(line: 115, column: 54, scope: !364, inlinedAt: !862)
!890 = !DILocation(line: 115, column: 28, scope: !364, inlinedAt: !862)
!891 = !DILocation(line: 115, column: 61, scope: !364, inlinedAt: !862, atomGroup: 12, atomRank: 2)
!892 = !DILocation(line: 115, column: 25, scope: !364, inlinedAt: !862, atomGroup: 12, atomRank: 1)
!893 = !DILocation(line: 119, column: 16, scope: !372, inlinedAt: !862)
!894 = !DILocation(line: 119, column: 16, scope: !372, inlinedAt: !862, atomGroup: 14, atomRank: 2)
!895 = !DILocation(line: 353, column: 45, scope: !860, atomGroup: 20, atomRank: 2)
!896 = !DILocation(line: 353, column: 45, scope: !860, atomGroup: 20, atomRank: 1)
!897 = !DILocation(line: 354, column: 14, scope: !898)
!898 = distinct !DILexicalBlock(scope: !860, file: !2, line: 353, column: 51)
!899 = !DILocation(line: 354, column: 20, scope: !898, atomGroup: 21, atomRank: 1)
!900 = !DILocation(line: 355, column: 9, scope: !898, atomGroup: 22, atomRank: 1)
!901 = !DILocation(line: 357, column: 9, scope: !902)
!902 = distinct !DILexicalBlock(scope: !789, file: !2, line: 357, column: 9)
!903 = !DILocation(line: 357, column: 17, scope: !902, atomGroup: 23, atomRank: 2)
!904 = !DILocation(line: 357, column: 21, scope: !902, atomGroup: 23, atomRank: 1)
!905 = !DILocation(line: 357, column: 31, scope: !902)
!906 = !DILocation(line: 357, column: 37, scope: !902)
!907 = !DILocation(line: 357, column: 37, scope: !902, atomGroup: 24, atomRank: 2)
!908 = !DILocation(line: 357, column: 21, scope: !902, atomGroup: 24, atomRank: 1)
!909 = !DILocation(line: 358, column: 41, scope: !910)
!910 = distinct !DILexicalBlock(scope: !911, file: !2, line: 358, column: 13)
!911 = distinct !DILexicalBlock(scope: !902, file: !2, line: 357, column: 46)
!912 = !DILocation(line: 358, column: 13, scope: !910)
!913 = !DILocation(line: 358, column: 48, scope: !910, atomGroup: 25, atomRank: 2)
!914 = !DILocation(line: 0, scope: !911)
!915 = !DILocation(line: 358, column: 48, scope: !910, atomGroup: 25, atomRank: 1)
!916 = !DILocation(line: 359, column: 27, scope: !917, atomGroup: 26, atomRank: 2)
!917 = distinct !DILexicalBlock(scope: !910, file: !2, line: 358, column: 54)
!918 = !DILocation(line: 359, column: 27, scope: !917, atomGroup: 26, atomRank: 1)
!919 = !DILocation(line: 360, column: 9, scope: !917)
!920 = !DILocation(line: 361, column: 33, scope: !921)
!921 = distinct !DILexicalBlock(scope: !911, file: !2, line: 361, column: 13)
!922 = !DILocation(line: 361, column: 21, scope: !921)
!923 = !DILocation(line: 361, column: 26, scope: !921, atomGroup: 27, atomRank: 2)
!924 = !DILocation(line: 361, column: 26, scope: !921, atomGroup: 27, atomRank: 1)
!925 = !DILocation(line: 362, column: 18, scope: !926)
!926 = distinct !DILexicalBlock(scope: !921, file: !2, line: 361, column: 44)
!927 = !DILocation(line: 362, column: 24, scope: !926, atomGroup: 28, atomRank: 1)
!928 = !DILocation(line: 363, column: 13, scope: !926, atomGroup: 29, atomRank: 1)
!929 = !DILocation(line: 366, column: 43, scope: !930)
!930 = distinct !DILexicalBlock(scope: !789, file: !2, line: 366, column: 9)
!931 = !DILocation(line: 366, column: 9, scope: !930)
!932 = !DILocation(line: 366, column: 47, scope: !930, atomGroup: 30, atomRank: 2)
!933 = !DILocation(line: 366, column: 47, scope: !930, atomGroup: 30, atomRank: 1)
!934 = !DILocation(line: 367, column: 14, scope: !935)
!935 = distinct !DILexicalBlock(scope: !930, file: !2, line: 366, column: 53)
!936 = !DILocation(line: 367, column: 20, scope: !935, atomGroup: 31, atomRank: 1)
!937 = !DILocation(line: 368, column: 9, scope: !935, atomGroup: 32, atomRank: 1)
!938 = !DILocation(line: 370, column: 14, scope: !939)
!939 = distinct !DILexicalBlock(scope: !789, file: !2, line: 370, column: 9)
!940 = !DILocation(line: 370, column: 20, scope: !939)
!941 = !DILocation(line: 370, column: 20, scope: !939, atomGroup: 33, atomRank: 2)
!942 = !DILocation(line: 370, column: 20, scope: !939, atomGroup: 33, atomRank: 1)
!943 = !DILocation(line: 371, column: 9, scope: !944)
!944 = distinct !DILexicalBlock(scope: !939, file: !2, line: 370, column: 29)
!945 = !DILocation(line: 372, column: 5, scope: !944)
!946 = !DILocation(line: 373, column: 32, scope: !947)
!947 = distinct !DILexicalBlock(scope: !939, file: !2, line: 372, column: 12)
!948 = !DILocation(line: 373, column: 44, scope: !947)
!949 = !DILocation(line: 373, column: 57, scope: !947)
!950 = !DILocation(line: 373, column: 69, scope: !947)
!951 = !DILocation(line: 373, column: 9, scope: !947)
!952 = !DILocation(line: 375, column: 1, scope: !789, atomGroup: 34, atomRank: 1)
!953 = !DISubprogram(name: "Port_AiPairHasFlag128", scope: !2, file: !2, line: 71, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!954 = distinct !DISubprogram(name: "BtlAiSeq_RollPowerUpChain", scope: !2, file: !2, line: 381, type: !293, scopeLine: 381, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !955, keyInstructions: true)
!955 = !{!956, !957, !958}
!956 = !DILocalVariable(name: "ai", arg: 1, scope: !954, file: !2, line: 381, type: !137)
!957 = !DILocalVariable(name: "first", scope: !954, file: !2, line: 382, type: !133)
!958 = !DILocalVariable(name: "diff", scope: !954, file: !2, line: 383, type: !26)
!959 = !DILocation(line: 0, scope: !954)
!960 = !DILocation(line: 383, column: 45, scope: !954)
!961 = !DILocation(line: 383, column: 16, scope: !954, atomGroup: 2, atomRank: 2)
!962 = !DILocation(line: 385, column: 33, scope: !963)
!963 = distinct !DILexicalBlock(scope: !954, file: !2, line: 385, column: 9)
!964 = !DILocation(line: 385, column: 9, scope: !963)
!965 = !DILocation(line: 385, column: 40, scope: !963, atomGroup: 3, atomRank: 2)
!966 = !DILocation(line: 385, column: 40, scope: !963, atomGroup: 3, atomRank: 1)
!967 = !DILocation(line: 382, column: 53, scope: !954)
!968 = !DILocation(line: 382, column: 44, scope: !954, atomGroup: 1, atomRank: 2)
!969 = !DILocation(line: 388, column: 20, scope: !954, atomGroup: 5, atomRank: 2)
!970 = !DILocation(line: 388, column: 5, scope: !954, atomGroup: 5, atomRank: 1)
!971 = !DILocation(line: 391, column: 18, scope: !972, atomGroup: 6, atomRank: 2)
!972 = distinct !DILexicalBlock(scope: !973, file: !2, line: 391, column: 13)
!973 = distinct !DILexicalBlock(scope: !954, file: !2, line: 388, column: 24)
!974 = !DILocation(line: 391, column: 18, scope: !972, atomGroup: 6, atomRank: 1)
!975 = !DILocation(line: 407, column: 12, scope: !954)
!976 = !DILocation(line: 407, column: 42, scope: !954, atomGroup: 11, atomRank: 3)
!977 = !DILocation(line: 407, column: 42, scope: !954, atomGroup: 11, atomRank: 2)
!978 = !DILocation(line: 407, column: 5, scope: !954, atomGroup: 11, atomRank: 1)
!979 = !DILocation(line: 408, column: 1, scope: !954, atomGroup: 12, atomRank: 1)
!980 = !DISubprogram(name: "BtlCharApi_GetUnkD74Diff", scope: !2, file: !2, line: 76, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!981 = !DISubprogram(name: "BtlSide_IsPoweredUp", scope: !297, file: !297, line: 72, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!982 = !DISubprogram(name: "AiThink_RollActRate", scope: !2, file: !2, line: 60, type: !323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!983 = distinct !DISubprogram(name: "BtlAiSeq_PhaseEnd", scope: !2, file: !2, line: 413, type: !309, scopeLine: 413, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !984, keyInstructions: true)
!984 = !{!985, !986, !987, !988}
!985 = !DILocalVariable(name: "ai", arg: 1, scope: !983, file: !2, line: 413, type: !137)
!986 = !DILocalVariable(name: "seq", scope: !983, file: !2, line: 414, type: !92)
!987 = !DILocalVariable(name: "cls", scope: !983, file: !2, line: 415, type: !44)
!988 = !DILocalVariable(name: "top", scope: !983, file: !2, line: 416, type: !133)
!989 = !DILocation(line: 0, scope: !983)
!990 = !DILocation(line: 414, column: 75, scope: !983, atomGroup: 1, atomRank: 3)
!991 = !DILocation(line: 414, column: 39, scope: !983, atomGroup: 1, atomRank: 2)
!992 = !DILocation(line: 415, column: 47, scope: !983)
!993 = !DILocation(line: 415, column: 55, scope: !983)
!994 = !DILocation(line: 415, column: 62, scope: !983)
!995 = !DILocation(line: 415, column: 72, scope: !983)
!996 = !DILocation(line: 415, column: 108, scope: !983)
!997 = !DILocation(line: 415, column: 83, scope: !983)
!998 = !DILocation(line: 415, column: 14, scope: !983)
!999 = !DILocation(line: 415, column: 14, scope: !983, atomGroup: 2, atomRank: 2)
!1000 = !DILocation(line: 416, column: 117, scope: !983)
!1001 = !DILocation(line: 418, column: 13, scope: !1002, atomGroup: 4, atomRank: 2)
!1002 = distinct !DILexicalBlock(scope: !983, file: !2, line: 418, column: 9)
!1003 = !DILocation(line: 423, column: 15, scope: !983)
!1004 = !DILocation(line: 418, column: 19, scope: !1002, atomGroup: 4, atomRank: 1)
!1005 = !DILocation(line: 416, column: 123, scope: !983)
!1006 = !DILocation(line: 416, column: 44, scope: !983)
!1007 = !DILocation(line: 416, column: 44, scope: !983, atomGroup: 3, atomRank: 2)
!1008 = !DILocation(line: 418, column: 27, scope: !1002)
!1009 = !DILocation(line: 418, column: 30, scope: !1002, atomGroup: 5, atomRank: 2)
!1010 = !DILocation(line: 418, column: 19, scope: !1002, atomGroup: 5, atomRank: 1)
!1011 = !DILocation(line: 419, column: 29, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1002, file: !2, line: 418, column: 37)
!1013 = !DILocation(line: 419, column: 9, scope: !1012)
!1014 = !DILocation(line: 420, column: 9, scope: !1012)
!1015 = !DILocation(line: 421, column: 9, scope: !1012, atomGroup: 6, atomRank: 1)
!1016 = !DILocation(line: 423, column: 15, scope: !983, atomGroup: 7, atomRank: 2)
!1017 = !DILocation(line: 423, column: 15, scope: !983, atomGroup: 7, atomRank: 1)
!1018 = !DILocation(line: 424, column: 20, scope: !1019, atomGroup: 8, atomRank: 2)
!1019 = distinct !DILexicalBlock(scope: !983, file: !2, line: 424, column: 9)
!1020 = !DILocation(line: 424, column: 20, scope: !1019, atomGroup: 8, atomRank: 1)
!1021 = !DILocation(line: 0, scope: !954, inlinedAt: !1022)
!1022 = distinct !DILocation(line: 425, column: 13, scope: !1023)
!1023 = distinct !DILexicalBlock(scope: !1024, file: !2, line: 425, column: 13)
!1024 = distinct !DILexicalBlock(scope: !1019, file: !2, line: 424, column: 26)
!1025 = !DILocation(line: 383, column: 45, scope: !954, inlinedAt: !1022)
!1026 = !DILocation(line: 383, column: 16, scope: !954, inlinedAt: !1022, atomGroup: 2, atomRank: 2)
!1027 = !DILocation(line: 385, column: 33, scope: !963, inlinedAt: !1022)
!1028 = !DILocation(line: 385, column: 9, scope: !963, inlinedAt: !1022)
!1029 = !DILocation(line: 385, column: 40, scope: !963, inlinedAt: !1022, atomGroup: 3, atomRank: 2)
!1030 = !DILocation(line: 385, column: 40, scope: !963, inlinedAt: !1022, atomGroup: 3, atomRank: 1)
!1031 = !DILocation(line: 382, column: 53, scope: !954, inlinedAt: !1022)
!1032 = !DILocation(line: 382, column: 44, scope: !954, inlinedAt: !1022, atomGroup: 1, atomRank: 2)
!1033 = !DILocation(line: 388, column: 20, scope: !954, inlinedAt: !1022, atomGroup: 5, atomRank: 2)
!1034 = !DILocation(line: 388, column: 5, scope: !954, inlinedAt: !1022, atomGroup: 5, atomRank: 1)
!1035 = !DILocation(line: 391, column: 18, scope: !972, inlinedAt: !1022, atomGroup: 6, atomRank: 2)
!1036 = !DILocation(line: 391, column: 18, scope: !972, inlinedAt: !1022, atomGroup: 6, atomRank: 1)
!1037 = !DILocation(line: 407, column: 12, scope: !954, inlinedAt: !1022)
!1038 = !DILocation(line: 407, column: 42, scope: !954, inlinedAt: !1022, atomGroup: 11, atomRank: 3)
!1039 = !DILocation(line: 425, column: 43, scope: !1023, atomGroup: 9, atomRank: 1)
!1040 = !DILocation(line: 426, column: 18, scope: !1041)
!1041 = distinct !DILexicalBlock(scope: !1023, file: !2, line: 425, column: 49)
!1042 = !DILocation(line: 426, column: 24, scope: !1041, atomGroup: 10, atomRank: 1)
!1043 = !DILocation(line: 427, column: 25, scope: !1041)
!1044 = !DILocation(line: 428, column: 32, scope: !1041, atomGroup: 12, atomRank: 2)
!1045 = !DILocation(line: 428, column: 18, scope: !1041)
!1046 = !DILocation(line: 428, column: 25, scope: !1041, atomGroup: 12, atomRank: 1)
!1047 = !DILocation(line: 429, column: 21, scope: !1041, atomGroup: 13, atomRank: 1)
!1048 = !DILocation(line: 430, column: 18, scope: !1041)
!1049 = !DILocation(line: 430, column: 22, scope: !1041, atomGroup: 14, atomRank: 1)
!1050 = !DILocation(line: 431, column: 24, scope: !1041, atomGroup: 15, atomRank: 1)
!1051 = !DILocation(line: 432, column: 13, scope: !1041, atomGroup: 16, atomRank: 1)
!1052 = !DILocation(line: 434, column: 20, scope: !1024)
!1053 = !DILocation(line: 434, column: 20, scope: !1024, atomGroup: 17, atomRank: 2)
!1054 = !DILocation(line: 434, column: 20, scope: !1024, atomGroup: 17, atomRank: 1)
!1055 = !DILocation(line: 435, column: 5, scope: !1024)
!1056 = !DILocation(line: 436, column: 10, scope: !983)
!1057 = !DILocation(line: 436, column: 16, scope: !983, atomGroup: 18, atomRank: 1)
!1058 = !DILocation(line: 437, column: 1, scope: !983)
!1059 = !DILocation(line: 437, column: 1, scope: !983, atomGroup: 19, atomRank: 1)
!1060 = distinct !DISubprogram(name: "BtlAiPick_Random", scope: !2, file: !2, line: 442, type: !135, scopeLine: 442, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1061, keyInstructions: true)
!1061 = !{!1062, !1063, !1064}
!1062 = !DILocalVariable(name: "ai", arg: 1, scope: !1060, file: !2, line: 442, type: !137)
!1063 = !DILocalVariable(name: "n", arg: 2, scope: !1060, file: !2, line: 442, type: !26)
!1064 = !DILocalVariable(name: "arg", arg: 3, scope: !1060, file: !2, line: 442, type: !26)
!1065 = !DILocation(line: 0, scope: !1060)
!1066 = !DILocation(line: 443, column: 12, scope: !1060, atomGroup: 1, atomRank: 2)
!1067 = !DILocation(line: 443, column: 5, scope: !1060, atomGroup: 1, atomRank: 1)
!1068 = !DISubprogram(name: "Rand_Range", scope: !1069, file: !1069, line: 17, type: !1070, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1069 = !DIFile(filename: "include/sys/rand.h", directory: "/src")
!1070 = !DISubroutineType(types: !1071)
!1071 = !{!108, !108}
!1072 = distinct !DISubprogram(name: "BtlAiPick_ByArg", scope: !2, file: !2, line: 447, type: !135, scopeLine: 447, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1073, keyInstructions: true)
!1073 = !{!1074, !1075, !1076}
!1074 = !DILocalVariable(name: "ai", arg: 1, scope: !1072, file: !2, line: 447, type: !137)
!1075 = !DILocalVariable(name: "n", arg: 2, scope: !1072, file: !2, line: 447, type: !26)
!1076 = !DILocalVariable(name: "arg", arg: 3, scope: !1072, file: !2, line: 447, type: !26)
!1077 = !DILocation(line: 0, scope: !1072)
!1078 = !DILocation(line: 448, column: 13, scope: !1079, atomGroup: 1, atomRank: 2)
!1079 = distinct !DILexicalBlock(scope: !1072, file: !2, line: 448, column: 9)
!1080 = !DILocation(line: 452, column: 1, scope: !1072, atomGroup: 4, atomRank: 1)
!1081 = distinct !DISubprogram(name: "BtlAiPick_ArgSeconds", scope: !2, file: !2, line: 456, type: !135, scopeLine: 456, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1082, keyInstructions: true)
!1082 = !{!1083, !1084, !1085, !1086, !1087}
!1083 = !DILocalVariable(name: "ai", arg: 1, scope: !1081, file: !2, line: 456, type: !137)
!1084 = !DILocalVariable(name: "n", arg: 2, scope: !1081, file: !2, line: 456, type: !26)
!1085 = !DILocalVariable(name: "arg", arg: 3, scope: !1081, file: !2, line: 456, type: !26)
!1086 = !DILocalVariable(name: "seq", scope: !1081, file: !2, line: 457, type: !92)
!1087 = !DILocalVariable(name: "sel", scope: !1081, file: !2, line: 458, type: !26)
!1088 = !DILocation(line: 0, scope: !1081)
!1089 = !DILocation(line: 457, column: 75, scope: !1081, atomGroup: 1, atomRank: 3)
!1090 = !DILocation(line: 457, column: 39, scope: !1081, atomGroup: 1, atomRank: 2)
!1091 = !DILocation(line: 460, column: 13, scope: !1092, atomGroup: 2, atomRank: 1)
!1092 = distinct !DILexicalBlock(scope: !1081, file: !2, line: 460, column: 9)
!1093 = !DILocation(line: 0, scope: !1092)
!1094 = !DILocation(line: 465, column: 13, scope: !1095, atomGroup: 5, atomRank: 2)
!1095 = distinct !DILexicalBlock(scope: !1081, file: !2, line: 465, column: 9)
!1096 = !DILocation(line: 465, column: 13, scope: !1095, atomGroup: 5, atomRank: 1)
!1097 = !DILocation(line: 0, scope: !1060, inlinedAt: !1098)
!1098 = distinct !DILocation(line: 466, column: 15, scope: !1099)
!1099 = distinct !DILexicalBlock(scope: !1095, file: !2, line: 465, column: 19)
!1100 = !DILocation(line: 443, column: 12, scope: !1060, inlinedAt: !1098, atomGroup: 1, atomRank: 2)
!1101 = !DILocation(line: 467, column: 5, scope: !1099)
!1102 = !DILocation(line: 468, column: 13, scope: !1103, atomGroup: 7, atomRank: 2)
!1103 = distinct !DILexicalBlock(scope: !1081, file: !2, line: 468, column: 9)
!1104 = !DILocation(line: 468, column: 13, scope: !1103, atomGroup: 7, atomRank: 1)
!1105 = !DILocation(line: 471, column: 22, scope: !1081)
!1106 = !DILocation(line: 471, column: 27, scope: !1081, atomGroup: 9, atomRank: 2)
!1107 = !DILocation(line: 471, column: 10, scope: !1081)
!1108 = !DILocation(line: 471, column: 16, scope: !1081, atomGroup: 9, atomRank: 1)
!1109 = !DILocation(line: 472, column: 5, scope: !1081, atomGroup: 10, atomRank: 1)
!1110 = !DILocation(line: 473, column: 1, scope: !1081, atomGroup: 11, atomRank: 1)
!1111 = distinct !DISubprogram(name: "BtlAiPick_ArgFrames", scope: !2, file: !2, line: 479, type: !135, scopeLine: 479, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1112, keyInstructions: true)
!1112 = !{!1113, !1114, !1115, !1116, !1117, !1118, !1119}
!1113 = !DILocalVariable(name: "ai", arg: 1, scope: !1111, file: !2, line: 479, type: !137)
!1114 = !DILocalVariable(name: "n", arg: 2, scope: !1111, file: !2, line: 479, type: !26)
!1115 = !DILocalVariable(name: "arg", arg: 3, scope: !1111, file: !2, line: 479, type: !26)
!1116 = !DILocalVariable(name: "seq", scope: !1111, file: !2, line: 480, type: !92)
!1117 = !DILocalVariable(name: "sel", scope: !1111, file: !2, line: 481, type: !26)
!1118 = !DILocalVariable(name: "t", scope: !1111, file: !2, line: 482, type: !26)
!1119 = !DILocalVariable(name: "roll", scope: !1111, file: !2, line: 483, type: !26)
!1120 = !DILocation(line: 0, scope: !1111)
!1121 = !DILocation(line: 480, column: 75, scope: !1111, atomGroup: 1, atomRank: 3)
!1122 = !DILocation(line: 480, column: 39, scope: !1111, atomGroup: 1, atomRank: 2)
!1123 = !DILocation(line: 485, column: 13, scope: !1124, atomGroup: 2, atomRank: 2)
!1124 = distinct !DILexicalBlock(scope: !1111, file: !2, line: 485, column: 9)
!1125 = !DILocation(line: 485, column: 13, scope: !1124, atomGroup: 2, atomRank: 1)
!1126 = !DILocation(line: 0, scope: !1124)
!1127 = !DILocation(line: 490, column: 13, scope: !1128, atomGroup: 5, atomRank: 1)
!1128 = distinct !DILexicalBlock(scope: !1111, file: !2, line: 490, column: 9)
!1129 = !DILocation(line: 491, column: 29, scope: !1130)
!1130 = distinct !DILexicalBlock(scope: !1128, file: !2, line: 490, column: 18)
!1131 = !DILocation(line: 491, column: 13, scope: !1130)
!1132 = !DILocation(line: 491, column: 35, scope: !1130, atomGroup: 6, atomRank: 2)
!1133 = !DILocation(line: 492, column: 5, scope: !1130)
!1134 = !DILocation(line: 493, column: 17, scope: !1135, atomGroup: 7, atomRank: 2)
!1135 = distinct !DILexicalBlock(scope: !1128, file: !2, line: 492, column: 12)
!1136 = !DILocation(line: 0, scope: !1128)
!1137 = !DILocation(line: 495, column: 12, scope: !1111, atomGroup: 8, atomRank: 2)
!1138 = !DILocation(line: 496, column: 10, scope: !1111)
!1139 = !DILocation(line: 496, column: 16, scope: !1111, atomGroup: 9, atomRank: 1)
!1140 = !DILocation(line: 497, column: 11, scope: !1141, atomGroup: 10, atomRank: 2)
!1141 = distinct !DILexicalBlock(scope: !1111, file: !2, line: 497, column: 9)
!1142 = !DILocation(line: 497, column: 11, scope: !1141, atomGroup: 10, atomRank: 1)
!1143 = !DILocation(line: 500, column: 13, scope: !1144, atomGroup: 12, atomRank: 2)
!1144 = distinct !DILexicalBlock(scope: !1111, file: !2, line: 500, column: 9)
!1145 = !DILocation(line: 500, column: 13, scope: !1144, atomGroup: 12, atomRank: 1)
!1146 = !DILocation(line: 501, column: 18, scope: !1147, atomGroup: 13, atomRank: 2)
!1147 = distinct !DILexicalBlock(scope: !1148, file: !2, line: 501, column: 13)
!1148 = distinct !DILexicalBlock(scope: !1144, file: !2, line: 500, column: 19)
!1149 = !DILocation(line: 501, column: 18, scope: !1147, atomGroup: 13, atomRank: 1)
!1150 = !DILocation(line: 503, column: 25, scope: !1151, atomGroup: 15, atomRank: 2)
!1151 = distinct !DILexicalBlock(scope: !1147, file: !2, line: 503, column: 20)
!1152 = !DILocation(line: 503, column: 25, scope: !1151, atomGroup: 15, atomRank: 1)
!1153 = !DILocation(line: 506, column: 26, scope: !1154, atomGroup: 17, atomRank: 2)
!1154 = distinct !DILexicalBlock(scope: !1151, file: !2, line: 505, column: 16)
!1155 = !DILocation(line: 509, column: 24, scope: !1156, atomGroup: 18, atomRank: 2)
!1156 = distinct !DILexicalBlock(scope: !1111, file: !2, line: 509, column: 9)
!1157 = !DILocation(line: 509, column: 28, scope: !1156, atomGroup: 18, atomRank: 1)
!1158 = !DILocation(line: 0, scope: !1147)
!1159 = !DILocation(line: 443, column: 12, scope: !1060, inlinedAt: !1160, atomGroup: 1, atomRank: 2)
!1160 = distinct !DILocation(line: 510, column: 15, scope: !1161)
!1161 = distinct !DILexicalBlock(scope: !1156, file: !2, line: 509, column: 41)
!1162 = !DILocation(line: 0, scope: !1060, inlinedAt: !1160)
!1163 = !DILocation(line: 511, column: 5, scope: !1161)
!1164 = !DILocation(line: 513, column: 1, scope: !1111, atomGroup: 22, atomRank: 1)
!1165 = distinct !DISubprogram(name: "BtlAiPick_KiTarget", scope: !2, file: !2, line: 518, type: !135, scopeLine: 518, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1166, keyInstructions: true)
!1166 = !{!1167, !1168, !1169, !1170}
!1167 = !DILocalVariable(name: "ai", arg: 1, scope: !1165, file: !2, line: 518, type: !137)
!1168 = !DILocalVariable(name: "n", arg: 2, scope: !1165, file: !2, line: 518, type: !26)
!1169 = !DILocalVariable(name: "arg", arg: 3, scope: !1165, file: !2, line: 518, type: !26)
!1170 = !DILocalVariable(name: "seq", scope: !1165, file: !2, line: 519, type: !92)
!1171 = !DILocation(line: 0, scope: !1165)
!1172 = !DILocation(line: 519, column: 75, scope: !1165, atomGroup: 1, atomRank: 3)
!1173 = !DILocation(line: 519, column: 39, scope: !1165, atomGroup: 1, atomRank: 2)
!1174 = !DILocation(line: 521, column: 5, scope: !1165, atomGroup: 2, atomRank: 1)
!1175 = !DILocation(line: 527, column: 9, scope: !1176, atomGroup: 6, atomRank: 1)
!1176 = distinct !DILexicalBlock(scope: !1165, file: !2, line: 521, column: 18)
!1177 = !DILocation(line: 529, column: 22, scope: !1176)
!1178 = !DILocation(line: 529, column: 22, scope: !1176, atomGroup: 7, atomRank: 2)
!1179 = !DILocation(line: 530, column: 9, scope: !1176, atomGroup: 8, atomRank: 1)
!1180 = !DILocation(line: 532, column: 26, scope: !1176)
!1181 = !DILocation(line: 532, column: 22, scope: !1176, atomGroup: 9, atomRank: 2)
!1182 = !DILocation(line: 533, column: 9, scope: !1176, atomGroup: 10, atomRank: 1)
!1183 = !DILocation(line: 0, scope: !1176)
!1184 = !DILocation(line: 535, column: 5, scope: !1165, atomGroup: 12, atomRank: 1)
!1185 = distinct !DISubprogram(name: "BtlAiPick_SkillCharge", scope: !2, file: !2, line: 541, type: !135, scopeLine: 541, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1186, keyInstructions: true)
!1186 = !{!1187, !1188, !1189, !1190, !1191, !1193}
!1187 = !DILocalVariable(name: "ai", arg: 1, scope: !1185, file: !2, line: 541, type: !137)
!1188 = !DILocalVariable(name: "n", arg: 2, scope: !1185, file: !2, line: 541, type: !26)
!1189 = !DILocalVariable(name: "arg", arg: 3, scope: !1185, file: !2, line: 541, type: !26)
!1190 = !DILocalVariable(name: "seq", scope: !1185, file: !2, line: 542, type: !92)
!1191 = !DILocalVariable(name: "plan", scope: !1185, file: !2, line: 543, type: !1192)
!1192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !257, size: 32)
!1193 = !DILocalVariable(name: "roll", scope: !1185, file: !2, line: 544, type: !26)
!1194 = !DILocation(line: 0, scope: !1185)
!1195 = !DILocation(line: 543, column: 44, scope: !1185, atomGroup: 1, atomRank: 3)
!1196 = !DILocation(line: 543, column: 39, scope: !1185, atomGroup: 1, atomRank: 2)
!1197 = !DILocation(line: 546, column: 48, scope: !1185, atomGroup: 2, atomRank: 3)
!1198 = !DILocation(line: 546, column: 12, scope: !1185, atomGroup: 2, atomRank: 2)
!1199 = !DILocation(line: 547, column: 12, scope: !1185, atomGroup: 3, atomRank: 2)
!1200 = !DILocation(line: 548, column: 15, scope: !1201)
!1201 = distinct !DILexicalBlock(scope: !1185, file: !2, line: 548, column: 9)
!1202 = !DILocation(line: 548, column: 20, scope: !1201, atomGroup: 4, atomRank: 1)
!1203 = !DILocation(line: 554, column: 14, scope: !1204, atomGroup: 8, atomRank: 2)
!1204 = distinct !DILexicalBlock(scope: !1185, file: !2, line: 554, column: 9)
!1205 = !DILocation(line: 554, column: 14, scope: !1204, atomGroup: 8, atomRank: 1)
!1206 = !DILocation(line: 556, column: 21, scope: !1207, atomGroup: 10, atomRank: 2)
!1207 = distinct !DILexicalBlock(scope: !1204, file: !2, line: 556, column: 16)
!1208 = !DILocation(line: 556, column: 21, scope: !1207, atomGroup: 10, atomRank: 1)
!1209 = !DILocation(line: 559, column: 22, scope: !1210, atomGroup: 12, atomRank: 2)
!1210 = distinct !DILexicalBlock(scope: !1207, file: !2, line: 558, column: 12)
!1211 = !DILocation(line: 0, scope: !1204)
!1212 = !DILocation(line: 561, column: 18, scope: !1185, atomGroup: 13, atomRank: 2)
!1213 = !DILocation(line: 561, column: 5, scope: !1185, atomGroup: 13, atomRank: 1)
!1214 = !DILocation(line: 562, column: 1, scope: !1185, atomGroup: 14, atomRank: 1)
!1215 = distinct !DISubprogram(name: "BtlAiPick_LevelDelay", scope: !2, file: !2, line: 568, type: !135, scopeLine: 568, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1216, keyInstructions: true)
!1216 = !{!1217, !1218, !1219, !1220, !1221, !1222, !1223, !1224}
!1217 = !DILocalVariable(name: "ai", arg: 1, scope: !1215, file: !2, line: 568, type: !137)
!1218 = !DILocalVariable(name: "n", arg: 2, scope: !1215, file: !2, line: 568, type: !26)
!1219 = !DILocalVariable(name: "arg", arg: 3, scope: !1215, file: !2, line: 568, type: !26)
!1220 = !DILocalVariable(name: "tbl", scope: !1215, file: !2, line: 569, type: !176)
!1221 = !DILocalVariable(name: "seq", scope: !1215, file: !2, line: 570, type: !92)
!1222 = !DILocalVariable(name: "r", scope: !1215, file: !2, line: 571, type: !119)
!1223 = !DILocalVariable(name: "level", scope: !1215, file: !2, line: 572, type: !26)
!1224 = !DILocalVariable(name: "base", scope: !1215, file: !2, line: 573, type: !119)
!1225 = distinct !DIAssignID()
!1226 = !DILocation(line: 0, scope: !1215)
!1227 = distinct !DIAssignID()
!1228 = !DILocation(line: 570, column: 75, scope: !1215, atomGroup: 2, atomRank: 3)
!1229 = !DILocation(line: 570, column: 39, scope: !1215, atomGroup: 2, atomRank: 2)
!1230 = !DILocation(line: 571, column: 18, scope: !1215)
!1231 = !DILocation(line: 572, column: 21, scope: !1215)
!1232 = !DILocation(line: 572, column: 21, scope: !1215, atomGroup: 4, atomRank: 2)
!1233 = !DILocation(line: 573, column: 26, scope: !1215, atomGroup: 6, atomRank: 2)
!1234 = !DILocation(line: 575, column: 5, scope: !1215, atomGroup: 7, atomRank: 1)
!1235 = !DILocation(line: 573, column: 20, scope: !1215, atomGroup: 6, atomRank: 1)
!1236 = !DILocation(line: 571, column: 13, scope: !1215)
!1237 = !DILocation(line: 571, column: 34, scope: !1215, atomGroup: 3, atomRank: 2)
!1238 = !DILocation(line: 573, column: 16, scope: !1215)
!1239 = !DILocation(line: 573, column: 47, scope: !1215, atomGroup: 5, atomRank: 2)
!1240 = !DILocation(line: 577, column: 34, scope: !1241)
!1241 = distinct !DILexicalBlock(scope: !1215, file: !2, line: 575, column: 18)
!1242 = !DILocation(line: 577, column: 27, scope: !1241, atomGroup: 8, atomRank: 3)
!1243 = !DILocation(line: 577, column: 22, scope: !1241, atomGroup: 8, atomRank: 2)
!1244 = !DILocation(line: 578, column: 9, scope: !1241, atomGroup: 9, atomRank: 1)
!1245 = !DILocation(line: 580, column: 19, scope: !1246, atomGroup: 10, atomRank: 1)
!1246 = distinct !DILexicalBlock(scope: !1241, file: !2, line: 580, column: 13)
!1247 = !DILocation(line: 583, column: 30, scope: !1248)
!1248 = distinct !DILexicalBlock(scope: !1246, file: !2, line: 582, column: 16)
!1249 = !DILocation(line: 583, column: 26, scope: !1248)
!1250 = !DILocation(line: 583, column: 39, scope: !1248)
!1251 = !DILocation(line: 583, column: 55, scope: !1248, atomGroup: 12, atomRank: 3)
!1252 = !DILocation(line: 583, column: 26, scope: !1248, atomGroup: 12, atomRank: 2)
!1253 = !DILocation(line: 0, scope: !1241)
!1254 = !DILocation(line: 587, column: 5, scope: !1215, atomGroup: 15, atomRank: 1)
!1255 = distinct !DISubprogram(name: "BtlAiPick_ComboBranch", scope: !2, file: !2, line: 596, type: !135, scopeLine: 596, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1256, keyInstructions: true)
!1256 = !{!1257, !1258, !1259, !1260, !1261, !1262, !1263, !1264, !1265, !1266, !1267, !1268, !1269}
!1257 = !DILocalVariable(name: "ai", arg: 1, scope: !1255, file: !2, line: 596, type: !137)
!1258 = !DILocalVariable(name: "n", arg: 2, scope: !1255, file: !2, line: 596, type: !26)
!1259 = !DILocalVariable(name: "arg", arg: 3, scope: !1255, file: !2, line: 596, type: !26)
!1260 = !DILocalVariable(name: "roll", scope: !1255, file: !2, line: 597, type: !26)
!1261 = !DILocalVariable(name: "status", scope: !1255, file: !2, line: 598, type: !639)
!1262 = !DILocalVariable(name: "seq", scope: !1255, file: !2, line: 599, type: !92)
!1263 = !DILocalVariable(name: "sum", scope: !1255, file: !2, line: 600, type: !26)
!1264 = !DILocalVariable(name: "prof", scope: !1255, file: !2, line: 601, type: !89)
!1265 = !DILocalVariable(name: "kind", scope: !1255, file: !2, line: 602, type: !26)
!1266 = !DILocalVariable(name: "hi", scope: !1255, file: !2, line: 603, type: !89)
!1267 = !DILocalVariable(name: "lo", scope: !1255, file: !2, line: 604, type: !89)
!1268 = !DILocalVariable(name: "i", scope: !1255, file: !2, line: 605, type: !26)
!1269 = !DILocalVariable(name: "col", scope: !1255, file: !2, line: 606, type: !26)
!1270 = !DILocation(line: 0, scope: !1255)
!1271 = !DILocation(line: 599, column: 75, scope: !1255, atomGroup: 1, atomRank: 3)
!1272 = !DILocation(line: 599, column: 39, scope: !1255, atomGroup: 1, atomRank: 2)
!1273 = !DILocation(line: 608, column: 19, scope: !1255, atomGroup: 3, atomRank: 3)
!1274 = !DILocation(line: 608, column: 14, scope: !1255, atomGroup: 3, atomRank: 2)
!1275 = !DILocation(line: 609, column: 45, scope: !1255)
!1276 = !DILocation(line: 609, column: 53, scope: !1255)
!1277 = !DILocation(line: 609, column: 60, scope: !1255)
!1278 = !DILocation(line: 609, column: 72, scope: !1255)
!1279 = !DILocation(line: 609, column: 12, scope: !1255)
!1280 = !DILocation(line: 609, column: 12, scope: !1255, atomGroup: 4, atomRank: 2)
!1281 = !DILocation(line: 610, column: 12, scope: !1255, atomGroup: 5, atomRank: 2)
!1282 = !DILocation(line: 611, column: 12, scope: !1255, atomGroup: 6, atomRank: 2)
!1283 = !DILocation(line: 612, column: 11, scope: !1284, atomGroup: 7, atomRank: 2)
!1284 = distinct !DILexicalBlock(scope: !1255, file: !2, line: 612, column: 9)
!1285 = !DILocation(line: 612, column: 11, scope: !1284, atomGroup: 7, atomRank: 1)
!1286 = !DILocation(line: 613, column: 20, scope: !1287)
!1287 = distinct !DILexicalBlock(scope: !1284, file: !2, line: 612, column: 17)
!1288 = !DILocation(line: 613, column: 20, scope: !1287, atomGroup: 8, atomRank: 2)
!1289 = !DILocation(line: 614, column: 9, scope: !1287, atomGroup: 9, atomRank: 1)
!1290 = !DILocation(line: 617, column: 15, scope: !1255, atomGroup: 11, atomRank: 2)
!1291 = !DILocation(line: 618, column: 15, scope: !1255, atomGroup: 12, atomRank: 2)
!1292 = !DILocation(line: 619, column: 16, scope: !1255)
!1293 = !DILocation(line: 619, column: 20, scope: !1255, atomGroup: 13, atomRank: 2)
!1294 = !DILocation(line: 621, column: 46, scope: !1295)
!1295 = distinct !DILexicalBlock(scope: !1296, file: !2, line: 620, column: 24)
!1296 = distinct !DILexicalBlock(scope: !1255, file: !2, line: 620, column: 5)
!1297 = !DILocation(line: 621, column: 55, scope: !1295)
!1298 = !DILocalVariable(name: "lo", arg: 2, scope: !1299, file: !2, line: 1587, type: !26)
!1299 = distinct !DISubprogram(name: "BtlAi_ScaleByLevel", scope: !2, file: !2, line: 1587, type: !1300, scopeLine: 1587, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1302, keyInstructions: true)
!1300 = !DISubroutineType(types: !1301)
!1301 = !{!26, !26, !26, !26}
!1302 = !{!1303, !1298, !1304}
!1303 = !DILocalVariable(name: "level", arg: 1, scope: !1299, file: !2, line: 1587, type: !26)
!1304 = !DILocalVariable(name: "hi", arg: 3, scope: !1299, file: !2, line: 1587, type: !26)
!1305 = !DILocation(line: 0, scope: !1299, inlinedAt: !1306)
!1306 = distinct !DILocation(line: 621, column: 16, scope: !1295)
!1307 = !DILocation(line: 1591, column: 32, scope: !1299, inlinedAt: !1306)
!1308 = !DILocation(line: 1591, column: 23, scope: !1299, inlinedAt: !1306)
!1309 = !DILocation(line: 1591, column: 38, scope: !1299, inlinedAt: !1306)
!1310 = !DILocation(line: 1591, column: 54, scope: !1299, inlinedAt: !1306)
!1311 = !DILocation(line: 1591, column: 67, scope: !1299, inlinedAt: !1306)
!1312 = !DILocation(line: 1591, column: 17, scope: !1299, inlinedAt: !1306)
!1313 = !DILocation(line: 621, column: 13, scope: !1295, atomGroup: 16, atomRank: 2)
!1314 = !DILocation(line: 626, column: 18, scope: !1315, atomGroup: 22, atomRank: 2)
!1315 = distinct !DILexicalBlock(scope: !1295, file: !2, line: 626, column: 13)
!1316 = !DILocation(line: 626, column: 18, scope: !1315, atomGroup: 22, atomRank: 1)
!1317 = !DILocation(line: 627, column: 22, scope: !1318, atomGroup: 23, atomRank: 2)
!1318 = distinct !DILexicalBlock(scope: !1319, file: !2, line: 627, column: 17)
!1319 = distinct !DILexicalBlock(scope: !1315, file: !2, line: 626, column: 25)
!1320 = !DILocation(line: 627, column: 27, scope: !1318, atomGroup: 23, atomRank: 1)
!1321 = !DILocation(line: 628, column: 28, scope: !1322)
!1322 = distinct !DILexicalBlock(scope: !1318, file: !2, line: 627, column: 38)
!1323 = !DILocation(line: 628, column: 28, scope: !1322, atomGroup: 25, atomRank: 2)
!1324 = !DILocation(line: 630, column: 24, scope: !1325, atomGroup: 70, atomRank: 1)
!1325 = distinct !DILexicalBlock(scope: !1319, file: !2, line: 630, column: 17)
!1326 = !DILocation(line: 630, column: 36, scope: !1325)
!1327 = !DILocation(line: 630, column: 42, scope: !1325)
!1328 = !DILocation(line: 630, column: 42, scope: !1325, atomGroup: 27, atomRank: 2)
!1329 = !DILocation(line: 630, column: 24, scope: !1325, atomGroup: 27, atomRank: 1)
!1330 = !DILocation(line: 622, column: 12, scope: !1295, atomGroup: 17, atomRank: 2)
!1331 = !DILocation(line: 1591, column: 15, scope: !1299, inlinedAt: !1306, atomGroup: 73, atomRank: 2)
!1332 = !DILocation(line: 621, column: 13, scope: !1295, atomGroup: 74, atomRank: 2)
!1333 = !DILocation(line: 622, column: 12, scope: !1295, atomGroup: 75, atomRank: 2)
!1334 = !DILocation(line: 623, column: 23, scope: !1335, atomGroup: 76, atomRank: 1)
!1335 = distinct !DILexicalBlock(scope: !1295, file: !2, line: 623, column: 13)
!1336 = !DILocation(line: 623, column: 32, scope: !1335)
!1337 = !DILocation(line: 623, column: 38, scope: !1335)
!1338 = !DILocation(line: 623, column: 38, scope: !1335, atomGroup: 77, atomRank: 2)
!1339 = !DILocation(line: 623, column: 47, scope: !1335, atomGroup: 77, atomRank: 1)
!1340 = !DILocation(line: 626, column: 18, scope: !1315, atomGroup: 78, atomRank: 2)
!1341 = !DILocation(line: 626, column: 18, scope: !1315, atomGroup: 78, atomRank: 1)
!1342 = !DILocation(line: 1591, column: 15, scope: !1299, inlinedAt: !1306, atomGroup: 82, atomRank: 2)
!1343 = !DILocation(line: 621, column: 13, scope: !1295, atomGroup: 83, atomRank: 2)
!1344 = !DILocation(line: 626, column: 18, scope: !1315, atomGroup: 87, atomRank: 2)
!1345 = !DILocation(line: 626, column: 18, scope: !1315, atomGroup: 87, atomRank: 1)
!1346 = !DILocation(line: 637, column: 1, scope: !1255, atomGroup: 33, atomRank: 1)
!1347 = !DISubprogram(name: "AiThink_GetBlastStep", scope: !2, file: !2, line: 61, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1348 = !DILocation(line: 0, scope: !1299)
!1349 = !DILocation(line: 1588, column: 15, scope: !1350, atomGroup: 1, atomRank: 1)
!1350 = distinct !DILexicalBlock(scope: !1299, file: !2, line: 1588, column: 9)
!1351 = !DILocation(line: 1591, column: 32, scope: !1299)
!1352 = !DILocation(line: 1591, column: 23, scope: !1299)
!1353 = !DILocation(line: 1591, column: 38, scope: !1299)
!1354 = !DILocation(line: 1591, column: 56, scope: !1299)
!1355 = !DILocation(line: 1591, column: 54, scope: !1299)
!1356 = !DILocation(line: 1591, column: 67, scope: !1299)
!1357 = !DILocation(line: 1591, column: 17, scope: !1299)
!1358 = !DILocation(line: 1591, column: 15, scope: !1299, atomGroup: 3, atomRank: 2)
!1359 = !DILocation(line: 1591, column: 5, scope: !1299, atomGroup: 3, atomRank: 1)
!1360 = distinct !DISubprogram(name: "BtlAiPick_FusionSlot", scope: !2, file: !2, line: 640, type: !135, scopeLine: 640, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1361, keyInstructions: true)
!1361 = !{!1362, !1363, !1364, !1365}
!1362 = !DILocalVariable(name: "ai", arg: 1, scope: !1360, file: !2, line: 640, type: !137)
!1363 = !DILocalVariable(name: "n", arg: 2, scope: !1360, file: !2, line: 640, type: !26)
!1364 = !DILocalVariable(name: "arg", arg: 3, scope: !1360, file: !2, line: 640, type: !26)
!1365 = !DILocalVariable(name: "slot", scope: !1360, file: !2, line: 641, type: !26)
!1366 = !DILocation(line: 0, scope: !1360)
!1367 = !DILocation(line: 641, column: 46, scope: !1360)
!1368 = !DILocation(line: 641, column: 16, scope: !1360, atomGroup: 1, atomRank: 2)
!1369 = !DILocation(line: 643, column: 14, scope: !1370, atomGroup: 2, atomRank: 2)
!1370 = distinct !DILexicalBlock(scope: !1360, file: !2, line: 643, column: 9)
!1371 = !DILocation(line: 643, column: 14, scope: !1370, atomGroup: 2, atomRank: 1)
!1372 = !DILocation(line: 646, column: 5, scope: !1360, atomGroup: 5, atomRank: 1)
!1373 = !DISubprogram(name: "BtlCharApi_PickFusionSlot", scope: !2, file: !2, line: 77, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1374 = distinct !DISubprogram(name: "BtlAiPick_TransformSlot", scope: !2, file: !2, line: 650, type: !135, scopeLine: 650, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1375, keyInstructions: true)
!1375 = !{!1376, !1377, !1378, !1379}
!1376 = !DILocalVariable(name: "ai", arg: 1, scope: !1374, file: !2, line: 650, type: !137)
!1377 = !DILocalVariable(name: "n", arg: 2, scope: !1374, file: !2, line: 650, type: !26)
!1378 = !DILocalVariable(name: "arg", arg: 3, scope: !1374, file: !2, line: 650, type: !26)
!1379 = !DILocalVariable(name: "slot", scope: !1374, file: !2, line: 651, type: !26)
!1380 = !DILocation(line: 0, scope: !1374)
!1381 = !DILocation(line: 651, column: 49, scope: !1374)
!1382 = !DILocation(line: 651, column: 16, scope: !1374, atomGroup: 1, atomRank: 2)
!1383 = !DILocation(line: 653, column: 14, scope: !1384, atomGroup: 2, atomRank: 2)
!1384 = distinct !DILexicalBlock(scope: !1374, file: !2, line: 653, column: 9)
!1385 = !DILocation(line: 653, column: 14, scope: !1384, atomGroup: 2, atomRank: 1)
!1386 = !DILocation(line: 656, column: 5, scope: !1374, atomGroup: 5, atomRank: 1)
!1387 = !DISubprogram(name: "BtlCharApi_PickTransformSlot", scope: !2, file: !2, line: 78, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1388 = distinct !DISubprogram(name: "BtlAiPick_SwitchMember", scope: !2, file: !2, line: 664, type: !135, scopeLine: 664, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1389, keyInstructions: true)
!1389 = !{!1390, !1391, !1392, !1393, !1395, !1396, !1397, !1398, !1399, !1400, !1401, !1402, !1403, !1404, !1405, !1410}
!1390 = !DILocalVariable(name: "ai", arg: 1, scope: !1388, file: !2, line: 664, type: !137)
!1391 = !DILocalVariable(name: "n", arg: 2, scope: !1388, file: !2, line: 664, type: !26)
!1392 = !DILocalVariable(name: "arg", arg: 3, scope: !1388, file: !2, line: 664, type: !26)
!1393 = !DILocalVariable(name: "score", scope: !1388, file: !2, line: 665, type: !1394)
!1394 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 256, elements: !85)
!1395 = !DILocalVariable(name: "member", scope: !1388, file: !2, line: 666, type: !1394)
!1396 = !DILocalVariable(name: "seq", scope: !1388, file: !2, line: 667, type: !92)
!1397 = !DILocalVariable(name: "found", scope: !1388, file: !2, line: 668, type: !26)
!1398 = !DILocalVariable(name: "cur", scope: !1388, file: !2, line: 669, type: !26)
!1399 = !DILocalVariable(name: "roll", scope: !1388, file: !2, line: 670, type: !26)
!1400 = !DILocalVariable(name: "count", scope: !1388, file: !2, line: 671, type: !26)
!1401 = !DILocalVariable(name: "i", scope: !1388, file: !2, line: 672, type: !26)
!1402 = !DILocalVariable(name: "j", scope: !1388, file: !2, line: 673, type: !26)
!1403 = !DILocalVariable(name: "t", scope: !1388, file: !2, line: 674, type: !26)
!1404 = !DILocalVariable(name: "sel", scope: !1388, file: !2, line: 675, type: !26)
!1405 = !DILocalVariable(name: "hp", scope: !1406, file: !2, line: 679, type: !26)
!1406 = distinct !DILexicalBlock(scope: !1407, file: !2, line: 678, column: 75)
!1407 = distinct !DILexicalBlock(scope: !1408, file: !2, line: 678, column: 13)
!1408 = distinct !DILexicalBlock(scope: !1409, file: !2, line: 677, column: 33)
!1409 = distinct !DILexicalBlock(scope: !1388, file: !2, line: 677, column: 5)
!1410 = !DILocalVariable(name: "ki", scope: !1406, file: !2, line: 680, type: !26)
!1411 = distinct !DIAssignID()
!1412 = !DILocation(line: 0, scope: !1388)
!1413 = distinct !DIAssignID()
!1414 = !DILocation(line: 665, column: 5, scope: !1388)
!1415 = !DILocation(line: 666, column: 5, scope: !1388)
!1416 = !DILocation(line: 667, column: 75, scope: !1388, atomGroup: 1, atomRank: 3)
!1417 = !DILocation(line: 667, column: 39, scope: !1388, atomGroup: 1, atomRank: 2)
!1418 = !DILocation(line: 669, column: 46, scope: !1388)
!1419 = !DILocation(line: 669, column: 15, scope: !1388, atomGroup: 3, atomRank: 2)
!1420 = !DILocation(line: 670, column: 16, scope: !1388, atomGroup: 4, atomRank: 2)
!1421 = !DILocation(line: 671, column: 47, scope: !1388)
!1422 = !DILocation(line: 671, column: 17, scope: !1388, atomGroup: 5, atomRank: 2)
!1423 = !DILocation(line: 677, column: 19, scope: !1409, atomGroup: 92, atomRank: 1)
!1424 = !DILocation(line: 677, column: 5, scope: !1388, atomGroup: 93, atomRank: 1)
!1425 = !DILocation(line: 678, column: 17, scope: !1407, atomGroup: 9, atomRank: 2)
!1426 = !DILocation(line: 678, column: 22, scope: !1407, atomGroup: 9, atomRank: 1)
!1427 = !DILocation(line: 678, column: 59, scope: !1407)
!1428 = !DILocation(line: 678, column: 25, scope: !1407)
!1429 = !DILocation(line: 678, column: 69, scope: !1407, atomGroup: 10, atomRank: 2)
!1430 = !DILocation(line: 678, column: 22, scope: !1407, atomGroup: 10, atomRank: 1)
!1431 = !DILocation(line: 679, column: 56, scope: !1406)
!1432 = !DILocation(line: 679, column: 22, scope: !1406, atomGroup: 11, atomRank: 2)
!1433 = !DILocation(line: 0, scope: !1406)
!1434 = !DILocation(line: 680, column: 56, scope: !1406)
!1435 = !DILocation(line: 680, column: 22, scope: !1406, atomGroup: 12, atomRank: 2)
!1436 = !DILocation(line: 682, column: 34, scope: !1406)
!1437 = !DILocation(line: 682, column: 37, scope: !1406)
!1438 = !DILocation(line: 682, column: 28, scope: !1406)
!1439 = !DILocation(line: 682, column: 62, scope: !1406)
!1440 = !DILocation(line: 682, column: 65, scope: !1406)
!1441 = !DILocation(line: 682, column: 56, scope: !1406)
!1442 = !DILocation(line: 682, column: 54, scope: !1406, atomGroup: 13, atomRank: 2)
!1443 = !DILocation(line: 682, column: 13, scope: !1406)
!1444 = !DILocation(line: 682, column: 26, scope: !1406, atomGroup: 13, atomRank: 1)
!1445 = !DILocation(line: 683, column: 13, scope: !1406)
!1446 = !DILocation(line: 683, column: 27, scope: !1406, atomGroup: 14, atomRank: 1)
!1447 = !DILocation(line: 684, column: 18, scope: !1406, atomGroup: 15, atomRank: 2)
!1448 = !DILocation(line: 685, column: 9, scope: !1406)
!1449 = !DILocation(line: 677, column: 29, scope: !1409, atomGroup: 16, atomRank: 2)
!1450 = !DILocation(line: 677, column: 19, scope: !1409, atomGroup: 7, atomRank: 1)
!1451 = !DILocation(line: 677, column: 5, scope: !1388, atomGroup: 8, atomRank: 1)
!1452 = distinct !{!1452, !1453, !1454}
!1453 = !DILocation(line: 677, column: 5, scope: !1388)
!1454 = !DILocation(line: 686, column: 5, scope: !1388)
!1455 = !DILocation(line: 687, column: 15, scope: !1456, atomGroup: 18, atomRank: 2)
!1456 = distinct !DILexicalBlock(scope: !1388, file: !2, line: 687, column: 9)
!1457 = !DILocation(line: 687, column: 15, scope: !1456, atomGroup: 18, atomRank: 1)
!1458 = !DILocation(line: 691, column: 19, scope: !1459, atomGroup: 96, atomRank: 1)
!1459 = distinct !DILexicalBlock(scope: !1388, file: !2, line: 691, column: 5)
!1460 = !DILocation(line: 691, column: 5, scope: !1388, atomGroup: 97, atomRank: 1)
!1461 = !DILocation(line: 691, column: 5, scope: !1388)
!1462 = !DILocation(line: 691, column: 19, scope: !1459, atomGroup: 22, atomRank: 1)
!1463 = !DILocation(line: 688, column: 22, scope: !1464, atomGroup: 19, atomRank: 2)
!1464 = distinct !DILexicalBlock(scope: !1456, file: !2, line: 687, column: 21)
!1465 = !DILocation(line: 688, column: 14, scope: !1464)
!1466 = !DILocation(line: 688, column: 20, scope: !1464, atomGroup: 19, atomRank: 1)
!1467 = !DILocation(line: 689, column: 9, scope: !1464, atomGroup: 20, atomRank: 1)
!1468 = !DILocation(line: 693, column: 17, scope: !1469)
!1469 = distinct !DILexicalBlock(scope: !1470, file: !2, line: 693, column: 17)
!1470 = distinct !DILexicalBlock(scope: !1471, file: !2, line: 692, column: 41)
!1471 = distinct !DILexicalBlock(scope: !1472, file: !2, line: 692, column: 9)
!1472 = distinct !DILexicalBlock(scope: !1459, file: !2, line: 691, column: 37)
!1473 = !DILocation(line: 692, column: 9, scope: !1472, atomGroup: 95, atomRank: 1)
!1474 = !DILocation(line: 693, column: 36, scope: !1469)
!1475 = !DILocation(line: 693, column: 28, scope: !1469)
!1476 = !DILocation(line: 693, column: 26, scope: !1469, atomGroup: 27, atomRank: 2)
!1477 = !DILocation(line: 693, column: 26, scope: !1469, atomGroup: 27, atomRank: 1)
!1478 = !DILocation(line: 695, column: 26, scope: !1479, atomGroup: 29, atomRank: 1)
!1479 = distinct !DILexicalBlock(scope: !1469, file: !2, line: 693, column: 42)
!1480 = !DILocation(line: 696, column: 30, scope: !1479, atomGroup: 30, atomRank: 1)
!1481 = !DILocation(line: 697, column: 21, scope: !1479)
!1482 = !DILocation(line: 697, column: 21, scope: !1479, atomGroup: 31, atomRank: 2)
!1483 = !DILocation(line: 698, column: 29, scope: !1479)
!1484 = !DILocation(line: 698, column: 29, scope: !1479, atomGroup: 32, atomRank: 2)
!1485 = !DILocation(line: 698, column: 27, scope: !1479, atomGroup: 32, atomRank: 1)
!1486 = !DILocation(line: 699, column: 31, scope: !1479, atomGroup: 33, atomRank: 1)
!1487 = !DILocation(line: 700, column: 13, scope: !1479)
!1488 = !DILocation(line: 692, column: 31, scope: !1471, atomGroup: 25, atomRank: 1)
!1489 = !DILocation(line: 692, column: 9, scope: !1472, atomGroup: 26, atomRank: 1)
!1490 = distinct !{!1490, !1491, !1492}
!1491 = !DILocation(line: 692, column: 9, scope: !1472)
!1492 = !DILocation(line: 701, column: 9, scope: !1472)
!1493 = !DILocation(line: 691, column: 33, scope: !1459, atomGroup: 36, atomRank: 2)
!1494 = !DILocation(line: 691, column: 5, scope: !1388, atomGroup: 23, atomRank: 1)
!1495 = distinct !{!1495, !1461, !1496}
!1496 = !DILocation(line: 702, column: 5, scope: !1388)
!1497 = !DILocation(line: 703, column: 5, scope: !1388, atomGroup: 38, atomRank: 1)
!1498 = !DILocation(line: 705, column: 18, scope: !1499, atomGroup: 39, atomRank: 2)
!1499 = distinct !DILexicalBlock(scope: !1500, file: !2, line: 705, column: 13)
!1500 = distinct !DILexicalBlock(scope: !1388, file: !2, line: 703, column: 20)
!1501 = !DILocation(line: 705, column: 18, scope: !1499, atomGroup: 39, atomRank: 1)
!1502 = !DILocation(line: 706, column: 19, scope: !1503, atomGroup: 40, atomRank: 2)
!1503 = distinct !DILexicalBlock(scope: !1499, file: !2, line: 705, column: 24)
!1504 = !DILocation(line: 707, column: 9, scope: !1503)
!1505 = !DILocation(line: 708, column: 19, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1499, file: !2, line: 707, column: 16)
!1507 = !DILocation(line: 708, column: 19, scope: !1506, atomGroup: 41, atomRank: 2)
!1508 = !DILocation(line: 712, column: 18, scope: !1509, atomGroup: 43, atomRank: 2)
!1509 = distinct !DILexicalBlock(scope: !1500, file: !2, line: 712, column: 13)
!1510 = !DILocation(line: 712, column: 18, scope: !1509, atomGroup: 43, atomRank: 1)
!1511 = !DILocation(line: 713, column: 19, scope: !1512, atomGroup: 44, atomRank: 2)
!1512 = distinct !DILexicalBlock(scope: !1509, file: !2, line: 712, column: 24)
!1513 = !DILocation(line: 714, column: 9, scope: !1512)
!1514 = !DILocation(line: 714, column: 25, scope: !1515, atomGroup: 45, atomRank: 2)
!1515 = distinct !DILexicalBlock(scope: !1509, file: !2, line: 714, column: 20)
!1516 = !DILocation(line: 714, column: 25, scope: !1515, atomGroup: 45, atomRank: 1)
!1517 = !DILocation(line: 715, column: 19, scope: !1518)
!1518 = distinct !DILexicalBlock(scope: !1515, file: !2, line: 714, column: 31)
!1519 = !DILocation(line: 715, column: 19, scope: !1518, atomGroup: 46, atomRank: 2)
!1520 = !DILocation(line: 716, column: 9, scope: !1518)
!1521 = !DILocation(line: 717, column: 19, scope: !1522)
!1522 = distinct !DILexicalBlock(scope: !1515, file: !2, line: 716, column: 16)
!1523 = !DILocation(line: 717, column: 19, scope: !1522, atomGroup: 47, atomRank: 2)
!1524 = !DILocation(line: 721, column: 18, scope: !1525, atomGroup: 49, atomRank: 2)
!1525 = distinct !DILexicalBlock(scope: !1500, file: !2, line: 721, column: 13)
!1526 = !DILocation(line: 721, column: 18, scope: !1525, atomGroup: 49, atomRank: 1)
!1527 = !DILocation(line: 722, column: 19, scope: !1528, atomGroup: 50, atomRank: 2)
!1528 = distinct !DILexicalBlock(scope: !1525, file: !2, line: 721, column: 24)
!1529 = !DILocation(line: 723, column: 9, scope: !1528)
!1530 = !DILocation(line: 723, column: 25, scope: !1531, atomGroup: 51, atomRank: 2)
!1531 = distinct !DILexicalBlock(scope: !1525, file: !2, line: 723, column: 20)
!1532 = !DILocation(line: 723, column: 25, scope: !1531, atomGroup: 51, atomRank: 1)
!1533 = !DILocation(line: 724, column: 19, scope: !1534)
!1534 = distinct !DILexicalBlock(scope: !1531, file: !2, line: 723, column: 31)
!1535 = !DILocation(line: 724, column: 19, scope: !1534, atomGroup: 52, atomRank: 2)
!1536 = !DILocation(line: 725, column: 9, scope: !1534)
!1537 = !DILocation(line: 726, column: 19, scope: !1538)
!1538 = distinct !DILexicalBlock(scope: !1531, file: !2, line: 725, column: 16)
!1539 = !DILocation(line: 726, column: 19, scope: !1538, atomGroup: 53, atomRank: 2)
!1540 = !DILocation(line: 0, scope: !1500)
!1541 = !DILocation(line: 733, column: 10, scope: !1388)
!1542 = !DILocation(line: 733, column: 16, scope: !1388, atomGroup: 57, atomRank: 1)
!1543 = !DILocation(line: 0, scope: !1060, inlinedAt: !1544)
!1544 = distinct !DILocation(line: 734, column: 12, scope: !1388)
!1545 = !DILocation(line: 443, column: 12, scope: !1060, inlinedAt: !1544, atomGroup: 1, atomRank: 2)
!1546 = !DILocation(line: 734, column: 5, scope: !1388, atomGroup: 58, atomRank: 1)
!1547 = !DILocation(line: 735, column: 1, scope: !1388)
!1548 = !DILocation(line: 735, column: 1, scope: !1388, atomGroup: 59, atomRank: 1)
!1549 = !DISubprogram(name: "BtlCharApi_GetActiveMember", scope: !2, file: !2, line: 79, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1550 = !DISubprogram(name: "BtlCharApi_GetMemberCount", scope: !2, file: !2, line: 80, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1551 = !DISubprogram(name: "BtlCharApi_GetMemberHpPercent", scope: !2, file: !2, line: 81, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1552 = !DISubprogram(name: "BtlCharApi_GetMemberKiPercent", scope: !2, file: !2, line: 82, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1553 = distinct !DISubprogram(name: "BtlAiPick_DummyMode", scope: !2, file: !2, line: 738, type: !135, scopeLine: 738, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1554, keyInstructions: true)
!1554 = !{!1555, !1556, !1557, !1558}
!1555 = !DILocalVariable(name: "ai", arg: 1, scope: !1553, file: !2, line: 738, type: !137)
!1556 = !DILocalVariable(name: "n", arg: 2, scope: !1553, file: !2, line: 738, type: !26)
!1557 = !DILocalVariable(name: "arg", arg: 3, scope: !1553, file: !2, line: 738, type: !26)
!1558 = !DILocalVariable(name: "level", scope: !1553, file: !2, line: 739, type: !26)
!1559 = !DILocation(line: 0, scope: !1553)
!1560 = !DILocation(line: 739, column: 21, scope: !1553)
!1561 = !DILocation(line: 739, column: 21, scope: !1553, atomGroup: 1, atomRank: 2)
!1562 = !DILocation(line: 741, column: 17, scope: !1563, atomGroup: 2, atomRank: 2)
!1563 = distinct !DILexicalBlock(scope: !1553, file: !2, line: 741, column: 9)
!1564 = !DILocation(line: 741, column: 9, scope: !1563, atomGroup: 2, atomRank: 1)
!1565 = !DILocation(line: 745, column: 1, scope: !1553, atomGroup: 5, atomRank: 1)
!1566 = distinct !DISubprogram(name: "BtlAiPick_PromptButton", scope: !2, file: !2, line: 749, type: !135, scopeLine: 749, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1567, keyInstructions: true)
!1567 = !{!1568, !1569, !1570, !1571}
!1568 = !DILocalVariable(name: "ai", arg: 1, scope: !1566, file: !2, line: 749, type: !137)
!1569 = !DILocalVariable(name: "n", arg: 2, scope: !1566, file: !2, line: 749, type: !26)
!1570 = !DILocalVariable(name: "arg", arg: 3, scope: !1566, file: !2, line: 749, type: !26)
!1571 = !DILocalVariable(name: "prompt", scope: !1566, file: !2, line: 750, type: !26)
!1572 = !DILocation(line: 0, scope: !1566)
!1573 = !DILocation(line: 750, column: 50, scope: !1566)
!1574 = !DILocation(line: 750, column: 18, scope: !1566, atomGroup: 1, atomRank: 2)
!1575 = !DILocation(line: 752, column: 16, scope: !1576)
!1576 = distinct !DILexicalBlock(scope: !1566, file: !2, line: 752, column: 9)
!1577 = !DILocation(line: 752, column: 16, scope: !1576, atomGroup: 2, atomRank: 2)
!1578 = !DILocation(line: 752, column: 16, scope: !1576, atomGroup: 2, atomRank: 1)
!1579 = !DILocation(line: 755, column: 16, scope: !1580)
!1580 = distinct !DILexicalBlock(scope: !1566, file: !2, line: 755, column: 9)
!1581 = !DILocation(line: 755, column: 16, scope: !1580, atomGroup: 4, atomRank: 2)
!1582 = !DILocation(line: 755, column: 16, scope: !1580, atomGroup: 4, atomRank: 1)
!1583 = !DILocation(line: 758, column: 16, scope: !1584)
!1584 = distinct !DILexicalBlock(scope: !1566, file: !2, line: 758, column: 9)
!1585 = !DILocation(line: 758, column: 16, scope: !1584, atomGroup: 6, atomRank: 2)
!1586 = !DILocation(line: 758, column: 16, scope: !1584, atomGroup: 6, atomRank: 1)
!1587 = !DILocation(line: 761, column: 16, scope: !1588)
!1588 = distinct !DILexicalBlock(scope: !1566, file: !2, line: 761, column: 9)
!1589 = !DILocation(line: 761, column: 16, scope: !1588, atomGroup: 8, atomRank: 2)
!1590 = !DILocation(line: 761, column: 16, scope: !1588, atomGroup: 8, atomRank: 1)
!1591 = !DILocation(line: 764, column: 16, scope: !1592)
!1592 = distinct !DILexicalBlock(scope: !1566, file: !2, line: 764, column: 9)
!1593 = !DILocation(line: 764, column: 16, scope: !1592, atomGroup: 10, atomRank: 2)
!1594 = !DILocation(line: 768, column: 1, scope: !1566, atomGroup: 13, atomRank: 1)
!1595 = !DISubprogram(name: "BtlCharApi_GetPromptButtons", scope: !297, file: !297, line: 64, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1596 = distinct !DISubprogram(name: "BtlAiPick_GuardMode", scope: !2, file: !2, line: 772, type: !135, scopeLine: 772, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1597, keyInstructions: true)
!1597 = !{!1598, !1599, !1600, !1601}
!1598 = !DILocalVariable(name: "ai", arg: 1, scope: !1596, file: !2, line: 772, type: !137)
!1599 = !DILocalVariable(name: "n", arg: 2, scope: !1596, file: !2, line: 772, type: !26)
!1600 = !DILocalVariable(name: "arg", arg: 3, scope: !1596, file: !2, line: 772, type: !26)
!1601 = !DILocalVariable(name: "seq", scope: !1596, file: !2, line: 773, type: !92)
!1602 = !DILocation(line: 0, scope: !1596)
!1603 = !DILocation(line: 775, column: 5, scope: !1596, atomGroup: 2, atomRank: 1)
!1604 = !DILocation(line: 773, column: 75, scope: !1596, atomGroup: 1, atomRank: 3)
!1605 = !DILocation(line: 773, column: 39, scope: !1596, atomGroup: 1, atomRank: 2)
!1606 = !DILocation(line: 0, scope: !1607)
!1607 = distinct !DILexicalBlock(scope: !1596, file: !2, line: 775, column: 18)
!1608 = !DILocation(line: 787, column: 1, scope: !1596, atomGroup: 10, atomRank: 1)
!1609 = distinct !DISubprogram(name: "BtlAiPick_Direction", scope: !2, file: !2, line: 796, type: !135, scopeLine: 796, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1610, keyInstructions: true)
!1610 = !{!1611, !1612, !1613, !1614, !1615, !1616, !1617, !1618, !1619, !1620, !1621, !1622, !1623, !1624, !1625, !1626, !1627, !1628}
!1611 = !DILocalVariable(name: "ai", arg: 1, scope: !1609, file: !2, line: 796, type: !137)
!1612 = !DILocalVariable(name: "n", arg: 2, scope: !1609, file: !2, line: 796, type: !26)
!1613 = !DILocalVariable(name: "arg", arg: 3, scope: !1609, file: !2, line: 796, type: !26)
!1614 = !DILocalVariable(name: "pos", scope: !1609, file: !2, line: 797, type: !205)
!1615 = !DILocalVariable(name: "rot", scope: !1609, file: !2, line: 798, type: !205)
!1616 = !DILocalVariable(name: "dir", scope: !1609, file: !2, line: 799, type: !205)
!1617 = !DILocalVariable(name: "probe", scope: !1609, file: !2, line: 800, type: !205)
!1618 = !DILocalVariable(name: "seq", scope: !1609, file: !2, line: 801, type: !92)
!1619 = !DILocalVariable(name: "sel", scope: !1609, file: !2, line: 802, type: !26)
!1620 = !DILocalVariable(name: "sum", scope: !1609, file: !2, line: 803, type: !26)
!1621 = !DILocalVariable(name: "special", scope: !1609, file: !2, line: 804, type: !26)
!1622 = !DILocalVariable(name: "best", scope: !1609, file: !2, line: 805, type: !26)
!1623 = !DILocalVariable(name: "roll", scope: !1609, file: !2, line: 806, type: !26)
!1624 = !DILocalVariable(name: "i", scope: !1609, file: !2, line: 807, type: !26)
!1625 = !DILocalVariable(name: "range", scope: !1609, file: !2, line: 808, type: !26)
!1626 = !DILocalVariable(name: "radius", scope: !1609, file: !2, line: 809, type: !119)
!1627 = !DILocalVariable(name: "far", scope: !1609, file: !2, line: 810, type: !119)
!1628 = !DILocalVariable(name: "len", scope: !1609, file: !2, line: 811, type: !119)
!1629 = distinct !DIAssignID()
!1630 = !DILocation(line: 0, scope: !1609)
!1631 = distinct !DIAssignID()
!1632 = distinct !DIAssignID()
!1633 = distinct !DIAssignID()
!1634 = !DILocation(line: 797, column: 5, scope: !1609)
!1635 = !DILocation(line: 798, column: 5, scope: !1609)
!1636 = !DILocation(line: 799, column: 5, scope: !1609)
!1637 = !DILocation(line: 800, column: 5, scope: !1609)
!1638 = !DILocation(line: 801, column: 75, scope: !1609, atomGroup: 1, atomRank: 3)
!1639 = !DILocation(line: 801, column: 39, scope: !1609, atomGroup: 1, atomRank: 2)
!1640 = !DILocation(line: 802, column: 15, scope: !1609, atomGroup: 3, atomRank: 1)
!1641 = !DILocation(line: 802, scope: !1609)
!1642 = !DILocation(line: 804, column: 19, scope: !1609, atomGroup: 5, atomRank: 2)
!1643 = !DILocation(line: 813, column: 11, scope: !1644, atomGroup: 6, atomRank: 2)
!1644 = distinct !DILexicalBlock(scope: !1609, file: !2, line: 813, column: 9)
!1645 = !DILocation(line: 813, column: 11, scope: !1644, atomGroup: 6, atomRank: 1)
!1646 = !DILocation(line: 816, column: 11, scope: !1647, atomGroup: 8, atomRank: 2)
!1647 = distinct !DILexicalBlock(scope: !1609, file: !2, line: 816, column: 9)
!1648 = !DILocation(line: 816, column: 16, scope: !1647, atomGroup: 8, atomRank: 1)
!1649 = !DILocation(line: 818, column: 18, scope: !1650, atomGroup: 11, atomRank: 2)
!1650 = distinct !DILexicalBlock(scope: !1647, file: !2, line: 816, column: 27)
!1651 = !DILocation(line: 819, column: 19, scope: !1650, atomGroup: 12, atomRank: 2)
!1652 = !DILocation(line: 820, column: 31, scope: !1650)
!1653 = !DILocation(line: 820, column: 9, scope: !1650)
!1654 = !DILocation(line: 821, column: 15, scope: !1650, atomGroup: 13, atomRank: 2)
!1655 = !DILocation(line: 823, column: 20, scope: !1656)
!1656 = distinct !DILexicalBlock(scope: !1650, file: !2, line: 823, column: 13)
!1657 = !DILocation(line: 823, column: 36, scope: !1656, atomGroup: 15, atomRank: 2)
!1658 = !DILocation(line: 823, column: 42, scope: !1656, atomGroup: 15, atomRank: 1)
!1659 = !DILocation(line: 824, column: 35, scope: !1660)
!1660 = distinct !DILexicalBlock(scope: !1656, file: !2, line: 823, column: 59)
!1661 = !DILocation(line: 824, column: 13, scope: !1660)
!1662 = !DILocation(line: 825, column: 35, scope: !1660)
!1663 = !DILocation(line: 825, column: 21, scope: !1660, atomGroup: 17, atomRank: 2)
!1664 = !DILocation(line: 825, column: 19, scope: !1660, atomGroup: 17, atomRank: 1)
!1665 = distinct !DIAssignID()
!1666 = !DILocation(line: 826, column: 17, scope: !1660)
!1667 = !DILocation(line: 826, column: 19, scope: !1660, atomGroup: 18, atomRank: 1)
!1668 = distinct !DIAssignID()
!1669 = !DILocation(line: 827, column: 35, scope: !1660)
!1670 = !DILocation(line: 827, column: 21, scope: !1660, atomGroup: 19, atomRank: 2)
!1671 = !DILocation(line: 827, column: 17, scope: !1660)
!1672 = !DILocation(line: 827, column: 19, scope: !1660, atomGroup: 19, atomRank: 1)
!1673 = distinct !DIAssignID()
!1674 = !DILocation(line: 828, column: 17, scope: !1660)
!1675 = !DILocation(line: 828, column: 19, scope: !1660, atomGroup: 20, atomRank: 1)
!1676 = distinct !DIAssignID()
!1677 = !DILocation(line: 829, column: 13, scope: !1660)
!1678 = !DILocation(line: 830, column: 13, scope: !1660)
!1679 = !DILocation(line: 831, column: 17, scope: !1680)
!1680 = distinct !DILexicalBlock(scope: !1681, file: !2, line: 830, column: 37)
!1681 = distinct !DILexicalBlock(scope: !1660, file: !2, line: 830, column: 13)
!1682 = !DILocation(line: 832, column: 17, scope: !1680)
!1683 = !DILocation(line: 833, column: 23, scope: !1680, atomGroup: 24, atomRank: 2)
!1684 = !DILocation(line: 834, column: 25, scope: !1685, atomGroup: 25, atomRank: 2)
!1685 = distinct !DILexicalBlock(scope: !1680, file: !2, line: 834, column: 21)
!1686 = !DILocation(line: 834, column: 25, scope: !1685, atomGroup: 25, atomRank: 1)
!1687 = !DILocation(line: 838, column: 17, scope: !1680)
!1688 = !DILocation(line: 830, column: 33, scope: !1681, atomGroup: 28, atomRank: 2)
!1689 = !DILocation(line: 830, column: 27, scope: !1681, atomGroup: 22, atomRank: 1)
!1690 = !DILocation(line: 830, column: 13, scope: !1660, atomGroup: 23, atomRank: 1)
!1691 = distinct !{!1691, !1678, !1692}
!1692 = !DILocation(line: 839, column: 13, scope: !1660)
!1693 = !DILocation(line: 840, column: 21, scope: !1660, atomGroup: 30, atomRank: 2)
!1694 = !DILocation(line: 841, column: 9, scope: !1660)
!1695 = !DILocation(line: 817, column: 14, scope: !1650, atomGroup: 10, atomRank: 1)
!1696 = !DILocation(line: 0, scope: !1650)
!1697 = !DILocation(line: 842, column: 16, scope: !1650, atomGroup: 31, atomRank: 2)
!1698 = !DILocation(line: 843, column: 9, scope: !1650, atomGroup: 103, atomRank: 1)
!1699 = !DILocation(line: 844, column: 19, scope: !1700, atomGroup: 35, atomRank: 1)
!1700 = distinct !DILexicalBlock(scope: !1701, file: !2, line: 844, column: 17)
!1701 = distinct !DILexicalBlock(scope: !1702, file: !2, line: 843, column: 33)
!1702 = distinct !DILexicalBlock(scope: !1650, file: !2, line: 843, column: 9)
!1703 = !DILocation(line: 845, column: 32, scope: !1704, atomGroup: 36, atomRank: 1)
!1704 = distinct !DILexicalBlock(scope: !1705, file: !2, line: 845, column: 21)
!1705 = distinct !DILexicalBlock(scope: !1700, file: !2, line: 844, column: 25)
!1706 = !DILocation(line: 845, column: 41, scope: !1704, atomGroup: 37, atomRank: 2)
!1707 = !DILocation(line: 845, column: 46, scope: !1704, atomGroup: 37, atomRank: 1)
!1708 = !DILocation(line: 851, column: 26, scope: !1709, atomGroup: 42, atomRank: 2)
!1709 = distinct !DILexicalBlock(scope: !1710, file: !2, line: 851, column: 21)
!1710 = distinct !DILexicalBlock(scope: !1700, file: !2, line: 850, column: 20)
!1711 = !DILocation(line: 0, scope: !1700)
!1712 = !DILocation(line: 857, column: 22, scope: !1713, atomGroup: 45, atomRank: 2)
!1713 = distinct !DILexicalBlock(scope: !1701, file: !2, line: 857, column: 17)
!1714 = !DILocation(line: 857, column: 22, scope: !1713, atomGroup: 45, atomRank: 1)
!1715 = !DILocation(line: 843, column: 29, scope: !1702, atomGroup: 48, atomRank: 2)
!1716 = !DILocation(line: 843, column: 23, scope: !1702, atomGroup: 33, atomRank: 1)
!1717 = !DILocation(line: 843, column: 9, scope: !1650, atomGroup: 34, atomRank: 1)
!1718 = distinct !{!1718, !1719, !1720}
!1719 = !DILocation(line: 843, column: 9, scope: !1650)
!1720 = !DILocation(line: 861, column: 9, scope: !1650)
!1721 = !DILocation(line: 863, column: 13, scope: !1722, atomGroup: 50, atomRank: 2)
!1722 = distinct !DILexicalBlock(scope: !1609, file: !2, line: 863, column: 9)
!1723 = !DILocation(line: 863, column: 13, scope: !1722, atomGroup: 50, atomRank: 1)
!1724 = !DILocation(line: 866, column: 22, scope: !1609)
!1725 = !DILocation(line: 866, column: 27, scope: !1609, atomGroup: 52, atomRank: 2)
!1726 = !DILocation(line: 866, column: 10, scope: !1609)
!1727 = !DILocation(line: 866, column: 16, scope: !1609, atomGroup: 52, atomRank: 1)
!1728 = !DILocation(line: 867, column: 5, scope: !1609, atomGroup: 53, atomRank: 1)
!1729 = !DILocation(line: 868, column: 1, scope: !1609)
!1730 = !DILocation(line: 868, column: 1, scope: !1609, atomGroup: 54, atomRank: 1)
!1731 = !DISubprogram(name: "BtlStage_GetInnerRadius", scope: !2, file: !2, line: 65, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1732 = !DISubprogram(name: "Vec3_Length", scope: !2, file: !2, line: 89, type: !1733, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1733 = !DISubroutineType(types: !1734)
!1734 = !{!119, !431}
!1735 = !DISubprogram(name: "BtlCharApi_GetRot", scope: !2, file: !2, line: 67, type: !429, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1736 = !DISubprogram(name: "Port_sinf", scope: !2, file: !2, line: 96, type: !1737, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1737 = !DISubroutineType(types: !1738)
!1738 = !{!120, !119}
!1739 = !DISubprogram(name: "Port_cosf", scope: !2, file: !2, line: 97, type: !1737, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1740 = !DISubprogram(name: "Vec3_Normalize", scope: !2, file: !2, line: 90, type: !1741, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1741 = !DISubroutineType(types: !1742)
!1742 = !{null, !431, !431}
!1743 = !DISubprogram(name: "Vec3_Scale", scope: !2, file: !2, line: 91, type: !1744, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1744 = !DISubroutineType(types: !1745)
!1745 = !{null, !431, !431, !119}
!1746 = !DISubprogram(name: "Vec3_Add", scope: !2, file: !2, line: 92, type: !1747, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1747 = !DISubroutineType(types: !1748)
!1748 = !{null, !431, !431, !431}
!1749 = !DISubprogram(name: "Vec3_RotateY", scope: !2, file: !2, line: 95, type: !1744, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1750 = distinct !DISubprogram(name: "BtlAiPick_SetTimer", scope: !2, file: !2, line: 871, type: !135, scopeLine: 871, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1751, keyInstructions: true)
!1751 = !{!1752, !1753, !1754}
!1752 = !DILocalVariable(name: "ai", arg: 1, scope: !1750, file: !2, line: 871, type: !137)
!1753 = !DILocalVariable(name: "n", arg: 2, scope: !1750, file: !2, line: 871, type: !26)
!1754 = !DILocalVariable(name: "arg", arg: 3, scope: !1750, file: !2, line: 871, type: !26)
!1755 = !DILocation(line: 0, scope: !1750)
!1756 = !DILocation(line: 872, column: 13, scope: !1750)
!1757 = !DILocation(line: 872, column: 19, scope: !1750, atomGroup: 1, atomRank: 1)
!1758 = !DILocation(line: 873, column: 5, scope: !1750, atomGroup: 2, atomRank: 1)
!1759 = distinct !DISubprogram(name: "BtlAiStep_ReachClass", scope: !2, file: !2, line: 881, type: !293, scopeLine: 881, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1760, keyInstructions: true)
!1760 = !{!1761, !1762, !1763, !1764, !1765, !1766, !1767, !1768, !1769}
!1761 = !DILocalVariable(name: "ai", arg: 1, scope: !1759, file: !2, line: 881, type: !137)
!1762 = !DILocalVariable(name: "seq", scope: !1759, file: !2, line: 882, type: !92)
!1763 = !DILocalVariable(name: "top", scope: !1759, file: !2, line: 883, type: !133)
!1764 = !DILocalVariable(name: "act", scope: !1759, file: !2, line: 884, type: !32)
!1765 = !DILocalVariable(name: "body", scope: !1759, file: !2, line: 885, type: !329)
!1766 = !DILocalVariable(name: "step", scope: !1759, file: !2, line: 886, type: !39)
!1767 = !DILocalVariable(name: "state", scope: !1759, file: !2, line: 887, type: !26)
!1768 = !DILocalVariable(name: "cls", scope: !1759, file: !2, line: 888, type: !44)
!1769 = !DILocalVariable(name: "flags", scope: !1759, file: !2, line: 889, type: !49)
!1770 = !DILocation(line: 0, scope: !1759)
!1771 = !DILocation(line: 882, column: 75, scope: !1759, atomGroup: 1, atomRank: 3)
!1772 = !DILocation(line: 882, column: 39, scope: !1759, atomGroup: 1, atomRank: 2)
!1773 = !DILocation(line: 883, column: 117, scope: !1759)
!1774 = !DILocation(line: 883, column: 123, scope: !1759)
!1775 = !DILocation(line: 883, column: 44, scope: !1759)
!1776 = !DILocation(line: 883, column: 44, scope: !1759, atomGroup: 2, atomRank: 2)
!1777 = !DILocation(line: 884, column: 78, scope: !1759)
!1778 = !DILocation(line: 884, column: 86, scope: !1759)
!1779 = !DILocation(line: 884, column: 93, scope: !1759)
!1780 = !DILocation(line: 884, column: 93, scope: !1759, atomGroup: 3, atomRank: 2)
!1781 = !DILocation(line: 885, column: 48, scope: !1759, atomGroup: 4, atomRank: 2)
!1782 = !DILocation(line: 886, column: 48, scope: !1759)
!1783 = !DILocation(line: 886, column: 71, scope: !1759)
!1784 = !DILocation(line: 886, column: 54, scope: !1759)
!1785 = !DILocation(line: 886, column: 43, scope: !1759, atomGroup: 5, atomRank: 2)
!1786 = !DILocation(line: 887, column: 42, scope: !1759)
!1787 = !DILocation(line: 887, column: 17, scope: !1759, atomGroup: 6, atomRank: 2)
!1788 = !DILocation(line: 889, column: 22, scope: !1759)
!1789 = !DILocation(line: 889, column: 16, scope: !1759)
!1790 = !DILocation(line: 889, column: 16, scope: !1759, atomGroup: 8, atomRank: 2)
!1791 = !DILocation(line: 891, column: 15, scope: !1792)
!1792 = distinct !DILexicalBlock(scope: !1759, file: !2, line: 891, column: 9)
!1793 = !DILocation(line: 891, column: 19, scope: !1792, atomGroup: 9, atomRank: 2)
!1794 = !DILocation(line: 891, column: 19, scope: !1792, atomGroup: 9, atomRank: 1)
!1795 = !DILocation(line: 888, column: 20, scope: !1759)
!1796 = !DILocation(line: 888, column: 14, scope: !1759)
!1797 = !DILocation(line: 888, column: 14, scope: !1759, atomGroup: 7, atomRank: 2)
!1798 = !DILocation(line: 894, column: 14, scope: !1799)
!1799 = distinct !DILexicalBlock(scope: !1759, file: !2, line: 894, column: 9)
!1800 = !DILocation(line: 894, column: 25, scope: !1799, atomGroup: 11, atomRank: 2)
!1801 = !DILocation(line: 894, column: 34, scope: !1799, atomGroup: 11, atomRank: 1)
!1802 = !DILocation(line: 897, column: 14, scope: !1803)
!1803 = distinct !DILexicalBlock(scope: !1759, file: !2, line: 897, column: 9)
!1804 = !DILocation(line: 897, column: 17, scope: !1803, atomGroup: 14, atomRank: 2)
!1805 = !DILocation(line: 897, column: 25, scope: !1803, atomGroup: 14, atomRank: 1)
!1806 = !DILocation(line: 897, column: 34, scope: !1803)
!1807 = !DILocation(line: 897, column: 40, scope: !1803)
!1808 = !DILocation(line: 897, column: 40, scope: !1803, atomGroup: 15, atomRank: 2)
!1809 = !DILocation(line: 897, column: 25, scope: !1803, atomGroup: 15, atomRank: 1)
!1810 = !DILocation(line: 900, column: 15, scope: !1811)
!1811 = distinct !DILexicalBlock(scope: !1759, file: !2, line: 900, column: 9)
!1812 = !DILocation(line: 900, column: 15, scope: !1811, atomGroup: 17, atomRank: 2)
!1813 = !DILocation(line: 900, column: 15, scope: !1811, atomGroup: 17, atomRank: 1)
!1814 = !DILocation(line: 903, column: 23, scope: !1759)
!1815 = !DILocation(line: 903, column: 13, scope: !1759, atomGroup: 19, atomRank: 2)
!1816 = !DILocation(line: 904, column: 25, scope: !1759)
!1817 = !DILocation(line: 904, column: 16, scope: !1759, atomGroup: 20, atomRank: 3)
!1818 = !DILocation(line: 904, column: 16, scope: !1759, atomGroup: 20, atomRank: 2)
!1819 = !DILocation(line: 904, column: 5, scope: !1759, atomGroup: 20, atomRank: 1)
!1820 = !DILocation(line: 905, column: 1, scope: !1759, atomGroup: 21, atomRank: 1)
!1821 = distinct !DISubprogram(name: "BtlAiStep_ChargeKi", scope: !2, file: !2, line: 911, type: !293, scopeLine: 911, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1822, keyInstructions: true)
!1822 = !{!1823, !1824, !1825, !1826}
!1823 = !DILocalVariable(name: "ai", arg: 1, scope: !1821, file: !2, line: 911, type: !137)
!1824 = !DILocalVariable(name: "seq", scope: !1821, file: !2, line: 912, type: !92)
!1825 = !DILocalVariable(name: "ki", scope: !1821, file: !2, line: 913, type: !26)
!1826 = !DILocalVariable(name: "want", scope: !1821, file: !2, line: 914, type: !26)
!1827 = !DILocation(line: 0, scope: !1821)
!1828 = !DILocation(line: 912, column: 75, scope: !1821, atomGroup: 1, atomRank: 3)
!1829 = !DILocation(line: 912, column: 39, scope: !1821, atomGroup: 1, atomRank: 2)
!1830 = !DILocation(line: 913, column: 32, scope: !1821)
!1831 = !DILocation(line: 913, column: 14, scope: !1821, atomGroup: 2, atomRank: 2)
!1832 = !DILocation(line: 914, column: 26, scope: !1821)
!1833 = !DILocation(line: 914, column: 16, scope: !1821)
!1834 = !DILocation(line: 914, column: 32, scope: !1821)
!1835 = !DILocation(line: 914, column: 48, scope: !1821, atomGroup: 3, atomRank: 3)
!1836 = !DILocation(line: 914, column: 16, scope: !1821, atomGroup: 3, atomRank: 2)
!1837 = !DILocation(line: 916, column: 38, scope: !1838)
!1838 = distinct !DILexicalBlock(scope: !1821, file: !2, line: 916, column: 9)
!1839 = !DILocation(line: 916, column: 46, scope: !1838)
!1840 = !DILocation(line: 916, column: 68, scope: !1838)
!1841 = !DILocation(line: 916, column: 52, scope: !1838)
!1842 = !DILocation(line: 916, column: 37, scope: !1838)
!1843 = !DILocation(line: 916, column: 9, scope: !1838)
!1844 = !DILocation(line: 916, column: 78, scope: !1838, atomGroup: 4, atomRank: 2)
!1845 = !DILocation(line: 916, column: 78, scope: !1838, atomGroup: 4, atomRank: 1)
!1846 = !DILocation(line: 919, column: 14, scope: !1847)
!1847 = distinct !DILexicalBlock(scope: !1821, file: !2, line: 919, column: 9)
!1848 = !DILocation(line: 919, column: 20, scope: !1847, atomGroup: 6, atomRank: 2)
!1849 = !DILocation(line: 919, column: 20, scope: !1847, atomGroup: 6, atomRank: 1)
!1850 = !DILocation(line: 920, column: 37, scope: !1851)
!1851 = distinct !DILexicalBlock(scope: !1852, file: !2, line: 920, column: 13)
!1852 = distinct !DILexicalBlock(scope: !1847, file: !2, line: 919, column: 28)
!1853 = !DILocation(line: 920, column: 13, scope: !1851)
!1854 = !DILocation(line: 920, column: 44, scope: !1851, atomGroup: 7, atomRank: 2)
!1855 = !DILocation(line: 920, column: 44, scope: !1851, atomGroup: 7, atomRank: 1)
!1856 = !DILocation(line: 923, column: 21, scope: !1857, atomGroup: 9, atomRank: 2)
!1857 = distinct !DILexicalBlock(scope: !1847, file: !2, line: 923, column: 16)
!1858 = !DILocation(line: 923, column: 16, scope: !1857, atomGroup: 9, atomRank: 1)
!1859 = !DILocation(line: 926, column: 5, scope: !1821, atomGroup: 11, atomRank: 1)
!1860 = !DILocation(line: 927, column: 1, scope: !1821, atomGroup: 12, atomRank: 1)
!1861 = !DISubprogram(name: "BtlSide_GetKi", scope: !297, file: !297, line: 70, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1862 = !DISubprogram(name: "BtlAiSense_IsBehindOpponent", scope: !2, file: !2, line: 59, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1863 = distinct !DISubprogram(name: "BtlAiStep_UntilBlocked", scope: !2, file: !2, line: 931, type: !293, scopeLine: 931, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1864, keyInstructions: true)
!1864 = !{!1865, !1866, !1867, !1868, !1869, !1870}
!1865 = !DILocalVariable(name: "ai", arg: 1, scope: !1863, file: !2, line: 931, type: !137)
!1866 = !DILocalVariable(name: "seq", scope: !1863, file: !2, line: 932, type: !92)
!1867 = !DILocalVariable(name: "act", scope: !1863, file: !2, line: 933, type: !32)
!1868 = !DILocalVariable(name: "blocked", scope: !1863, file: !2, line: 934, type: !26)
!1869 = !DILocalVariable(name: "cls", scope: !1863, file: !2, line: 935, type: !44)
!1870 = !DILocalVariable(name: "flag", scope: !1863, file: !2, line: 936, type: !246)
!1871 = !DILocation(line: 0, scope: !1863)
!1872 = !DILocation(line: 933, column: 78, scope: !1863)
!1873 = !DILocation(line: 933, column: 86, scope: !1863)
!1874 = !DILocation(line: 933, column: 93, scope: !1863)
!1875 = !DILocation(line: 933, column: 93, scope: !1863, atomGroup: 2, atomRank: 2)
!1876 = !DILocation(line: 934, column: 54, scope: !1863)
!1877 = !DILocation(line: 934, column: 19, scope: !1863, atomGroup: 3, atomRank: 2)
!1878 = !DILocation(line: 935, column: 24, scope: !1863)
!1879 = !DILocation(line: 935, column: 60, scope: !1863)
!1880 = !DILocation(line: 935, column: 35, scope: !1863)
!1881 = !DILocation(line: 935, column: 14, scope: !1863)
!1882 = !DILocation(line: 935, column: 14, scope: !1863, atomGroup: 4, atomRank: 2)
!1883 = !DILocation(line: 936, column: 42, scope: !1863)
!1884 = !DILocation(line: 936, column: 16, scope: !1863)
!1885 = !DILocation(line: 938, column: 13, scope: !1886, atomGroup: 6, atomRank: 2)
!1886 = distinct !DILexicalBlock(scope: !1863, file: !2, line: 938, column: 9)
!1887 = !DILocation(line: 938, column: 13, scope: !1886, atomGroup: 6, atomRank: 1)
!1888 = !DILocation(line: 936, column: 49, scope: !1863, atomGroup: 5, atomRank: 2)
!1889 = !DILocation(line: 932, column: 75, scope: !1863, atomGroup: 1, atomRank: 3)
!1890 = !DILocation(line: 932, column: 39, scope: !1863, atomGroup: 1, atomRank: 2)
!1891 = !DILocation(line: 941, column: 22, scope: !1863)
!1892 = !DILocation(line: 941, column: 30, scope: !1863)
!1893 = !DILocation(line: 941, column: 30, scope: !1863, atomGroup: 8, atomRank: 2)
!1894 = !DILocation(line: 941, column: 10, scope: !1863)
!1895 = !DILocation(line: 941, column: 20, scope: !1863, atomGroup: 8, atomRank: 1)
!1896 = !DILocation(line: 942, column: 9, scope: !1897, atomGroup: 9, atomRank: 2)
!1897 = distinct !DILexicalBlock(scope: !1863, file: !2, line: 942, column: 9)
!1898 = !DILocation(line: 946, column: 1, scope: !1863, atomGroup: 12, atomRank: 1)
!1899 = !DISubprogram(name: "BtlCharApi_IsBlockedByOpponent", scope: !2, file: !2, line: 84, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1900 = !DISubprogram(name: "BtlCharApi_GetUnk1288", scope: !2, file: !2, line: 85, type: !1901, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1901 = !DISubroutineType(types: !1902)
!1902 = !{!246, !26}
!1903 = distinct !DISubprogram(name: "BtlAiStep_Countdown", scope: !2, file: !2, line: 950, type: !293, scopeLine: 950, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1904, keyInstructions: true)
!1904 = !{!1905, !1906}
!1905 = !DILocalVariable(name: "ai", arg: 1, scope: !1903, file: !2, line: 950, type: !137)
!1906 = !DILocalVariable(name: "seq", scope: !1903, file: !2, line: 951, type: !92)
!1907 = !DILocation(line: 0, scope: !1903)
!1908 = !DILocation(line: 953, column: 37, scope: !1909)
!1909 = distinct !DILexicalBlock(scope: !1903, file: !2, line: 953, column: 9)
!1910 = !DILocation(line: 953, column: 9, scope: !1909)
!1911 = !DILocation(line: 953, column: 44, scope: !1909, atomGroup: 2, atomRank: 2)
!1912 = !DILocation(line: 953, column: 44, scope: !1909, atomGroup: 2, atomRank: 1)
!1913 = !DILocation(line: 951, column: 75, scope: !1903, atomGroup: 1, atomRank: 3)
!1914 = !DILocation(line: 951, column: 39, scope: !1903, atomGroup: 1, atomRank: 2)
!1915 = !DILocation(line: 956, column: 10, scope: !1903)
!1916 = !DILocation(line: 956, column: 15, scope: !1903)
!1917 = !DILocation(line: 956, column: 15, scope: !1903, atomGroup: 4, atomRank: 2)
!1918 = !DILocation(line: 956, column: 15, scope: !1903, atomGroup: 4, atomRank: 1)
!1919 = !DILocation(line: 957, column: 23, scope: !1903, atomGroup: 5, atomRank: 3)
!1920 = !DILocation(line: 957, column: 23, scope: !1903, atomGroup: 5, atomRank: 2)
!1921 = !DILocation(line: 957, column: 5, scope: !1903, atomGroup: 5, atomRank: 1)
!1922 = !DILocation(line: 958, column: 1, scope: !1903, atomGroup: 6, atomRank: 1)
!1923 = distinct !DISubprogram(name: "BtlAiStep_BlockedOrCharged", scope: !2, file: !2, line: 961, type: !293, scopeLine: 961, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1924, keyInstructions: true)
!1924 = !{!1925, !1926, !1927, !1928}
!1925 = !DILocalVariable(name: "ai", arg: 1, scope: !1923, file: !2, line: 961, type: !137)
!1926 = !DILocalVariable(name: "a", scope: !1923, file: !2, line: 962, type: !26)
!1927 = !DILocalVariable(name: "b", scope: !1923, file: !2, line: 963, type: !26)
!1928 = !DILocalVariable(name: "ret", scope: !1923, file: !2, line: 964, type: !26)
!1929 = !DILocation(line: 0, scope: !1923)
!1930 = !DILocation(line: 0, scope: !1863, inlinedAt: !1931)
!1931 = distinct !DILocation(line: 962, column: 13, scope: !1923)
!1932 = !DILocation(line: 933, column: 78, scope: !1863, inlinedAt: !1931)
!1933 = !DILocation(line: 933, column: 86, scope: !1863, inlinedAt: !1931)
!1934 = !DILocation(line: 933, column: 93, scope: !1863, inlinedAt: !1931)
!1935 = !DILocation(line: 933, column: 93, scope: !1863, inlinedAt: !1931, atomGroup: 2, atomRank: 2)
!1936 = !DILocation(line: 934, column: 54, scope: !1863, inlinedAt: !1931)
!1937 = !DILocation(line: 934, column: 19, scope: !1863, inlinedAt: !1931, atomGroup: 3, atomRank: 2)
!1938 = !DILocation(line: 935, column: 24, scope: !1863, inlinedAt: !1931)
!1939 = !DILocation(line: 935, column: 60, scope: !1863, inlinedAt: !1931)
!1940 = !DILocation(line: 935, column: 35, scope: !1863, inlinedAt: !1931)
!1941 = !DILocation(line: 935, column: 14, scope: !1863, inlinedAt: !1931)
!1942 = !DILocation(line: 935, column: 14, scope: !1863, inlinedAt: !1931, atomGroup: 4, atomRank: 2)
!1943 = !DILocation(line: 936, column: 42, scope: !1863, inlinedAt: !1931)
!1944 = !DILocation(line: 936, column: 16, scope: !1863, inlinedAt: !1931)
!1945 = !DILocation(line: 938, column: 13, scope: !1886, inlinedAt: !1931, atomGroup: 6, atomRank: 2)
!1946 = !DILocation(line: 938, column: 13, scope: !1886, inlinedAt: !1931, atomGroup: 6, atomRank: 1)
!1947 = !DILocation(line: 936, column: 49, scope: !1863, inlinedAt: !1931, atomGroup: 5, atomRank: 2)
!1948 = !DILocation(line: 932, column: 75, scope: !1863, inlinedAt: !1931, atomGroup: 1, atomRank: 3)
!1949 = !DILocation(line: 932, column: 39, scope: !1863, inlinedAt: !1931, atomGroup: 1, atomRank: 2)
!1950 = !DILocation(line: 941, column: 22, scope: !1863, inlinedAt: !1931)
!1951 = !DILocation(line: 941, column: 30, scope: !1863, inlinedAt: !1931)
!1952 = !DILocation(line: 941, column: 30, scope: !1863, inlinedAt: !1931, atomGroup: 8, atomRank: 2)
!1953 = !DILocation(line: 941, column: 10, scope: !1863, inlinedAt: !1931)
!1954 = !DILocation(line: 941, column: 20, scope: !1863, inlinedAt: !1931, atomGroup: 8, atomRank: 1)
!1955 = !DILocation(line: 942, column: 9, scope: !1897, inlinedAt: !1931, atomGroup: 9, atomRank: 2)
!1956 = !DILocation(line: 966, column: 11, scope: !1957, atomGroup: 4, atomRank: 2)
!1957 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 966, column: 9)
!1958 = !DILocalVariable(name: "ai", arg: 1, scope: !1959, file: !2, line: 993, type: !137)
!1959 = distinct !DISubprogram(name: "BtlAiStep_Charged", scope: !2, file: !2, line: 993, type: !293, scopeLine: 993, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !1960, keyInstructions: true)
!1960 = !{!1958, !1961, !1962}
!1961 = !DILocalVariable(name: "seq", scope: !1959, file: !2, line: 994, type: !92)
!1962 = !DILocalVariable(name: "rate", scope: !1959, file: !2, line: 995, type: !119)
!1963 = !DILocation(line: 0, scope: !1959, inlinedAt: !1964)
!1964 = distinct !DILocation(line: 963, column: 13, scope: !1923)
!1965 = !DILocation(line: 995, column: 45, scope: !1959, inlinedAt: !1964)
!1966 = !DILocation(line: 995, column: 16, scope: !1959, inlinedAt: !1964, atomGroup: 1, atomRank: 2)
!1967 = !DILocation(line: 997, column: 48, scope: !1959, inlinedAt: !1964, atomGroup: 2, atomRank: 3)
!1968 = !DILocation(line: 997, column: 12, scope: !1959, inlinedAt: !1964, atomGroup: 2, atomRank: 2)
!1969 = !DILocation(line: 998, column: 15, scope: !1970, inlinedAt: !1964)
!1970 = distinct !DILexicalBlock(scope: !1959, file: !2, line: 998, column: 9)
!1971 = !DILocation(line: 998, column: 21, scope: !1970, inlinedAt: !1964)
!1972 = !DILocation(line: 998, column: 21, scope: !1970, inlinedAt: !1964, atomGroup: 3, atomRank: 2)
!1973 = !DILocation(line: 998, column: 29, scope: !1970, inlinedAt: !1964, atomGroup: 3, atomRank: 1)
!1974 = !DILocation(line: 1001, column: 21, scope: !1975, inlinedAt: !1964)
!1975 = distinct !DILexicalBlock(scope: !1959, file: !2, line: 1001, column: 9)
!1976 = !DILocation(line: 1001, column: 14, scope: !1975, inlinedAt: !1964, atomGroup: 6, atomRank: 2)
!1977 = !DILocation(line: 1001, column: 14, scope: !1975, inlinedAt: !1964, atomGroup: 6, atomRank: 1)
!1978 = !DILocation(line: 1004, column: 17, scope: !1959, inlinedAt: !1964, atomGroup: 8, atomRank: 1)
!1979 = !DILocation(line: 1005, column: 14, scope: !1980, inlinedAt: !1964)
!1980 = distinct !DILexicalBlock(scope: !1959, file: !2, line: 1005, column: 9)
!1981 = !DILocation(line: 1005, column: 20, scope: !1980, inlinedAt: !1964, atomGroup: 9, atomRank: 2)
!1982 = !DILocation(line: 1005, column: 20, scope: !1980, inlinedAt: !1964, atomGroup: 9, atomRank: 1)
!1983 = !DILocation(line: 1006, column: 18, scope: !1984, inlinedAt: !1964, atomGroup: 10, atomRank: 2)
!1984 = distinct !DILexicalBlock(scope: !1985, file: !2, line: 1006, column: 13)
!1985 = distinct !DILexicalBlock(scope: !1980, file: !2, line: 1005, column: 27)
!1986 = !DILocation(line: 1006, column: 18, scope: !1984, inlinedAt: !1964, atomGroup: 10, atomRank: 1)
!1987 = !DILocation(line: 1007, column: 23, scope: !1988, inlinedAt: !1964)
!1988 = distinct !DILexicalBlock(scope: !1989, file: !2, line: 1007, column: 17)
!1989 = distinct !DILexicalBlock(scope: !1984, file: !2, line: 1006, column: 36)
!1990 = !DILocation(line: 1007, column: 29, scope: !1988, inlinedAt: !1964)
!1991 = !DILocation(line: 1007, column: 38, scope: !1988, inlinedAt: !1964, atomGroup: 11, atomRank: 2)
!1992 = !DILocation(line: 1007, column: 38, scope: !1988, inlinedAt: !1964, atomGroup: 11, atomRank: 1)
!1993 = !DILocation(line: 1008, column: 28, scope: !1994, inlinedAt: !1964, atomGroup: 12, atomRank: 2)
!1994 = distinct !DILexicalBlock(scope: !1988, file: !2, line: 1007, column: 44)
!1995 = !DILocation(line: 1008, column: 28, scope: !1994, inlinedAt: !1964, atomGroup: 12, atomRank: 1)
!1996 = !DILocation(line: 1012, column: 9, scope: !1989, inlinedAt: !1964)
!1997 = !DILocation(line: 1015, column: 9, scope: !1998, inlinedAt: !1964)
!1998 = distinct !DILexicalBlock(scope: !1959, file: !2, line: 1015, column: 9)
!1999 = !DILocation(line: 1015, column: 33, scope: !1998, inlinedAt: !1964)
!2000 = !DILocation(line: 1015, column: 25, scope: !1998, inlinedAt: !1964, atomGroup: 15, atomRank: 2)
!2001 = !DILocation(line: 966, column: 16, scope: !1957, atomGroup: 4, atomRank: 1)
!2002 = !DILocation(line: 969, column: 5, scope: !1923, atomGroup: 8, atomRank: 1)
!2003 = !DILocation(line: 0, scope: !1959)
!2004 = !DILocation(line: 995, column: 45, scope: !1959)
!2005 = !DILocation(line: 995, column: 16, scope: !1959, atomGroup: 1, atomRank: 2)
!2006 = !DILocation(line: 997, column: 48, scope: !1959, atomGroup: 2, atomRank: 3)
!2007 = !DILocation(line: 997, column: 12, scope: !1959, atomGroup: 2, atomRank: 2)
!2008 = !DILocation(line: 998, column: 15, scope: !1970)
!2009 = !DILocation(line: 998, column: 21, scope: !1970)
!2010 = !DILocation(line: 998, column: 21, scope: !1970, atomGroup: 3, atomRank: 2)
!2011 = !DILocation(line: 998, column: 29, scope: !1970, atomGroup: 3, atomRank: 1)
!2012 = !DILocation(line: 1001, column: 21, scope: !1975)
!2013 = !DILocation(line: 1001, column: 14, scope: !1975, atomGroup: 6, atomRank: 2)
!2014 = !DILocation(line: 1001, column: 14, scope: !1975, atomGroup: 6, atomRank: 1)
!2015 = !DILocation(line: 1004, column: 17, scope: !1959, atomGroup: 8, atomRank: 1)
!2016 = !DILocation(line: 1005, column: 14, scope: !1980)
!2017 = !DILocation(line: 1005, column: 20, scope: !1980, atomGroup: 9, atomRank: 2)
!2018 = !DILocation(line: 1005, column: 20, scope: !1980, atomGroup: 9, atomRank: 1)
!2019 = !DILocation(line: 1006, column: 18, scope: !1984, atomGroup: 10, atomRank: 2)
!2020 = !DILocation(line: 1006, column: 18, scope: !1984, atomGroup: 10, atomRank: 1)
!2021 = !DILocation(line: 1007, column: 23, scope: !1988)
!2022 = !DILocation(line: 1007, column: 29, scope: !1988)
!2023 = !DILocation(line: 1007, column: 38, scope: !1988, atomGroup: 11, atomRank: 2)
!2024 = !DILocation(line: 1007, column: 38, scope: !1988, atomGroup: 11, atomRank: 1)
!2025 = !DILocation(line: 1008, column: 28, scope: !1994, atomGroup: 12, atomRank: 2)
!2026 = !DILocation(line: 1008, column: 28, scope: !1994, atomGroup: 12, atomRank: 1)
!2027 = !DILocation(line: 1012, column: 9, scope: !1989)
!2028 = !DILocation(line: 1015, column: 9, scope: !1998)
!2029 = !DILocation(line: 1015, column: 33, scope: !1998)
!2030 = !DILocation(line: 1015, column: 25, scope: !1998, atomGroup: 15, atomRank: 2)
!2031 = !DILocation(line: 1019, column: 1, scope: !1959, atomGroup: 18, atomRank: 1)
!2032 = distinct !DISubprogram(name: "BtlAiStep_BlockedAndCharged", scope: !2, file: !2, line: 973, type: !293, scopeLine: 973, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2033, keyInstructions: true)
!2033 = !{!2034, !2035, !2036}
!2034 = !DILocalVariable(name: "ai", arg: 1, scope: !2032, file: !2, line: 973, type: !137)
!2035 = !DILocalVariable(name: "a", scope: !2032, file: !2, line: 974, type: !26)
!2036 = !DILocalVariable(name: "b", scope: !2032, file: !2, line: 975, type: !26)
!2037 = !DILocation(line: 0, scope: !2032)
!2038 = !DILocation(line: 0, scope: !1863, inlinedAt: !2039)
!2039 = distinct !DILocation(line: 974, column: 13, scope: !2032)
!2040 = !DILocation(line: 933, column: 78, scope: !1863, inlinedAt: !2039)
!2041 = !DILocation(line: 933, column: 86, scope: !1863, inlinedAt: !2039)
!2042 = !DILocation(line: 933, column: 93, scope: !1863, inlinedAt: !2039)
!2043 = !DILocation(line: 933, column: 93, scope: !1863, inlinedAt: !2039, atomGroup: 2, atomRank: 2)
!2044 = !DILocation(line: 934, column: 54, scope: !1863, inlinedAt: !2039)
!2045 = !DILocation(line: 934, column: 19, scope: !1863, inlinedAt: !2039, atomGroup: 3, atomRank: 2)
!2046 = !DILocation(line: 935, column: 24, scope: !1863, inlinedAt: !2039)
!2047 = !DILocation(line: 935, column: 60, scope: !1863, inlinedAt: !2039)
!2048 = !DILocation(line: 935, column: 35, scope: !1863, inlinedAt: !2039)
!2049 = !DILocation(line: 935, column: 14, scope: !1863, inlinedAt: !2039)
!2050 = !DILocation(line: 935, column: 14, scope: !1863, inlinedAt: !2039, atomGroup: 4, atomRank: 2)
!2051 = !DILocation(line: 936, column: 42, scope: !1863, inlinedAt: !2039)
!2052 = !DILocation(line: 936, column: 16, scope: !1863, inlinedAt: !2039)
!2053 = !DILocation(line: 938, column: 13, scope: !1886, inlinedAt: !2039, atomGroup: 6, atomRank: 2)
!2054 = !DILocation(line: 938, column: 13, scope: !1886, inlinedAt: !2039, atomGroup: 6, atomRank: 1)
!2055 = !DILocation(line: 936, column: 49, scope: !1863, inlinedAt: !2039, atomGroup: 5, atomRank: 2)
!2056 = !DILocation(line: 932, column: 75, scope: !1863, inlinedAt: !2039, atomGroup: 1, atomRank: 3)
!2057 = !DILocation(line: 932, column: 39, scope: !1863, inlinedAt: !2039, atomGroup: 1, atomRank: 2)
!2058 = !DILocation(line: 941, column: 22, scope: !1863, inlinedAt: !2039)
!2059 = !DILocation(line: 941, column: 30, scope: !1863, inlinedAt: !2039)
!2060 = !DILocation(line: 941, column: 30, scope: !1863, inlinedAt: !2039, atomGroup: 8, atomRank: 2)
!2061 = !DILocation(line: 941, column: 10, scope: !1863, inlinedAt: !2039)
!2062 = !DILocation(line: 941, column: 20, scope: !1863, inlinedAt: !2039, atomGroup: 8, atomRank: 1)
!2063 = !DILocation(line: 942, column: 9, scope: !1897, inlinedAt: !2039, atomGroup: 9, atomRank: 2)
!2064 = !DILocation(line: 977, column: 14, scope: !2032, atomGroup: 4, atomRank: 2)
!2065 = !DILocation(line: 0, scope: !1959, inlinedAt: !2066)
!2066 = distinct !DILocation(line: 975, column: 13, scope: !2032)
!2067 = !DILocation(line: 995, column: 45, scope: !1959, inlinedAt: !2066)
!2068 = !DILocation(line: 995, column: 16, scope: !1959, inlinedAt: !2066, atomGroup: 1, atomRank: 2)
!2069 = !DILocation(line: 997, column: 48, scope: !1959, inlinedAt: !2066, atomGroup: 2, atomRank: 3)
!2070 = !DILocation(line: 997, column: 12, scope: !1959, inlinedAt: !2066, atomGroup: 2, atomRank: 2)
!2071 = !DILocation(line: 998, column: 15, scope: !1970, inlinedAt: !2066)
!2072 = !DILocation(line: 998, column: 21, scope: !1970, inlinedAt: !2066)
!2073 = !DILocation(line: 998, column: 21, scope: !1970, inlinedAt: !2066, atomGroup: 3, atomRank: 2)
!2074 = !DILocation(line: 998, column: 29, scope: !1970, inlinedAt: !2066, atomGroup: 3, atomRank: 1)
!2075 = !DILocation(line: 1001, column: 21, scope: !1975, inlinedAt: !2066)
!2076 = !DILocation(line: 1001, column: 14, scope: !1975, inlinedAt: !2066, atomGroup: 6, atomRank: 2)
!2077 = !DILocation(line: 1001, column: 14, scope: !1975, inlinedAt: !2066, atomGroup: 6, atomRank: 1)
!2078 = !DILocation(line: 1004, column: 17, scope: !1959, inlinedAt: !2066, atomGroup: 8, atomRank: 1)
!2079 = !DILocation(line: 1005, column: 14, scope: !1980, inlinedAt: !2066)
!2080 = !DILocation(line: 1005, column: 20, scope: !1980, inlinedAt: !2066, atomGroup: 9, atomRank: 2)
!2081 = !DILocation(line: 1005, column: 20, scope: !1980, inlinedAt: !2066, atomGroup: 9, atomRank: 1)
!2082 = !DILocation(line: 1006, column: 18, scope: !1984, inlinedAt: !2066, atomGroup: 10, atomRank: 2)
!2083 = !DILocation(line: 1006, column: 18, scope: !1984, inlinedAt: !2066, atomGroup: 10, atomRank: 1)
!2084 = !DILocation(line: 1007, column: 23, scope: !1988, inlinedAt: !2066)
!2085 = !DILocation(line: 1007, column: 29, scope: !1988, inlinedAt: !2066)
!2086 = !DILocation(line: 1007, column: 38, scope: !1988, inlinedAt: !2066, atomGroup: 11, atomRank: 2)
!2087 = !DILocation(line: 1007, column: 38, scope: !1988, inlinedAt: !2066, atomGroup: 11, atomRank: 1)
!2088 = !DILocation(line: 1008, column: 28, scope: !1994, inlinedAt: !2066, atomGroup: 12, atomRank: 2)
!2089 = !DILocation(line: 1008, column: 28, scope: !1994, inlinedAt: !2066, atomGroup: 12, atomRank: 1)
!2090 = !DILocation(line: 1012, column: 9, scope: !1989, inlinedAt: !2066)
!2091 = !DILocation(line: 1015, column: 9, scope: !1998, inlinedAt: !2066)
!2092 = !DILocation(line: 1015, column: 33, scope: !1998, inlinedAt: !2066)
!2093 = !DILocation(line: 1015, column: 25, scope: !1998, inlinedAt: !2066, atomGroup: 15, atomRank: 2)
!2094 = !DILocation(line: 977, column: 19, scope: !2032, atomGroup: 4, atomRank: 1)
!2095 = !DILocation(line: 977, column: 19, scope: !2032, atomGroup: 5, atomRank: 2)
!2096 = !DILocation(line: 977, column: 5, scope: !2032, atomGroup: 5, atomRank: 1)
!2097 = distinct !DISubprogram(name: "BtlAiStep_NotHit", scope: !2, file: !2, line: 981, type: !293, scopeLine: 981, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2098, keyInstructions: true)
!2098 = !{!2099, !2100}
!2099 = !DILocalVariable(name: "ai", arg: 1, scope: !2097, file: !2, line: 981, type: !137)
!2100 = !DILocalVariable(name: "cls", scope: !2097, file: !2, line: 982, type: !44)
!2101 = !DILocation(line: 0, scope: !2097)
!2102 = !DILocation(line: 982, column: 47, scope: !2097)
!2103 = !DILocation(line: 982, column: 55, scope: !2097)
!2104 = !DILocation(line: 982, column: 62, scope: !2097)
!2105 = !DILocation(line: 982, column: 72, scope: !2097)
!2106 = !DILocation(line: 982, column: 108, scope: !2097)
!2107 = !DILocation(line: 982, column: 83, scope: !2097)
!2108 = !DILocation(line: 982, column: 14, scope: !2097)
!2109 = !DILocation(line: 982, column: 14, scope: !2097, atomGroup: 1, atomRank: 2)
!2110 = !DILocation(line: 984, column: 15, scope: !2111)
!2111 = distinct !DILexicalBlock(scope: !2097, file: !2, line: 984, column: 9)
!2112 = !DILocation(line: 984, column: 24, scope: !2111, atomGroup: 2, atomRank: 2)
!2113 = !DILocation(line: 988, column: 1, scope: !2097, atomGroup: 5, atomRank: 1)
!2114 = distinct !DISubprogram(name: "BtlAiStep_GuardUntilSafe", scope: !2, file: !2, line: 1041, type: !293, scopeLine: 1041, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2115, keyInstructions: true)
!2115 = !{!2116, !2117, !2118, !2119, !2120, !2121, !2122, !2123, !2124, !2125, !2126, !2127, !2128}
!2116 = !DILocalVariable(name: "ai", arg: 1, scope: !2114, file: !2, line: 1041, type: !137)
!2117 = !DILocalVariable(name: "seq", scope: !2114, file: !2, line: 1042, type: !92)
!2118 = !DILocalVariable(name: "act", scope: !2114, file: !2, line: 1043, type: !32)
!2119 = !DILocalVariable(name: "state", scope: !2114, file: !2, line: 1044, type: !26)
!2120 = !DILocalVariable(name: "cls", scope: !2114, file: !2, line: 1045, type: !44)
!2121 = !DILocalVariable(name: "attacking", scope: !2114, file: !2, line: 1046, type: !26)
!2122 = !DILocalVariable(name: "passing", scope: !2114, file: !2, line: 1047, type: !26)
!2123 = !DILocalVariable(name: "top", scope: !2114, file: !2, line: 1048, type: !133)
!2124 = !DILocalVariable(name: "flags", scope: !2114, file: !2, line: 1049, type: !49)
!2125 = !DILocalVariable(name: "kind", scope: !2114, file: !2, line: 1050, type: !26)
!2126 = !DILocalVariable(name: "hitCls", scope: !2114, file: !2, line: 1051, type: !26)
!2127 = !DILocalVariable(name: "ret", scope: !2114, file: !2, line: 1052, type: !26)
!2128 = !DILocalVariable(name: "none", scope: !2114, file: !2, line: 1053, type: !26)
!2129 = !DILocation(line: 0, scope: !2114)
!2130 = !DILocation(line: 1042, column: 75, scope: !2114, atomGroup: 1, atomRank: 3)
!2131 = !DILocation(line: 1042, column: 39, scope: !2114, atomGroup: 1, atomRank: 2)
!2132 = !DILocation(line: 1043, column: 78, scope: !2114)
!2133 = !DILocation(line: 1043, column: 86, scope: !2114)
!2134 = !DILocation(line: 1043, column: 93, scope: !2114)
!2135 = !DILocation(line: 1043, column: 93, scope: !2114, atomGroup: 2, atomRank: 2)
!2136 = !DILocation(line: 1044, column: 55, scope: !2114)
!2137 = !DILocation(line: 1044, column: 39, scope: !2114)
!2138 = !DILocation(line: 1044, column: 17, scope: !2114, atomGroup: 3, atomRank: 2)
!2139 = !DILocation(line: 1045, column: 24, scope: !2114)
!2140 = !DILocation(line: 1045, column: 14, scope: !2114)
!2141 = !DILocation(line: 1045, column: 14, scope: !2114, atomGroup: 4, atomRank: 2)
!2142 = !DILocation(line: 1046, column: 61, scope: !2114)
!2143 = !DILocation(line: 1046, column: 45, scope: !2114)
!2144 = !DILocation(line: 1046, column: 21, scope: !2114, atomGroup: 5, atomRank: 2)
!2145 = !DILocation(line: 1047, column: 49, scope: !2114)
!2146 = !DILocation(line: 1047, column: 19, scope: !2114, atomGroup: 6, atomRank: 2)
!2147 = !DILocation(line: 1048, column: 117, scope: !2114)
!2148 = !DILocation(line: 1048, column: 123, scope: !2114)
!2149 = !DILocation(line: 1048, column: 44, scope: !2114)
!2150 = !DILocation(line: 1048, column: 44, scope: !2114, atomGroup: 7, atomRank: 2)
!2151 = !DILocation(line: 1049, column: 26, scope: !2114)
!2152 = !DILocation(line: 1049, column: 16, scope: !2114)
!2153 = !DILocation(line: 1049, column: 16, scope: !2114, atomGroup: 8, atomRank: 2)
!2154 = !DILocation(line: 1050, column: 47, scope: !2114)
!2155 = !DILocation(line: 1050, column: 16, scope: !2114, atomGroup: 9, atomRank: 2)
!2156 = !DILocation(line: 1055, column: 27, scope: !2157, atomGroup: 12, atomRank: 2)
!2157 = distinct !DILexicalBlock(scope: !2114, file: !2, line: 1055, column: 9)
!2158 = !DILocation(line: 1058, column: 14, scope: !2159)
!2159 = distinct !DILexicalBlock(scope: !2114, file: !2, line: 1058, column: 9)
!2160 = !DILocation(line: 1058, column: 17, scope: !2159, atomGroup: 14, atomRank: 2)
!2161 = !DILocation(line: 1058, column: 17, scope: !2159, atomGroup: 14, atomRank: 1)
!2162 = !DILocation(line: 0, scope: !2163)
!2163 = distinct !DILexicalBlock(scope: !2164, file: !2, line: 1059, column: 13)
!2164 = distinct !DILexicalBlock(scope: !2159, file: !2, line: 1058, column: 26)
!2165 = !DILocation(line: 1059, column: 17, scope: !2163, atomGroup: 15, atomRank: 1)
!2166 = !DILocation(line: 1068, column: 14, scope: !2167)
!2167 = distinct !DILexicalBlock(scope: !2114, file: !2, line: 1068, column: 9)
!2168 = !DILocation(line: 1068, column: 20, scope: !2167, atomGroup: 21, atomRank: 1)
!2169 = !DILocation(line: 1072, column: 24, scope: !2170, atomGroup: 24, atomRank: 3)
!2170 = distinct !DILexicalBlock(scope: !2171, file: !2, line: 1071, column: 29)
!2171 = distinct !DILexicalBlock(scope: !2114, file: !2, line: 1071, column: 9)
!2172 = !DILocation(line: 1072, column: 9, scope: !2170, atomGroup: 24, atomRank: 1)
!2173 = !DILocation(line: 1074, column: 15, scope: !2174)
!2174 = distinct !DILexicalBlock(scope: !2114, file: !2, line: 1074, column: 9)
!2175 = !DILocation(line: 1074, column: 15, scope: !2174, atomGroup: 25, atomRank: 2)
!2176 = !DILocation(line: 1074, column: 15, scope: !2174, atomGroup: 25, atomRank: 1)
!2177 = !DILocation(line: 1078, column: 1, scope: !2114, atomGroup: 28, atomRank: 1)
!2178 = !DISubprogram(name: "BtlCharApi_CheckUnkCAC", scope: !2, file: !2, line: 86, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2179 = !DISubprogram(name: "BtlCharApi_IsBlastPassing", scope: !2, file: !2, line: 87, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2180 = distinct !DISubprogram(name: "BtlAiStep_GuardCountdown", scope: !2, file: !2, line: 1083, type: !293, scopeLine: 1083, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2181, keyInstructions: true)
!2181 = !{!2182, !2183, !2184, !2185}
!2182 = !DILocalVariable(name: "ai", arg: 1, scope: !2180, file: !2, line: 1083, type: !137)
!2183 = !DILocalVariable(name: "seq", scope: !2180, file: !2, line: 1084, type: !92)
!2184 = !DILocalVariable(name: "flags", scope: !2180, file: !2, line: 1085, type: !49)
!2185 = !DILocalVariable(name: "attacking", scope: !2180, file: !2, line: 1086, type: !26)
!2186 = !DILocation(line: 0, scope: !2180)
!2187 = !DILocation(line: 1084, column: 75, scope: !2180, atomGroup: 1, atomRank: 3)
!2188 = !DILocation(line: 1084, column: 39, scope: !2180, atomGroup: 1, atomRank: 2)
!2189 = !DILocation(line: 1085, column: 49, scope: !2180)
!2190 = !DILocation(line: 1085, column: 57, scope: !2180)
!2191 = !DILocation(line: 1085, column: 64, scope: !2180)
!2192 = !DILocation(line: 1085, column: 74, scope: !2180)
!2193 = !DILocation(line: 1085, column: 123, scope: !2180)
!2194 = !DILocation(line: 1085, column: 107, scope: !2180)
!2195 = !DILocation(line: 1085, column: 85, scope: !2180)
!2196 = !DILocation(line: 1085, column: 16, scope: !2180)
!2197 = !DILocation(line: 1085, column: 16, scope: !2180, atomGroup: 2, atomRank: 2)
!2198 = !DILocation(line: 1086, column: 61, scope: !2180)
!2199 = !DILocation(line: 1086, column: 45, scope: !2180)
!2200 = !DILocation(line: 1086, column: 21, scope: !2180, atomGroup: 3, atomRank: 2)
!2201 = !DILocation(line: 1088, column: 15, scope: !2202)
!2202 = distinct !DILexicalBlock(scope: !2180, file: !2, line: 1088, column: 9)
!2203 = !DILocation(line: 1088, column: 15, scope: !2202, atomGroup: 4, atomRank: 2)
!2204 = !DILocation(line: 1088, column: 15, scope: !2202, atomGroup: 4, atomRank: 1)
!2205 = !DILocation(line: 1091, column: 19, scope: !2206, atomGroup: 6, atomRank: 2)
!2206 = distinct !DILexicalBlock(scope: !2180, file: !2, line: 1091, column: 9)
!2207 = !DILocation(line: 1091, column: 19, scope: !2206, atomGroup: 6, atomRank: 1)
!2208 = !DILocation(line: 1092, column: 14, scope: !2209)
!2209 = distinct !DILexicalBlock(scope: !2206, file: !2, line: 1091, column: 25)
!2210 = !DILocation(line: 1092, column: 20, scope: !2209, atomGroup: 7, atomRank: 1)
!2211 = !DILocation(line: 1093, column: 5, scope: !2209)
!2212 = !DILocation(line: 1094, column: 37, scope: !2213)
!2213 = distinct !DILexicalBlock(scope: !2180, file: !2, line: 1094, column: 9)
!2214 = !DILocation(line: 1094, column: 9, scope: !2213)
!2215 = !DILocation(line: 1094, column: 44, scope: !2213, atomGroup: 8, atomRank: 2)
!2216 = !DILocation(line: 1094, column: 44, scope: !2213, atomGroup: 8, atomRank: 1)
!2217 = !DILocation(line: 1097, column: 10, scope: !2180)
!2218 = !DILocation(line: 1097, column: 15, scope: !2180)
!2219 = !DILocation(line: 1097, column: 15, scope: !2180, atomGroup: 10, atomRank: 2)
!2220 = !DILocation(line: 1097, column: 15, scope: !2180, atomGroup: 10, atomRank: 1)
!2221 = !DILocation(line: 1098, column: 20, scope: !2222, atomGroup: 11, atomRank: 2)
!2222 = distinct !DILexicalBlock(scope: !2180, file: !2, line: 1098, column: 9)
!2223 = !DILocation(line: 1102, column: 1, scope: !2180, atomGroup: 14, atomRank: 1)
!2224 = distinct !DISubprogram(name: "BtlAiStep_ReachClassNoShots", scope: !2, file: !2, line: 1105, type: !293, scopeLine: 1105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2225, keyInstructions: true)
!2225 = !{!2226, !2227, !2228}
!2226 = !DILocalVariable(name: "ai", arg: 1, scope: !2224, file: !2, line: 1105, type: !137)
!2227 = !DILocalVariable(name: "done", scope: !2224, file: !2, line: 1106, type: !26)
!2228 = !DILocalVariable(name: "shots", scope: !2224, file: !2, line: 1107, type: !26)
!2229 = !DILocation(line: 0, scope: !2224)
!2230 = !DILocation(line: 0, scope: !1759, inlinedAt: !2231)
!2231 = distinct !DILocation(line: 1106, column: 16, scope: !2224)
!2232 = !DILocation(line: 882, column: 75, scope: !1759, inlinedAt: !2231, atomGroup: 1, atomRank: 3)
!2233 = !DILocation(line: 882, column: 39, scope: !1759, inlinedAt: !2231, atomGroup: 1, atomRank: 2)
!2234 = !DILocation(line: 883, column: 117, scope: !1759, inlinedAt: !2231)
!2235 = !DILocation(line: 883, column: 123, scope: !1759, inlinedAt: !2231)
!2236 = !DILocation(line: 883, column: 44, scope: !1759, inlinedAt: !2231)
!2237 = !DILocation(line: 883, column: 44, scope: !1759, inlinedAt: !2231, atomGroup: 2, atomRank: 2)
!2238 = !DILocation(line: 884, column: 78, scope: !1759, inlinedAt: !2231)
!2239 = !DILocation(line: 884, column: 86, scope: !1759, inlinedAt: !2231)
!2240 = !DILocation(line: 884, column: 93, scope: !1759, inlinedAt: !2231)
!2241 = !DILocation(line: 884, column: 93, scope: !1759, inlinedAt: !2231, atomGroup: 3, atomRank: 2)
!2242 = !DILocation(line: 885, column: 48, scope: !1759, inlinedAt: !2231, atomGroup: 4, atomRank: 2)
!2243 = !DILocation(line: 886, column: 48, scope: !1759, inlinedAt: !2231)
!2244 = !DILocation(line: 886, column: 71, scope: !1759, inlinedAt: !2231)
!2245 = !DILocation(line: 886, column: 54, scope: !1759, inlinedAt: !2231)
!2246 = !DILocation(line: 886, column: 43, scope: !1759, inlinedAt: !2231, atomGroup: 5, atomRank: 2)
!2247 = !DILocation(line: 887, column: 42, scope: !1759, inlinedAt: !2231)
!2248 = !DILocation(line: 887, column: 17, scope: !1759, inlinedAt: !2231, atomGroup: 6, atomRank: 2)
!2249 = !DILocation(line: 889, column: 22, scope: !1759, inlinedAt: !2231)
!2250 = !DILocation(line: 889, column: 16, scope: !1759, inlinedAt: !2231)
!2251 = !DILocation(line: 889, column: 16, scope: !1759, inlinedAt: !2231, atomGroup: 8, atomRank: 2)
!2252 = !DILocation(line: 891, column: 15, scope: !1792, inlinedAt: !2231)
!2253 = !DILocation(line: 891, column: 19, scope: !1792, inlinedAt: !2231, atomGroup: 9, atomRank: 2)
!2254 = !DILocation(line: 891, column: 19, scope: !1792, inlinedAt: !2231, atomGroup: 9, atomRank: 1)
!2255 = !DILocation(line: 888, column: 20, scope: !1759, inlinedAt: !2231)
!2256 = !DILocation(line: 888, column: 14, scope: !1759, inlinedAt: !2231)
!2257 = !DILocation(line: 888, column: 14, scope: !1759, inlinedAt: !2231, atomGroup: 7, atomRank: 2)
!2258 = !DILocation(line: 894, column: 14, scope: !1799, inlinedAt: !2231)
!2259 = !DILocation(line: 894, column: 25, scope: !1799, inlinedAt: !2231, atomGroup: 11, atomRank: 2)
!2260 = !DILocation(line: 894, column: 34, scope: !1799, inlinedAt: !2231, atomGroup: 11, atomRank: 1)
!2261 = !DILocation(line: 897, column: 14, scope: !1803, inlinedAt: !2231)
!2262 = !DILocation(line: 897, column: 17, scope: !1803, inlinedAt: !2231, atomGroup: 14, atomRank: 2)
!2263 = !DILocation(line: 897, column: 25, scope: !1803, inlinedAt: !2231, atomGroup: 14, atomRank: 1)
!2264 = !DILocation(line: 897, column: 34, scope: !1803, inlinedAt: !2231)
!2265 = !DILocation(line: 897, column: 40, scope: !1803, inlinedAt: !2231)
!2266 = !DILocation(line: 897, column: 40, scope: !1803, inlinedAt: !2231, atomGroup: 15, atomRank: 2)
!2267 = !DILocation(line: 897, column: 25, scope: !1803, inlinedAt: !2231, atomGroup: 15, atomRank: 1)
!2268 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !2231)
!2269 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !2231, atomGroup: 17, atomRank: 2)
!2270 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !2231, atomGroup: 17, atomRank: 1)
!2271 = !DILocation(line: 903, column: 23, scope: !1759, inlinedAt: !2231)
!2272 = !DILocation(line: 903, column: 13, scope: !1759, inlinedAt: !2231, atomGroup: 19, atomRank: 2)
!2273 = !DILocation(line: 904, column: 25, scope: !1759, inlinedAt: !2231)
!2274 = !DILocation(line: 904, column: 16, scope: !1759, inlinedAt: !2231, atomGroup: 20, atomRank: 3)
!2275 = !DILocation(line: 904, column: 5, scope: !1759, inlinedAt: !2231, atomGroup: 20, atomRank: 1)
!2276 = !DILocation(line: 1107, column: 46, scope: !2224)
!2277 = !DILocation(line: 1107, column: 17, scope: !2224, atomGroup: 2, atomRank: 2)
!2278 = !DILocation(line: 1109, column: 22, scope: !2224, atomGroup: 4, atomRank: 1)
!2279 = !DILocation(line: 1109, column: 22, scope: !2224, atomGroup: 5, atomRank: 2)
!2280 = !DILocation(line: 1109, column: 5, scope: !2224, atomGroup: 5, atomRank: 1)
!2281 = !DISubprogram(name: "BtlCharApi_GetBlastShots", scope: !2, file: !2, line: 88, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2282 = distinct !DISubprogram(name: "BtlAiStep_OneFrame", scope: !2, file: !2, line: 1113, type: !293, scopeLine: 1113, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2283, keyInstructions: true)
!2283 = !{!2284, !2285}
!2284 = !DILocalVariable(name: "ai", arg: 1, scope: !2282, file: !2, line: 1113, type: !137)
!2285 = !DILocalVariable(name: "seq", scope: !2282, file: !2, line: 1114, type: !92)
!2286 = !DILocation(line: 0, scope: !2282)
!2287 = !DILocation(line: 1114, column: 75, scope: !2282, atomGroup: 1, atomRank: 3)
!2288 = !DILocation(line: 1114, column: 39, scope: !2282, atomGroup: 1, atomRank: 2)
!2289 = !DILocation(line: 1116, column: 14, scope: !2290)
!2290 = distinct !DILexicalBlock(scope: !2282, file: !2, line: 1116, column: 9)
!2291 = !DILocation(line: 1116, column: 20, scope: !2290, atomGroup: 2, atomRank: 2)
!2292 = !DILocation(line: 1116, column: 20, scope: !2290, atomGroup: 2, atomRank: 1)
!2293 = !DILocation(line: 1119, column: 16, scope: !2282, atomGroup: 4, atomRank: 1)
!2294 = !DILocation(line: 1120, column: 5, scope: !2282, atomGroup: 5, atomRank: 1)
!2295 = !DILocation(line: 1121, column: 1, scope: !2282, atomGroup: 6, atomRank: 1)
!2296 = distinct !DISubprogram(name: "BtlAiStep_FacingOpponent", scope: !2, file: !2, line: 1126, type: !293, scopeLine: 1126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2297, keyInstructions: true)
!2297 = !{!2298, !2299, !2300, !2301, !2302, !2303, !2304}
!2298 = !DILocalVariable(name: "ai", arg: 1, scope: !2296, file: !2, line: 1126, type: !137)
!2299 = !DILocalVariable(name: "rot", scope: !2296, file: !2, line: 1127, type: !205)
!2300 = !DILocalVariable(name: "face", scope: !2296, file: !2, line: 1128, type: !205)
!2301 = !DILocalVariable(name: "pos", scope: !2296, file: !2, line: 1129, type: !205)
!2302 = !DILocalVariable(name: "opp", scope: !2296, file: !2, line: 1130, type: !205)
!2303 = !DILocalVariable(name: "dir", scope: !2296, file: !2, line: 1131, type: !205)
!2304 = !DILocalVariable(name: "seq", scope: !2296, file: !2, line: 1132, type: !92)
!2305 = distinct !DIAssignID()
!2306 = !DILocation(line: 0, scope: !2296)
!2307 = distinct !DIAssignID()
!2308 = distinct !DIAssignID()
!2309 = distinct !DIAssignID()
!2310 = distinct !DIAssignID()
!2311 = !DILocation(line: 1127, column: 5, scope: !2296)
!2312 = !DILocation(line: 1128, column: 5, scope: !2296)
!2313 = !DILocation(line: 1129, column: 5, scope: !2296)
!2314 = !DILocation(line: 1130, column: 5, scope: !2296)
!2315 = !DILocation(line: 1131, column: 5, scope: !2296)
!2316 = !DILocation(line: 1132, column: 75, scope: !2296, atomGroup: 1, atomRank: 3)
!2317 = !DILocation(line: 1132, column: 39, scope: !2296, atomGroup: 1, atomRank: 2)
!2318 = !DILocation(line: 1134, column: 27, scope: !2296)
!2319 = !DILocation(line: 1134, column: 5, scope: !2296)
!2320 = !DILocation(line: 1135, column: 28, scope: !2296)
!2321 = !DILocation(line: 1135, column: 14, scope: !2296, atomGroup: 2, atomRank: 2)
!2322 = !DILocation(line: 1135, column: 12, scope: !2296, atomGroup: 2, atomRank: 1)
!2323 = distinct !DIAssignID()
!2324 = !DILocation(line: 1136, column: 10, scope: !2296)
!2325 = !DILocation(line: 1136, column: 12, scope: !2296, atomGroup: 3, atomRank: 1)
!2326 = distinct !DIAssignID()
!2327 = !DILocation(line: 1137, column: 28, scope: !2296)
!2328 = !DILocation(line: 1137, column: 14, scope: !2296, atomGroup: 4, atomRank: 2)
!2329 = !DILocation(line: 1137, column: 10, scope: !2296)
!2330 = !DILocation(line: 1137, column: 12, scope: !2296, atomGroup: 4, atomRank: 1)
!2331 = distinct !DIAssignID()
!2332 = !DILocation(line: 1138, column: 10, scope: !2296)
!2333 = !DILocation(line: 1138, column: 12, scope: !2296, atomGroup: 5, atomRank: 1)
!2334 = distinct !DIAssignID()
!2335 = !DILocation(line: 1139, column: 5, scope: !2296)
!2336 = !DILocation(line: 1140, column: 14, scope: !2337)
!2337 = distinct !DILexicalBlock(scope: !2296, file: !2, line: 1140, column: 9)
!2338 = !DILocation(line: 1140, column: 27, scope: !2337)
!2339 = !DILocation(line: 1140, column: 19, scope: !2337, atomGroup: 6, atomRank: 2)
!2340 = !DILocation(line: 1143, column: 22, scope: !2296, atomGroup: 8, atomRank: 2)
!2341 = !DILocation(line: 1140, column: 29, scope: !2337, atomGroup: 6, atomRank: 1)
!2342 = !DILocation(line: 1140, column: 37, scope: !2337)
!2343 = !DILocation(line: 1140, column: 42, scope: !2337, atomGroup: 7, atomRank: 2)
!2344 = !DILocation(line: 1140, column: 29, scope: !2337, atomGroup: 7, atomRank: 1)
!2345 = !DILocation(line: 1141, column: 29, scope: !2346)
!2346 = distinct !DILexicalBlock(scope: !2337, file: !2, line: 1140, column: 53)
!2347 = !DILocation(line: 1141, column: 9, scope: !2346)
!2348 = !DILocation(line: 1144, column: 22, scope: !2296, atomGroup: 9, atomRank: 2)
!2349 = !DILocation(line: 1142, column: 5, scope: !2346)
!2350 = !DILocation(line: 1143, column: 10, scope: !2296)
!2351 = !DILocation(line: 1143, column: 15, scope: !2296, atomGroup: 8, atomRank: 1)
!2352 = !DILocation(line: 1144, column: 15, scope: !2296, atomGroup: 9, atomRank: 1)
!2353 = !DILocation(line: 1145, column: 27, scope: !2296)
!2354 = !DILocation(line: 1145, column: 5, scope: !2296)
!2355 = !DILocation(line: 1146, column: 40, scope: !2296)
!2356 = !DILocation(line: 1146, column: 24, scope: !2296)
!2357 = !DILocation(line: 1146, column: 5, scope: !2296)
!2358 = !DILocation(line: 1147, column: 5, scope: !2296)
!2359 = !DILocation(line: 1148, column: 11, scope: !2296, atomGroup: 10, atomRank: 1)
!2360 = distinct !DIAssignID()
!2361 = !DILocation(line: 1149, column: 5, scope: !2296)
!2362 = !DILocation(line: 1150, column: 18, scope: !2363)
!2363 = distinct !DILexicalBlock(scope: !2296, file: !2, line: 1150, column: 9)
!2364 = !DILocation(line: 1150, column: 16, scope: !2363, atomGroup: 11, atomRank: 2)
!2365 = !DILocation(line: 1154, column: 1, scope: !2296)
!2366 = !DILocation(line: 1154, column: 1, scope: !2296, atomGroup: 14, atomRank: 1)
!2367 = !DISubprogram(name: "Vec3_Sub", scope: !2, file: !2, line: 93, type: !1747, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2368 = !DISubprogram(name: "Vec3_Dot", scope: !2, file: !2, line: 94, type: !2369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2369 = !DISubroutineType(types: !2370)
!2370 = !{!119, !431, !431}
!2371 = distinct !DISubprogram(name: "BtlAiStep_SwitchQueued", scope: !2, file: !2, line: 1157, type: !293, scopeLine: 1157, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2372, keyInstructions: true)
!2372 = !{!2373, !2374, !2375, !2376}
!2373 = !DILocalVariable(name: "ai", arg: 1, scope: !2371, file: !2, line: 1157, type: !137)
!2374 = !DILocalVariable(name: "seq", scope: !2371, file: !2, line: 1158, type: !92)
!2375 = !DILocalVariable(name: "target", scope: !2371, file: !2, line: 1159, type: !26)
!2376 = !DILocalVariable(name: "want", scope: !2371, file: !2, line: 1160, type: !26)
!2377 = !DILocation(line: 0, scope: !2371)
!2378 = !DILocation(line: 1158, column: 75, scope: !2371, atomGroup: 1, atomRank: 3)
!2379 = !DILocation(line: 1158, column: 39, scope: !2371, atomGroup: 1, atomRank: 2)
!2380 = !DILocation(line: 1159, column: 49, scope: !2371)
!2381 = !DILocation(line: 1159, column: 18, scope: !2371, atomGroup: 2, atomRank: 2)
!2382 = !DILocation(line: 1160, column: 21, scope: !2371)
!2383 = !DILocation(line: 1160, column: 21, scope: !2371, atomGroup: 3, atomRank: 2)
!2384 = !DILocation(line: 1162, column: 17, scope: !2371, atomGroup: 5, atomRank: 3)
!2385 = !DILocation(line: 1162, column: 17, scope: !2371, atomGroup: 5, atomRank: 2)
!2386 = !DILocation(line: 1162, column: 5, scope: !2371, atomGroup: 5, atomRank: 1)
!2387 = !DISubprogram(name: "BtlCharApi_GetSwitchTarget", scope: !2, file: !2, line: 83, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2388 = distinct !DISubprogram(name: "BtlAiStep_Unk14", scope: !2, file: !2, line: 1181, type: !293, scopeLine: 1181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2389, keyInstructions: true)
!2389 = !{!2390, !2391, !2393, !2394, !2395, !2396, !2397, !2398, !2399, !2400}
!2390 = !DILocalVariable(name: "ai", arg: 1, scope: !2388, file: !2, line: 1181, type: !137)
!2391 = !DILocalVariable(name: "seq", scope: !2388, file: !2, line: 1182, type: !2392)
!2392 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 32)
!2393 = !DILocalVariable(name: "cls", scope: !2388, file: !2, line: 1183, type: !44)
!2394 = !DILocalVariable(name: "roll", scope: !2388, file: !2, line: 1184, type: !26)
!2395 = !DILocalVariable(name: "prof", scope: !2388, file: !2, line: 1185, type: !89)
!2396 = !DILocalVariable(name: "lo", scope: !2388, file: !2, line: 1186, type: !89)
!2397 = !DILocalVariable(name: "hi", scope: !2388, file: !2, line: 1187, type: !89)
!2398 = !DILocalVariable(name: "val", scope: !2388, file: !2, line: 1188, type: !124)
!2399 = !DILocalVariable(name: "a", scope: !2388, file: !2, line: 1189, type: !26)
!2400 = !DILocalVariable(name: "b", scope: !2388, file: !2, line: 1190, type: !26)
!2401 = !DILocation(line: 0, scope: !2388)
!2402 = !DILocation(line: 1182, column: 42, scope: !2388, atomGroup: 1, atomRank: 3)
!2403 = !DILocation(line: 1182, column: 37, scope: !2388, atomGroup: 1, atomRank: 2)
!2404 = !DILocation(line: 1183, column: 14, scope: !2388)
!2405 = !DILocation(line: 1183, column: 22, scope: !2388)
!2406 = !DILocation(line: 1183, column: 28, scope: !2388)
!2407 = !DILocation(line: 1183, column: 33, scope: !2388)
!2408 = !DILocation(line: 1183, column: 67, scope: !2388)
!2409 = !DILocation(line: 1183, column: 42, scope: !2388)
!2410 = !DILocation(line: 1183, column: 14, scope: !2388, atomGroup: 2, atomRank: 2)
!2411 = !DILocation(line: 1184, column: 16, scope: !2388, atomGroup: 3, atomRank: 2)
!2412 = !DILocation(line: 1185, column: 32, scope: !2388)
!2413 = !DILocation(line: 1185, column: 40, scope: !2388)
!2414 = !DILocation(line: 1185, column: 46, scope: !2388)
!2415 = !DILocation(line: 1185, column: 58, scope: !2388)
!2416 = !DILocation(line: 1185, column: 32, scope: !2388, atomGroup: 4, atomRank: 2)
!2417 = !DILocation(line: 1192, column: 18, scope: !2388)
!2418 = !DILocation(line: 1192, column: 18, scope: !2388, atomGroup: 7, atomRank: 2)
!2419 = !DILocation(line: 1192, column: 5, scope: !2388, atomGroup: 7, atomRank: 1)
!2420 = !DILocation(line: 1194, column: 36, scope: !2421)
!2421 = distinct !DILexicalBlock(scope: !2388, file: !2, line: 1192, column: 25)
!2422 = !DILocation(line: 1194, column: 43, scope: !2421)
!2423 = !DILocation(line: 1194, column: 50, scope: !2421)
!2424 = !DILocation(line: 0, scope: !1299, inlinedAt: !2425)
!2425 = distinct !DILocation(line: 1194, column: 13, scope: !2421)
!2426 = !DILocation(line: 1588, column: 15, scope: !1350, inlinedAt: !2425, atomGroup: 1, atomRank: 1)
!2427 = !DILocation(line: 1591, column: 32, scope: !1299, inlinedAt: !2425)
!2428 = !DILocation(line: 1591, column: 23, scope: !1299, inlinedAt: !2425)
!2429 = !DILocation(line: 1591, column: 38, scope: !1299, inlinedAt: !2425)
!2430 = !DILocation(line: 1591, column: 56, scope: !1299, inlinedAt: !2425)
!2431 = !DILocation(line: 1591, column: 54, scope: !1299, inlinedAt: !2425)
!2432 = !DILocation(line: 1591, column: 67, scope: !1299, inlinedAt: !2425)
!2433 = !DILocation(line: 1591, column: 17, scope: !1299, inlinedAt: !2425)
!2434 = !DILocation(line: 1591, column: 15, scope: !1299, inlinedAt: !2425, atomGroup: 3, atomRank: 2)
!2435 = !DILocation(line: 1195, column: 43, scope: !2421)
!2436 = !DILocation(line: 1195, column: 50, scope: !2421)
!2437 = !DILocation(line: 0, scope: !1299, inlinedAt: !2438)
!2438 = distinct !DILocation(line: 1195, column: 13, scope: !2421)
!2439 = !DILocation(line: 1591, column: 32, scope: !1299, inlinedAt: !2438)
!2440 = !DILocation(line: 1591, column: 23, scope: !1299, inlinedAt: !2438)
!2441 = !DILocation(line: 1591, column: 38, scope: !1299, inlinedAt: !2438)
!2442 = !DILocation(line: 1591, column: 54, scope: !1299, inlinedAt: !2438)
!2443 = !DILocation(line: 1591, column: 67, scope: !1299, inlinedAt: !2438)
!2444 = !DILocation(line: 1591, column: 17, scope: !1299, inlinedAt: !2438)
!2445 = !DILocation(line: 1591, column: 15, scope: !1299, inlinedAt: !2438, atomGroup: 3, atomRank: 2)
!2446 = !DILocation(line: 1196, column: 48, scope: !2421)
!2447 = !DILocation(line: 1196, column: 18, scope: !2421, atomGroup: 10, atomRank: 2)
!2448 = !DILocation(line: 1197, column: 61, scope: !2421)
!2449 = !DILocation(line: 1197, column: 45, scope: !2421)
!2450 = !DILocation(line: 1197, column: 18, scope: !2421, atomGroup: 11, atomRank: 2)
!2451 = !DILocation(line: 1198, column: 9, scope: !2421, atomGroup: 12, atomRank: 1)
!2452 = !DILocation(line: 1200, column: 36, scope: !2421)
!2453 = !DILocation(line: 1200, column: 43, scope: !2421)
!2454 = !DILocation(line: 1200, column: 50, scope: !2421)
!2455 = !DILocation(line: 0, scope: !1299, inlinedAt: !2456)
!2456 = distinct !DILocation(line: 1200, column: 13, scope: !2421)
!2457 = !DILocation(line: 1588, column: 15, scope: !1350, inlinedAt: !2456, atomGroup: 1, atomRank: 1)
!2458 = !DILocation(line: 1591, column: 32, scope: !1299, inlinedAt: !2456)
!2459 = !DILocation(line: 1591, column: 23, scope: !1299, inlinedAt: !2456)
!2460 = !DILocation(line: 1591, column: 38, scope: !1299, inlinedAt: !2456)
!2461 = !DILocation(line: 1591, column: 56, scope: !1299, inlinedAt: !2456)
!2462 = !DILocation(line: 1591, column: 54, scope: !1299, inlinedAt: !2456)
!2463 = !DILocation(line: 1591, column: 67, scope: !1299, inlinedAt: !2456)
!2464 = !DILocation(line: 1591, column: 17, scope: !1299, inlinedAt: !2456)
!2465 = !DILocation(line: 1591, column: 15, scope: !1299, inlinedAt: !2456, atomGroup: 3, atomRank: 2)
!2466 = !DILocation(line: 1201, column: 43, scope: !2421)
!2467 = !DILocation(line: 1201, column: 50, scope: !2421)
!2468 = !DILocation(line: 0, scope: !1299, inlinedAt: !2469)
!2469 = distinct !DILocation(line: 1201, column: 13, scope: !2421)
!2470 = !DILocation(line: 1591, column: 32, scope: !1299, inlinedAt: !2469)
!2471 = !DILocation(line: 1591, column: 23, scope: !1299, inlinedAt: !2469)
!2472 = !DILocation(line: 1591, column: 38, scope: !1299, inlinedAt: !2469)
!2473 = !DILocation(line: 1591, column: 54, scope: !1299, inlinedAt: !2469)
!2474 = !DILocation(line: 1591, column: 67, scope: !1299, inlinedAt: !2469)
!2475 = !DILocation(line: 1591, column: 17, scope: !1299, inlinedAt: !2469)
!2476 = !DILocation(line: 1591, column: 15, scope: !1299, inlinedAt: !2469, atomGroup: 3, atomRank: 2)
!2477 = !DILocation(line: 1202, column: 48, scope: !2421)
!2478 = !DILocation(line: 1202, column: 18, scope: !2421, atomGroup: 15, atomRank: 2)
!2479 = !DILocation(line: 1203, column: 61, scope: !2421)
!2480 = !DILocation(line: 1203, column: 45, scope: !2421)
!2481 = !DILocation(line: 1203, column: 18, scope: !2421, atomGroup: 16, atomRank: 2)
!2482 = !DILocation(line: 1204, column: 9, scope: !2421, atomGroup: 17, atomRank: 1)
!2483 = !DILocation(line: 0, scope: !2421)
!2484 = !DILocation(line: 1208, column: 18, scope: !2485, atomGroup: 19, atomRank: 2)
!2485 = distinct !DILexicalBlock(scope: !2388, file: !2, line: 1208, column: 9)
!2486 = !DILocation(line: 1208, column: 9, scope: !2485, atomGroup: 19, atomRank: 1)
!2487 = !DILocation(line: 1211, column: 14, scope: !2488, atomGroup: 21, atomRank: 2)
!2488 = distinct !DILexicalBlock(scope: !2388, file: !2, line: 1211, column: 9)
!2489 = !DILocation(line: 1211, column: 14, scope: !2488, atomGroup: 21, atomRank: 1)
!2490 = !DILocation(line: 1212, column: 27, scope: !2491)
!2491 = distinct !DILexicalBlock(scope: !2488, file: !2, line: 1211, column: 19)
!2492 = !DILocation(line: 1212, column: 32, scope: !2491)
!2493 = !DILocation(line: 1212, column: 37, scope: !2491, atomGroup: 22, atomRank: 2)
!2494 = !DILocation(line: 1212, column: 19, scope: !2491, atomGroup: 22, atomRank: 1)
!2495 = !DILocation(line: 1213, column: 5, scope: !2491)
!2496 = !DILocation(line: 1214, column: 18, scope: !2388, atomGroup: 23, atomRank: 2)
!2497 = !DILocation(line: 1214, column: 5, scope: !2388, atomGroup: 23, atomRank: 1)
!2498 = !DILocation(line: 1216, column: 17, scope: !2499, atomGroup: 24, atomRank: 2)
!2499 = distinct !DILexicalBlock(scope: !2500, file: !2, line: 1216, column: 13)
!2500 = distinct !DILexicalBlock(scope: !2388, file: !2, line: 1214, column: 25)
!2501 = !DILocation(line: 1216, column: 17, scope: !2499, atomGroup: 24, atomRank: 1)
!2502 = !DILocation(line: 1221, column: 39, scope: !2503)
!2503 = distinct !DILexicalBlock(scope: !2500, file: !2, line: 1221, column: 13)
!2504 = !DILocation(line: 1221, column: 13, scope: !2503)
!2505 = !DILocation(line: 1221, column: 13, scope: !2503, atomGroup: 27, atomRank: 2)
!2506 = !DILocation(line: 1221, column: 13, scope: !2503, atomGroup: 27, atomRank: 1)
!2507 = !DILocation(line: 1228, column: 5, scope: !2388, atomGroup: 31, atomRank: 1)
!2508 = !DILocation(line: 1229, column: 1, scope: !2388, atomGroup: 32, atomRank: 1)
!2509 = !DISubprogram(name: "BtlCharApi_GetClashCountB", scope: !297, file: !297, line: 60, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2510 = !DISubprogram(name: "BtlCharApi_GetClashCountA", scope: !297, file: !297, line: 61, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2511 = distinct !DISubprogram(name: "BtlAiStep_Unk15", scope: !2, file: !2, line: 1232, type: !293, scopeLine: 1232, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2512, keyInstructions: true)
!2512 = !{!2513, !2514, !2515, !2516, !2528, !2529}
!2513 = !DILocalVariable(name: "ai", arg: 1, scope: !2511, file: !2, line: 1232, type: !137)
!2514 = !DILocalVariable(name: "plan", scope: !2511, file: !2, line: 1233, type: !1192)
!2515 = !DILocalVariable(name: "busy", scope: !2511, file: !2, line: 1234, type: !26)
!2516 = !DILocalVariable(name: "p", scope: !2511, file: !2, line: 1235, type: !2517)
!2517 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2518, size: 32)
!2518 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiChrMoves", file: !297, line: 19, baseType: !2519)
!2519 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiChrMoves", file: !297, line: 15, size: 1280, elements: !2520)
!2520 = !{!2521, !2523, !2527}
!2521 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2519, file: !297, line: 16, baseType: !2522, size: 128)
!2522 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 128, elements: !196)
!2523 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !2519, file: !297, line: 17, baseType: !2524, size: 1136, offset: 128)
!2524 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 1136, elements: !2525)
!2525 = !{!2526}
!2526 = !DISubrange(count: 71)
!2527 = !DIDerivedType(tag: DW_TAG_member, name: "unk9E", scope: !2519, file: !297, line: 18, baseType: !800, size: 16, offset: 1264)
!2528 = !DILocalVariable(name: "step", scope: !2511, file: !2, line: 1236, type: !26)
!2529 = !DILocalVariable(name: "seq", scope: !2511, file: !2, line: 1237, type: !2392)
!2530 = !DILocation(line: 0, scope: !2511)
!2531 = !DILocation(line: 1233, column: 44, scope: !2511, atomGroup: 1, atomRank: 3)
!2532 = !DILocation(line: 1233, column: 39, scope: !2511, atomGroup: 1, atomRank: 2)
!2533 = !DILocation(line: 0, scope: !1759, inlinedAt: !2534)
!2534 = distinct !DILocation(line: 1234, column: 16, scope: !2511)
!2535 = !DILocation(line: 882, column: 75, scope: !1759, inlinedAt: !2534, atomGroup: 1, atomRank: 3)
!2536 = !DILocation(line: 882, column: 39, scope: !1759, inlinedAt: !2534, atomGroup: 1, atomRank: 2)
!2537 = !DILocation(line: 883, column: 117, scope: !1759, inlinedAt: !2534)
!2538 = !DILocation(line: 883, column: 123, scope: !1759, inlinedAt: !2534)
!2539 = !DILocation(line: 883, column: 44, scope: !1759, inlinedAt: !2534)
!2540 = !DILocation(line: 883, column: 44, scope: !1759, inlinedAt: !2534, atomGroup: 2, atomRank: 2)
!2541 = !DILocation(line: 884, column: 78, scope: !1759, inlinedAt: !2534)
!2542 = !DILocation(line: 884, column: 86, scope: !1759, inlinedAt: !2534)
!2543 = !DILocation(line: 884, column: 93, scope: !1759, inlinedAt: !2534)
!2544 = !DILocation(line: 884, column: 93, scope: !1759, inlinedAt: !2534, atomGroup: 3, atomRank: 2)
!2545 = !DILocation(line: 885, column: 48, scope: !1759, inlinedAt: !2534, atomGroup: 4, atomRank: 2)
!2546 = !DILocation(line: 886, column: 48, scope: !1759, inlinedAt: !2534)
!2547 = !DILocation(line: 886, column: 71, scope: !1759, inlinedAt: !2534)
!2548 = !DILocation(line: 886, column: 54, scope: !1759, inlinedAt: !2534)
!2549 = !DILocation(line: 886, column: 43, scope: !1759, inlinedAt: !2534, atomGroup: 5, atomRank: 2)
!2550 = !DILocation(line: 887, column: 42, scope: !1759, inlinedAt: !2534)
!2551 = !DILocation(line: 887, column: 17, scope: !1759, inlinedAt: !2534, atomGroup: 6, atomRank: 2)
!2552 = !DILocation(line: 889, column: 22, scope: !1759, inlinedAt: !2534)
!2553 = !DILocation(line: 889, column: 16, scope: !1759, inlinedAt: !2534)
!2554 = !DILocation(line: 889, column: 16, scope: !1759, inlinedAt: !2534, atomGroup: 8, atomRank: 2)
!2555 = !DILocation(line: 891, column: 15, scope: !1792, inlinedAt: !2534)
!2556 = !DILocation(line: 891, column: 19, scope: !1792, inlinedAt: !2534, atomGroup: 9, atomRank: 2)
!2557 = !DILocation(line: 891, column: 19, scope: !1792, inlinedAt: !2534, atomGroup: 9, atomRank: 1)
!2558 = !DILocation(line: 888, column: 20, scope: !1759, inlinedAt: !2534)
!2559 = !DILocation(line: 888, column: 14, scope: !1759, inlinedAt: !2534)
!2560 = !DILocation(line: 888, column: 14, scope: !1759, inlinedAt: !2534, atomGroup: 7, atomRank: 2)
!2561 = !DILocation(line: 894, column: 14, scope: !1799, inlinedAt: !2534)
!2562 = !DILocation(line: 894, column: 25, scope: !1799, inlinedAt: !2534, atomGroup: 11, atomRank: 2)
!2563 = !DILocation(line: 894, column: 34, scope: !1799, inlinedAt: !2534, atomGroup: 11, atomRank: 1)
!2564 = !DILocation(line: 897, column: 14, scope: !1803, inlinedAt: !2534)
!2565 = !DILocation(line: 897, column: 17, scope: !1803, inlinedAt: !2534, atomGroup: 14, atomRank: 2)
!2566 = !DILocation(line: 897, column: 25, scope: !1803, inlinedAt: !2534, atomGroup: 14, atomRank: 1)
!2567 = !DILocation(line: 897, column: 34, scope: !1803, inlinedAt: !2534)
!2568 = !DILocation(line: 897, column: 40, scope: !1803, inlinedAt: !2534)
!2569 = !DILocation(line: 897, column: 40, scope: !1803, inlinedAt: !2534, atomGroup: 15, atomRank: 2)
!2570 = !DILocation(line: 897, column: 25, scope: !1803, inlinedAt: !2534, atomGroup: 15, atomRank: 1)
!2571 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !2534)
!2572 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !2534, atomGroup: 17, atomRank: 2)
!2573 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !2534, atomGroup: 17, atomRank: 1)
!2574 = !DILocation(line: 903, column: 23, scope: !1759, inlinedAt: !2534)
!2575 = !DILocation(line: 903, column: 13, scope: !1759, inlinedAt: !2534, atomGroup: 19, atomRank: 2)
!2576 = !DILocation(line: 904, column: 25, scope: !1759, inlinedAt: !2534)
!2577 = !DILocation(line: 904, column: 16, scope: !1759, inlinedAt: !2534, atomGroup: 20, atomRank: 3)
!2578 = !DILocation(line: 904, column: 5, scope: !1759, inlinedAt: !2534, atomGroup: 20, atomRank: 1)
!2579 = !DILocation(line: 1235, column: 68, scope: !2511)
!2580 = !DILocation(line: 1235, column: 40, scope: !2511, atomGroup: 3, atomRank: 3)
!2581 = !DILocation(line: 1235, column: 40, scope: !2511, atomGroup: 3, atomRank: 2)
!2582 = !DILocation(line: 1240, column: 17, scope: !2511)
!2583 = !DILocation(line: 1240, column: 17, scope: !2511, atomGroup: 5, atomRank: 2)
!2584 = !DILocation(line: 1241, column: 19, scope: !2585, atomGroup: 6, atomRank: 2)
!2585 = distinct !DILexicalBlock(scope: !2511, file: !2, line: 1241, column: 9)
!2586 = !DILocation(line: 1241, column: 19, scope: !2585, atomGroup: 6, atomRank: 1)
!2587 = !DILocation(line: 1247, column: 12, scope: !2588)
!2588 = distinct !DILexicalBlock(scope: !2511, file: !2, line: 1247, column: 9)
!2589 = !DILocation(line: 1247, column: 9, scope: !2588)
!2590 = !DILocation(line: 1247, column: 24, scope: !2588, atomGroup: 10, atomRank: 2)
!2591 = !DILocation(line: 1247, column: 24, scope: !2588, atomGroup: 10, atomRank: 1)
!2592 = !DILocation(line: 1248, column: 20, scope: !2593)
!2593 = distinct !DILexicalBlock(scope: !2588, file: !2, line: 1247, column: 30)
!2594 = !DILocation(line: 1248, column: 20, scope: !2593, atomGroup: 11, atomRank: 2)
!2595 = !DILocation(line: 1248, column: 20, scope: !2593, atomGroup: 11, atomRank: 1)
!2596 = !DILocation(line: 1249, column: 5, scope: !2593)
!2597 = !DILocation(line: 1250, column: 16, scope: !2511)
!2598 = !DILocation(line: 1250, column: 13, scope: !2511)
!2599 = !DILocation(line: 1250, column: 13, scope: !2511, atomGroup: 12, atomRank: 3)
!2600 = !DILocation(line: 1250, column: 5, scope: !2511, atomGroup: 12, atomRank: 1)
!2601 = !DILocation(line: 1254, column: 45, scope: !2602)
!2602 = distinct !DILexicalBlock(scope: !2603, file: !2, line: 1254, column: 13)
!2603 = distinct !DILexicalBlock(scope: !2511, file: !2, line: 1250, column: 29)
!2604 = !DILocation(line: 1254, column: 13, scope: !2602)
!2605 = !DILocation(line: 1254, column: 58, scope: !2602, atomGroup: 13, atomRank: 2)
!2606 = !DILocation(line: 1254, column: 58, scope: !2602, atomGroup: 13, atomRank: 1)
!2607 = !DILocation(line: 1259, column: 11, scope: !2511)
!2608 = !DILocation(line: 1259, column: 20, scope: !2511, atomGroup: 16, atomRank: 1)
!2609 = !DILocation(line: 1260, column: 5, scope: !2511, atomGroup: 17, atomRank: 1)
!2610 = !DILocation(line: 1261, column: 1, scope: !2511, atomGroup: 18, atomRank: 1)
!2611 = !DISubprogram(name: "BtlCharApi_GetMoveTable", scope: !297, file: !297, line: 51, type: !2612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2612 = !DISubroutineType(types: !2613)
!2613 = !{!2614, !26}
!2614 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2518, size: 64)
!2615 = !DISubprogram(name: "BtlCharApi_IsMoveSlotActive", scope: !297, file: !297, line: 62, type: !2616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2616 = !DISubroutineType(types: !2617)
!2617 = !{!26, !26, !108}
!2618 = distinct !DISubprogram(name: "BtlAiStep_WaitNear2", scope: !2, file: !2, line: 1264, type: !293, scopeLine: 1264, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2619, keyInstructions: true)
!2619 = !{!2620, !2621, !2622}
!2620 = !DILocalVariable(name: "ai", arg: 1, scope: !2618, file: !2, line: 1264, type: !137)
!2621 = !DILocalVariable(name: "seq", scope: !2618, file: !2, line: 1265, type: !2392)
!2622 = !DILocalVariable(name: "move", scope: !2618, file: !2, line: 1266, type: !2623)
!2623 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !172, size: 32)
!2624 = !DILocation(line: 0, scope: !2618)
!2625 = !DILocation(line: 1265, column: 42, scope: !2618, atomGroup: 1, atomRank: 3)
!2626 = !DILocation(line: 1265, column: 37, scope: !2618, atomGroup: 1, atomRank: 2)
!2627 = !DILocation(line: 1268, column: 10, scope: !2618)
!2628 = !DILocation(line: 1268, column: 15, scope: !2618)
!2629 = !DILocation(line: 1268, column: 15, scope: !2618, atomGroup: 3, atomRank: 2)
!2630 = !DILocation(line: 1268, column: 15, scope: !2618, atomGroup: 3, atomRank: 1)
!2631 = !DILocation(line: 1269, column: 20, scope: !2632, atomGroup: 4, atomRank: 2)
!2632 = distinct !DILexicalBlock(scope: !2618, file: !2, line: 1269, column: 9)
!2633 = !DILocation(line: 1269, column: 20, scope: !2632, atomGroup: 4, atomRank: 1)
!2634 = !DILocation(line: 1266, column: 48, scope: !2618, atomGroup: 2, atomRank: 3)
!2635 = !DILocation(line: 1266, column: 43, scope: !2618, atomGroup: 2, atomRank: 2)
!2636 = !DILocation(line: 1272, column: 9, scope: !2637)
!2637 = distinct !DILexicalBlock(scope: !2618, file: !2, line: 1272, column: 9)
!2638 = !DILocation(line: 1272, column: 23, scope: !2637)
!2639 = !DILocation(line: 1272, column: 41, scope: !2637)
!2640 = !DILocation(line: 1272, column: 49, scope: !2637)
!2641 = !DILocation(line: 1272, column: 39, scope: !2637, atomGroup: 6, atomRank: 2)
!2642 = !DILocation(line: 1276, column: 1, scope: !2618, atomGroup: 9, atomRank: 1)
!2643 = distinct !DISubprogram(name: "BtlAiStep_FireSkill", scope: !2, file: !2, line: 1293, type: !293, scopeLine: 1293, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2644, keyInstructions: true)
!2644 = !{!2645, !2646, !2647, !2648, !2667, !2679, !2680, !2681, !2683, !2684, !2685, !2686, !2687, !2688}
!2645 = !DILocalVariable(name: "ai", arg: 1, scope: !2643, file: !2, line: 1293, type: !137)
!2646 = !DILocalVariable(name: "seq", scope: !2643, file: !2, line: 1294, type: !2392)
!2647 = !DILocalVariable(name: "plan", scope: !2643, file: !2, line: 1295, type: !1192)
!2648 = !DILocalVariable(name: "p", scope: !2643, file: !2, line: 1296, type: !2649)
!2649 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2650, size: 32)
!2650 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiChrSkills", file: !297, line: 27, baseType: !2651)
!2651 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiChrSkills", file: !297, line: 22, size: 3328, elements: !2652)
!2652 = !{!2653, !2657, !2661, !2665}
!2653 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2651, file: !297, line: 23, baseType: !2654, size: 2544)
!2654 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 2544, elements: !2655)
!2655 = !{!2656}
!2656 = !DISubrange(count: 318)
!2657 = !DIDerivedType(tag: DW_TAG_member, name: "unk13E", scope: !2651, file: !297, line: 24, baseType: !2658, size: 312, offset: 2544)
!2658 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 312, elements: !2659)
!2659 = !{!2660}
!2660 = !DISubrange(count: 39)
!2661 = !DIDerivedType(tag: DW_TAG_member, name: "unk165", scope: !2651, file: !297, line: 25, baseType: !2662, size: 440, offset: 2856)
!2662 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 440, elements: !2663)
!2663 = !{!2664}
!2664 = !DISubrange(count: 55)
!2665 = !DIDerivedType(tag: DW_TAG_member, name: "cost", scope: !2651, file: !297, line: 26, baseType: !2666, size: 32, offset: 3296)
!2666 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 32, elements: !306)
!2667 = !DILocalVariable(name: "act", scope: !2643, file: !2, line: 1297, type: !2668)
!2668 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2669, size: 32)
!2669 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiActTable", file: !104, line: 169, baseType: !2670)
!2670 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiActTable", file: !104, line: 165, size: 7248, elements: !2671)
!2671 = !{!2672, !2676, !2677}
!2672 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2670, file: !104, line: 166, baseType: !2673, size: 5184)
!2673 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 5184, elements: !2674)
!2674 = !{!2675}
!2675 = !DISubrange(count: 648)
!2676 = !DIDerivedType(tag: DW_TAG_member, name: "seqFlags", scope: !2670, file: !104, line: 167, baseType: !65, size: 2048, offset: 5184)
!2677 = !DIDerivedType(tag: DW_TAG_member, name: "actClass", scope: !2670, file: !104, line: 168, baseType: !2678, size: 8, offset: 7232)
!2678 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 8, elements: !306)
!2679 = !DILocalVariable(name: "busy", scope: !2643, file: !2, line: 1298, type: !26)
!2680 = !DILocalVariable(name: "rate", scope: !2643, file: !2, line: 1299, type: !119)
!2681 = !DILocalVariable(name: "top", scope: !2643, file: !2, line: 1300, type: !2682)
!2682 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 32)
!2683 = !DILocalVariable(name: "action", scope: !2643, file: !2, line: 1301, type: !124)
!2684 = !DILocalVariable(name: "cls", scope: !2643, file: !2, line: 1302, type: !800)
!2685 = !DILocalVariable(name: "tbl", scope: !2643, file: !2, line: 1303, type: !295)
!2686 = !DILocalVariable(name: "kind", scope: !2643, file: !2, line: 1304, type: !44)
!2687 = !DILocalVariable(name: "uc", scope: !2643, file: !2, line: 1305, type: !49)
!2688 = !DILabel(scope: !2643, name: "tail", file: !2, line: 1341, column: 1)
!2689 = !DILocation(line: 0, scope: !2643)
!2690 = !DILocation(line: 1294, column: 42, scope: !2643, atomGroup: 1, atomRank: 3)
!2691 = !DILocation(line: 1294, column: 37, scope: !2643, atomGroup: 1, atomRank: 2)
!2692 = !DILocation(line: 1295, column: 44, scope: !2643, atomGroup: 2, atomRank: 3)
!2693 = !DILocation(line: 1295, column: 39, scope: !2643, atomGroup: 2, atomRank: 2)
!2694 = !DILocation(line: 1296, column: 70, scope: !2643)
!2695 = !DILocation(line: 1296, column: 41, scope: !2643, atomGroup: 3, atomRank: 3)
!2696 = !DILocation(line: 1296, column: 41, scope: !2643, atomGroup: 3, atomRank: 2)
!2697 = !DILocation(line: 1297, column: 42, scope: !2643)
!2698 = !DILocation(line: 1297, column: 50, scope: !2643)
!2699 = !DILocation(line: 1297, column: 56, scope: !2643)
!2700 = !DILocation(line: 1297, column: 56, scope: !2643, atomGroup: 4, atomRank: 2)
!2701 = !DILocation(line: 0, scope: !1759, inlinedAt: !2702)
!2702 = distinct !DILocation(line: 1298, column: 16, scope: !2643)
!2703 = !DILocation(line: 883, column: 117, scope: !1759, inlinedAt: !2702)
!2704 = !DILocation(line: 883, column: 123, scope: !1759, inlinedAt: !2702)
!2705 = !DILocation(line: 883, column: 44, scope: !1759, inlinedAt: !2702)
!2706 = !DILocation(line: 883, column: 44, scope: !1759, inlinedAt: !2702, atomGroup: 2, atomRank: 2)
!2707 = !DILocation(line: 885, column: 48, scope: !1759, inlinedAt: !2702, atomGroup: 4, atomRank: 2)
!2708 = !DILocation(line: 886, column: 48, scope: !1759, inlinedAt: !2702)
!2709 = !DILocation(line: 886, column: 71, scope: !1759, inlinedAt: !2702)
!2710 = !DILocation(line: 886, column: 54, scope: !1759, inlinedAt: !2702)
!2711 = !DILocation(line: 886, column: 43, scope: !1759, inlinedAt: !2702, atomGroup: 5, atomRank: 2)
!2712 = !DILocation(line: 887, column: 42, scope: !1759, inlinedAt: !2702)
!2713 = !DILocation(line: 887, column: 17, scope: !1759, inlinedAt: !2702, atomGroup: 6, atomRank: 2)
!2714 = !DILocation(line: 889, column: 22, scope: !1759, inlinedAt: !2702)
!2715 = !DILocation(line: 889, column: 16, scope: !1759, inlinedAt: !2702)
!2716 = !DILocation(line: 889, column: 16, scope: !1759, inlinedAt: !2702, atomGroup: 8, atomRank: 2)
!2717 = !DILocation(line: 891, column: 15, scope: !1792, inlinedAt: !2702)
!2718 = !DILocation(line: 891, column: 19, scope: !1792, inlinedAt: !2702, atomGroup: 9, atomRank: 2)
!2719 = !DILocation(line: 891, column: 19, scope: !1792, inlinedAt: !2702, atomGroup: 9, atomRank: 1)
!2720 = !DILocation(line: 888, column: 20, scope: !1759, inlinedAt: !2702)
!2721 = !DILocation(line: 888, column: 14, scope: !1759, inlinedAt: !2702)
!2722 = !DILocation(line: 888, column: 14, scope: !1759, inlinedAt: !2702, atomGroup: 7, atomRank: 2)
!2723 = !DILocation(line: 894, column: 14, scope: !1799, inlinedAt: !2702)
!2724 = !DILocation(line: 894, column: 25, scope: !1799, inlinedAt: !2702, atomGroup: 11, atomRank: 2)
!2725 = !DILocation(line: 894, column: 34, scope: !1799, inlinedAt: !2702, atomGroup: 11, atomRank: 1)
!2726 = !DILocation(line: 897, column: 14, scope: !1803, inlinedAt: !2702)
!2727 = !DILocation(line: 897, column: 17, scope: !1803, inlinedAt: !2702, atomGroup: 14, atomRank: 2)
!2728 = !DILocation(line: 897, column: 25, scope: !1803, inlinedAt: !2702, atomGroup: 14, atomRank: 1)
!2729 = !DILocation(line: 897, column: 34, scope: !1803, inlinedAt: !2702)
!2730 = !DILocation(line: 897, column: 40, scope: !1803, inlinedAt: !2702)
!2731 = !DILocation(line: 897, column: 40, scope: !1803, inlinedAt: !2702, atomGroup: 15, atomRank: 2)
!2732 = !DILocation(line: 897, column: 25, scope: !1803, inlinedAt: !2702, atomGroup: 15, atomRank: 1)
!2733 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !2702)
!2734 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !2702, atomGroup: 17, atomRank: 2)
!2735 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !2702, atomGroup: 17, atomRank: 1)
!2736 = !DILocation(line: 903, column: 23, scope: !1759, inlinedAt: !2702)
!2737 = !DILocation(line: 903, column: 13, scope: !1759, inlinedAt: !2702, atomGroup: 19, atomRank: 2)
!2738 = !DILocation(line: 904, column: 25, scope: !1759, inlinedAt: !2702)
!2739 = !DILocation(line: 904, column: 16, scope: !1759, inlinedAt: !2702, atomGroup: 20, atomRank: 3)
!2740 = !DILocation(line: 904, column: 5, scope: !1759, inlinedAt: !2702, atomGroup: 20, atomRank: 1)
!2741 = !DILocation(line: 1299, column: 42, scope: !2643)
!2742 = !DILocation(line: 1299, column: 16, scope: !2643, atomGroup: 6, atomRank: 2)
!2743 = !DILocation(line: 1300, column: 107, scope: !2643)
!2744 = !DILocation(line: 1300, column: 113, scope: !2643)
!2745 = !DILocation(line: 1300, column: 34, scope: !2643)
!2746 = !DILocation(line: 1307, column: 15, scope: !2747)
!2747 = distinct !DILexicalBlock(scope: !2643, file: !2, line: 1307, column: 9)
!2748 = !DILocation(line: 1307, column: 20, scope: !2747, atomGroup: 8, atomRank: 2)
!2749 = !DILocation(line: 1307, column: 20, scope: !2747, atomGroup: 8, atomRank: 1)
!2750 = !DILocation(line: 1310, column: 42, scope: !2643)
!2751 = !DILocation(line: 1310, column: 17, scope: !2643, atomGroup: 10, atomRank: 2)
!2752 = !DILocation(line: 1311, column: 55, scope: !2643)
!2753 = !DILocation(line: 1311, column: 39, scope: !2643)
!2754 = !DILocation(line: 1311, column: 17, scope: !2643, atomGroup: 11, atomRank: 2)
!2755 = !DILocation(line: 1313, column: 19, scope: !2643)
!2756 = !DILocation(line: 1313, column: 14, scope: !2643)
!2757 = !DILocation(line: 1313, column: 14, scope: !2643, atomGroup: 13, atomRank: 2)
!2758 = !DILocation(line: 1314, column: 14, scope: !2643)
!2759 = !DILocation(line: 1314, column: 14, scope: !2643, atomGroup: 14, atomRank: 2)
!2760 = !DILocation(line: 1323, column: 20, scope: !2761)
!2761 = distinct !DILexicalBlock(scope: !2762, file: !2, line: 1322, column: 12)
!2762 = distinct !DILexicalBlock(scope: !2643, file: !2, line: 1315, column: 9)
!2763 = !DILocation(line: 1315, column: 19, scope: !2762, atomGroup: 15, atomRank: 1)
!2764 = !DILocation(line: 1316, column: 24, scope: !2765)
!2765 = distinct !DILexicalBlock(scope: !2766, file: !2, line: 1316, column: 13)
!2766 = distinct !DILexicalBlock(scope: !2762, file: !2, line: 1315, column: 46)
!2767 = !DILocation(line: 1316, column: 24, scope: !2765, atomGroup: 17, atomRank: 2)
!2768 = !DILocation(line: 1316, column: 24, scope: !2765, atomGroup: 17, atomRank: 1)
!2769 = !DILocation(line: 1317, column: 20, scope: !2770)
!2770 = distinct !DILexicalBlock(scope: !2771, file: !2, line: 1317, column: 17)
!2771 = distinct !DILexicalBlock(scope: !2765, file: !2, line: 1316, column: 32)
!2772 = !DILocation(line: 1317, column: 31, scope: !2770)
!2773 = !DILocation(line: 1317, column: 17, scope: !2770)
!2774 = !DILocation(line: 1317, column: 57, scope: !2770)
!2775 = !DILocation(line: 1317, column: 39, scope: !2770)
!2776 = !DILocation(line: 1317, column: 37, scope: !2770, atomGroup: 18, atomRank: 2)
!2777 = !DILocation(line: 1317, column: 37, scope: !2770, atomGroup: 18, atomRank: 1)
!2778 = !DILocation(line: 1320, column: 32, scope: !2771)
!2779 = !DILocation(line: 1320, column: 47, scope: !2771, atomGroup: 20, atomRank: 2)
!2780 = !DILocation(line: 1320, column: 24, scope: !2771, atomGroup: 20, atomRank: 1)
!2781 = !DILocation(line: 1321, column: 9, scope: !2771)
!2782 = !DILocation(line: 1323, column: 20, scope: !2761, atomGroup: 21, atomRank: 2)
!2783 = !DILocation(line: 1323, column: 20, scope: !2761, atomGroup: 21, atomRank: 1)
!2784 = !DILocation(line: 1324, column: 13, scope: !2785)
!2785 = distinct !DILexicalBlock(scope: !2761, file: !2, line: 1324, column: 13)
!2786 = !DILocation(line: 1324, column: 18, scope: !2785, atomGroup: 22, atomRank: 2)
!2787 = !DILocation(line: 1324, column: 18, scope: !2785, atomGroup: 22, atomRank: 1)
!2788 = !DILocation(line: 1327, column: 14, scope: !2761)
!2789 = !DILocation(line: 1327, column: 20, scope: !2761, atomGroup: 24, atomRank: 1)
!2790 = !DILocation(line: 1328, column: 18, scope: !2791)
!2791 = distinct !DILexicalBlock(scope: !2761, file: !2, line: 1328, column: 13)
!2792 = !DILocation(line: 1328, column: 31, scope: !2791)
!2793 = !DILocation(line: 1328, column: 15, scope: !2791)
!2794 = !DILocation(line: 1328, column: 37, scope: !2791, atomGroup: 25, atomRank: 2)
!2795 = !DILocation(line: 1328, column: 42, scope: !2791, atomGroup: 25, atomRank: 1)
!2796 = !DILocation(line: 1328, column: 45, scope: !2791)
!2797 = !DILocation(line: 1328, column: 68, scope: !2791, atomGroup: 26, atomRank: 2)
!2798 = !DILocation(line: 1328, column: 13, scope: !2791, atomGroup: 26, atomRank: 1)
!2799 = !DILocation(line: 1342, column: 28, scope: !2643)
!2800 = !DILocation(line: 1331, column: 20, scope: !2801, atomGroup: 28, atomRank: 2)
!2801 = distinct !DILexicalBlock(scope: !2761, file: !2, line: 1331, column: 13)
!2802 = !DILocation(line: 1331, column: 20, scope: !2801, atomGroup: 28, atomRank: 1)
!2803 = !DILocation(line: 1334, column: 14, scope: !2761)
!2804 = !DILocation(line: 1334, column: 19, scope: !2761, atomGroup: 30, atomRank: 1)
!2805 = !DILocation(line: 1335, column: 42, scope: !2806)
!2806 = distinct !DILexicalBlock(scope: !2761, file: !2, line: 1335, column: 13)
!2807 = !DILocation(line: 1335, column: 13, scope: !2806)
!2808 = !DILocation(line: 1335, column: 52, scope: !2806, atomGroup: 31, atomRank: 2)
!2809 = !DILocation(line: 1335, column: 52, scope: !2806, atomGroup: 31, atomRank: 1)
!2810 = !DILocation(line: 1336, column: 23, scope: !2811, atomGroup: 32, atomRank: 1)
!2811 = distinct !DILexicalBlock(scope: !2806, file: !2, line: 1335, column: 58)
!2812 = !DILocation(line: 1337, column: 13, scope: !2811, atomGroup: 33, atomRank: 1)
!2813 = !DILocation(line: 1341, column: 1, scope: !2643)
!2814 = !DILocation(line: 1342, column: 15, scope: !2643)
!2815 = !DILocation(line: 1342, column: 12, scope: !2643)
!2816 = !DILocation(line: 1342, column: 12, scope: !2643, atomGroup: 35, atomRank: 2)
!2817 = !DILocation(line: 1343, column: 14, scope: !2818, atomGroup: 36, atomRank: 2)
!2818 = distinct !DILexicalBlock(scope: !2643, file: !2, line: 1343, column: 9)
!2819 = !DILocation(line: 1343, column: 14, scope: !2818, atomGroup: 36, atomRank: 1)
!2820 = !DILocation(line: 1344, column: 20, scope: !2821, atomGroup: 37, atomRank: 2)
!2821 = distinct !DILexicalBlock(scope: !2822, file: !2, line: 1344, column: 13)
!2822 = distinct !DILexicalBlock(scope: !2818, file: !2, line: 1343, column: 20)
!2823 = !DILocation(line: 1344, column: 20, scope: !2821, atomGroup: 37, atomRank: 1)
!2824 = !DILocation(line: 1348, column: 20, scope: !2825, atomGroup: 40, atomRank: 1)
!2825 = distinct !DILexicalBlock(scope: !2822, file: !2, line: 1348, column: 13)
!2826 = !DILocation(line: 1352, column: 34, scope: !2827, atomGroup: 43, atomRank: 1)
!2827 = distinct !DILexicalBlock(scope: !2828, file: !2, line: 1352, column: 17)
!2828 = distinct !DILexicalBlock(scope: !2829, file: !2, line: 1351, column: 29)
!2829 = distinct !DILexicalBlock(scope: !2822, file: !2, line: 1351, column: 13)
!2830 = !DILocation(line: 1353, column: 28, scope: !2831, atomGroup: 45, atomRank: 1)
!2831 = distinct !DILexicalBlock(scope: !2832, file: !2, line: 1353, column: 21)
!2832 = distinct !DILexicalBlock(scope: !2827, file: !2, line: 1352, column: 53)
!2833 = !DILocation(line: 1362, column: 32, scope: !2834)
!2834 = distinct !DILexicalBlock(scope: !2832, file: !2, line: 1362, column: 21)
!2835 = !DILocation(line: 1362, column: 21, scope: !2834)
!2836 = !DILocation(line: 1362, column: 56, scope: !2834)
!2837 = !DILocation(line: 1362, column: 49, scope: !2834, atomGroup: 51, atomRank: 2)
!2838 = !DILocation(line: 1362, column: 49, scope: !2834, atomGroup: 51, atomRank: 1)
!2839 = !DILocation(line: 1368, column: 5, scope: !2643, atomGroup: 53, atomRank: 1)
!2840 = !DILocation(line: 1369, column: 1, scope: !2643, atomGroup: 54, atomRank: 1)
!2841 = !DISubprogram(name: "BtlCharApi_GetSkillTable", scope: !297, file: !297, line: 50, type: !2842, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2842 = !DISubroutineType(types: !2843)
!2843 = !{!2844, !26}
!2844 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2650, size: 64)
!2845 = !DISubprogram(name: "BtlCharApi_GetUnkE44B", scope: !297, file: !297, line: 66, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2846 = distinct !DISubprogram(name: "BtlAiStep_Unk18", scope: !2, file: !2, line: 1372, type: !293, scopeLine: 1372, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2847, keyInstructions: true)
!2847 = !{!2848, !2849, !2851, !2852, !2853, !2854}
!2848 = !DILocalVariable(name: "ai", arg: 1, scope: !2846, file: !2, line: 1372, type: !137)
!2849 = !DILocalVariable(name: "near", scope: !2846, file: !2, line: 1373, type: !2850)
!2850 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 160, elements: !177)
!2851 = !DILocalVariable(name: "far", scope: !2846, file: !2, line: 1374, type: !2850)
!2852 = !DILocalVariable(name: "seq", scope: !2846, file: !2, line: 1375, type: !2392)
!2853 = !DILocalVariable(name: "dist", scope: !2846, file: !2, line: 1376, type: !26)
!2854 = !DILocalVariable(name: "t", scope: !2846, file: !2, line: 1377, type: !26)
!2855 = distinct !DIAssignID()
!2856 = !DILocation(line: 0, scope: !2846)
!2857 = distinct !DIAssignID()
!2858 = distinct !DIAssignID()
!2859 = distinct !DIAssignID()
!2860 = !DILocation(line: 1375, column: 42, scope: !2846, atomGroup: 3, atomRank: 3)
!2861 = !DILocation(line: 1375, column: 37, scope: !2846, atomGroup: 3, atomRank: 2)
!2862 = !DILocation(line: 1376, column: 37, scope: !2846)
!2863 = !DILocation(line: 1376, column: 16, scope: !2846, atomGroup: 4, atomRank: 2)
!2864 = !DILocation(line: 1377, column: 18, scope: !2846)
!2865 = !DILocation(line: 1377, column: 18, scope: !2846, atomGroup: 5, atomRank: 2)
!2866 = !DILocation(line: 1379, column: 10, scope: !2846)
!2867 = !DILocation(line: 1379, column: 15, scope: !2846, atomGroup: 6, atomRank: 1)
!2868 = !DILocation(line: 1380, column: 20, scope: !2846, atomGroup: 7, atomRank: 2)
!2869 = !DILocation(line: 1380, column: 16, scope: !2846, atomGroup: 7, atomRank: 1)
!2870 = !DILocation(line: 1381, column: 22, scope: !2871, atomGroup: 8, atomRank: 2)
!2871 = distinct !DILexicalBlock(scope: !2846, file: !2, line: 1381, column: 9)
!2872 = !DILocation(line: 1381, column: 22, scope: !2871, atomGroup: 8, atomRank: 1)
!2873 = !DILocation(line: 1382, column: 18, scope: !2874, atomGroup: 9, atomRank: 2)
!2874 = distinct !DILexicalBlock(scope: !2875, file: !2, line: 1382, column: 13)
!2875 = distinct !DILexicalBlock(scope: !2871, file: !2, line: 1381, column: 29)
!2876 = !DILocation(line: 0, scope: !2874)
!2877 = !DILocation(line: 1387, column: 19, scope: !2875, atomGroup: 14, atomRank: 1)
!2878 = !DILocation(line: 1388, column: 5, scope: !2875)
!2879 = !DILocation(line: 0, scope: !2097, inlinedAt: !2880)
!2880 = distinct !DILocation(line: 1389, column: 12, scope: !2846)
!2881 = !DILocation(line: 982, column: 47, scope: !2097, inlinedAt: !2880)
!2882 = !DILocation(line: 982, column: 55, scope: !2097, inlinedAt: !2880)
!2883 = !DILocation(line: 982, column: 62, scope: !2097, inlinedAt: !2880)
!2884 = !DILocation(line: 982, column: 72, scope: !2097, inlinedAt: !2880)
!2885 = !DILocation(line: 982, column: 108, scope: !2097, inlinedAt: !2880)
!2886 = !DILocation(line: 982, column: 83, scope: !2097, inlinedAt: !2880)
!2887 = !DILocation(line: 982, column: 14, scope: !2097, inlinedAt: !2880)
!2888 = !DILocation(line: 982, column: 14, scope: !2097, inlinedAt: !2880, atomGroup: 1, atomRank: 2)
!2889 = !DILocation(line: 984, column: 15, scope: !2111, inlinedAt: !2880)
!2890 = !DILocation(line: 984, column: 24, scope: !2111, inlinedAt: !2880, atomGroup: 2, atomRank: 2)
!2891 = !DILocation(line: 1389, column: 5, scope: !2846, atomGroup: 16, atomRank: 1)
!2892 = !DISubprogram(name: "BtlCharApi_GetHp", scope: !297, file: !297, line: 53, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2893 = distinct !DISubprogram(name: "BtlAiStep_Unk19", scope: !2, file: !2, line: 1393, type: !293, scopeLine: 1393, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2894, keyInstructions: true)
!2894 = !{!2895, !2896, !2897, !2898, !2899, !2900}
!2895 = !DILocalVariable(name: "ai", arg: 1, scope: !2893, file: !2, line: 1393, type: !137)
!2896 = !DILocalVariable(name: "near", scope: !2893, file: !2, line: 1394, type: !2850)
!2897 = !DILocalVariable(name: "far", scope: !2893, file: !2, line: 1395, type: !2850)
!2898 = !DILocalVariable(name: "seq", scope: !2893, file: !2, line: 1396, type: !2392)
!2899 = !DILocalVariable(name: "dist", scope: !2893, file: !2, line: 1397, type: !26)
!2900 = !DILocalVariable(name: "t", scope: !2893, file: !2, line: 1398, type: !26)
!2901 = distinct !DIAssignID()
!2902 = !DILocation(line: 0, scope: !2893)
!2903 = distinct !DIAssignID()
!2904 = distinct !DIAssignID()
!2905 = distinct !DIAssignID()
!2906 = !DILocation(line: 1396, column: 42, scope: !2893, atomGroup: 3, atomRank: 3)
!2907 = !DILocation(line: 1396, column: 37, scope: !2893, atomGroup: 3, atomRank: 2)
!2908 = !DILocation(line: 1397, column: 37, scope: !2893)
!2909 = !DILocation(line: 1397, column: 16, scope: !2893, atomGroup: 4, atomRank: 2)
!2910 = !DILocation(line: 1398, column: 18, scope: !2893)
!2911 = !DILocation(line: 1398, column: 18, scope: !2893, atomGroup: 5, atomRank: 2)
!2912 = !DILocation(line: 1400, column: 10, scope: !2893)
!2913 = !DILocation(line: 1400, column: 15, scope: !2893, atomGroup: 6, atomRank: 1)
!2914 = !DILocation(line: 1401, column: 20, scope: !2893, atomGroup: 7, atomRank: 2)
!2915 = !DILocation(line: 1401, column: 16, scope: !2893, atomGroup: 7, atomRank: 1)
!2916 = !DILocation(line: 1402, column: 22, scope: !2917, atomGroup: 8, atomRank: 2)
!2917 = distinct !DILexicalBlock(scope: !2893, file: !2, line: 1402, column: 9)
!2918 = !DILocation(line: 1402, column: 22, scope: !2917, atomGroup: 8, atomRank: 1)
!2919 = !DILocation(line: 1403, column: 18, scope: !2920, atomGroup: 9, atomRank: 2)
!2920 = distinct !DILexicalBlock(scope: !2921, file: !2, line: 1403, column: 13)
!2921 = distinct !DILexicalBlock(scope: !2917, file: !2, line: 1402, column: 29)
!2922 = !DILocation(line: 0, scope: !2920)
!2923 = !DILocation(line: 1408, column: 19, scope: !2921, atomGroup: 14, atomRank: 1)
!2924 = !DILocation(line: 1409, column: 5, scope: !2921)
!2925 = !DILocation(line: 1410, column: 40, scope: !2893)
!2926 = !DILocation(line: 1410, column: 12, scope: !2893)
!2927 = !DILocation(line: 1410, column: 47, scope: !2893, atomGroup: 16, atomRank: 3)
!2928 = !DILocation(line: 1410, column: 47, scope: !2893, atomGroup: 16, atomRank: 2)
!2929 = !DILocation(line: 1410, column: 5, scope: !2893, atomGroup: 16, atomRank: 1)
!2930 = !DISubprogram(name: "BtlCharApi_GetStunTimer", scope: !297, file: !297, line: 63, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2931 = distinct !DISubprogram(name: "BtlAiStep_Unk20", scope: !2, file: !2, line: 1414, type: !293, scopeLine: 1414, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2932, keyInstructions: true)
!2932 = !{!2933}
!2933 = !DILocalVariable(name: "ai", arg: 1, scope: !2931, file: !2, line: 1414, type: !137)
!2934 = !DILocation(line: 0, scope: !2931)
!2935 = !DILocation(line: 1415, column: 43, scope: !2931)
!2936 = !DILocation(line: 1415, column: 12, scope: !2931)
!2937 = !DILocation(line: 1415, column: 50, scope: !2931, atomGroup: 1, atomRank: 3)
!2938 = !DILocation(line: 1415, column: 50, scope: !2931, atomGroup: 1, atomRank: 2)
!2939 = !DILocation(line: 1415, column: 5, scope: !2931, atomGroup: 1, atomRank: 1)
!2940 = !DISubprogram(name: "BtlCharApi_IsOppSkillFlag4", scope: !297, file: !297, line: 58, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2941 = distinct !DISubprogram(name: "BtlAiStep_Unk21", scope: !2, file: !2, line: 1419, type: !293, scopeLine: 1419, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2942, keyInstructions: true)
!2942 = !{!2943, !2944, !2945, !2946, !2947, !2948}
!2943 = !DILocalVariable(name: "ai", arg: 1, scope: !2941, file: !2, line: 1419, type: !137)
!2944 = !DILocalVariable(name: "near", scope: !2941, file: !2, line: 1420, type: !2850)
!2945 = !DILocalVariable(name: "far", scope: !2941, file: !2, line: 1421, type: !2850)
!2946 = !DILocalVariable(name: "seq", scope: !2941, file: !2, line: 1422, type: !2392)
!2947 = !DILocalVariable(name: "dist", scope: !2941, file: !2, line: 1423, type: !26)
!2948 = !DILocalVariable(name: "t", scope: !2941, file: !2, line: 1424, type: !26)
!2949 = distinct !DIAssignID()
!2950 = !DILocation(line: 0, scope: !2941)
!2951 = distinct !DIAssignID()
!2952 = distinct !DIAssignID()
!2953 = distinct !DIAssignID()
!2954 = !DILocation(line: 1422, column: 42, scope: !2941, atomGroup: 3, atomRank: 3)
!2955 = !DILocation(line: 1422, column: 37, scope: !2941, atomGroup: 3, atomRank: 2)
!2956 = !DILocation(line: 1423, column: 37, scope: !2941)
!2957 = !DILocation(line: 1423, column: 16, scope: !2941, atomGroup: 4, atomRank: 2)
!2958 = !DILocation(line: 1424, column: 18, scope: !2941)
!2959 = !DILocation(line: 1424, column: 18, scope: !2941, atomGroup: 5, atomRank: 2)
!2960 = !DILocation(line: 1426, column: 10, scope: !2941)
!2961 = !DILocation(line: 1426, column: 15, scope: !2941, atomGroup: 6, atomRank: 1)
!2962 = !DILocation(line: 1427, column: 20, scope: !2941, atomGroup: 7, atomRank: 2)
!2963 = !DILocation(line: 1427, column: 16, scope: !2941, atomGroup: 7, atomRank: 1)
!2964 = !DILocation(line: 1428, column: 22, scope: !2965, atomGroup: 8, atomRank: 2)
!2965 = distinct !DILexicalBlock(scope: !2941, file: !2, line: 1428, column: 9)
!2966 = !DILocation(line: 1428, column: 22, scope: !2965, atomGroup: 8, atomRank: 1)
!2967 = !DILocation(line: 1429, column: 18, scope: !2968, atomGroup: 9, atomRank: 2)
!2968 = distinct !DILexicalBlock(scope: !2969, file: !2, line: 1429, column: 13)
!2969 = distinct !DILexicalBlock(scope: !2965, file: !2, line: 1428, column: 29)
!2970 = !DILocation(line: 0, scope: !2968)
!2971 = !DILocation(line: 1434, column: 19, scope: !2969, atomGroup: 14, atomRank: 1)
!2972 = !DILocation(line: 1435, column: 5, scope: !2969)
!2973 = !DILocation(line: 1436, column: 38, scope: !2941)
!2974 = !DILocation(line: 1436, column: 12, scope: !2941)
!2975 = !DILocation(line: 1436, column: 45, scope: !2941, atomGroup: 16, atomRank: 3)
!2976 = !DILocation(line: 1436, column: 45, scope: !2941, atomGroup: 16, atomRank: 2)
!2977 = !DILocation(line: 1436, column: 5, scope: !2941, atomGroup: 16, atomRank: 1)
!2978 = !DISubprogram(name: "BtlCharApi_TestFlagBE", scope: !297, file: !297, line: 68, type: !377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2979 = distinct !DISubprogram(name: "BtlAiStep_WaitNear3", scope: !2, file: !2, line: 1440, type: !293, scopeLine: 1440, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !2980, keyInstructions: true)
!2980 = !{!2981, !2982, !2983}
!2981 = !DILocalVariable(name: "ai", arg: 1, scope: !2979, file: !2, line: 1440, type: !137)
!2982 = !DILocalVariable(name: "seq", scope: !2979, file: !2, line: 1441, type: !2392)
!2983 = !DILocalVariable(name: "move", scope: !2979, file: !2, line: 1442, type: !2623)
!2984 = !DILocation(line: 0, scope: !2979)
!2985 = !DILocation(line: 1441, column: 42, scope: !2979, atomGroup: 1, atomRank: 3)
!2986 = !DILocation(line: 1441, column: 37, scope: !2979, atomGroup: 1, atomRank: 2)
!2987 = !DILocation(line: 1444, column: 10, scope: !2979)
!2988 = !DILocation(line: 1444, column: 15, scope: !2979)
!2989 = !DILocation(line: 1444, column: 15, scope: !2979, atomGroup: 3, atomRank: 2)
!2990 = !DILocation(line: 1444, column: 15, scope: !2979, atomGroup: 3, atomRank: 1)
!2991 = !DILocation(line: 1445, column: 20, scope: !2992, atomGroup: 4, atomRank: 2)
!2992 = distinct !DILexicalBlock(scope: !2979, file: !2, line: 1445, column: 9)
!2993 = !DILocation(line: 1445, column: 20, scope: !2992, atomGroup: 4, atomRank: 1)
!2994 = !DILocation(line: 1442, column: 48, scope: !2979, atomGroup: 2, atomRank: 3)
!2995 = !DILocation(line: 1442, column: 43, scope: !2979, atomGroup: 2, atomRank: 2)
!2996 = !DILocation(line: 1448, column: 9, scope: !2997)
!2997 = distinct !DILexicalBlock(scope: !2979, file: !2, line: 1448, column: 9)
!2998 = !DILocation(line: 1448, column: 23, scope: !2997)
!2999 = !DILocation(line: 1448, column: 41, scope: !2997)
!3000 = !DILocation(line: 1448, column: 49, scope: !2997)
!3001 = !DILocation(line: 1448, column: 39, scope: !2997, atomGroup: 6, atomRank: 2)
!3002 = !DILocation(line: 1448, column: 39, scope: !2997, atomGroup: 6, atomRank: 1)
!3003 = !DILocation(line: 0, scope: !1759, inlinedAt: !3004)
!3004 = distinct !DILocation(line: 1451, column: 12, scope: !2979)
!3005 = !DILocation(line: 883, column: 117, scope: !1759, inlinedAt: !3004)
!3006 = !DILocation(line: 883, column: 123, scope: !1759, inlinedAt: !3004)
!3007 = !DILocation(line: 883, column: 44, scope: !1759, inlinedAt: !3004)
!3008 = !DILocation(line: 883, column: 44, scope: !1759, inlinedAt: !3004, atomGroup: 2, atomRank: 2)
!3009 = !DILocation(line: 884, column: 86, scope: !1759, inlinedAt: !3004)
!3010 = !DILocation(line: 884, column: 93, scope: !1759, inlinedAt: !3004)
!3011 = !DILocation(line: 884, column: 93, scope: !1759, inlinedAt: !3004, atomGroup: 3, atomRank: 2)
!3012 = !DILocation(line: 885, column: 48, scope: !1759, inlinedAt: !3004, atomGroup: 4, atomRank: 2)
!3013 = !DILocation(line: 886, column: 48, scope: !1759, inlinedAt: !3004)
!3014 = !DILocation(line: 886, column: 71, scope: !1759, inlinedAt: !3004)
!3015 = !DILocation(line: 886, column: 54, scope: !1759, inlinedAt: !3004)
!3016 = !DILocation(line: 886, column: 43, scope: !1759, inlinedAt: !3004, atomGroup: 5, atomRank: 2)
!3017 = !DILocation(line: 887, column: 42, scope: !1759, inlinedAt: !3004)
!3018 = !DILocation(line: 887, column: 17, scope: !1759, inlinedAt: !3004, atomGroup: 6, atomRank: 2)
!3019 = !DILocation(line: 889, column: 22, scope: !1759, inlinedAt: !3004)
!3020 = !DILocation(line: 889, column: 16, scope: !1759, inlinedAt: !3004)
!3021 = !DILocation(line: 889, column: 16, scope: !1759, inlinedAt: !3004, atomGroup: 8, atomRank: 2)
!3022 = !DILocation(line: 891, column: 15, scope: !1792, inlinedAt: !3004)
!3023 = !DILocation(line: 891, column: 19, scope: !1792, inlinedAt: !3004, atomGroup: 9, atomRank: 2)
!3024 = !DILocation(line: 891, column: 19, scope: !1792, inlinedAt: !3004, atomGroup: 9, atomRank: 1)
!3025 = !DILocation(line: 888, column: 20, scope: !1759, inlinedAt: !3004)
!3026 = !DILocation(line: 888, column: 14, scope: !1759, inlinedAt: !3004)
!3027 = !DILocation(line: 888, column: 14, scope: !1759, inlinedAt: !3004, atomGroup: 7, atomRank: 2)
!3028 = !DILocation(line: 894, column: 14, scope: !1799, inlinedAt: !3004)
!3029 = !DILocation(line: 894, column: 25, scope: !1799, inlinedAt: !3004, atomGroup: 11, atomRank: 2)
!3030 = !DILocation(line: 894, column: 34, scope: !1799, inlinedAt: !3004, atomGroup: 11, atomRank: 1)
!3031 = !DILocation(line: 897, column: 14, scope: !1803, inlinedAt: !3004)
!3032 = !DILocation(line: 897, column: 17, scope: !1803, inlinedAt: !3004, atomGroup: 14, atomRank: 2)
!3033 = !DILocation(line: 897, column: 25, scope: !1803, inlinedAt: !3004, atomGroup: 14, atomRank: 1)
!3034 = !DILocation(line: 897, column: 34, scope: !1803, inlinedAt: !3004)
!3035 = !DILocation(line: 897, column: 40, scope: !1803, inlinedAt: !3004)
!3036 = !DILocation(line: 897, column: 40, scope: !1803, inlinedAt: !3004, atomGroup: 15, atomRank: 2)
!3037 = !DILocation(line: 897, column: 25, scope: !1803, inlinedAt: !3004, atomGroup: 15, atomRank: 1)
!3038 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !3004)
!3039 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !3004, atomGroup: 17, atomRank: 2)
!3040 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !3004, atomGroup: 17, atomRank: 1)
!3041 = !DILocation(line: 903, column: 23, scope: !1759, inlinedAt: !3004)
!3042 = !DILocation(line: 903, column: 13, scope: !1759, inlinedAt: !3004, atomGroup: 19, atomRank: 2)
!3043 = !DILocation(line: 904, column: 25, scope: !1759, inlinedAt: !3004)
!3044 = !DILocation(line: 904, column: 16, scope: !1759, inlinedAt: !3004, atomGroup: 20, atomRank: 3)
!3045 = !DILocation(line: 904, column: 16, scope: !1759, inlinedAt: !3004, atomGroup: 20, atomRank: 2)
!3046 = !DILocation(line: 904, column: 5, scope: !1759, inlinedAt: !3004, atomGroup: 20, atomRank: 1)
!3047 = !DILocation(line: 1452, column: 1, scope: !2979, atomGroup: 9, atomRank: 1)
!3048 = distinct !DISubprogram(name: "BtlAiStep_Unk23", scope: !2, file: !2, line: 1455, type: !293, scopeLine: 1455, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !3049, keyInstructions: true)
!3049 = !{!3050, !3051, !3052, !3053, !3054, !3055}
!3050 = !DILocalVariable(name: "ai", arg: 1, scope: !3048, file: !2, line: 1455, type: !137)
!3051 = !DILocalVariable(name: "seq", scope: !3048, file: !2, line: 1456, type: !2392)
!3052 = !DILocalVariable(name: "busy", scope: !3048, file: !2, line: 1457, type: !26)
!3053 = !DILocalVariable(name: "p", scope: !3048, file: !2, line: 1458, type: !2649)
!3054 = !DILocalVariable(name: "cls", scope: !3048, file: !2, line: 1459, type: !44)
!3055 = !DILocalVariable(name: "n", scope: !3048, file: !2, line: 1460, type: !26)
!3056 = !DILocation(line: 0, scope: !3048)
!3057 = !DILocation(line: 1456, column: 42, scope: !3048, atomGroup: 1, atomRank: 3)
!3058 = !DILocation(line: 1456, column: 37, scope: !3048, atomGroup: 1, atomRank: 2)
!3059 = !DILocation(line: 0, scope: !1759, inlinedAt: !3060)
!3060 = distinct !DILocation(line: 1457, column: 16, scope: !3048)
!3061 = !DILocation(line: 883, column: 117, scope: !1759, inlinedAt: !3060)
!3062 = !DILocation(line: 883, column: 123, scope: !1759, inlinedAt: !3060)
!3063 = !DILocation(line: 883, column: 44, scope: !1759, inlinedAt: !3060)
!3064 = !DILocation(line: 883, column: 44, scope: !1759, inlinedAt: !3060, atomGroup: 2, atomRank: 2)
!3065 = !DILocation(line: 884, column: 78, scope: !1759, inlinedAt: !3060)
!3066 = !DILocation(line: 884, column: 86, scope: !1759, inlinedAt: !3060)
!3067 = !DILocation(line: 884, column: 93, scope: !1759, inlinedAt: !3060)
!3068 = !DILocation(line: 884, column: 93, scope: !1759, inlinedAt: !3060, atomGroup: 3, atomRank: 2)
!3069 = !DILocation(line: 885, column: 48, scope: !1759, inlinedAt: !3060, atomGroup: 4, atomRank: 2)
!3070 = !DILocation(line: 886, column: 48, scope: !1759, inlinedAt: !3060)
!3071 = !DILocation(line: 886, column: 71, scope: !1759, inlinedAt: !3060)
!3072 = !DILocation(line: 886, column: 54, scope: !1759, inlinedAt: !3060)
!3073 = !DILocation(line: 886, column: 43, scope: !1759, inlinedAt: !3060, atomGroup: 5, atomRank: 2)
!3074 = !DILocation(line: 887, column: 42, scope: !1759, inlinedAt: !3060)
!3075 = !DILocation(line: 887, column: 17, scope: !1759, inlinedAt: !3060, atomGroup: 6, atomRank: 2)
!3076 = !DILocation(line: 889, column: 22, scope: !1759, inlinedAt: !3060)
!3077 = !DILocation(line: 889, column: 16, scope: !1759, inlinedAt: !3060)
!3078 = !DILocation(line: 889, column: 16, scope: !1759, inlinedAt: !3060, atomGroup: 8, atomRank: 2)
!3079 = !DILocation(line: 891, column: 15, scope: !1792, inlinedAt: !3060)
!3080 = !DILocation(line: 891, column: 19, scope: !1792, inlinedAt: !3060, atomGroup: 9, atomRank: 2)
!3081 = !DILocation(line: 891, column: 19, scope: !1792, inlinedAt: !3060, atomGroup: 9, atomRank: 1)
!3082 = !DILocation(line: 888, column: 20, scope: !1759, inlinedAt: !3060)
!3083 = !DILocation(line: 888, column: 14, scope: !1759, inlinedAt: !3060)
!3084 = !DILocation(line: 888, column: 14, scope: !1759, inlinedAt: !3060, atomGroup: 7, atomRank: 2)
!3085 = !DILocation(line: 894, column: 14, scope: !1799, inlinedAt: !3060)
!3086 = !DILocation(line: 894, column: 25, scope: !1799, inlinedAt: !3060, atomGroup: 11, atomRank: 2)
!3087 = !DILocation(line: 894, column: 34, scope: !1799, inlinedAt: !3060, atomGroup: 11, atomRank: 1)
!3088 = !DILocation(line: 897, column: 14, scope: !1803, inlinedAt: !3060)
!3089 = !DILocation(line: 897, column: 17, scope: !1803, inlinedAt: !3060, atomGroup: 14, atomRank: 2)
!3090 = !DILocation(line: 897, column: 25, scope: !1803, inlinedAt: !3060, atomGroup: 14, atomRank: 1)
!3091 = !DILocation(line: 897, column: 34, scope: !1803, inlinedAt: !3060)
!3092 = !DILocation(line: 897, column: 40, scope: !1803, inlinedAt: !3060)
!3093 = !DILocation(line: 897, column: 40, scope: !1803, inlinedAt: !3060, atomGroup: 15, atomRank: 2)
!3094 = !DILocation(line: 897, column: 25, scope: !1803, inlinedAt: !3060, atomGroup: 15, atomRank: 1)
!3095 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !3060)
!3096 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !3060, atomGroup: 17, atomRank: 2)
!3097 = !DILocation(line: 900, column: 15, scope: !1811, inlinedAt: !3060, atomGroup: 17, atomRank: 1)
!3098 = !DILocation(line: 903, column: 23, scope: !1759, inlinedAt: !3060)
!3099 = !DILocation(line: 903, column: 13, scope: !1759, inlinedAt: !3060, atomGroup: 19, atomRank: 2)
!3100 = !DILocation(line: 904, column: 25, scope: !1759, inlinedAt: !3060)
!3101 = !DILocation(line: 904, column: 16, scope: !1759, inlinedAt: !3060, atomGroup: 20, atomRank: 3)
!3102 = !DILocation(line: 904, column: 5, scope: !1759, inlinedAt: !3060, atomGroup: 20, atomRank: 1)
!3103 = !DILocation(line: 1458, column: 70, scope: !3048)
!3104 = !DILocation(line: 1458, column: 41, scope: !3048, atomGroup: 3, atomRank: 3)
!3105 = !DILocation(line: 1458, column: 41, scope: !3048, atomGroup: 3, atomRank: 2)
!3106 = !DILocation(line: 1459, column: 14, scope: !3048)
!3107 = !DILocation(line: 1459, column: 22, scope: !3048)
!3108 = !DILocation(line: 1459, column: 28, scope: !3048)
!3109 = !DILocation(line: 1459, column: 33, scope: !3048)
!3110 = !DILocation(line: 1459, column: 67, scope: !3048)
!3111 = !DILocation(line: 1459, column: 42, scope: !3048)
!3112 = !DILocation(line: 1459, column: 14, scope: !3048, atomGroup: 4, atomRank: 2)
!3113 = !DILocation(line: 1462, column: 14, scope: !3114, atomGroup: 5, atomRank: 1)
!3114 = distinct !DILexicalBlock(scope: !3048, file: !2, line: 1462, column: 9)
!3115 = !DILocation(line: 1465, column: 9, scope: !3116)
!3116 = distinct !DILexicalBlock(scope: !3048, file: !2, line: 1465, column: 9)
!3117 = !DILocation(line: 1465, column: 32, scope: !3116, atomGroup: 7, atomRank: 2)
!3118 = !DILocation(line: 1465, column: 32, scope: !3116, atomGroup: 7, atomRank: 1)
!3119 = !DILocation(line: 1468, column: 18, scope: !3048)
!3120 = !DILocation(line: 1468, column: 18, scope: !3048, atomGroup: 9, atomRank: 2)
!3121 = !DILocation(line: 1468, column: 5, scope: !3048, atomGroup: 9, atomRank: 1)
!3122 = !DILocation(line: 1468, column: 5, scope: !3048, atomGroup: 122, atomRank: 1)
!3123 = !DILocation(line: 1500, column: 12, scope: !3124)
!3124 = distinct !DILexicalBlock(scope: !3048, file: !2, line: 1500, column: 9)
!3125 = !DILocation(line: 1500, column: 49, scope: !3124)
!3126 = !DILocation(line: 1500, column: 19, scope: !3124)
!3127 = !DILocation(line: 1500, column: 9, scope: !3124)
!3128 = !DILocation(line: 1500, column: 60, scope: !3124, atomGroup: 29, atomRank: 2)
!3129 = !DILocation(line: 1500, column: 60, scope: !3124, atomGroup: 29, atomRank: 1)
!3130 = !DILocation(line: 1503, column: 10, scope: !3048)
!3131 = !DILocation(line: 1503, column: 15, scope: !3048, atomGroup: 31, atomRank: 1)
!3132 = !DILocation(line: 1504, column: 38, scope: !3133)
!3133 = distinct !DILexicalBlock(scope: !3048, file: !2, line: 1504, column: 9)
!3134 = !DILocation(line: 1504, column: 9, scope: !3133)
!3135 = !DILocation(line: 1504, column: 48, scope: !3133, atomGroup: 32, atomRank: 2)
!3136 = !DILocation(line: 1504, column: 48, scope: !3133, atomGroup: 32, atomRank: 1)
!3137 = !DILocation(line: 1505, column: 19, scope: !3138, atomGroup: 33, atomRank: 1)
!3138 = distinct !DILexicalBlock(scope: !3133, file: !2, line: 1504, column: 54)
!3139 = !DILocation(line: 1506, column: 5, scope: !3138)
!3140 = !DILocation(line: 1507, column: 16, scope: !3048, atomGroup: 34, atomRank: 3)
!3141 = !DILocation(line: 1507, column: 16, scope: !3048, atomGroup: 34, atomRank: 2)
!3142 = !DILocation(line: 1507, column: 5, scope: !3048, atomGroup: 34, atomRank: 1)
!3143 = !DILocation(line: 1508, column: 1, scope: !3048, atomGroup: 35, atomRank: 1)
!3144 = !DISubprogram(name: "BtlCharApi_GetParamByte8F", scope: !297, file: !297, line: 69, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3145 = distinct !DISubprogram(name: "BtlAi_RunInstant", scope: !2, file: !2, line: 1513, type: !309, scopeLine: 1513, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !3146, keyInstructions: true)
!3146 = !{!3147, !3148}
!3147 = !DILocalVariable(name: "ai", arg: 1, scope: !3145, file: !2, line: 1513, type: !137)
!3148 = !DILocalVariable(name: "seq", scope: !3145, file: !2, line: 1514, type: !2392)
!3149 = !DILocation(line: 0, scope: !3145)
!3150 = !DILocation(line: 1514, column: 42, scope: !3145, atomGroup: 1, atomRank: 3)
!3151 = !DILocation(line: 1514, column: 37, scope: !3145, atomGroup: 1, atomRank: 2)
!3152 = !DILocation(line: 1516, column: 87, scope: !3145)
!3153 = !DILocation(line: 1516, column: 93, scope: !3145)
!3154 = !DILocation(line: 1516, column: 14, scope: !3145)
!3155 = !DILocation(line: 1516, column: 107, scope: !3145)
!3156 = !DILocation(line: 1516, column: 107, scope: !3145, atomGroup: 2, atomRank: 3)
!3157 = !DILocation(line: 1516, column: 5, scope: !3145, atomGroup: 2, atomRank: 1)
!3158 = !DILocation(line: 1518, column: 42, scope: !3159)
!3159 = distinct !DILexicalBlock(scope: !3145, file: !2, line: 1516, column: 112)
!3160 = !DILocation(line: 1518, column: 9, scope: !3159)
!3161 = !DILocation(line: 1519, column: 9, scope: !3159, atomGroup: 3, atomRank: 1)
!3162 = !DILocation(line: 1521, column: 20, scope: !3159)
!3163 = !DILocation(line: 1521, column: 20, scope: !3159, atomGroup: 4, atomRank: 2)
!3164 = !DILocation(line: 1521, column: 20, scope: !3159, atomGroup: 4, atomRank: 1)
!3165 = !DILocation(line: 1522, column: 9, scope: !3159, atomGroup: 5, atomRank: 1)
!3166 = !DILocation(line: 1524, column: 9, scope: !3159)
!3167 = !DILocation(line: 1525, column: 9, scope: !3159, atomGroup: 6, atomRank: 1)
!3168 = !DILocation(line: 1527, column: 1, scope: !3145, atomGroup: 7, atomRank: 1)
!3169 = !DISubprogram(name: "BtlCharApi_MarkIncomingBlast", scope: !297, file: !297, line: 49, type: !3170, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3170 = !DISubroutineType(types: !3171)
!3171 = !{null, !26}
!3172 = !DISubprogram(name: "BtlAi_NoteOpponent", scope: !104, file: !104, line: 211, type: !3173, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3173 = !DISubroutineType(types: !3174)
!3174 = !{null, !137, !26}
!3175 = distinct !DISubprogram(name: "BtlAi_RunSeq", scope: !2, file: !2, line: 1530, type: !309, scopeLine: 1530, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !3176, keyInstructions: true)
!3176 = !{!3177, !3178, !3179}
!3177 = !DILocalVariable(name: "ai", arg: 1, scope: !3175, file: !2, line: 1530, type: !137)
!3178 = !DILocalVariable(name: "out", scope: !3175, file: !2, line: 1531, type: !444)
!3179 = !DILocalVariable(name: "seq", scope: !3175, file: !2, line: 1532, type: !2392)
!3180 = !DILocation(line: 0, scope: !3175)
!3181 = !DILocation(line: 1531, column: 45, scope: !3175, atomGroup: 1, atomRank: 3)
!3182 = !DILocation(line: 1532, column: 42, scope: !3175, atomGroup: 2, atomRank: 3)
!3183 = !DILocation(line: 1532, column: 37, scope: !3175, atomGroup: 2, atomRank: 2)
!3184 = !DILocation(line: 1534, column: 5, scope: !3175)
!3185 = !DILocation(line: 1535, column: 14, scope: !3186)
!3186 = distinct !DILexicalBlock(scope: !3175, file: !2, line: 1535, column: 9)
!3187 = !DILocation(line: 1535, column: 20, scope: !3186, atomGroup: 3, atomRank: 2)
!3188 = !DILocation(line: 1535, column: 20, scope: !3186, atomGroup: 3, atomRank: 1)
!3189 = !DILocation(line: 1536, column: 97, scope: !3190)
!3190 = distinct !DILexicalBlock(scope: !3186, file: !2, line: 1535, column: 25)
!3191 = !DILocation(line: 1536, column: 18, scope: !3190)
!3192 = !DILocation(line: 1536, column: 111, scope: !3190, atomGroup: 4, atomRank: 2)
!3193 = !DILocation(line: 1536, column: 9, scope: !3190, atomGroup: 4, atomRank: 1)
!3194 = !DILocation(line: 0, scope: !3145, inlinedAt: !3195)
!3195 = distinct !DILocation(line: 1538, column: 13, scope: !3196)
!3196 = distinct !DILexicalBlock(scope: !3190, file: !2, line: 1536, column: 115)
!3197 = !DILocation(line: 1516, column: 107, scope: !3145, inlinedAt: !3195)
!3198 = !DILocation(line: 1516, column: 107, scope: !3145, inlinedAt: !3195, atomGroup: 2, atomRank: 3)
!3199 = !DILocation(line: 1516, column: 5, scope: !3145, inlinedAt: !3195, atomGroup: 2, atomRank: 1)
!3200 = !DILocation(line: 1518, column: 42, scope: !3159, inlinedAt: !3195)
!3201 = !DILocation(line: 1518, column: 9, scope: !3159, inlinedAt: !3195)
!3202 = !DILocation(line: 1519, column: 9, scope: !3159, inlinedAt: !3195, atomGroup: 3, atomRank: 1)
!3203 = !DILocation(line: 1521, column: 20, scope: !3159, inlinedAt: !3195)
!3204 = !DILocation(line: 1521, column: 20, scope: !3159, inlinedAt: !3195, atomGroup: 4, atomRank: 2)
!3205 = !DILocation(line: 1521, column: 20, scope: !3159, inlinedAt: !3195, atomGroup: 4, atomRank: 1)
!3206 = !DILocation(line: 1522, column: 9, scope: !3159, inlinedAt: !3195, atomGroup: 5, atomRank: 1)
!3207 = !DILocation(line: 1524, column: 9, scope: !3159, inlinedAt: !3195)
!3208 = !DILocation(line: 1525, column: 9, scope: !3159, inlinedAt: !3195, atomGroup: 6, atomRank: 1)
!3209 = !DILocation(line: 1539, column: 23, scope: !3196)
!3210 = !DILocation(line: 1539, column: 23, scope: !3196, atomGroup: 5, atomRank: 2)
!3211 = !DILocation(line: 1539, column: 23, scope: !3196, atomGroup: 5, atomRank: 1)
!3212 = !DILocation(line: 1540, column: 13, scope: !3196, atomGroup: 6, atomRank: 1)
!3213 = !DILocation(line: 1542, column: 13, scope: !3196)
!3214 = !DILocation(line: 1543, column: 13, scope: !3196, atomGroup: 7, atomRank: 1)
!3215 = !DILocation(line: 1545, column: 13, scope: !3196)
!3216 = !DILocation(line: 1546, column: 13, scope: !3196, atomGroup: 8, atomRank: 1)
!3217 = !DILocation(line: 1548, column: 13, scope: !3196)
!3218 = !DILocation(line: 1549, column: 13, scope: !3196, atomGroup: 9, atomRank: 1)
!3219 = !DILocation(line: 1551, column: 13, scope: !3196)
!3220 = !DILocation(line: 1552, column: 13, scope: !3196, atomGroup: 10, atomRank: 1)
!3221 = !DILocation(line: 1554, column: 84, scope: !3196)
!3222 = !DILocation(line: 1554, column: 62, scope: !3196)
!3223 = !DILocation(line: 1554, column: 13, scope: !3196)
!3224 = !DILocation(line: 1555, column: 13, scope: !3196, atomGroup: 11, atomRank: 1)
!3225 = !DILocation(line: 1557, column: 9, scope: !3190)
!3226 = !DILocation(line: 1558, column: 5, scope: !3190)
!3227 = !DILocation(line: 1559, column: 1, scope: !3175, atomGroup: 12, atomRank: 1)
!3228 = !DISubprogram(name: "BtlAiMove_Dispatch", scope: !297, file: !297, line: 43, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3229 = !DISubprogram(name: "BtlAiCombo_Dispatch", scope: !297, file: !297, line: 44, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3230 = !DISubprogram(name: "BtlAiFollow_Dispatch", scope: !297, file: !297, line: 45, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3231 = !DISubprogram(name: "BtlAiAct36_Dispatch", scope: !297, file: !297, line: 46, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3232 = !DISubprogram(name: "BtlAiPad_EndFrame", scope: !297, file: !297, line: 42, type: !3233, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3233 = !DISubroutineType(types: !3234)
!3234 = !{null, !630}
!3235 = distinct !DISubprogram(name: "BtlAi_SendInput", scope: !2, file: !2, line: 1562, type: !309, scopeLine: 1562, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !17, retainedNodes: !3236, keyInstructions: true)
!3236 = !{!3237, !3238, !3240, !3243, !3244, !3245}
!3237 = !DILocalVariable(name: "ai", arg: 1, scope: !3235, file: !2, line: 1562, type: !137)
!3238 = !DILocalVariable(name: "behavior", scope: !3239, file: !2, line: 1566, type: !28)
!3239 = distinct !DILexicalBlock(scope: !3235, file: !2, line: 1564, column: 5)
!3240 = !DILocalVariable(name: "c", scope: !3241, file: !2, line: 1568, type: !84)
!3241 = distinct !DILexicalBlock(scope: !3242, file: !2, line: 1567, column: 98)
!3242 = distinct !DILexicalBlock(scope: !3239, file: !2, line: 1567, column: 9)
!3243 = !DILocalVariable(name: "g", scope: !3241, file: !2, line: 1568, type: !311)
!3244 = !DILocalVariable(name: "buttons", scope: !3241, file: !2, line: 1568, type: !109)
!3245 = !DILocalVariable(name: "beat", scope: !3246, file: !2, line: 1573, type: !28)
!3246 = distinct !DILexicalBlock(scope: !3247, file: !2, line: 1573, column: 22)
!3247 = distinct !DILexicalBlock(scope: !3241, file: !2, line: 1573, column: 10)
!3248 = !DILocation(line: 0, scope: !3235)
!3249 = !DILocation(line: 1566, column: 19, scope: !3239, atomGroup: 1, atomRank: 2)
!3250 = !DILocation(line: 0, scope: !3239)
!3251 = !DILocation(line: 1567, column: 10, scope: !3242)
!3252 = !DILocation(line: 1567, column: 10, scope: !3242, atomGroup: 2, atomRank: 2)
!3253 = !DILocation(line: 1567, column: 26, scope: !3242, atomGroup: 2, atomRank: 1)
!3254 = !DILocation(line: 1567, column: 29, scope: !3242)
!3255 = !DILocation(line: 1567, column: 29, scope: !3242, atomGroup: 3, atomRank: 2)
!3256 = !DILocation(line: 1567, column: 52, scope: !3242, atomGroup: 3, atomRank: 1)
!3257 = !DILocation(line: 1567, column: 55, scope: !3242)
!3258 = !DILocation(line: 1567, column: 71, scope: !3242, atomGroup: 4, atomRank: 2)
!3259 = !DILocation(line: 1567, column: 74, scope: !3242, atomGroup: 4, atomRank: 1)
!3260 = !DILocation(line: 1567, column: 76, scope: !3242)
!3261 = !DILocation(line: 1567, column: 93, scope: !3242, atomGroup: 5, atomRank: 2)
!3262 = !DILocation(line: 1567, column: 52, scope: !3242, atomGroup: 5, atomRank: 1)
!3263 = !DILocation(line: 1568, column: 47, scope: !3241)
!3264 = !DILocation(line: 1568, column: 31, scope: !3241, atomGroup: 6, atomRank: 3)
!3265 = !DILocation(line: 1568, column: 31, scope: !3241, atomGroup: 6, atomRank: 2)
!3266 = !DILocation(line: 0, scope: !3241)
!3267 = !DILocation(line: 1568, column: 77, scope: !3241, atomGroup: 8, atomRank: 2)
!3268 = !DILocation(line: 1568, column: 77, scope: !3241, atomGroup: 8, atomRank: 1)
!3269 = !DILocation(line: 1568, column: 125, scope: !3241)
!3270 = !DILocation(line: 1568, column: 102, scope: !3241)
!3271 = !DILocation(line: 1568, column: 147, scope: !3241)
!3272 = !DILocation(line: 1569, column: 14, scope: !3273)
!3273 = distinct !DILexicalBlock(scope: !3241, file: !2, line: 1569, column: 10)
!3274 = !DILocation(line: 1569, column: 18, scope: !3273, atomGroup: 11, atomRank: 2)
!3275 = !DILocation(line: 1569, column: 12, scope: !3273, atomGroup: 11, atomRank: 1)
!3276 = !DILocation(line: 1570, column: 10, scope: !3277)
!3277 = distinct !DILexicalBlock(scope: !3241, file: !2, line: 1570, column: 10)
!3278 = !DILocation(line: 1570, column: 10, scope: !3277, atomGroup: 13, atomRank: 2)
!3279 = !DILocation(line: 1570, column: 46, scope: !3277, atomGroup: 13, atomRank: 1)
!3280 = !DILocation(line: 1570, column: 65, scope: !3277)
!3281 = !DILocation(line: 1570, column: 65, scope: !3277, atomGroup: 15, atomRank: 2)
!3282 = !DILocation(line: 1570, column: 60, scope: !3277)
!3283 = !DILocation(line: 1570, column: 64, scope: !3277, atomGroup: 15, atomRank: 1)
!3284 = !DILocation(line: 1571, column: 10, scope: !3285)
!3285 = distinct !DILexicalBlock(scope: !3241, file: !2, line: 1571, column: 10)
!3286 = !DILocation(line: 1571, column: 10, scope: !3285, atomGroup: 16, atomRank: 2)
!3287 = !DILocation(line: 1571, column: 10, scope: !3285, atomGroup: 16, atomRank: 1)
!3288 = !DILocation(line: 1571, column: 56, scope: !3285)
!3289 = !DILocation(line: 1571, column: 56, scope: !3285, atomGroup: 17, atomRank: 2)
!3290 = !DILocation(line: 1571, column: 51, scope: !3285)
!3291 = !DILocation(line: 1571, column: 55, scope: !3285, atomGroup: 17, atomRank: 1)
!3292 = !DILocation(line: 1572, column: 18, scope: !3293, atomGroup: 18, atomRank: 2)
!3293 = distinct !DILexicalBlock(scope: !3241, file: !2, line: 1572, column: 10)
!3294 = !DILocation(line: 1572, column: 18, scope: !3293, atomGroup: 18, atomRank: 1)
!3295 = !DILocation(line: 1572, column: 55, scope: !3296)
!3296 = distinct !DILexicalBlock(scope: !3293, file: !2, line: 1572, column: 22)
!3297 = !DILocation(line: 1572, column: 65, scope: !3296)
!3298 = !DILocation(line: 1572, column: 69, scope: !3296)
!3299 = !DILocation(line: 1572, column: 85, scope: !3296)
!3300 = !DILocation(line: 1572, column: 100, scope: !3296)
!3301 = !DILocation(line: 1572, column: 23, scope: !3296)
!3302 = !DILocation(line: 1572, column: 108, scope: !3296, atomGroup: 19, atomRank: 1)
!3303 = !DILocation(line: 1573, column: 18, scope: !3247, atomGroup: 20, atomRank: 2)
!3304 = !DILocation(line: 1573, column: 18, scope: !3247, atomGroup: 20, atomRank: 1)
!3305 = !DILocation(line: 1573, column: 32, scope: !3246)
!3306 = !DILocation(line: 1573, column: 51, scope: !3246, atomGroup: 21, atomRank: 2)
!3307 = !DILocation(line: 0, scope: !3246)
!3308 = !DILocation(line: 1574, column: 19, scope: !3309, atomGroup: 22, atomRank: 2)
!3309 = distinct !DILexicalBlock(scope: !3246, file: !2, line: 1574, column: 11)
!3310 = !DILocation(line: 1574, column: 22, scope: !3309, atomGroup: 22, atomRank: 1)
!3311 = !DILocation(line: 1574, column: 25, scope: !3309)
!3312 = !DILocation(line: 1574, column: 25, scope: !3309, atomGroup: 23, atomRank: 2)
!3313 = !DILocation(line: 1574, column: 22, scope: !3309, atomGroup: 23, atomRank: 1)
!3314 = !DILocation(line: 1575, column: 16, scope: !3315)
!3315 = distinct !DILexicalBlock(scope: !3309, file: !2, line: 1575, column: 16)
!3316 = !DILocation(line: 1575, column: 21, scope: !3315)
!3317 = !DILocation(line: 1575, column: 25, scope: !3315)
!3318 = !DILocation(line: 1575, column: 20, scope: !3315, atomGroup: 25, atomRank: 2)
!3319 = !DILocation(line: 1575, column: 20, scope: !3315, atomGroup: 25, atomRank: 1)
!3320 = !DILocation(line: 1576, column: 20, scope: !3321, atomGroup: 27, atomRank: 2)
!3321 = distinct !DILexicalBlock(scope: !3315, file: !2, line: 1576, column: 16)
!3322 = !DILocation(line: 1576, column: 20, scope: !3321, atomGroup: 27, atomRank: 1)
!3323 = !DILocation(line: 1576, column: 47, scope: !3321)
!3324 = !DILocation(line: 1576, column: 37, scope: !3321)
!3325 = !DILocation(line: 1576, column: 57, scope: !3321)
!3326 = !DILocation(line: 1576, column: 55, scope: !3321, atomGroup: 28, atomRank: 2)
!3327 = !DILocation(line: 1576, column: 24, scope: !3321)
!3328 = !DILocation(line: 1578, column: 39, scope: !3241)
!3329 = !DILocation(line: 1578, column: 7, scope: !3241)
!3330 = !DILocation(line: 1578, column: 58, scope: !3241, atomGroup: 29, atomRank: 1)
!3331 = !DILocation(line: 1582, column: 37, scope: !3235)
!3332 = !DILocation(line: 1582, column: 48, scope: !3235)
!3333 = !DILocation(line: 1582, column: 52, scope: !3235)
!3334 = !DILocation(line: 1582, column: 69, scope: !3235)
!3335 = !DILocation(line: 1582, column: 85, scope: !3235)
!3336 = !DILocation(line: 1582, column: 5, scope: !3235)
!3337 = !DILocation(line: 1583, column: 1, scope: !3235)
!3338 = !DILocation(line: 1583, column: 1, scope: !3235, atomGroup: 30, atomRank: 1)
!3339 = !DISubprogram(name: "Port_Setting", scope: !2, file: !2, line: 1564, type: !3340, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3340 = !DISubroutineType(types: !3341)
!3341 = !{!28, !3342, !28}
!3342 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3343, size: 64)
!3343 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!3344 = !DISubprogram(name: "Port_NetActive", scope: !2, file: !2, line: 1564, type: !3345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3345 = !DISubroutineType(types: !3346)
!3346 = !{!28}
!3347 = !DISubprogram(name: "BattleReplay_IsActive", scope: !2, file: !2, line: 1564, type: !3345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3348 = !DISubprogram(name: "Battle_GetMode", scope: !2, file: !2, line: 1564, type: !3345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3349 = !DISubprogram(name: "Port_ModesFight", scope: !2, file: !2, line: 1564, type: !3345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3350 = !DISubprogram(name: "BtlChar_Get", scope: !2, file: !2, line: 1565, type: !3351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3351 = !DISubroutineType(types: !3352)
!3352 = !{!3353, !28}
!3353 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!3354 = !DISubprogram(name: "BtlMember_GetActive", scope: !2, file: !2, line: 1565, type: !3355, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3355 = !DISubroutineType(types: !3356)
!3356 = !{!3353, !3353}
!3357 = !DISubprogram(name: "BtlCharApi_SetInjectedInput", scope: !297, file: !297, line: 37, type: !3358, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3358 = !DISubroutineType(types: !3359)
!3359 = !{null, !26, !108, !119, !119}
!3360 = !DISubprogram(name: "BtlAiMgr_GetFrame", scope: !2, file: !2, line: 1564, type: !3345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3361 = !DISubprogram(name: "BtlChar_TestFlag", scope: !2, file: !2, line: 1565, type: !3362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3362 = !DISubroutineType(types: !3363)
!3363 = !{!28, !3353, !28}

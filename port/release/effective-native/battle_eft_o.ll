; ModuleID = '/src/src/battle/eft_o.c'
source_filename = "/src/src/battle/eft_o.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftOTexEntry = type { i64, i64 }
%struct.EftRay = type { %struct.ListNode, %struct.EftRaysRect, %struct.EftRaysKeyAnim, i32, float, float, float, float, float, float, i32, [3 x i32], [4 x float], float, float, i32, i16, i16, i32, [3 x i32] }
%struct.ListNode = type { i32, i32 }
%struct.EftRaysRect = type { %struct.EftOColor, float, float, float }
%struct.EftOColor = type { i8, i8, i8, i8 }
%struct.EftRaysKeyAnim = type { float, float, float }
%struct.EftRaysRayDef = type { [3 x %struct.EftRaysKey], %struct.Vec4, float, [3 x float], %struct.Vec4, float, float, float, float, i16, i8, [5 x i8] }
%struct.EftRaysKey = type { float, float, float, %struct.EftOColor }
%struct.Vec4 = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }

@gEftBoltPool = external local_unnamed_addr global i32, align 4
@gEftBoltList = external local_unnamed_addr global i32, align 4
@gEftBoltTaskClass = external global [6 x i32], align 16
@gEftRays = external local_unnamed_addr global i32, align 4
@gEftRaysClass = external global [6 x i32], align 16
@gBtlCamView = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBolt_UpdateTex(ptr noundef writeonly captures(none) initializes((3736, 3744)) %0) local_unnamed_addr #0 !dbg !185 {
    #dbg_value(ptr %0, !231, !DIExpression(), !264)
  %2 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !265
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !266
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 56, !dbg !267
    #dbg_value(ptr addrspace(271) %4, !232, !DIExpression(), !264)
    #dbg_value(ptr addrspace(271) %3, !243, !DIExpression(), !264)
  %5 = load i32, ptr addrspace(271) %3, align 8, !dbg !268
  %6 = icmp eq i32 %5, 0, !dbg !269
  br i1 %6, label %7, label %35, !dbg !270

7:                                                ; preds = %1
  %8 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !271
  %9 = tail call i64 @EftVram_AddImage(ptr noundef %8, i32 noundef 1, i32 noundef 0) #9, !dbg !272
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !273
  store i64 %9, ptr addrspace(271) %10, align 8, !dbg !274
  %11 = tail call i64 @EftVram_AddClut(ptr noundef %8) #9, !dbg !275
    #dbg_value(i64 %11, !258, !DIExpression(), !264)
    #dbg_value(i32 1, !263, !DIExpression(), !276)
  %12 = load i64, ptr addrspace(271) %10, align 8, !dbg !277
  %13 = shl i64 %11, 37, !dbg !278
  %14 = or i64 %12, %13, !dbg !279
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 3736, !dbg !280
  store i64 %14, ptr %15, align 8, !dbg !281
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !282
  store i32 1, ptr addrspace(271) %16, align 8, !dbg !283
  store i32 1, ptr addrspace(271) %3, align 8, !dbg !284
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !285
  store i64 %11, ptr addrspace(271) %17, align 8, !dbg !286
  %18 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !287
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 616, !dbg !288
    #dbg_value(ptr addrspace(271) %19, !232, !DIExpression(), !264)
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !289
  %21 = tail call i64 @EftVram_AddImage(ptr noundef %20, i32 noundef 1, i32 noundef 0) #9, !dbg !290
    #dbg_value(i64 %21, !259, !DIExpression(), !276)
    #dbg_value(i32 0, !262, !DIExpression(), !276)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1128
  %23 = load i32, ptr addrspace(271) %22, align 8, !dbg !291
  %24 = icmp sgt i32 %23, 0, !dbg !293
  br i1 %24, label %25, label %53, !dbg !294

25:                                               ; preds = %7, %25
  %26 = phi i32 [ %32, %25 ], [ 0, %7 ]
    #dbg_value(i32 %26, !262, !DIExpression(), !276)
  %27 = getelementptr inbounds nuw %struct.EftOTexEntry, ptr addrspace(271) %19, i32 %26, !dbg !295
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !297
  %29 = tail call i64 @EftVram_AddClut(ptr noundef %28) #9, !dbg !298
  %30 = shl i64 %29, 37, !dbg !299
  %31 = or i64 %30, %21, !dbg !300
  store i64 %31, ptr addrspace(271) %27, align 8, !dbg !301
  %32 = add nuw nsw i32 %26, 1, !dbg !302
    #dbg_value(i32 %32, !262, !DIExpression(), !276)
  %33 = load i32, ptr addrspace(271) %22, align 8, !dbg !291
  %34 = icmp slt i32 %32, %33, !dbg !303
  br i1 %34, label %25, label %53, !dbg !304, !llvm.loop !305

35:                                               ; preds = %1
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !308
  %37 = load i32, ptr addrspace(271) %36, align 8, !dbg !308
  %38 = and i32 %37, 1, !dbg !311
  %39 = icmp eq i32 %38, 0, !dbg !312
  br i1 %39, label %40, label %43, !dbg !313

40:                                               ; preds = %35
  %41 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !314
  %42 = tail call i64 @EftVram_AddClut(ptr noundef %41) #9, !dbg !316
    #dbg_value(i64 %42, !258, !DIExpression(), !264)
  br label %46, !dbg !317

43:                                               ; preds = %35
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !318
  %45 = load i64, ptr addrspace(271) %44, align 8, !dbg !320
    #dbg_value(i64 %45, !258, !DIExpression(), !264)
  br label %46

46:                                               ; preds = %43, %40
  %47 = phi i64 [ %45, %43 ], [ %42, %40 ], !dbg !321
    #dbg_value(i64 %47, !258, !DIExpression(), !264)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !322
  %49 = load i64, ptr addrspace(271) %48, align 8, !dbg !322
  %50 = shl i64 %47, 37, !dbg !323
  %51 = or i64 %49, %50, !dbg !324
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 3736, !dbg !325
  store i64 %51, ptr %52, align 8, !dbg !326
  br label %53

53:                                               ; preds = %25, %7, %46
  ret void, !dbg !327
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !328 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !332 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBolt_ReadChar(ptr noundef writeonly captures(none) initializes((3696, 3700), (3744, 3748)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !335 {
    #dbg_value(ptr %0, !339, !DIExpression(), !341)
    #dbg_value(i32 %1, !340, !DIExpression(), !341)
  %3 = tail call i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef %1) #9, !dbg !342
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3696, !dbg !343
  store i32 %3, ptr %4, align 8, !dbg !344
  %5 = tail call float @BtlCharApi_GetHeight(i32 noundef %1) #9, !dbg !345
  %6 = fdiv float %5, 0x4033599980000000, !dbg !346
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3744, !dbg !347
  store float %6, ptr %7, align 8, !dbg !348
  ret void, !dbg !349
}

; Function Attrs: noimplicitfloat
declare !dbg !350 dso_local i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !353 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBoltTask_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !356 {
    #dbg_value(ptr %0, !384, !DIExpression(), !388)
    #dbg_value(ptr %1, !385, !DIExpression(), !388)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !389
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !390
    #dbg_value(ptr addrspace(271) %4, !386, !DIExpression(), !388)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !391
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 3760) #9, !dbg !392
  %7 = load i32, ptr %1, align 4, !dbg !393
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !394
  store i32 %7, ptr addrspace(271) %8, align 4, !dbg !395
  %9 = load i32, ptr addrspace(271) %4, align 8, !dbg !396
  %10 = or i32 %9, 1, !dbg !397
  store i32 %10, ptr addrspace(271) %4, align 8, !dbg !398
  %11 = load i32, ptr %1, align 4, !dbg !399
    #dbg_value(ptr %5, !339, !DIExpression(), !400)
    #dbg_value(i32 %11, !340, !DIExpression(), !400)
  %12 = tail call i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef %11) #9, !dbg !402
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 3696, !dbg !403
  store i32 %12, ptr %13, align 8, !dbg !404
  %14 = tail call float @BtlCharApi_GetHeight(i32 noundef %11) #9, !dbg !405
  %15 = fdiv float %14, 0x4033599980000000, !dbg !406
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 3744, !dbg !407
  store float %15, ptr %16, align 8, !dbg !408
  ret void, !dbg !409
}

; Function Attrs: noimplicitfloat
declare !dbg !410 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBoltTask_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !413 {
    #dbg_value(ptr %0, !417, !DIExpression(), !422)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !423
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !424
    #dbg_value(ptr addrspace(271) %3, !418, !DIExpression(), !422)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !425
    #dbg_value(ptr addrspace(271) %4, !419, !DIExpression(), !422)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !426
    #dbg_value(ptr addrspace(271) %5, !421, !DIExpression(), !422)
  %6 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !427
  tail call void @EftBolt_FreeSegs(ptr noundef %6) #9, !dbg !428
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !429
  store i32 0, ptr addrspace(271) %7, align 4, !dbg !430
  %8 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !431
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1136, !dbg !432
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !432
  %11 = load i32, ptr addrspace(271) %5, align 4, !dbg !433
  %12 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %10, i32 %11, !dbg !431
  store ptr addrspace(271) null, ptr addrspace(271) %12, align 4, !dbg !434
  ret void, !dbg !435
}

; Function Attrs: noimplicitfloat
declare !dbg !436 dso_local void @EftBolt_FreeSegs(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBoltTask_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !440 {
    #dbg_value(ptr %0, !442, !DIExpression(), !447)
    #dbg_value(i32 0, !443, !DIExpression(), !447)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !448
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !449
    #dbg_value(ptr addrspace(271) %3, !444, !DIExpression(), !447)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !450
    #dbg_value(ptr addrspace(271) %4, !445, !DIExpression(), !447)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !451
  %6 = tail call i32 @BtlCharApi_IsModelNew(i32 noundef %5) #9, !dbg !453
  %7 = icmp eq i32 %6, 0, !dbg !454
  %8 = load i32, ptr addrspace(271) %3, align 8, !dbg !455
  br i1 %7, label %11, label %9, !dbg !457

9:                                                ; preds = %1
  %10 = or i32 %8, 8, !dbg !458
  store i32 %10, ptr addrspace(271) %3, align 8, !dbg !460
  br label %11, !dbg !461

11:                                               ; preds = %9, %1
  %12 = phi i32 [ %10, %9 ], [ %8, %1 ], !dbg !455
  %13 = and i32 %12, 8, !dbg !462
  %14 = icmp eq i32 %13, 0, !dbg !463
  br i1 %14, label %25, label %15, !dbg !464

15:                                               ; preds = %11
  %16 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !465
  %17 = load i32, ptr addrspace(271) %4, align 4, !dbg !467
    #dbg_value(ptr %16, !339, !DIExpression(), !468)
    #dbg_value(i32 %17, !340, !DIExpression(), !468)
  %18 = tail call i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef %17) #9, !dbg !470
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 3696, !dbg !471
  store i32 %18, ptr %19, align 8, !dbg !472
  %20 = tail call float @BtlCharApi_GetHeight(i32 noundef %17) #9, !dbg !473
  %21 = fdiv float %20, 0x4033599980000000, !dbg !474
  %22 = getelementptr inbounds nuw i8, ptr %16, i64 3744, !dbg !475
  store float %21, ptr %22, align 8, !dbg !476
  %23 = load i32, ptr addrspace(271) %3, align 8, !dbg !477
  %24 = and i32 %23, -9, !dbg !478
  store i32 %24, ptr addrspace(271) %3, align 8, !dbg !479
  br label %25, !dbg !480

25:                                               ; preds = %15, %11
  %26 = tail call ptr @Battle_GetWork() #9, !dbg !481
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 6640, !dbg !483
  %28 = load i64, ptr %27, align 8, !dbg !483
  %29 = and i64 %28, 256, !dbg !484
  %30 = icmp eq i64 %29, 0, !dbg !485
  %31 = load i32, ptr addrspace(271) %3, align 8, !dbg !486
  br i1 %30, label %32, label %169, !dbg !488

32:                                               ; preds = %25
  %33 = and i32 %31, 2, !dbg !489
  %34 = icmp eq i32 %33, 0, !dbg !492
  br i1 %34, label %35, label %38, !dbg !493

35:                                               ; preds = %32
  %36 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !494
  %37 = load i32, ptr addrspace(271) %4, align 4, !dbg !496
  tail call void @EftBolt_Spawn(ptr noundef %36, i32 noundef %37) #9, !dbg !497
  br label %38, !dbg !498

38:                                               ; preds = %32, %35
  %39 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !499
  %40 = load i32, ptr addrspace(271) %4, align 4, !dbg !500
  tail call void @EftBolt_UpdateAll(ptr noundef %39, i32 noundef %40) #9, !dbg !501
  %41 = load i32, ptr addrspace(271) %4, align 4, !dbg !502
  tail call void @EftBolt_UpdateFlashes(ptr noundef %39, i32 noundef %41) #9, !dbg !503
  %42 = load i32, ptr addrspace(271) %3, align 8, !dbg !504
  %43 = and i32 %42, 2, !dbg !506
  %44 = icmp eq i32 %43, 0, !dbg !507
  br i1 %44, label %169, label %45, !dbg !508

45:                                               ; preds = %38
    #dbg_value(i32 0, !446, !DIExpression(), !447)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !509
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !509
  %48 = icmp eq i32 %47, 0, !dbg !514
    #dbg_value(i32 0, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %48, label %49, label %85, !dbg !515

49:                                               ; preds = %45
    #dbg_value(i32 1, !446, !DIExpression(), !447)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 172, !dbg !509
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !509
  %52 = icmp eq i32 %51, 0, !dbg !516
    #dbg_value(i32 1, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %52, label %53, label %85, !dbg !517

53:                                               ; preds = %49
    #dbg_value(i32 2, !446, !DIExpression(), !447)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 316, !dbg !509
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !509
  %56 = icmp eq i32 %55, 0, !dbg !518
    #dbg_value(i32 2, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %56, label %57, label %85, !dbg !519

57:                                               ; preds = %53
    #dbg_value(i32 3, !446, !DIExpression(), !447)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 460, !dbg !509
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !509
  %60 = icmp eq i32 %59, 0, !dbg !520
    #dbg_value(i32 3, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %60, label %61, label %85, !dbg !521

61:                                               ; preds = %57
    #dbg_value(i32 4, !446, !DIExpression(), !447)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 604, !dbg !509
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !509
  %64 = icmp eq i32 %63, 0, !dbg !522
    #dbg_value(i32 4, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %64, label %65, label %85, !dbg !523

65:                                               ; preds = %61
    #dbg_value(i32 5, !446, !DIExpression(), !447)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 748, !dbg !509
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !509
  %68 = icmp eq i32 %67, 0, !dbg !524
    #dbg_value(i32 5, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %68, label %69, label %85, !dbg !525

69:                                               ; preds = %65
    #dbg_value(i32 6, !446, !DIExpression(), !447)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 892, !dbg !509
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !509
  %72 = icmp eq i32 %71, 0, !dbg !526
    #dbg_value(i32 6, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %72, label %73, label %85, !dbg !527

73:                                               ; preds = %69
    #dbg_value(i32 7, !446, !DIExpression(), !447)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1036, !dbg !509
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !509
  %76 = icmp eq i32 %75, 0, !dbg !528
    #dbg_value(i32 7, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %76, label %77, label %85, !dbg !529

77:                                               ; preds = %73
    #dbg_value(i32 8, !446, !DIExpression(), !447)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1180, !dbg !509
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !509
  %80 = icmp eq i32 %79, 0, !dbg !530
    #dbg_value(i32 8, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %80, label %81, label %85, !dbg !531

81:                                               ; preds = %77
    #dbg_value(i32 9, !446, !DIExpression(), !447)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1324, !dbg !509
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !509
  %84 = icmp ne i32 %83, 0, !dbg !532
    #dbg_value(i32 9, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br label %85, !dbg !533

85:                                               ; preds = %81, %77, %73, %69, %65, %61, %57, %53, %49, %45
  %86 = phi i1 [ true, %45 ], [ true, %65 ], [ true, %49 ], [ %84, %81 ], [ true, %53 ], [ true, %73 ], [ true, %57 ], [ true, %77 ], [ true, %61 ], [ true, %69 ], !dbg !514
    #dbg_value(i32 poison, !443, !DIExpression(), !447)
    #dbg_value(i32 0, !446, !DIExpression(), !447)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456
  %88 = load i32, ptr addrspace(271) %87, align 8, !dbg !534
  %89 = icmp eq i32 %88, 0, !dbg !538
    #dbg_value(i32 0, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %89, label %90, label %169, !dbg !539

90:                                               ; preds = %85
    #dbg_value(i32 1, !446, !DIExpression(), !447)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1568, !dbg !540
  %92 = load i32, ptr addrspace(271) %91, align 8, !dbg !534
  %93 = icmp eq i32 %92, 0, !dbg !541
    #dbg_value(i32 1, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %93, label %94, label %169, !dbg !542

94:                                               ; preds = %90
    #dbg_value(i32 2, !446, !DIExpression(), !447)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1680, !dbg !540
  %96 = load i32, ptr addrspace(271) %95, align 8, !dbg !534
  %97 = icmp eq i32 %96, 0, !dbg !543
    #dbg_value(i32 2, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %97, label %98, label %169, !dbg !544

98:                                               ; preds = %94
    #dbg_value(i32 3, !446, !DIExpression(), !447)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1792, !dbg !540
  %100 = load i32, ptr addrspace(271) %99, align 8, !dbg !534
  %101 = icmp eq i32 %100, 0, !dbg !545
    #dbg_value(i32 3, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %101, label %102, label %169, !dbg !546

102:                                              ; preds = %98
    #dbg_value(i32 4, !446, !DIExpression(), !447)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1904, !dbg !540
  %104 = load i32, ptr addrspace(271) %103, align 8, !dbg !534
  %105 = icmp eq i32 %104, 0, !dbg !547
    #dbg_value(i32 4, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %105, label %106, label %169, !dbg !548

106:                                              ; preds = %102
    #dbg_value(i32 5, !446, !DIExpression(), !447)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2016, !dbg !540
  %108 = load i32, ptr addrspace(271) %107, align 8, !dbg !534
  %109 = icmp eq i32 %108, 0, !dbg !549
    #dbg_value(i32 5, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %109, label %110, label %169, !dbg !550

110:                                              ; preds = %106
    #dbg_value(i32 6, !446, !DIExpression(), !447)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2128, !dbg !540
  %112 = load i32, ptr addrspace(271) %111, align 8, !dbg !534
  %113 = icmp eq i32 %112, 0, !dbg !551
    #dbg_value(i32 6, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %113, label %114, label %169, !dbg !552

114:                                              ; preds = %110
    #dbg_value(i32 7, !446, !DIExpression(), !447)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2240, !dbg !540
  %116 = load i32, ptr addrspace(271) %115, align 8, !dbg !534
  %117 = icmp eq i32 %116, 0, !dbg !553
    #dbg_value(i32 7, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %117, label %118, label %169, !dbg !554

118:                                              ; preds = %114
    #dbg_value(i32 8, !446, !DIExpression(), !447)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2352, !dbg !540
  %120 = load i32, ptr addrspace(271) %119, align 8, !dbg !534
  %121 = icmp eq i32 %120, 0, !dbg !555
    #dbg_value(i32 8, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %121, label %122, label %169, !dbg !556

122:                                              ; preds = %118
    #dbg_value(i32 9, !446, !DIExpression(), !447)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2464, !dbg !540
  %124 = load i32, ptr addrspace(271) %123, align 8, !dbg !534
  %125 = icmp eq i32 %124, 0, !dbg !557
    #dbg_value(i32 9, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %125, label %126, label %169, !dbg !558

126:                                              ; preds = %122
    #dbg_value(i32 10, !446, !DIExpression(), !447)
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2576, !dbg !540
  %128 = load i32, ptr addrspace(271) %127, align 8, !dbg !534
  %129 = icmp eq i32 %128, 0, !dbg !559
    #dbg_value(i32 10, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %129, label %130, label %169, !dbg !560

130:                                              ; preds = %126
    #dbg_value(i32 11, !446, !DIExpression(), !447)
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2688, !dbg !540
  %132 = load i32, ptr addrspace(271) %131, align 8, !dbg !534
  %133 = icmp eq i32 %132, 0, !dbg !561
    #dbg_value(i32 11, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %133, label %134, label %169, !dbg !562

134:                                              ; preds = %130
    #dbg_value(i32 12, !446, !DIExpression(), !447)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2800, !dbg !540
  %136 = load i32, ptr addrspace(271) %135, align 8, !dbg !534
  %137 = icmp eq i32 %136, 0, !dbg !563
    #dbg_value(i32 12, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %137, label %138, label %169, !dbg !564

138:                                              ; preds = %134
    #dbg_value(i32 13, !446, !DIExpression(), !447)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2912, !dbg !540
  %140 = load i32, ptr addrspace(271) %139, align 8, !dbg !534
  %141 = icmp eq i32 %140, 0, !dbg !565
    #dbg_value(i32 13, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %141, label %142, label %169, !dbg !566

142:                                              ; preds = %138
    #dbg_value(i32 14, !446, !DIExpression(), !447)
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3024, !dbg !540
  %144 = load i32, ptr addrspace(271) %143, align 8, !dbg !534
  %145 = icmp eq i32 %144, 0, !dbg !567
    #dbg_value(i32 14, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %145, label %146, label %169, !dbg !568

146:                                              ; preds = %142
    #dbg_value(i32 15, !446, !DIExpression(), !447)
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3136, !dbg !540
  %148 = load i32, ptr addrspace(271) %147, align 8, !dbg !534
  %149 = icmp eq i32 %148, 0, !dbg !569
    #dbg_value(i32 15, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %149, label %150, label %169, !dbg !570

150:                                              ; preds = %146
    #dbg_value(i32 16, !446, !DIExpression(), !447)
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3248, !dbg !540
  %152 = load i32, ptr addrspace(271) %151, align 8, !dbg !534
  %153 = icmp eq i32 %152, 0, !dbg !571
    #dbg_value(i32 16, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %153, label %154, label %169, !dbg !572

154:                                              ; preds = %150
    #dbg_value(i32 17, !446, !DIExpression(), !447)
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3360, !dbg !540
  %156 = load i32, ptr addrspace(271) %155, align 8, !dbg !534
  %157 = icmp eq i32 %156, 0, !dbg !573
    #dbg_value(i32 17, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %157, label %158, label %169, !dbg !574

158:                                              ; preds = %154
    #dbg_value(i32 18, !446, !DIExpression(), !447)
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3472, !dbg !540
  %160 = load i32, ptr addrspace(271) %159, align 8, !dbg !534
  %161 = icmp eq i32 %160, 0, !dbg !575
    #dbg_value(i32 18, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  br i1 %161, label %162, label %169, !dbg !576

162:                                              ; preds = %158
    #dbg_value(i32 19, !446, !DIExpression(), !447)
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3584, !dbg !540
  %164 = load i32, ptr addrspace(271) %163, align 8, !dbg !534
  %165 = icmp ne i32 %164, 0, !dbg !577
    #dbg_value(i32 19, !446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !447)
  %166 = or i1 %165, %86, !dbg !578
  br i1 %166, label %169, label %167, !dbg !578

167:                                              ; preds = %162
  %168 = or i32 %42, 4, !dbg !579
  store i32 %168, ptr addrspace(271) %3, align 8, !dbg !582
  br label %169, !dbg !583

169:                                              ; preds = %162, %85, %90, %94, %98, %102, %106, %110, %114, %118, %122, %126, %130, %134, %138, %142, %146, %150, %154, %158, %38, %167, %25
  %170 = phi i32 [ %31, %25 ], [ %42, %38 ], [ %168, %167 ], [ %42, %85 ], [ %42, %162 ], [ %42, %158 ], [ %42, %154 ], [ %42, %150 ], [ %42, %146 ], [ %42, %142 ], [ %42, %138 ], [ %42, %134 ], [ %42, %130 ], [ %42, %126 ], [ %42, %122 ], [ %42, %118 ], [ %42, %114 ], [ %42, %110 ], [ %42, %106 ], [ %42, %102 ], [ %42, %98 ], [ %42, %94 ], [ %42, %90 ], !dbg !486
  %171 = and i32 %170, 4, !dbg !584
  %172 = icmp eq i32 %171, 0, !dbg !585
  br i1 %172, label %174, label %173, !dbg !586

173:                                              ; preds = %169
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !587
  br label %176, !dbg !589

174:                                              ; preds = %169
  %175 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !590
  tail call void @EftBolt_UpdateTex(ptr noundef %175) #10, !dbg !592
  br label %176

176:                                              ; preds = %174, %173
  ret void, !dbg !593
}

; Function Attrs: noimplicitfloat
declare !dbg !594 dso_local i32 @BtlCharApi_IsModelNew(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !595 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !607 dso_local void @EftBolt_Spawn(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !608 dso_local void @EftBolt_UpdateAll(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !609 dso_local void @EftBolt_UpdateFlashes(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !610 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBoltTask_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !611 {
    #dbg_value(ptr %0, !613, !DIExpression(), !614)
  ret void, !dbg !615
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBoltTask_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !616 {
    #dbg_value(ptr %0, !618, !DIExpression(), !620)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !621
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !622
    #dbg_value(ptr addrspace(271) %3, !619, !DIExpression(), !620)
  %4 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !623
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1136, !dbg !624
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !624
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !625
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !625
  %9 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %6, i32 %8, !dbg !623
  store ptr addrspace(271) null, ptr addrspace(271) %9, align 4, !dbg !626
  tail call void @BtlTask_SetDead(ptr noundef %0) #9, !dbg !627
  ret void, !dbg !628
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBoltTask_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !629 {
    #dbg_value(ptr %0, !631, !DIExpression(), !635)
    #dbg_value(float 1.000000e+00, !632, !DIExpression(), !635)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !636
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !637
    #dbg_value(ptr addrspace(271) %3, !633, !DIExpression(), !635)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !638
    #dbg_value(ptr addrspace(271) %4, !634, !DIExpression(), !635)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !639
  %6 = tail call i32 @BtlCharApi_IsHidden(i32 noundef %5) #9, !dbg !641
  %7 = icmp eq i32 %6, 0, !dbg !642
  br i1 %7, label %8, label %20, !dbg !643

8:                                                ; preds = %1
  %9 = load i32, ptr addrspace(271) %4, align 4, !dbg !644
  %10 = tail call i32 @BtlScene_IsCharInView(i32 noundef %9) #9, !dbg !647
  %11 = icmp eq i32 %10, 0, !dbg !648
  br i1 %11, label %17, label %12, !dbg !649

12:                                               ; preds = %8
  %13 = load i32, ptr addrspace(271) %4, align 4, !dbg !650
  %14 = tail call i32 @BtlCharApi_ObjTestFlagBit21(i32 noundef %13) #9, !dbg !651
  %15 = icmp eq i32 %14, 0, !dbg !652
  %16 = select i1 %15, float 1.000000e+00, float 0x3FD3333320000000, !dbg !653
  br label %17, !dbg !653

17:                                               ; preds = %12, %8
  %18 = phi float [ 1.000000e+00, %8 ], [ %16, %12 ], !dbg !635
    #dbg_value(float %18, !632, !DIExpression(), !635)
  %19 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !654
  tail call void @EftBolt_DrawAll(ptr noundef %19, float noundef %18) #9, !dbg !655
  tail call void @EftBolt_DrawFlashes(ptr noundef %19, float noundef %18) #9, !dbg !656
  br label %20, !dbg !657

20:                                               ; preds = %17, %1
  ret void, !dbg !658
}

; Function Attrs: noimplicitfloat
declare !dbg !659 dso_local i32 @BtlCharApi_IsHidden(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !660 dso_local i32 @BtlScene_IsCharInView(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !661 dso_local i32 @BtlCharApi_ObjTestFlagBit21(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !662 dso_local void @EftBolt_DrawAll(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !665 dso_local void @EftBolt_DrawFlashes(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBoltMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !666 {
    #dbg_value(ptr %0, !668, !DIExpression(), !680)
    #dbg_value(i64 1144, !671, !DIExpression(), !681)
  %2 = tail call ptr @BtlPool_GetCurrent() #9, !dbg !682
    #dbg_value(ptr %2, !673, !DIExpression(), !681)
  %3 = tail call ptr @BtlPool_Alloc(ptr noundef %2, i32 noundef 1144) #9, !dbg !683
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !684
  store ptr addrspace(271) %4, ptr @gEftBoltPool, align 4, !dbg !685
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 1144) #9, !dbg !686
  %6 = tail call i32 @BtlScene_GetCharCount() #9, !dbg !687
  %7 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !688
  store i32 %6, ptr addrspace(271) %7, align 8, !dbg !689
  %8 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !690
  %9 = load i32, ptr addrspace(271) %8, align 8, !dbg !691
  %10 = mul nsw i32 %9, 100, !dbg !692
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !693
  store i32 %10, ptr addrspace(271) %11, align 4, !dbg !694
  %12 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !695
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !696
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !696
  %15 = shl i32 %14, 6, !dbg !697
    #dbg_value(i32 %15, !674, !DIExpression(), !698)
  %16 = tail call ptr @BtlPool_GetCurrent() #9, !dbg !699
    #dbg_value(ptr %16, !676, !DIExpression(), !698)
  %17 = tail call ptr @BtlPool_Alloc(ptr noundef %16, i32 noundef %15) #9, !dbg !700
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !701
  %19 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !702
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !703
  store ptr addrspace(271) %18, ptr addrspace(271) %20, align 8, !dbg !704
  %21 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !705
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !706
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 8, !dbg !706
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !705
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !707
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !707
  %27 = shl i32 %26, 6, !dbg !708
  %28 = tail call ptr @memset(ptr noundef %24, i32 noundef 0, i32 noundef %27) #9, !dbg !709
  %29 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !710
  %30 = load i32, ptr addrspace(271) %29, align 8, !dbg !711
  %31 = shl nsw i32 %30, 2, !dbg !712
    #dbg_value(i32 %31, !677, !DIExpression(), !713)
  %32 = tail call ptr @BtlPool_GetCurrent() #9, !dbg !714
    #dbg_value(ptr %32, !679, !DIExpression(), !713)
  %33 = tail call ptr @BtlPool_Alloc(ptr noundef %32, i32 noundef %31) #9, !dbg !715
  %34 = addrspacecast ptr %33 to ptr addrspace(271), !dbg !716
  %35 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !717
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1136, !dbg !718
  store ptr addrspace(271) %34, ptr addrspace(271) %36, align 8, !dbg !719
  %37 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !720
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1136, !dbg !721
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 8, !dbg !721
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !720
  %41 = load i32, ptr addrspace(271) %37, align 8, !dbg !722
  %42 = shl nsw i32 %41, 2, !dbg !723
  %43 = tail call ptr @memset(ptr noundef %40, i32 noundef 0, i32 noundef %42) #9, !dbg !724
  %44 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !725
    #dbg_value(ptr addrspace(271) %44, !669, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !680)
  %45 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 5) #9, !dbg !726
  %46 = addrspacecast ptr %45 to ptr addrspace(271), !dbg !727
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !728
  store ptr addrspace(271) %46, ptr addrspace(271) %47, align 8, !dbg !729
  %48 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !730
    #dbg_value(ptr addrspace(271) %48, !669, !DIExpression(DW_OP_plus_uconst, 576, DW_OP_stack_value), !680)
  %49 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 6) #9, !dbg !731
  %50 = addrspacecast ptr %49 to ptr addrspace(271), !dbg !732
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 608, !dbg !733
  store ptr addrspace(271) %50, ptr addrspace(271) %51, align 8, !dbg !734
    #dbg_value(i32 0, !670, !DIExpression(), !680)
  %52 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !735
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 56, !dbg !738
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !739
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 48, !dbg !740
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 8, !dbg !740
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !741
  tail call void @EftTexSet_Load32(ptr noundef %54, ptr noundef %57) #9, !dbg !742
    #dbg_value(i32 1, !670, !DIExpression(), !680)
  %58 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !735
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 616, !dbg !738
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !739
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 608, !dbg !740
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 8, !dbg !740
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !741
  tail call void @EftTexSet_Load32(ptr noundef %60, ptr noundef %63) #9, !dbg !742
    #dbg_value(i32 2, !670, !DIExpression(), !680)
  %64 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 4) #9, !dbg !743
  %65 = addrspacecast ptr %64 to ptr addrspace(271), !dbg !744
  %66 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !745
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 1140, !dbg !746
  store ptr addrspace(271) %65, ptr addrspace(271) %67, align 4, !dbg !747
    #dbg_value(i32 0, !670, !DIExpression(), !680)
  %68 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !748
  %69 = load i32, ptr addrspace(271) %68, align 8, !dbg !750
  %70 = icmp sgt i32 %69, 0, !dbg !751
  br i1 %70, label %71, label %81, !dbg !752

71:                                               ; preds = %1, %71
  %72 = phi ptr addrspace(271) [ %78, %71 ], [ %68, %1 ]
  %73 = phi i32 [ %77, %71 ], [ 0, %1 ]
    #dbg_value(i32 %73, !670, !DIExpression(), !680)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 1136, !dbg !753
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 8, !dbg !753
  %76 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %75, i32 %73, !dbg !755
  store ptr addrspace(271) null, ptr addrspace(271) %76, align 4, !dbg !756
  %77 = add nuw nsw i32 %73, 1, !dbg !757
    #dbg_value(i32 %77, !670, !DIExpression(), !680)
  %78 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !748
  %79 = load i32, ptr addrspace(271) %78, align 8, !dbg !750
  %80 = icmp slt i32 %77, %79, !dbg !758
  br i1 %80, label %71, label %81, !dbg !759, !llvm.loop !760

81:                                               ; preds = %71, %1
  %82 = phi i32 [ %69, %1 ], [ %79, %71 ], !dbg !750
  %83 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef %82, i32 noundef 3760) #9, !dbg !763
  %84 = addrspacecast ptr %83 to ptr addrspace(271), !dbg !764
  store ptr addrspace(271) %84, ptr @gEftBoltList, align 4, !dbg !765
  ret void, !dbg !766
}

; Function Attrs: noimplicitfloat
declare !dbg !767 dso_local ptr @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !770 dso_local ptr @BtlPool_Alloc(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !773 dso_local i32 @BtlScene_GetCharCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !776 dso_local ptr @BtlScene_GetCommonEntry(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !779 dso_local void @EftTexSet_Load32(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !782 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBoltMgr_Term() local_unnamed_addr #0 !dbg !785 {
  %1 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !812
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1136, !dbg !813
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !814
    #dbg_value(ptr addrspace(271) %3, !789, !DIExpression(), !815)
  %4 = tail call ptr @BtlPool_GetCurrent() #9, !dbg !816
    #dbg_value(ptr %4, !793, !DIExpression(), !815)
  %5 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !817
  tail call void @BtlPool_Free(ptr noundef %4, ptr noundef %5) #9, !dbg !818
  %6 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !819
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !820
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 8, !dbg !821
    #dbg_value(ptr addrspace(271) %8, !794, !DIExpression(), !822)
  %9 = tail call ptr @BtlPool_GetCurrent() #9, !dbg !823
    #dbg_value(ptr %9, !796, !DIExpression(), !822)
  %10 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !824
  tail call void @BtlPool_Free(ptr noundef %9, ptr noundef %10) #9, !dbg !825
  %11 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !826
    #dbg_value(ptr addrspace(271) %11, !797, !DIExpression(), !827)
  %12 = tail call ptr @BtlPool_GetCurrent() #9, !dbg !828
    #dbg_value(ptr %12, !811, !DIExpression(), !827)
  %13 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !829
  tail call void @BtlPool_Free(ptr noundef %12, ptr noundef %13) #9, !dbg !830
  store ptr addrspace(271) null, ptr @gEftBoltPool, align 4, !dbg !831
  ret void, !dbg !832
}

; Function Attrs: noimplicitfloat
declare !dbg !833 dso_local void @BtlPool_Free(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftBoltMgr_Update() local_unnamed_addr #4 !dbg !836 {
    #dbg_value(i32 0, !838, !DIExpression(), !839)
    #dbg_value(i32 0, !838, !DIExpression(), !839)
  %1 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !840
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !843
  store i32 0, ptr addrspace(271) %2, align 8, !dbg !844
    #dbg_value(i32 1, !838, !DIExpression(), !839)
  %3 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !840
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 576, !dbg !840
  store i32 0, ptr addrspace(271) %4, align 8, !dbg !845
    #dbg_value(i32 2, !838, !DIExpression(), !839)
  ret void, !dbg !846
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBoltMgr_Reset() local_unnamed_addr #3 !dbg !847 {
  ret void, !dbg !848
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBolt_Enable(i32 noundef %0) local_unnamed_addr #0 !dbg !849 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !855
    #dbg_assign(i1 poison, !852, !DIExpression(), !855, ptr %2, !DIExpression(), !856)
    #dbg_value(i32 %0, !851, !DIExpression(), !856)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !857
  %3 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !858
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1136, !dbg !860
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !860
  %6 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %5, i32 %0, !dbg !858
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !858
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !861
  br i1 %8, label %9, label %20, !dbg !862

9:                                                ; preds = %1
  store i32 %0, ptr %2, align 16, !dbg !863, !DIAssignID !865
    #dbg_assign(i32 %0, !852, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !865, ptr %2, !DIExpression(), !856)
  %10 = load ptr addrspace(271), ptr @gEftBoltList, align 4, !dbg !866
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !866
  %12 = call ptr @BtlTaskList_AddTail(ptr noundef %11, ptr noundef nonnull @gEftBoltTaskClass, ptr noundef nonnull %2) #9, !dbg !867
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !868
    #dbg_value(ptr addrspace(271) %13, !854, !DIExpression(), !856)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !869
  br i1 %14, label %20, label %15, !dbg !871

15:                                               ; preds = %9
  %16 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !872
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 1136, !dbg !873
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 8, !dbg !873
  %19 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %18, i32 %0, !dbg !872
  store ptr addrspace(271) %13, ptr addrspace(271) %19, align 4, !dbg !874
  br label %20, !dbg !875

20:                                               ; preds = %1, %15, %9
  %21 = phi i32 [ 0, %9 ], [ 1, %15 ], [ 1, %1 ], !dbg !856
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !876
  ret i32 %21, !dbg !877
}

; Function Attrs: noimplicitfloat
declare !dbg !878 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBolt_Disable(i32 noundef %0) local_unnamed_addr #5 !dbg !881 {
    #dbg_value(i32 %0, !883, !DIExpression(), !888)
  %2 = load ptr addrspace(271), ptr @gEftBoltPool, align 4, !dbg !889
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1136, !dbg !890
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !890
  %5 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %4, i32 %0, !dbg !889
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !891
    #dbg_value(ptr addrspace(271) %6, !884, !DIExpression(), !888)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !892
  br i1 %7, label %16, label %8, !dbg !893

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !894
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !895
    #dbg_value(ptr addrspace(271) %10, !885, !DIExpression(), !896)
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !897
  %12 = and i32 %11, 1, !dbg !899
  %13 = icmp eq i32 %12, 0, !dbg !900
  br i1 %13, label %16, label %14, !dbg !901

14:                                               ; preds = %8
  %15 = or i32 %11, 2, !dbg !902
  store i32 %15, ptr addrspace(271) %10, align 8, !dbg !903
  br label %16

16:                                               ; preds = %1, %14, %8
  %17 = phi i32 [ 0, %8 ], [ 1, %14 ], [ 1, %1 ]
  ret i32 %17, !dbg !904
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftRays_Create(ptr noundef %0) local_unnamed_addr #0 !dbg !905 {
    #dbg_value(ptr %0, !910, !DIExpression(), !911)
  %2 = load ptr addrspace(271), ptr @gEftRays, align 4, !dbg !912
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 2572, !dbg !913
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !913
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !912
  %6 = tail call ptr @BtlTaskList_AddTail(ptr noundef %5, ptr noundef nonnull @gEftRaysClass, ptr noundef %0) #9, !dbg !914
  ret ptr %6, !dbg !915
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftRays_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #5 !dbg !916 {
    #dbg_value(ptr %0, !918, !DIExpression(), !919)
    #dbg_value(ptr %0, !920, !DIExpression(), !925)
  %2 = icmp eq ptr %0, null, !dbg !928
  br i1 %2, label %18, label %3, !dbg !930

3:                                                ; preds = %1
  %4 = load i8, ptr %0, align 4, !dbg !931
  %5 = and i8 %4, 1, !dbg !933
  %6 = icmp eq i8 %5, 0, !dbg !934
  br i1 %6, label %7, label %18, !dbg !935

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !936
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !936
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !937
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftRays_Update to ptr addrspace(271)), !dbg !938
  br i1 %11, label %12, label %18, !dbg !939

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !940
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !940
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 84, !dbg !942
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !943
  %17 = or i32 %16, 8, !dbg !944
  store i32 %17, ptr addrspace(271) %15, align 4, !dbg !945
  br label %18, !dbg !946

18:                                               ; preds = %3, %1, %12, %7
  ret void, !dbg !947
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRays_IsTask(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #6 !dbg !921 {
    #dbg_value(ptr %0, !920, !DIExpression(), !948)
  %2 = icmp eq ptr %0, null, !dbg !949
  br i1 %2, label %13, label %3, !dbg !950

3:                                                ; preds = %1
  %4 = load i8, ptr %0, align 4, !dbg !951
  %5 = and i8 %4, 1, !dbg !952
  %6 = icmp eq i8 %5, 0, !dbg !953
  br i1 %6, label %7, label %13, !dbg !954

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !955
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !955
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !956
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftRays_Update to ptr addrspace(271)), !dbg !957
  %12 = zext i1 %11 to i32, !dbg !958
  br label %13, !dbg !959

13:                                               ; preds = %3, %1, %7
  %14 = phi i32 [ %12, %7 ], [ 0, %1 ], [ 0, %3 ], !dbg !948
  ret i32 %14, !dbg !960
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftRays_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #5 !dbg !961 {
    #dbg_value(ptr %0, !963, !DIExpression(), !964)
    #dbg_value(ptr %0, !920, !DIExpression(), !965)
  %2 = icmp eq ptr %0, null, !dbg !968
  br i1 %2, label %18, label %3, !dbg !969

3:                                                ; preds = %1
  %4 = load i8, ptr %0, align 4, !dbg !970
  %5 = and i8 %4, 1, !dbg !971
  %6 = icmp eq i8 %5, 0, !dbg !972
  br i1 %6, label %7, label %18, !dbg !973

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !974
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !974
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !975
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftRays_Update to ptr addrspace(271)), !dbg !976
  br i1 %11, label %12, label %18, !dbg !977

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !978
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !978
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 84, !dbg !980
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !981
  %17 = or i32 %16, 16, !dbg !982
  store i32 %17, ptr addrspace(271) %15, align 4, !dbg !983
  br label %18, !dbg !984

18:                                               ; preds = %3, %1, %12, %7
  ret void, !dbg !985
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRays_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !986 {
    #dbg_value(ptr %0, !991, !DIExpression(), !993)
    #dbg_value(ptr %1, !992, !DIExpression(), !993)
    #dbg_value(ptr %0, !920, !DIExpression(), !994)
  %3 = icmp eq ptr %0, null, !dbg !997
  br i1 %3, label %18, label %4, !dbg !998

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 4, !dbg !999
  %6 = and i8 %5, 1, !dbg !1000
  %7 = icmp eq i8 %6, 0, !dbg !1001
  br i1 %7, label %8, label %18, !dbg !1002

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1003
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !1003
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1004
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftRays_Update to ptr addrspace(271)), !dbg !1005
  br i1 %12, label %13, label %18, !dbg !1006

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1007
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !1007
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 32, !dbg !1009
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1010
  tail call void @Vec4_Copy(ptr noundef %17, ptr noundef %1) #9, !dbg !1011
  br label %18, !dbg !1012

18:                                               ; preds = %4, %2, %13, %8
  ret void, !dbg !1013
}

; Function Attrs: noimplicitfloat
declare !dbg !1014 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftRays_SetDelay(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #5 !dbg !1015 {
    #dbg_value(ptr %0, !1019, !DIExpression(), !1021)
    #dbg_value(float %1, !1020, !DIExpression(), !1021)
    #dbg_value(ptr %0, !920, !DIExpression(), !1022)
  %3 = icmp eq ptr %0, null, !dbg !1025
  br i1 %3, label %17, label %4, !dbg !1026

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 4, !dbg !1027
  %6 = and i8 %5, 1, !dbg !1028
  %7 = icmp eq i8 %6, 0, !dbg !1029
  br i1 %7, label %8, label %17, !dbg !1030

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1031
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !1031
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1032
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftRays_Update to ptr addrspace(271)), !dbg !1033
  br i1 %12, label %13, label %17, !dbg !1034

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1035
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !1035
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 56, !dbg !1037
  store float %1, ptr addrspace(271) %16, align 8, !dbg !1038
  br label %17, !dbg !1039

17:                                               ; preds = %4, %2, %13, %8
  ret void, !dbg !1040
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftRays_SetHold(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #5 !dbg !1041 {
    #dbg_value(ptr %0, !1043, !DIExpression(), !1045)
    #dbg_value(float %1, !1044, !DIExpression(), !1045)
    #dbg_value(ptr %0, !920, !DIExpression(), !1046)
  %3 = icmp eq ptr %0, null, !dbg !1049
  br i1 %3, label %17, label %4, !dbg !1050

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 4, !dbg !1051
  %6 = and i8 %5, 1, !dbg !1052
  %7 = icmp eq i8 %6, 0, !dbg !1053
  br i1 %7, label %8, label %17, !dbg !1054

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1055
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !1055
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1056
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftRays_Update to ptr addrspace(271)), !dbg !1057
  br i1 %12, label %13, label %17, !dbg !1058

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1059
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !1059
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 60, !dbg !1061
  store float %1, ptr addrspace(271) %16, align 4, !dbg !1062
  br label %17, !dbg !1063

17:                                               ; preds = %4, %2, %13, %8
  ret void, !dbg !1064
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftRays_SetFade(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #5 !dbg !1065 {
    #dbg_value(ptr %0, !1067, !DIExpression(), !1072)
    #dbg_value(float %1, !1068, !DIExpression(), !1072)
    #dbg_value(ptr %0, !920, !DIExpression(), !1073)
  %3 = icmp eq ptr %0, null, !dbg !1075
  br i1 %3, label %18, label %4, !dbg !1076

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 4, !dbg !1077
  %6 = and i8 %5, 1, !dbg !1078
  %7 = icmp eq i8 %6, 0, !dbg !1079
  br i1 %7, label %8, label %18, !dbg !1080

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1081
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !1081
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1082
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftRays_Update to ptr addrspace(271)), !dbg !1083
  br i1 %12, label %13, label %18, !dbg !1084

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1085
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !1086
    #dbg_value(ptr addrspace(271) %15, !1069, !DIExpression(), !1087)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 68, !dbg !1088
  store float %1, ptr addrspace(271) %16, align 4, !dbg !1089
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 64, !dbg !1090
  store float %1, ptr addrspace(271) %17, align 8, !dbg !1091
  br label %18, !dbg !1092

18:                                               ; preds = %4, %2, %13, %8
  ret void, !dbg !1093
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRays_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #6 !dbg !1094 {
    #dbg_value(ptr %0, !1096, !DIExpression(), !1098)
    #dbg_value(ptr %0, !920, !DIExpression(), !1099)
  %2 = icmp eq ptr %0, null, !dbg !1101
  br i1 %2, label %18, label %3, !dbg !1102

3:                                                ; preds = %1
  %4 = load i8, ptr %0, align 4, !dbg !1103
  %5 = and i8 %4, 1, !dbg !1104
  %6 = icmp eq i8 %5, 0, !dbg !1105
  br i1 %6, label %7, label %18, !dbg !1106

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1107
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !1107
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1108
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftRays_Update to ptr addrspace(271)), !dbg !1109
    #dbg_value(i1 %11, !1097, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1098)
  br i1 %11, label %12, label %18, !dbg !1110

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1112
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !1112
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 84, !dbg !1115
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1115
  %17 = and i32 %16, 1, !dbg !1116
  br label %18, !dbg !1117

18:                                               ; preds = %3, %1, %7, %12
  %19 = phi i32 [ %17, %12 ], [ 0, %7 ], [ 0, %1 ], [ 0, %3 ], !dbg !1098
  ret i32 %19, !dbg !1118
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftRays_SetSize(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #5 !dbg !1119 {
    #dbg_value(ptr %0, !1121, !DIExpression(), !1123)
    #dbg_value(float %1, !1122, !DIExpression(), !1123)
    #dbg_value(ptr %0, !920, !DIExpression(), !1124)
  %3 = icmp eq ptr %0, null, !dbg !1127
  br i1 %3, label %17, label %4, !dbg !1128

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 4, !dbg !1129
  %6 = and i8 %5, 1, !dbg !1130
  %7 = icmp eq i8 %6, 0, !dbg !1131
  br i1 %7, label %8, label %17, !dbg !1132

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1133
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !1133
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1134
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftRays_Update to ptr addrspace(271)), !dbg !1135
  br i1 %12, label %13, label %17, !dbg !1136

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1137
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !1137
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 80, !dbg !1139
  store float %1, ptr addrspace(271) %16, align 8, !dbg !1140
  br label %17, !dbg !1141

17:                                               ; preds = %4, %2, %13, %8
  ret void, !dbg !1142
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRaysMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !1143 {
    #dbg_value(ptr %0, !1145, !DIExpression(), !1150)
    #dbg_value(i64 2576, !1147, !DIExpression(), !1151)
  %2 = tail call ptr @BtlPool_GetCurrent() #9, !dbg !1152
    #dbg_value(ptr %2, !1149, !DIExpression(), !1151)
  %3 = tail call ptr @BtlPool_Alloc(ptr noundef %2, i32 noundef 2576) #9, !dbg !1153
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1154
  store ptr addrspace(271) %4, ptr @gEftRays, align 4, !dbg !1155
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 2576) #9, !dbg !1156
  %6 = load ptr addrspace(271), ptr @gEftRays, align 4, !dbg !1157
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2560, !dbg !1158
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1159
  tail call void @List_Init(ptr noundef %8) #9, !dbg !1160
    #dbg_value(i32 0, !1146, !DIExpression(), !1150)
  br label %9, !dbg !1161

9:                                                ; preds = %1, %9
  %10 = phi i32 [ 0, %1 ], [ %16, %9 ]
    #dbg_value(i32 %10, !1146, !DIExpression(), !1150)
  %11 = load ptr addrspace(271), ptr @gEftRays, align 4, !dbg !1162
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2560, !dbg !1165
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1166
  %14 = getelementptr inbounds nuw %struct.EftRay, ptr addrspace(271) %11, i32 %10, !dbg !1167
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1168
  tail call void @List_PushBack(ptr noundef %13, ptr noundef %15) #9, !dbg !1169
  %16 = add nuw nsw i32 %10, 1, !dbg !1170
    #dbg_value(i32 %16, !1146, !DIExpression(), !1150)
  %17 = icmp eq i32 %16, 20, !dbg !1171
  br i1 %17, label %18, label %9, !dbg !1172, !llvm.loop !1173

18:                                               ; preds = %9
  %19 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 3, i32 noundef 96) #9, !dbg !1176
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !1177
  %21 = load ptr addrspace(271), ptr @gEftRays, align 4, !dbg !1178
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2572, !dbg !1179
  store ptr addrspace(271) %20, ptr addrspace(271) %22, align 4, !dbg !1180
  ret void, !dbg !1181
}

; Function Attrs: noimplicitfloat
declare !dbg !1182 dso_local void @List_Init(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1186 dso_local void @List_PushBack(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRaysMgr_Term() local_unnamed_addr #0 !dbg !1190 {
  %1 = load ptr addrspace(271), ptr @gEftRays, align 4, !dbg !1205
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1206
  br i1 %2, label %6, label %3, !dbg !1207

3:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !1192, !DIExpression(), !1208)
  %4 = tail call ptr @BtlPool_GetCurrent() #9, !dbg !1209
    #dbg_value(ptr %4, !1204, !DIExpression(), !1208)
  %5 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1210
  tail call void @BtlPool_Free(ptr noundef %4, ptr noundef %5) #9, !dbg !1211
  store ptr addrspace(271) null, ptr @gEftRays, align 4, !dbg !1212
  br label %6, !dbg !1213

6:                                                ; preds = %3, %0
  ret void, !dbg !1214
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftRaysMgr_Update() local_unnamed_addr #3 !dbg !1215 {
  ret void, !dbg !1216
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRays_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1217 {
    #dbg_value(ptr %0, !1221, !DIExpression(), !1234)
    #dbg_value(ptr %1, !1222, !DIExpression(), !1234)
    #dbg_value(float 1.000000e+00, !1223, !DIExpression(), !1234)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1235
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1236
    #dbg_value(ptr addrspace(271) %4, !1224, !DIExpression(), !1234)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1237
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 96) #9, !dbg !1238
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !1239
  %p32fix.1 = addrspacecast ptr addrspace(271) %7 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %p32fix.1, ptr noundef nonnull align 4 dereferenceable(16) %1, i64 16, i1 false), !dbg !1240
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 76, !dbg !1241
  store float 1.000000e+00, ptr addrspace(271) %8, align 4, !dbg !1242
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !1243
  store float 1.000000e+00, ptr addrspace(271) %9, align 8, !dbg !1244
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !1245
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1246
  %12 = or i32 %11, 1, !dbg !1247
  store i32 %12, ptr addrspace(271) %10, align 4, !dbg !1248
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1249
  %14 = load float, ptr %13, align 4, !dbg !1249
  %15 = fcmp ogt float %14, 0.000000e+00, !dbg !1251
  br i1 %15, label %16, label %20, !dbg !1252

16:                                               ; preds = %2
  %17 = fmul float %14, 3.000000e+01, !dbg !1253
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !1255
  store float %17, ptr addrspace(271) %18, align 8, !dbg !1256
  %19 = or i32 %11, 5, !dbg !1257
  store i32 %19, ptr addrspace(271) %10, align 4, !dbg !1258
  br label %20, !dbg !1259

20:                                               ; preds = %16, %2
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !1260
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !1261
    #dbg_value(ptr addrspace(271) %22, !1225, !DIExpression(), !1234)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1262
    #dbg_value(ptr addrspace(271) %23, !1228, !DIExpression(), !1234)
    #dbg_value(i32 0, !1230, !DIExpression(), !1234)
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1263
  tail call void @List_Init(ptr noundef %24) #9, !dbg !1264
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1200
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1265
  %27 = icmp sgt i32 %26, 0, !dbg !1266
  br i1 %27, label %28, label %147, !dbg !1267

28:                                               ; preds = %20
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1204
  %30 = addrspacecast ptr addrspace(271) %22 to ptr
  br label %31, !dbg !1267

31:                                               ; preds = %28, %44
  %32 = phi i32 [ 0, %28 ], [ %144, %44 ]
    #dbg_value(i32 %32, !1230, !DIExpression(), !1234)
    #dbg_value(ptr %24, !1268, !DIExpression(), !1275)
  %33 = load ptr addrspace(271), ptr @gEftRays, align 4, !dbg !1277
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 2560, !dbg !1278
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1279
  %36 = tail call ptr @List_PopFront(ptr noundef %35) #9, !dbg !1280
  %37 = addrspacecast ptr %36 to ptr addrspace(271), !dbg !1281
    #dbg_value(ptr addrspace(271) %37, !1274, !DIExpression(), !1275)
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !1282
  br i1 %38, label %40, label %39, !dbg !1284

39:                                               ; preds = %31
  tail call void @List_PushBack(ptr noundef %24, ptr noundef %36) #9, !dbg !1285
  br label %40, !dbg !1286

40:                                               ; preds = %31, %39
  %41 = phi ptr [ %36, %39 ], [ null, %31 ], !dbg !1275
  %42 = addrspacecast ptr %41 to ptr addrspace(271), !dbg !1287
    #dbg_value(ptr addrspace(271) %42, !1231, !DIExpression(), !1288)
  %43 = icmp eq ptr addrspace(271) %42, null, !dbg !1289
  br i1 %43, label %147, label %44, !dbg !1291

44:                                               ; preds = %40
  %45 = tail call ptr @memset(ptr noundef %41, i32 noundef 0, i32 noundef 128) #9, !dbg !1292
  %46 = trunc i32 %32 to i16, !dbg !1293
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 108, !dbg !1294
  store i16 %46, ptr addrspace(271) %47, align 4, !dbg !1295
  %48 = shl i32 %32, 16, !dbg !1296
  %49 = ashr exact i32 %48, 16, !dbg !1296
  %50 = getelementptr inbounds %struct.EftRaysRayDef, ptr addrspace(271) %22, i32 %49, !dbg !1296
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 96, !dbg !1297
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !1297
  %53 = fmul float %52, 0x400921FB40000000, !dbg !1298
  %54 = fdiv float %53, 1.800000e+02, !dbg !1299
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 40, !dbg !1300
  store float %54, ptr addrspace(271) %55, align 4, !dbg !1301
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 112, !dbg !1302
  %57 = load i16, ptr addrspace(271) %56, align 4, !dbg !1303
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 110, !dbg !1304
  store i16 %57, ptr addrspace(271) %58, align 2, !dbg !1305
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 48, !dbg !1306
  store float 0.000000e+00, ptr addrspace(271) %59, align 4, !dbg !1307
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 64, !dbg !1308
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !1308
  %62 = fmul float %61, 3.000000e+01, !dbg !1309
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 52, !dbg !1310
  store float %62, ptr addrspace(271) %63, align 4, !dbg !1311
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 48, !dbg !1312
  %65 = load float, ptr addrspace(271) %64, align 4, !dbg !1313
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 52, !dbg !1314
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !1314
  %68 = tail call i32 @Port_Rand() #9, !dbg !1315
  %69 = sitofp i32 %68 to float, !dbg !1316
  %70 = fdiv float %69, 0x41DFFFFFE0000000, !dbg !1317
  %71 = fmul float %67, %70, !dbg !1318
  %72 = fadd float %65, %71, !dbg !1319
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 56, !dbg !1320
  store float %72, ptr addrspace(271) %73, align 4, !dbg !1321
  %74 = load i16, ptr addrspace(271) %47, align 4, !dbg !1322
  %75 = sext i16 %74 to i32, !dbg !1323
  %76 = getelementptr inbounds %struct.EftRaysRayDef, ptr addrspace(271) %22, i32 %75, !dbg !1323
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 56, !dbg !1324
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !1324
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 60, !dbg !1325
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !1325
  %81 = tail call i32 @Port_Rand() #9, !dbg !1326
  %82 = sitofp i32 %81 to float, !dbg !1327
  %83 = fdiv float %82, 0x41DFFFFFE0000000, !dbg !1328
  %84 = fmul float %80, %83, !dbg !1329
  %85 = fadd float %78, %84, !dbg !1330
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 60, !dbg !1331
  store float %85, ptr addrspace(271) %86, align 4, !dbg !1332
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 64, !dbg !1333
  store i32 0, ptr addrspace(271) %87, align 4, !dbg !1334
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 44, !dbg !1335
  store float 1.000000e+00, ptr addrspace(271) %88, align 4, !dbg !1336
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 96, !dbg !1337
  store float 0.000000e+00, ptr addrspace(271) %89, align 4, !dbg !1338
  %90 = load i16, ptr addrspace(271) %47, align 4, !dbg !1339
  %91 = sext i16 %90 to i32, !dbg !1340
  %92 = getelementptr inbounds %struct.EftRaysRayDef, ptr addrspace(271) %22, i32 %91, !dbg !1340
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 92, !dbg !1341
  %94 = load float, ptr addrspace(271) %93, align 4, !dbg !1341
  %95 = fmul float %94, 3.000000e+01, !dbg !1342
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 100, !dbg !1343
  store float %95, ptr addrspace(271) %96, align 4, !dbg !1344
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 104, !dbg !1345
  store i32 0, ptr addrspace(271) %97, align 4, !dbg !1346
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 80, !dbg !1347
  store float 1.000000e+00, ptr addrspace(271) %98, align 4, !dbg !1348
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 84, !dbg !1349
  store float 1.000000e+00, ptr addrspace(271) %99, align 4, !dbg !1350
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 88, !dbg !1351
  store float 1.000000e+00, ptr addrspace(271) %100, align 4, !dbg !1352
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 92, !dbg !1353
  store float 1.000000e+00, ptr addrspace(271) %101, align 4, !dbg !1354
  %102 = load i32, ptr addrspace(271) %29, align 4, !dbg !1355
  %103 = and i32 %102, 1, !dbg !1357
  %104 = icmp eq i32 %103, 0, !dbg !1358
    #dbg_value(ptr %41, !1359, !DIExpression(), !1375)
    #dbg_value(ptr %41, !1359, !DIExpression(), !1378)
    #dbg_value(ptr %30, !1365, !DIExpression(), !1375)
    #dbg_value(ptr %30, !1365, !DIExpression(), !1378)
  %105 = getelementptr inbounds nuw i8, ptr %41, i64 24, !dbg !1381
  %106 = addrspacecast ptr %105 to ptr addrspace(271), !dbg !1383
    #dbg_value(ptr addrspace(271) %106, !1367, !DIExpression(), !1375)
    #dbg_value(ptr addrspace(271) %106, !1367, !DIExpression(), !1378)
  %107 = getelementptr inbounds nuw i8, ptr %41, i64 8, !dbg !1384
  %108 = addrspacecast ptr %107 to ptr addrspace(271), !dbg !1385
    #dbg_value(ptr addrspace(271) %108, !1369, !DIExpression(), !1375)
    #dbg_value(ptr addrspace(271) %108, !1369, !DIExpression(), !1378)
  store float 0.000000e+00, ptr addrspace(271) %106, align 4, !dbg !1386
  %109 = getelementptr inbounds nuw i8, ptr %41, i64 108, !dbg !1387
  %110 = load i16, ptr %109, align 4, !dbg !1387
  %111 = sext i16 %110 to i64, !dbg !1388
  %112 = getelementptr inbounds %struct.EftRaysRayDef, ptr %30, i64 %111, !dbg !1388
  %113 = getelementptr inbounds nuw i8, ptr %112, i64 104, !dbg !1389
  %114 = load float, ptr %113, align 4, !dbg !1389
  %115 = fmul float %114, 3.000000e+01, !dbg !1390
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 4, !dbg !1391
  store float %115, ptr addrspace(271) %116, align 4, !dbg !1392
  %117 = load i16, ptr %109, align 4, !dbg !1393
  %118 = sext i16 %117 to i64, !dbg !1394
  %119 = getelementptr inbounds %struct.EftRaysRayDef, ptr %30, i64 %118, !dbg !1394
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 108, !dbg !1395
  %121 = load float, ptr %120, align 4, !dbg !1395
  %122 = fmul float %115, %121, !dbg !1396
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 8, !dbg !1397
  store float %122, ptr addrspace(271) %123, align 4, !dbg !1398
  %124 = load i16, ptr %109, align 4, !dbg !1399
  %125 = sext i16 %124 to i64, !dbg !1400
  %126 = getelementptr inbounds %struct.EftRaysRayDef, ptr %30, i64 %125, !dbg !1400
  %127 = select i1 %104, i64 32, i64 0, !dbg !1401
  %128 = getelementptr inbounds nuw i8, ptr %126, i64 %127, !dbg !1401
  %129 = addrspacecast ptr %128 to ptr addrspace(271), !dbg !1402
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 12, !dbg !1403
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !1404
  store i32 %131, ptr addrspace(271) %108, align 4, !dbg !1405
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 4, !dbg !1406
  %133 = load float, ptr addrspace(271) %132, align 4, !dbg !1407
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 4, !dbg !1408
  store float %133, ptr addrspace(271) %134, align 4, !dbg !1409
  %135 = load float, ptr addrspace(271) %129, align 4, !dbg !1410
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 8, !dbg !1411
  store float %135, ptr addrspace(271) %136, align 4, !dbg !1412
  %137 = load i16, ptr %109, align 4, !dbg !1413
  %138 = sext i16 %137 to i64, !dbg !1414
  %139 = getelementptr inbounds %struct.EftRaysRayDef, ptr %30, i64 %138, !dbg !1415
  %140 = addrspacecast ptr %139 to ptr addrspace(271), !dbg !1416
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 32, !dbg !1417
  %142 = load float, ptr addrspace(271) %141, align 4, !dbg !1418
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 12, !dbg !1419
  store float %142, ptr addrspace(271) %143, align 4, !dbg !1420
  %144 = add nuw nsw i32 %32, 1, !dbg !1421
    #dbg_value(i32 %144, !1230, !DIExpression(), !1234)
  %145 = load i32, ptr addrspace(271) %25, align 4, !dbg !1265
  %146 = icmp slt i32 %144, %145, !dbg !1422
  br i1 %146, label %31, label %147, !dbg !1423, !llvm.loop !1424

147:                                              ; preds = %44, %40, %20
  ret void, !dbg !1427
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftRays_AllocRay(ptr noundef %0) local_unnamed_addr #0 !dbg !1269 {
    #dbg_value(ptr %0, !1268, !DIExpression(), !1428)
  %2 = load ptr addrspace(271), ptr @gEftRays, align 4, !dbg !1429
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 2560, !dbg !1430
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1431
  %5 = tail call ptr @List_PopFront(ptr noundef %4) #9, !dbg !1432
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1433
    #dbg_value(ptr addrspace(271) %6, !1274, !DIExpression(), !1428)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1434
  br i1 %7, label %9, label %8, !dbg !1435

8:                                                ; preds = %1
  tail call void @List_PushBack(ptr noundef %0, ptr noundef %5) #9, !dbg !1436
  br label %9, !dbg !1437

9:                                                ; preds = %1, %8
  %10 = phi ptr [ %5, %8 ], [ null, %1 ], !dbg !1428
  ret ptr %10, !dbg !1438
}

; Function Attrs: noimplicitfloat
declare !dbg !1439 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftRays_SetKey(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #8 !dbg !1360 {
    #dbg_value(ptr %0, !1359, !DIExpression(), !1440)
    #dbg_value(ptr %1, !1365, !DIExpression(), !1440)
    #dbg_value(i32 %2, !1366, !DIExpression(), !1440)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1441
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1442
    #dbg_value(ptr addrspace(271) %5, !1367, !DIExpression(), !1440)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1443
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1444
    #dbg_value(ptr addrspace(271) %7, !1369, !DIExpression(), !1440)
  store float 0.000000e+00, ptr addrspace(271) %5, align 4, !dbg !1445
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !1446
  %9 = load i16, ptr %8, align 4, !dbg !1446
  %10 = sext i16 %9 to i64, !dbg !1447
  %11 = getelementptr inbounds %struct.EftRaysRayDef, ptr %1, i64 %10, !dbg !1447
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 104, !dbg !1448
  %13 = load float, ptr %12, align 4, !dbg !1448
  %14 = fmul float %13, 3.000000e+01, !dbg !1449
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1450
  store float %14, ptr addrspace(271) %15, align 4, !dbg !1451
  %16 = load i16, ptr %8, align 4, !dbg !1452
  %17 = sext i16 %16 to i64, !dbg !1453
  %18 = getelementptr inbounds %struct.EftRaysRayDef, ptr %1, i64 %17, !dbg !1453
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 108, !dbg !1454
  %20 = load float, ptr %19, align 4, !dbg !1454
  %21 = fmul float %14, %20, !dbg !1455
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1456
  store float %21, ptr addrspace(271) %22, align 4, !dbg !1457
  %23 = load i16, ptr %8, align 4, !dbg !1458
  %24 = sext i16 %23 to i64, !dbg !1459
  %25 = getelementptr inbounds %struct.EftRaysRayDef, ptr %1, i64 %24, !dbg !1459
  %26 = sext i32 %2 to i64, !dbg !1459
  %27 = getelementptr inbounds %struct.EftRaysKey, ptr %25, i64 %26, !dbg !1460
  %28 = addrspacecast ptr %27 to ptr addrspace(271), !dbg !1461
    #dbg_value(ptr addrspace(271) %28, !1371, !DIExpression(), !1440)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 12, !dbg !1462
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1463
  store i32 %30, ptr addrspace(271) %7, align 4, !dbg !1463
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !1464
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !1465
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1466
  store float %32, ptr addrspace(271) %33, align 4, !dbg !1467
  %34 = load float, ptr addrspace(271) %28, align 4, !dbg !1468
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !1469
  store float %34, ptr addrspace(271) %35, align 4, !dbg !1470
  %36 = load i16, ptr %8, align 4, !dbg !1471
  %37 = sext i16 %36 to i64, !dbg !1472
  %38 = getelementptr inbounds %struct.EftRaysRayDef, ptr %1, i64 %37, !dbg !1473
  %39 = addrspacecast ptr %38 to ptr addrspace(271), !dbg !1474
    #dbg_value(ptr addrspace(271) %39, !1373, !DIExpression(), !1440)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 32, !dbg !1475
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !1476
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1477
  store float %41, ptr addrspace(271) %42, align 4, !dbg !1478
  ret void, !dbg !1479
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRays_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1480 {
    #dbg_value(ptr %0, !1482, !DIExpression(), !1485)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1486
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1486
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1487
    #dbg_value(ptr addrspace(271) %4, !1483, !DIExpression(), !1485)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1488
  %6 = tail call ptr @List_GetHead(ptr noundef %5) #9, !dbg !1489
    #dbg_value(ptr addrspace(271) poison, !1484, !DIExpression(), !1485)
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1485
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1490
  br i1 %8, label %20, label %9, !dbg !1491

9:                                                ; preds = %1, %12
  %10 = phi ptr [ %13, %12 ], [ %6, %1 ]
    #dbg_value(ptr %5, !1492, !DIExpression(), !1499)
    #dbg_value(ptr %10, !1497, !DIExpression(), !1499)
    #dbg_value(ptr addrspace(271) null, !1498, !DIExpression(), !1499)
  %11 = icmp eq ptr %10, null, !dbg !1502
  br i1 %11, label %20, label %12, !dbg !1504

12:                                               ; preds = %9
  %13 = tail call ptr @List_GetNext(ptr noundef nonnull %10) #9, !dbg !1505
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !1507
    #dbg_value(ptr addrspace(271) %14, !1498, !DIExpression(), !1499)
  %15 = tail call ptr @List_Remove(ptr noundef %5, ptr noundef nonnull %10) #9, !dbg !1508
  %16 = load ptr addrspace(271), ptr @gEftRays, align 4, !dbg !1509
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 2560, !dbg !1510
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1511
  tail call void @List_PushBack(ptr noundef %18, ptr noundef nonnull %10) #9, !dbg !1512
    #dbg_value(ptr addrspace(271) %14, !1484, !DIExpression(), !1485)
  %19 = icmp eq ptr addrspace(271) %14, null, !dbg !1513
  br i1 %19, label %20, label %9, !dbg !1514, !llvm.loop !1515

20:                                               ; preds = %9, %12, %1
  ret void, !dbg !1518
}

; Function Attrs: noimplicitfloat
declare !dbg !1519 dso_local ptr @List_GetHead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftRays_FreeRay(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1493 {
    #dbg_value(ptr %0, !1492, !DIExpression(), !1522)
    #dbg_value(ptr %1, !1497, !DIExpression(), !1522)
    #dbg_value(ptr addrspace(271) null, !1498, !DIExpression(), !1522)
  %3 = icmp eq ptr %1, null, !dbg !1523
  br i1 %3, label %11, label %4, !dbg !1524

4:                                                ; preds = %2
  %5 = tail call ptr @List_GetNext(ptr noundef nonnull %1) #9, !dbg !1525
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1526
    #dbg_value(ptr addrspace(271) %6, !1498, !DIExpression(), !1522)
  %7 = tail call ptr @List_Remove(ptr noundef %0, ptr noundef nonnull %1) #9, !dbg !1527
  %8 = load ptr addrspace(271), ptr @gEftRays, align 4, !dbg !1528
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2560, !dbg !1529
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1530
  tail call void @List_PushBack(ptr noundef %10, ptr noundef nonnull %1) #9, !dbg !1531
  br label %11, !dbg !1532

11:                                               ; preds = %4, %2
  %12 = phi ptr addrspace(271) [ %6, %4 ], [ null, %2 ], !dbg !1522
    #dbg_value(ptr addrspace(271) %12, !1498, !DIExpression(), !1522)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1533
  ret ptr %13, !dbg !1534
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRays_Update(ptr noundef %0) #0 !dbg !1535 {
    #dbg_value(ptr %0, !1537, !DIExpression(), !1542)
    #dbg_value(float 0.000000e+00, !1538, !DIExpression(), !1542)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1543
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1544
    #dbg_value(ptr addrspace(271) %3, !1539, !DIExpression(), !1542)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1545
    #dbg_value(ptr addrspace(271) %4, !1540, !DIExpression(), !1542)
  %5 = load i8, ptr addrspace(271) %4, align 4, !dbg !1546
  %6 = zext i8 %5 to i32, !dbg !1548
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 17, !dbg !1549
  %8 = load i8, ptr addrspace(271) %7, align 1, !dbg !1549
  %9 = zext i8 %8 to i32, !dbg !1550
  %10 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %6, i32 noundef %9) #9, !dbg !1551
  %11 = icmp eq i32 %10, 0, !dbg !1552
  br i1 %11, label %15, label %12, !dbg !1553

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1554
  br label %67, !dbg !1553

15:                                               ; preds = %1
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !1556
  %17 = load float, ptr addrspace(271) %16, align 8, !dbg !1556
  %18 = fcmp ugt float %17, 0.000000e+00, !dbg !1559
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84
  br i1 %18, label %32, label %20, !dbg !1560

20:                                               ; preds = %15
  %21 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1561
  tail call void @EftRays_Step(ptr noundef %21) #10, !dbg !1563
  %22 = load i32, ptr addrspace(271) %19, align 4, !dbg !1564
  %23 = and i32 %22, 4, !dbg !1566
  %24 = icmp eq i32 %23, 0, !dbg !1567
  br i1 %24, label %35, label %25, !dbg !1568

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !1569
  %27 = load float, ptr addrspace(271) %26, align 8, !dbg !1571
  %28 = fadd float %27, -1.000000e+00, !dbg !1572
  store float %28, ptr addrspace(271) %26, align 8, !dbg !1573
  %29 = fcmp ugt float %28, 0.000000e+00, !dbg !1574
  br i1 %29, label %35, label %30, !dbg !1576

30:                                               ; preds = %25
  %31 = or i32 %22, 8, !dbg !1577
  store i32 %31, ptr addrspace(271) %19, align 4, !dbg !1579
  br label %35, !dbg !1580

32:                                               ; preds = %15
  %33 = fadd float %17, -1.000000e+00, !dbg !1581
  store float %33, ptr addrspace(271) %16, align 8, !dbg !1583
  %34 = load i32, ptr addrspace(271) %19, align 4, !dbg !1584
  br label %35

35:                                               ; preds = %20, %30, %25, %32
  %36 = phi i32 [ %22, %20 ], [ %31, %30 ], [ %22, %25 ], [ %34, %32 ], !dbg !1584
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !1584
  %38 = and i32 %36, 8, !dbg !1586
  %39 = icmp eq i32 %38, 0, !dbg !1587
  br i1 %39, label %67, label %40, !dbg !1588

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !1589
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !1589
  %43 = fcmp ogt float %42, 0.000000e+00, !dbg !1592
  br i1 %43, label %44, label %46, !dbg !1593

44:                                               ; preds = %40
  %45 = fadd float %42, -1.000000e+00, !dbg !1594
  store float %45, ptr addrspace(271) %41, align 4, !dbg !1596
  br label %67, !dbg !1597

46:                                               ; preds = %40
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1598
  %48 = load float, ptr addrspace(271) %47, align 8, !dbg !1598
  %49 = fcmp ogt float %48, 0.000000e+00, !dbg !1601
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 68
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !1602
  br i1 %49, label %52, label %55, !dbg !1603

52:                                               ; preds = %46
  %53 = fdiv float %51, %48, !dbg !1604
    #dbg_value(float %53, !1538, !DIExpression(), !1542)
  %54 = fadd float %51, -1.000000e+00, !dbg !1606
  store float %54, ptr addrspace(271) %50, align 4, !dbg !1607
  br label %55, !dbg !1608

55:                                               ; preds = %46, %52
  %56 = phi float [ %54, %52 ], [ %51, %46 ], !dbg !1609
  %57 = phi float [ %53, %52 ], [ 0.000000e+00, %46 ], !dbg !1542
    #dbg_value(float %57, !1538, !DIExpression(), !1542)
  %58 = fcmp ugt float %56, 0.000000e+00, !dbg !1611
  br i1 %58, label %63, label %59, !dbg !1612

59:                                               ; preds = %55
  %60 = load i32, ptr addrspace(271) %37, align 4, !dbg !1613
  %61 = and i32 %60, -18, !dbg !1615
  %62 = or disjoint i32 %61, 16, !dbg !1615
  store i32 %62, ptr addrspace(271) %37, align 4, !dbg !1616
    #dbg_value(float 0.000000e+00, !1538, !DIExpression(), !1542)
  br label %63, !dbg !1617

63:                                               ; preds = %59, %55
  %64 = phi i32 [ %62, %59 ], [ %36, %55 ]
  %65 = phi float [ 0.000000e+00, %59 ], [ %57, %55 ], !dbg !1602
    #dbg_value(float %65, !1538, !DIExpression(), !1542)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76, !dbg !1618
  store float %65, ptr addrspace(271) %66, align 4, !dbg !1619
  br label %67

67:                                               ; preds = %12, %35, %63, %44
  %68 = phi i32 [ %14, %12 ], [ %36, %35 ], [ %64, %63 ], [ %36, %44 ], !dbg !1554
  %69 = and i32 %68, 16, !dbg !1620
  %70 = icmp eq i32 %69, 0, !dbg !1621
  br i1 %70, label %72, label %71, !dbg !1622

71:                                               ; preds = %67
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !1623
  br label %94, !dbg !1625

72:                                               ; preds = %67
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !1626
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !1626
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !1628
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 18, !dbg !1629
  %77 = load i8, ptr addrspace(271) %76, align 2, !dbg !1629
  %78 = zext nneg i8 %77 to i32, !dbg !1630
    #dbg_value(ptr %75, !1631, !DIExpression(), !1639)
    #dbg_value(i32 %78, !1638, !DIExpression(), !1639)
  %79 = getelementptr inbounds nuw i8, ptr %75, i64 68, !dbg !1641
  %80 = load i32, ptr %79, align 4, !dbg !1641
  %81 = shl nuw i32 1, %78, !dbg !1643
  %82 = and i32 %81, %80, !dbg !1644
  %83 = icmp eq i32 %82, 0, !dbg !1645
  %84 = zext i8 %77 to i64, !dbg !1639
  br i1 %83, label %85, label %90, !dbg !1646

85:                                               ; preds = %72
  %86 = getelementptr inbounds nuw %struct.EftOTexEntry, ptr %75, i64 %84, !dbg !1647
  %87 = tail call i64 @EftVram_AddTex(ptr noundef %86, i32 noundef 1, i32 noundef 0) #9, !dbg !1649
  store i64 %87, ptr %86, align 8, !dbg !1650
  %88 = load i32, ptr %79, align 4, !dbg !1651
  %89 = or i32 %88, %81, !dbg !1652
  store i32 %89, ptr %79, align 4, !dbg !1653
  br label %90, !dbg !1654

90:                                               ; preds = %72, %85
  %91 = getelementptr inbounds nuw %struct.EftOTexEntry, ptr %75, i64 %84, !dbg !1655
  %92 = load i64, ptr %91, align 8, !dbg !1656
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !1657
  store i64 %92, ptr addrspace(271) %93, align 8, !dbg !1658
  br label %94

94:                                               ; preds = %90, %71
  ret void, !dbg !1659
}

; Function Attrs: noimplicitfloat
declare !dbg !1660 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRays_Step(ptr noundef %0) local_unnamed_addr #0 !dbg !1663 {
    #dbg_value(ptr %0, !1668, !DIExpression(), !1675)
    #dbg_value(float 0.000000e+00, !1669, !DIExpression(), !1675)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1676
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1677
    #dbg_value(ptr addrspace(271) %3, !1671, !DIExpression(), !1675)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1678
  %5 = tail call ptr @List_GetHead(ptr noundef nonnull %4) #9, !dbg !1679
    #dbg_value(ptr addrspace(271) poison, !1672, !DIExpression(), !1675)
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1675
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1680
  br i1 %7, label %177, label %8, !dbg !1681

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1204
  %10 = addrspacecast ptr addrspace(271) %3 to ptr
  br label %11, !dbg !1681

11:                                               ; preds = %8, %173
  %12 = phi ptr addrspace(271) [ %6, %8 ], [ %175, %173 ]
  %13 = phi ptr [ %5, %8 ], [ %174, %173 ]
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 108, !dbg !1682
  %15 = load i16, ptr addrspace(271) %14, align 4, !dbg !1682
  %16 = sext i16 %15 to i32, !dbg !1683
  %17 = getelementptr inbounds %struct.EftRaysRayDef, ptr addrspace(271) %3, i32 %16, !dbg !1683
    #dbg_value(ptr addrspace(271) %17, !1673, !DIExpression(), !1684)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 110, !dbg !1685
  %19 = load i16, ptr addrspace(271) %18, align 2, !dbg !1686
  %20 = add i16 %19, -1, !dbg !1687
  store i16 %20, ptr addrspace(271) %18, align 2, !dbg !1688
  %21 = icmp slt i16 %20, 1, !dbg !1689
  br i1 %21, label %22, label %26, !dbg !1691

22:                                               ; preds = %11
  store i16 0, ptr addrspace(271) %18, align 2, !dbg !1692
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 112, !dbg !1694
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1695
  %25 = or i32 %24, 1, !dbg !1696
  store i32 %25, ptr addrspace(271) %23, align 4, !dbg !1697
  br label %31, !dbg !1698

26:                                               ; preds = %11
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 112
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1700
  %29 = and i32 %28, 1, !dbg !1701
  %30 = icmp eq i32 %29, 0, !dbg !1702
  br i1 %30, label %173, label %31, !dbg !1698

31:                                               ; preds = %22, %26
  %32 = load i32, ptr addrspace(271) %9, align 4, !dbg !1703
  %33 = and i32 %32, 1, !dbg !1705
  %34 = icmp eq i32 %33, 0, !dbg !1706
  br i1 %34, label %37, label %35, !dbg !1707

35:                                               ; preds = %31
  tail call void @EftRays_LerpKey(ptr noundef %13, ptr noundef %10) #10, !dbg !1708
  %36 = load i32, ptr addrspace(271) %9, align 4, !dbg !1710
  br label %37, !dbg !1712

37:                                               ; preds = %35, %31
  %38 = phi i32 [ %36, %35 ], [ %32, %31 ], !dbg !1710
  %39 = and i32 %38, 2, !dbg !1713
  %40 = icmp eq i32 %39, 0, !dbg !1714
  br i1 %40, label %116, label %41, !dbg !1715

41:                                               ; preds = %37
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !1716
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !1716
  %44 = icmp eq i32 %43, 0, !dbg !1719
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !1720
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !1720
  %47 = select i1 %44, float 1.000000e+00, float -1.000000e+00
  %48 = fadd float %46, %47, !dbg !1720
  store float %48, ptr addrspace(271) %45, align 4, !dbg !1720
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !1721
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 52, !dbg !1723
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !1723
  %52 = fcmp ult float %48, %51, !dbg !1724
  br i1 %52, label %76, label %53, !dbg !1725

53:                                               ; preds = %41
  store float %51, ptr addrspace(271) %49, align 4, !dbg !1726
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !1728
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !1729
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 52, !dbg !1730
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !1730
  %58 = tail call i32 @Port_Rand() #9, !dbg !1731
  %59 = sitofp i32 %58 to float, !dbg !1732
  %60 = fdiv float %59, 0x41DFFFFFE0000000, !dbg !1733
  %61 = fmul float %57, %60, !dbg !1734
  %62 = fadd float %55, %61, !dbg !1735
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56, !dbg !1736
  store float %62, ptr addrspace(271) %63, align 4, !dbg !1737
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 56, !dbg !1738
  %65 = load float, ptr addrspace(271) %64, align 4, !dbg !1738
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 60, !dbg !1739
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !1739
  %68 = tail call i32 @Port_Rand() #9, !dbg !1740
  %69 = sitofp i32 %68 to float, !dbg !1741
  %70 = fdiv float %69, 0x41DFFFFFE0000000, !dbg !1742
  %71 = fmul float %67, %70, !dbg !1743
  %72 = fadd float %65, %71, !dbg !1744
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 60, !dbg !1745
  store float %72, ptr addrspace(271) %73, align 4, !dbg !1746
  %74 = load i32, ptr addrspace(271) %42, align 4, !dbg !1747
  %75 = xor i32 %74, 1, !dbg !1748
  store i32 %75, ptr addrspace(271) %42, align 4, !dbg !1749
  br label %104, !dbg !1750

76:                                               ; preds = %41
  %77 = fcmp ugt float %48, 0.000000e+00, !dbg !1751
  br i1 %77, label %78, label %81, !dbg !1753

78:                                               ; preds = %76
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 60
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !1754
  br label %104, !dbg !1753

81:                                               ; preds = %76
  store float 0.000000e+00, ptr addrspace(271) %49, align 4, !dbg !1755
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !1757
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !1758
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 52, !dbg !1759
  %85 = load float, ptr addrspace(271) %84, align 4, !dbg !1759
  %86 = tail call i32 @Port_Rand() #9, !dbg !1760
  %87 = sitofp i32 %86 to float, !dbg !1761
  %88 = fdiv float %87, 0x41DFFFFFE0000000, !dbg !1762
  %89 = fmul float %85, %88, !dbg !1763
  %90 = fadd float %83, %89, !dbg !1764
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56, !dbg !1765
  store float %90, ptr addrspace(271) %91, align 4, !dbg !1766
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 56, !dbg !1767
  %93 = load float, ptr addrspace(271) %92, align 4, !dbg !1767
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 60, !dbg !1768
  %95 = load float, ptr addrspace(271) %94, align 4, !dbg !1768
  %96 = tail call i32 @Port_Rand() #9, !dbg !1769
  %97 = sitofp i32 %96 to float, !dbg !1770
  %98 = fdiv float %97, 0x41DFFFFFE0000000, !dbg !1771
  %99 = fmul float %95, %98, !dbg !1772
  %100 = fadd float %93, %99, !dbg !1773
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 60, !dbg !1774
  store float %100, ptr addrspace(271) %101, align 4, !dbg !1775
  %102 = load i32, ptr addrspace(271) %42, align 4, !dbg !1776
  %103 = xor i32 %102, 1, !dbg !1777
  store i32 %103, ptr addrspace(271) %42, align 4, !dbg !1778
  br label %104, !dbg !1779

104:                                              ; preds = %78, %81, %53
  %105 = phi float [ %80, %78 ], [ %100, %81 ], [ %72, %53 ], !dbg !1754
  %106 = load float, ptr addrspace(271) %49, align 4, !dbg !1780
  %107 = load float, ptr addrspace(271) %50, align 4, !dbg !1781
  %108 = fdiv float %106, %107, !dbg !1782
    #dbg_value(float %108, !1669, !DIExpression(), !1675)
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56, !dbg !1783
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !1783
  %111 = fsub float %105, %110, !dbg !1784
  %112 = fmul float %108, %111, !dbg !1785
  %113 = fadd float %110, %112, !dbg !1786
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 44, !dbg !1787
  store float %113, ptr addrspace(271) %114, align 4, !dbg !1788
  %115 = load i32, ptr addrspace(271) %9, align 4, !dbg !1789
  br label %116, !dbg !1791

116:                                              ; preds = %104, %37
  %117 = phi i32 [ %115, %104 ], [ %38, %37 ], !dbg !1789
  %118 = and i32 %117, 4, !dbg !1792
  %119 = icmp eq i32 %118, 0, !dbg !1793
  br i1 %119, label %166, label %120, !dbg !1794

120:                                              ; preds = %116
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 104, !dbg !1795
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !1795
  %123 = icmp eq i32 %122, 0, !dbg !1798
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 96, !dbg !1799
  %125 = load float, ptr addrspace(271) %124, align 4, !dbg !1799
  %126 = select i1 %123, float 1.000000e+00, float -1.000000e+00
  %127 = fadd float %125, %126, !dbg !1799
  store float %127, ptr addrspace(271) %124, align 4, !dbg !1799
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 96, !dbg !1800
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 100, !dbg !1802
  %130 = load float, ptr addrspace(271) %129, align 4, !dbg !1802
  %131 = fcmp ult float %127, %130, !dbg !1803
  br i1 %131, label %132, label %134, !dbg !1804

132:                                              ; preds = %120
  %133 = fcmp ugt float %127, 0.000000e+00, !dbg !1805
  br i1 %133, label %137, label %134, !dbg !1807

134:                                              ; preds = %132, %120
  %135 = phi float [ %130, %120 ], [ 0.000000e+00, %132 ]
  store float %135, ptr addrspace(271) %128, align 4, !dbg !1808
  %136 = xor i32 %122, 1, !dbg !1808
  store i32 %136, ptr addrspace(271) %121, align 4, !dbg !1808
  br label %137, !dbg !1809

137:                                              ; preds = %134, %132
  %138 = phi float [ %127, %132 ], [ %135, %134 ], !dbg !1810
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 80, !dbg !1809
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !1811
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 68, !dbg !1812
  %142 = load float, ptr addrspace(271) %141, align 4, !dbg !1813
  %143 = fsub float %140, %142, !dbg !1814
    #dbg_value(float %143, !1670, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1675)
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 84, !dbg !1815
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !1815
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 72, !dbg !1816
  %147 = load float, ptr addrspace(271) %146, align 4, !dbg !1816
  %148 = fsub float %145, %147, !dbg !1817
    #dbg_value(float %148, !1670, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1675)
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 88, !dbg !1818
  %150 = load float, ptr addrspace(271) %149, align 4, !dbg !1818
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 76, !dbg !1819
  %152 = load float, ptr addrspace(271) %151, align 4, !dbg !1819
  %153 = fsub float %150, %152, !dbg !1820
    #dbg_value(float %153, !1670, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1675)
  %154 = fdiv float %138, %130, !dbg !1821
    #dbg_value(float %154, !1669, !DIExpression(), !1675)
  %155 = fmul float %143, %154, !dbg !1822
  %156 = fadd float %142, %155, !dbg !1823
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80, !dbg !1824
  store float %156, ptr addrspace(271) %157, align 4, !dbg !1825
  %158 = load float, ptr addrspace(271) %146, align 4, !dbg !1826
  %159 = fmul float %148, %154, !dbg !1827
  %160 = fadd float %158, %159, !dbg !1828
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 84, !dbg !1829
  store float %160, ptr addrspace(271) %161, align 4, !dbg !1830
  %162 = load float, ptr addrspace(271) %151, align 4, !dbg !1831
  %163 = fmul float %153, %154, !dbg !1832
  %164 = fadd float %163, %162, !dbg !1833
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 88, !dbg !1834
  store float %164, ptr addrspace(271) %165, align 4, !dbg !1835
  br label %166, !dbg !1836

166:                                              ; preds = %137, %116
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 100, !dbg !1837
  %168 = load float, ptr addrspace(271) %167, align 4, !dbg !1837
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !1838
  %170 = load float, ptr addrspace(271) %169, align 4, !dbg !1839
  %171 = fadd float %168, %170, !dbg !1840
  store float %171, ptr addrspace(271) %169, align 4, !dbg !1841
  %172 = tail call float @EftMath_WrapAngle(float noundef %171) #9, !dbg !1842
  store float %172, ptr addrspace(271) %169, align 4, !dbg !1843
    #dbg_value(ptr addrspace(271) poison, !1672, !DIExpression(), !1675)
  br label %173, !dbg !1844

173:                                              ; preds = %26, %166
  %174 = tail call ptr @List_GetNext(ptr noundef %13) #9, !dbg !1684
    #dbg_value(ptr addrspace(271) poison, !1672, !DIExpression(), !1675)
  %175 = addrspacecast ptr %174 to ptr addrspace(271), !dbg !1675
    #dbg_value(ptr addrspace(271) %175, !1672, !DIExpression(), !1675)
  %176 = icmp eq ptr addrspace(271) %175, null, !dbg !1845
  br i1 %176, label %177, label %11, !dbg !1846

177:                                              ; preds = %173, %1
  ret void, !dbg !1847
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i64 @EftRays_GetTex(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1632 {
    #dbg_value(ptr %0, !1631, !DIExpression(), !1848)
    #dbg_value(i32 %1, !1638, !DIExpression(), !1848)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !1849
  %4 = load i32, ptr %3, align 4, !dbg !1849
  %5 = shl nuw i32 1, %1, !dbg !1850
  %6 = and i32 %4, %5, !dbg !1851
  %7 = icmp eq i32 %6, 0, !dbg !1852
  %8 = sext i32 %1 to i64, !dbg !1848
  br i1 %7, label %9, label %14, !dbg !1853

9:                                                ; preds = %2
  %10 = getelementptr inbounds %struct.EftOTexEntry, ptr %0, i64 %8, !dbg !1854
  %11 = tail call i64 @EftVram_AddTex(ptr noundef %10, i32 noundef 1, i32 noundef 0) #9, !dbg !1855
  store i64 %11, ptr %10, align 8, !dbg !1856
  %12 = load i32, ptr %3, align 4, !dbg !1857
  %13 = or i32 %12, %5, !dbg !1858
  store i32 %13, ptr %3, align 4, !dbg !1859
  br label %14, !dbg !1860

14:                                               ; preds = %2, %9
  %15 = getelementptr inbounds %struct.EftOTexEntry, ptr %0, i64 %8, !dbg !1861
  %16 = load i64, ptr %15, align 8, !dbg !1862
  ret i64 %16, !dbg !1863
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRays_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1864 {
    #dbg_value(ptr %0, !1866, !DIExpression(), !1867)
  tail call void @BtlTask_SetDead(ptr noundef %0) #9, !dbg !1868
  ret void, !dbg !1869
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRays_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1870 {
    #dbg_value(ptr %0, !1872, !DIExpression(), !1876)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1877
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1878
    #dbg_value(ptr addrspace(271) %3, !1873, !DIExpression(), !1876)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1879
    #dbg_value(ptr addrspace(271) %4, !1874, !DIExpression(), !1876)
  %5 = load i8, ptr addrspace(271) %4, align 4, !dbg !1880
  %6 = zext i8 %5 to i32, !dbg !1882
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 17, !dbg !1883
  %8 = load i8, ptr addrspace(271) %7, align 1, !dbg !1883
  %9 = zext i8 %8 to i32, !dbg !1884
  %10 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %6, i32 noundef %9) #9, !dbg !1885
  %11 = icmp eq i32 %10, 0, !dbg !1886
  br i1 %11, label %12, label %36, !dbg !1887

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1888
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1890
  %15 = tail call ptr @List_GetHead(ptr noundef %14) #9, !dbg !1891
    #dbg_value(ptr addrspace(271) poison, !1875, !DIExpression(), !1876)
  tail call void @Vu0Cur_Push() #9, !dbg !1892
  %16 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1893
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 320, !dbg !1894
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1895
  tail call void @Vu0Cur_LoadMtx(ptr noundef %18) #9, !dbg !1896
  %19 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1897
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1898
  br i1 %20, label %35, label %21, !dbg !1900

21:                                               ; preds = %12
  %22 = addrspacecast ptr addrspace(271) %3 to ptr
  br label %23, !dbg !1900

23:                                               ; preds = %21, %31
  %24 = phi ptr addrspace(271) [ %19, %21 ], [ %33, %31 ]
  %25 = phi ptr [ %15, %21 ], [ %32, %31 ]
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 112, !dbg !1901
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1901
  %28 = and i32 %27, 1, !dbg !1904
  %29 = icmp eq i32 %28, 0, !dbg !1905
  br i1 %29, label %31, label %30, !dbg !1906

30:                                               ; preds = %23
  tail call void @EftRays_DrawRay(ptr noundef %22, ptr noundef %25) #10, !dbg !1907
  br label %31, !dbg !1909

31:                                               ; preds = %23, %30
  %32 = tail call ptr @List_GetNext(ptr noundef %25) #9, !dbg !1910
    #dbg_value(ptr addrspace(271) poison, !1875, !DIExpression(), !1876)
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !1897
    #dbg_value(ptr addrspace(271) %33, !1875, !DIExpression(), !1876)
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !1911
  br i1 %34, label %35, label %23, !dbg !1912, !llvm.loop !1913

35:                                               ; preds = %31, %12
  tail call void @Vu0Cur_Pop() #9, !dbg !1916
  br label %36, !dbg !1917

36:                                               ; preds = %35, %1
  ret void, !dbg !1918
}

; Function Attrs: noimplicitfloat
declare !dbg !1919 dso_local i32 @BtlScene_IsEffectHidden(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1920 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1921 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRays_DrawRay(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1931 {
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !1960
    #dbg_assign(i1 poison, !1937, !DIExpression(), !1960, ptr %3, !DIExpression(), !1961)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !1962
    #dbg_assign(i1 poison, !1938, !DIExpression(), !1962, ptr %4, !DIExpression(), !1961)
  %5 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1963
    #dbg_assign(i1 poison, !1939, !DIExpression(), !1963, ptr %5, !DIExpression(), !1961)
  %6 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1964
    #dbg_assign(i1 poison, !1941, !DIExpression(), !1964, ptr %6, !DIExpression(), !1961)
  %7 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1965
    #dbg_assign(i1 poison, !1942, !DIExpression(), !1965, ptr %7, !DIExpression(), !1961)
  %8 = alloca [9 x [48 x i8]], align 16, !DIAssignID !1966
    #dbg_assign(i1 poison, !1943, !DIExpression(), !1966, ptr %8, !DIExpression(), !1961)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !1967
    #dbg_assign(i1 poison, !1948, !DIExpression(), !1967, ptr %9, !DIExpression(), !1961)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !1968
    #dbg_assign(i1 poison, !1949, !DIExpression(), !1968, ptr %10, !DIExpression(), !1961)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !1969
    #dbg_assign(i1 poison, !1950, !DIExpression(), !1969, ptr %11, !DIExpression(), !1961)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !1970
    #dbg_assign(i1 poison, !1951, !DIExpression(), !1970, ptr %12, !DIExpression(), !1961)
  %13 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1971
    #dbg_assign(i1 poison, !1952, !DIExpression(), !1971, ptr %13, !DIExpression(), !1961)
    #dbg_value(ptr %0, !1935, !DIExpression(), !1961)
    #dbg_value(ptr %1, !1936, !DIExpression(), !1961)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1972
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1973
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1974
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !1975
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !1976
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !1977
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !1978
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1979
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !1980
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !1981
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !1982
    #dbg_value(i32 0, !1956, !DIExpression(), !1961)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1983
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !1984
    #dbg_value(ptr addrspace(271) %15, !1957, !DIExpression(), !1961)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1985
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !1986
    #dbg_value(ptr addrspace(271) %17, !1953, !DIExpression(), !1961)
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef -1.000000e+00, float noundef -1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !1987
  %18 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !1988
  call void @Vec4_Set(ptr noundef nonnull %18, float noundef 1.000000e+00, float noundef -1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !1989
  %19 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !1990
  call void @Vec4_Set(ptr noundef nonnull %19, float noundef -1.000000e+00, float noundef 0x3F847AE140000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !1991
  %20 = getelementptr inbounds nuw i8, ptr %6, i64 48, !dbg !1992
  call void @Vec4_Set(ptr noundef nonnull %20, float noundef 1.000000e+00, float noundef 0x3F847AE140000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !1993
  call void @Vec4_Set(ptr noundef nonnull %7, float noundef 0.000000e+00, float noundef 0x3FA9999980000000, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !1994
  %21 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !1995
  call void @Vec4_Set(ptr noundef nonnull %21, float noundef 1.000000e+00, float noundef 0x3FA9999980000000, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !1996
  %22 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !1997
  call void @Vec4_Set(ptr noundef nonnull %22, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !1998
  %23 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !1999
  call void @Vec4_Set(ptr noundef nonnull %23, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !2000
  call void @Mtx_StoreIdentity(ptr noundef nonnull %3) #9, !dbg !2001
  call void @Mtx_StoreIdentity(ptr noundef nonnull %4) #9, !dbg !2002
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2003
    #dbg_value(ptr addrspace(271) poison, !1954, !DIExpression(), !1961)
  %25 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2004
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 64, !dbg !2005
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !2006
  call void @Mtx_InverseRT(ptr noundef nonnull %3, ptr noundef %27) #9, !dbg !2007
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !2008
  store float 0.000000e+00, ptr %28, align 4, !dbg !2009, !DIAssignID !2010
    #dbg_assign(float 0.000000e+00, !1937, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2010, ptr %28, !DIExpression(), !1961)
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !2011
  store float 0.000000e+00, ptr %29, align 4, !dbg !2012, !DIAssignID !2013
    #dbg_assign(float 0.000000e+00, !1937, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2013, ptr %29, !DIExpression(), !1961)
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !2014
  store float 0.000000e+00, ptr %30, align 4, !dbg !2015, !DIAssignID !2016
    #dbg_assign(float 0.000000e+00, !1937, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2016, ptr %30, !DIExpression(), !1961)
  call void @Mtx_Mul(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %3) #9, !dbg !2017
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !2018
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !2018
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !2019
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !2019
  %35 = fdiv float %32, %34, !dbg !2020
    #dbg_value(float %35, !1959, !DIExpression(), !1961)
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !2021
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !2021
  store float 0.000000e+00, ptr %37, align 4, !dbg !2022, !DIAssignID !2023
    #dbg_assign(float 0.000000e+00, !1938, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2023, ptr %37, !DIExpression(), !1961)
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !2024
  store float 0.000000e+00, ptr %38, align 4, !dbg !2025, !DIAssignID !2026
    #dbg_assign(float 0.000000e+00, !1938, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2026, ptr %38, !DIExpression(), !1961)
  store float 0.000000e+00, ptr %36, align 4, !dbg !2027, !DIAssignID !2028
    #dbg_assign(float 0.000000e+00, !1938, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2028, ptr %36, !DIExpression(), !1961)
    #dbg_value(float 0.000000e+00, !1958, !DIExpression(), !1961)
    #dbg_value(i32 0, !1956, !DIExpression(), !1961)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 44
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %42 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %43 = fmul float %35, -1.000000e+01
  %44 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %45 = getelementptr inbounds nuw i8, ptr %11, i64 12
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 40
  br label %47, !dbg !2029

47:                                               ; preds = %2, %47
  %48 = phi i64 [ 0, %2 ], [ %63, %47 ]
    #dbg_value(i64 %48, !1956, !DIExpression(), !1961)
  %49 = getelementptr inbounds nuw %struct.Vec4, ptr %6, i64 %48, !dbg !2030
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef nonnull %49) #9, !dbg !2033
  call void @Mtx_StoreIdentity(ptr noundef nonnull %3) #9, !dbg !2034
  %50 = load float, ptr addrspace(271) %39, align 4, !dbg !2035
  %51 = load float, ptr %40, align 4, !dbg !2036
  %52 = fmul float %50, %51, !dbg !2037
  %53 = fadd float %52, 0.000000e+00, !dbg !2038
  %54 = load float, ptr %41, align 8, !dbg !2039
  %55 = fmul float %54, %53, !dbg !2040
  store float %55, ptr %11, align 4, !dbg !2041, !DIAssignID !2042
    #dbg_assign(float %55, !1950, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2042, ptr %11, !DIExpression(), !1961)
  %56 = load float, ptr addrspace(271) %31, align 4, !dbg !2043
  %57 = fadd float %56, 0.000000e+00, !dbg !2044
  %58 = fmul float %54, %57, !dbg !2045
  store float %58, ptr %42, align 4, !dbg !2046, !DIAssignID !2047
    #dbg_assign(float %58, !1950, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2047, ptr %42, !DIExpression(), !1961)
  %59 = fmul float %43, %54, !dbg !2048
  store float %59, ptr %44, align 4, !dbg !2049, !DIAssignID !2050
    #dbg_assign(float %59, !1950, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2050, ptr %44, !DIExpression(), !1961)
  store float 1.000000e+00, ptr %45, align 4, !dbg !2051, !DIAssignID !2052
    #dbg_assign(float 1.000000e+00, !1950, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2052, ptr %45, !DIExpression(), !1961)
  call void @Mtx_ScaleDiag(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %11) #9, !dbg !2053
  %60 = load float, ptr %46, align 4, !dbg !2054
  call void @Mtx_RotateZ(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %60) #9, !dbg !2055
  call void @Mtx_MulVec4(ptr noundef nonnull %10, ptr noundef nonnull %3, ptr noundef nonnull %9) #9, !dbg !2056
  %61 = getelementptr inbounds nuw %struct.Vec4, ptr %5, i64 %48, !dbg !2057
  call void @Mtx_MulVec4(ptr noundef nonnull %61, ptr noundef nonnull %4, ptr noundef nonnull %10) #9, !dbg !2058
  call void @Vec4_Add(ptr noundef nonnull %61, ptr noundef nonnull %61, ptr noundef nonnull %24) #9, !dbg !2059
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 12, !dbg !2060
  store float 1.000000e+00, ptr %62, align 4, !dbg !2061
  %63 = add nuw nsw i64 %48, 1, !dbg !2062
    #dbg_value(i64 %63, !1956, !DIExpression(), !1961)
  %64 = icmp eq i64 %63, 4, !dbg !2063
  br i1 %64, label %65, label %47, !dbg !2064, !llvm.loop !2065

65:                                               ; preds = %47
  %66 = load i8, ptr addrspace(271) %15, align 4, !dbg !2068
  %67 = uitofp i8 %66 to float, !dbg !2069
  %68 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !2070
  %69 = load float, ptr %68, align 4, !dbg !2071
  %70 = fmul float %69, %67, !dbg !2072
    #dbg_assign(float %70, !1951, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2073, ptr %12, !DIExpression(), !1961)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 1, !dbg !2074
  %72 = load i8, ptr addrspace(271) %71, align 1, !dbg !2074
  %73 = uitofp i8 %72 to float, !dbg !2075
  %74 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !2076
  %75 = load float, ptr %74, align 4, !dbg !2076
  %76 = fmul float %75, %73, !dbg !2077
  %77 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !2078
    #dbg_assign(float %76, !1951, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2079, ptr %77, !DIExpression(), !1961)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 2, !dbg !2080
  %79 = load i8, ptr addrspace(271) %78, align 2, !dbg !2080
  %80 = uitofp i8 %79 to float, !dbg !2081
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !2082
  %82 = load float, ptr %81, align 4, !dbg !2082
  %83 = fmul float %82, %80, !dbg !2083
  %84 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !2084
    #dbg_assign(float %83, !1951, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2085, ptr %84, !DIExpression(), !1961)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 3, !dbg !2086
  %86 = load i8, ptr addrspace(271) %85, align 1, !dbg !2086
  %87 = uitofp i8 %86 to float, !dbg !2087
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !2088
  %89 = load float, ptr %88, align 4, !dbg !2088
  %90 = fmul float %89, %87, !dbg !2089
  %91 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !2090
    #dbg_assign(float %90, !1951, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2091, ptr %91, !DIExpression(), !1961)
  %92 = fcmp olt float %70, 0.000000e+00, !dbg !2092
  %93 = fcmp ogt float %70, 2.550000e+02, !dbg !2093
  %94 = select i1 %93, float 2.550000e+02, float %70, !dbg !2093
  %95 = select i1 %92, float 0.000000e+00, float %94, !dbg !2093
  store float %95, ptr %12, align 4, !dbg !2094, !DIAssignID !2095
    #dbg_assign(float %95, !1951, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2095, ptr %12, !DIExpression(), !1961)
  %96 = fcmp olt float %76, 0.000000e+00, !dbg !2096
  %97 = fcmp ogt float %76, 2.550000e+02, !dbg !2097
  %98 = select i1 %97, float 2.550000e+02, float %76, !dbg !2097
  %99 = select i1 %96, float 0.000000e+00, float %98, !dbg !2097
  store float %99, ptr %77, align 4, !dbg !2098, !DIAssignID !2099
    #dbg_assign(float %99, !1951, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2099, ptr %77, !DIExpression(), !1961)
  %100 = fcmp olt float %83, 0.000000e+00, !dbg !2100
  %101 = fcmp ogt float %83, 2.550000e+02, !dbg !2101
  %102 = select i1 %101, float 2.550000e+02, float %83, !dbg !2101
  %103 = select i1 %100, float 0.000000e+00, float %102, !dbg !2101
  store float %103, ptr %84, align 4, !dbg !2102, !DIAssignID !2103
    #dbg_assign(float %103, !1951, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2103, ptr %84, !DIExpression(), !1961)
  %104 = fcmp olt float %90, 0.000000e+00, !dbg !2104
  %105 = fcmp ogt float %90, 2.550000e+02, !dbg !2105
  %106 = select i1 %105, float 2.550000e+02, float %90, !dbg !2105
  %107 = select i1 %104, float 0.000000e+00, float %106, !dbg !2105
  store float %107, ptr %91, align 4, !dbg !2106, !DIAssignID !2107
    #dbg_assign(float %107, !1951, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2107, ptr %91, !DIExpression(), !1961)
  %108 = call i32 @Vu0Cur_ProjectPoints(ptr noundef nonnull %13, ptr noundef nonnull %5, i32 noundef 4) #9, !dbg !2108
    #dbg_value(i32 0, !1956, !DIExpression(), !1961)
  %109 = getelementptr inbounds nuw i8, ptr %8, i64 48
  %110 = getelementptr inbounds nuw i8, ptr %8, i64 96
  %111 = getelementptr inbounds nuw i8, ptr %1, i64 108
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 48
    #dbg_value(i64 0, !1956, !DIExpression(), !1961)
  call void @ClipVtx_Set(ptr noundef nonnull %8, ptr noundef nonnull %5, ptr noundef nonnull %7, ptr noundef nonnull %12) #9, !dbg !2109
  %113 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !2112
  call void @ClipVtx_Set(ptr noundef nonnull %109, ptr noundef nonnull %113, ptr noundef nonnull %21, ptr noundef nonnull %12) #9, !dbg !2113
  %114 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !2114
  call void @ClipVtx_Set(ptr noundef nonnull %110, ptr noundef nonnull %114, ptr noundef nonnull %22, ptr noundef nonnull %12) #9, !dbg !2115
  %115 = load i16, ptr %111, align 4, !dbg !2116
  %116 = sext i16 %115 to i32, !dbg !2117
  %117 = getelementptr inbounds %struct.EftRaysRayDef, ptr addrspace(271) %17, i32 %116, !dbg !2117
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 114, !dbg !2118
  %119 = load i8, ptr addrspace(271) %118, align 2, !dbg !2118
  %120 = sext i8 %119 to i32, !dbg !2117
  %121 = load i64, ptr %112, align 8, !dbg !2119
  call void @EftGfx_DrawPolyAvgZFront(ptr noundef nonnull %8, i32 noundef %120, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %121, i32 noundef 0) #9, !dbg !2120
    #dbg_value(i64 1, !1956, !DIExpression(), !1961)
  call void @ClipVtx_Set(ptr noundef nonnull %8, ptr noundef nonnull %113, ptr noundef nonnull %21, ptr noundef nonnull %12) #9, !dbg !2109
  call void @ClipVtx_Set(ptr noundef nonnull %109, ptr noundef nonnull %114, ptr noundef nonnull %22, ptr noundef nonnull %12) #9, !dbg !2113
  %122 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !2114
  call void @ClipVtx_Set(ptr noundef nonnull %110, ptr noundef nonnull %122, ptr noundef nonnull %23, ptr noundef nonnull %12) #9, !dbg !2115
  %123 = load i16, ptr %111, align 4, !dbg !2116
  %124 = sext i16 %123 to i32, !dbg !2117
  %125 = getelementptr inbounds %struct.EftRaysRayDef, ptr addrspace(271) %17, i32 %124, !dbg !2117
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 114, !dbg !2118
  %127 = load i8, ptr addrspace(271) %126, align 2, !dbg !2118
  %128 = sext i8 %127 to i32, !dbg !2117
  %129 = load i64, ptr %112, align 8, !dbg !2119
  call void @EftGfx_DrawPolyAvgZFront(ptr noundef nonnull %8, i32 noundef %128, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %129, i32 noundef 0) #9, !dbg !2120
    #dbg_value(i64 2, !1956, !DIExpression(), !1961)
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !2121
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !2121
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !2121
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !2121
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !2121
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !2121
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !2121
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !2121
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !2121
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !2121
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !2121
  ret void, !dbg !2122
}

; Function Attrs: noimplicitfloat
declare !dbg !2123 dso_local ptr @List_GetNext(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2126 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2127 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2130 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2131 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2134 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2137 dso_local void @Mtx_ScaleDiag(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2140 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2143 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2146 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2149 dso_local i32 @Vu0Cur_ProjectPoints(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2152 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2155 dso_local void @EftGfx_DrawPolyAvgZFront(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftRays_LerpKey(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #8 !dbg !2158 {
    #dbg_value(ptr %0, !2162, !DIExpression(), !2174)
    #dbg_value(ptr %1, !2163, !DIExpression(), !2174)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2175
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2176
    #dbg_value(ptr addrspace(271) %4, !2164, !DIExpression(), !2174)
    #dbg_value(ptr addrspace(271) poison, !2165, !DIExpression(), !2174)
    #dbg_value(ptr addrspace(271) poison, !2166, !DIExpression(), !2174)
  %5 = load float, ptr addrspace(271) %4, align 4, !dbg !2177
  %6 = fadd float %5, 1.000000e+00, !dbg !2178
  store float %6, ptr addrspace(271) %4, align 4, !dbg !2179
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !2180
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !2180
  %9 = fcmp olt float %8, %6, !dbg !2182
  br i1 %9, label %10, label %11, !dbg !2183

10:                                               ; preds = %2
  store float %8, ptr addrspace(271) %4, align 4, !dbg !2184
  br label %11, !dbg !2186

11:                                               ; preds = %10, %2
  %12 = phi float [ %8, %10 ], [ %6, %2 ], !dbg !2187
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2189
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !2189
  %15 = fcmp olt float %12, %14, !dbg !2190
  br i1 %15, label %16, label %18, !dbg !2191

16:                                               ; preds = %11
  %17 = fdiv float %12, %14, !dbg !2192
    #dbg_value(float %17, !2173, !DIExpression(), !2174)
    #dbg_value(i32 0, !2171, !DIExpression(), !2174)
    #dbg_value(i32 1, !2172, !DIExpression(), !2174)
  br label %23, !dbg !2194

18:                                               ; preds = %11
    #dbg_value(i32 1, !2171, !DIExpression(), !2174)
  %19 = fsub float %12, %14, !dbg !2195
    #dbg_value(float %19, !2173, !DIExpression(), !2174)
    #dbg_value(i32 2, !2172, !DIExpression(), !2174)
  %20 = load float, ptr addrspace(271) %7, align 4, !dbg !2197
  %21 = fsub float %20, %14, !dbg !2198
  %22 = fdiv float %19, %21, !dbg !2199
    #dbg_value(float %22, !2173, !DIExpression(), !2174)
  br label %23

23:                                               ; preds = %18, %16
  %24 = phi i32 [ 0, %16 ], [ 1, %18 ], !dbg !2200
  %25 = phi i32 [ 1, %16 ], [ 2, %18 ], !dbg !2200
  %26 = phi float [ %17, %16 ], [ %22, %18 ], !dbg !2200
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2201
  %28 = addrspacecast ptr %27 to ptr addrspace(271), !dbg !2202
    #dbg_value(ptr addrspace(271) %28, !2166, !DIExpression(), !2174)
  %29 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2203
    #dbg_value(ptr addrspace(271) %29, !2165, !DIExpression(), !2174)
    #dbg_value(float %26, !2173, !DIExpression(), !2174)
    #dbg_value(i64 poison, !2172, !DIExpression(), !2174)
    #dbg_value(i64 poison, !2171, !DIExpression(), !2174)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !2204
  %31 = load i16, ptr %30, align 4, !dbg !2204
  %32 = sext i16 %31 to i32, !dbg !2205
  %33 = getelementptr inbounds %struct.EftRaysRayDef, ptr addrspace(271) %29, i32 %32, !dbg !2205
  %34 = getelementptr inbounds nuw %struct.EftRaysKey, ptr addrspace(271) %33, i32 %24, !dbg !2206
    #dbg_value(ptr addrspace(271) %34, !2169, !DIExpression(), !2174)
  %35 = getelementptr inbounds nuw %struct.EftRaysKey, ptr addrspace(271) %33, i32 %25, !dbg !2207
    #dbg_value(ptr addrspace(271) %35, !2170, !DIExpression(), !2174)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 12, !dbg !2208
  %37 = load i8, ptr addrspace(271) %36, align 4, !dbg !2209
  %38 = zext i8 %37 to i32, !dbg !2210
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 12, !dbg !2211
  %40 = load i8, ptr addrspace(271) %39, align 4, !dbg !2212
  %41 = zext i8 %40 to i32, !dbg !2213
  %42 = sub nsw i32 %38, %41, !dbg !2214
    #dbg_value(i32 %42, !2168, !DIExpression(), !2174)
  %43 = sitofp i32 %42 to float, !dbg !2215
  %44 = fmul float %26, %43, !dbg !2216
  %45 = fptoui float %44 to i32, !dbg !2217
  %46 = trunc i32 %45 to i8, !dbg !2218
  %47 = add i8 %40, %46, !dbg !2218
  store i8 %47, ptr addrspace(271) %28, align 4, !dbg !2219
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 13, !dbg !2220
  %49 = load i8, ptr addrspace(271) %48, align 1, !dbg !2220
  %50 = zext i8 %49 to i32, !dbg !2221
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 13, !dbg !2222
  %52 = load i8, ptr addrspace(271) %51, align 1, !dbg !2222
  %53 = zext i8 %52 to i32, !dbg !2223
  %54 = sub nsw i32 %50, %53, !dbg !2224
    #dbg_value(i32 %54, !2168, !DIExpression(), !2174)
  %55 = sitofp i32 %54 to float, !dbg !2225
  %56 = fmul float %26, %55, !dbg !2226
  %57 = fptoui float %56 to i32, !dbg !2227
  %58 = trunc i32 %57 to i8, !dbg !2228
  %59 = add i8 %52, %58, !dbg !2228
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 1, !dbg !2229
  store i8 %59, ptr addrspace(271) %60, align 1, !dbg !2230
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 14, !dbg !2231
  %62 = load i8, ptr addrspace(271) %61, align 2, !dbg !2231
  %63 = zext i8 %62 to i32, !dbg !2232
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 14, !dbg !2233
  %65 = load i8, ptr addrspace(271) %64, align 2, !dbg !2233
  %66 = zext i8 %65 to i32, !dbg !2234
  %67 = sub nsw i32 %63, %66, !dbg !2235
    #dbg_value(i32 %67, !2168, !DIExpression(), !2174)
  %68 = sitofp i32 %67 to float, !dbg !2236
  %69 = fmul float %26, %68, !dbg !2237
  %70 = fptoui float %69 to i32, !dbg !2238
  %71 = trunc i32 %70 to i8, !dbg !2239
  %72 = add i8 %65, %71, !dbg !2239
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 2, !dbg !2240
  store i8 %72, ptr addrspace(271) %73, align 2, !dbg !2241
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !2242
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !2242
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 4, !dbg !2243
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !2243
  %78 = fsub float %75, %77, !dbg !2244
    #dbg_value(float %78, !2167, !DIExpression(), !2174)
  %79 = fmul float %26, %78, !dbg !2245
  %80 = fadd float %77, %79, !dbg !2246
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !2247
  store float %80, ptr addrspace(271) %81, align 4, !dbg !2248
  %82 = load float, ptr addrspace(271) %35, align 4, !dbg !2249
  %83 = load float, ptr addrspace(271) %34, align 4, !dbg !2250
  %84 = fsub float %82, %83, !dbg !2251
    #dbg_value(float %84, !2167, !DIExpression(), !2174)
  %85 = fmul float %26, %84, !dbg !2252
  %86 = fadd float %83, %85, !dbg !2253
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8, !dbg !2254
  store float %86, ptr addrspace(271) %87, align 4, !dbg !2255
  ret void, !dbg !2256
}

; Function Attrs: noimplicitfloat
declare !dbg !2257 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2260 dso_local ptr @List_PopFront(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2261 dso_local ptr @List_Remove(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2264 dso_local i64 @EftVram_AddTex(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #11 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!177, !178, !179, !180, !181, !182, !183}
!llvm.ident = !{!184}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_o.c", directory: "/src")
!2 = !{!3, !6, !58, !135, !118, !38, !176}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRays", file: !8, line: 230, baseType: !9)
!8 = !DIFile(filename: "include/battle/eft_o.h", directory: "/src")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRays", file: !8, line: 215, size: 768, elements: !10)
!10 = !{!11, !14, !33, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !9, file: !8, line: 216, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !13)
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !9, file: !8, line: 217, baseType: !15, size: 96, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "List", file: !16, line: 20, baseType: !17)
!16 = !DIFile(filename: "include/sys/list.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "List", file: !16, line: 16, size: 96, elements: !18)
!18 = !{!19, !27, !28}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !17, file: !16, line: 17, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "ListNode", file: !16, line: 10, baseType: !22)
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ListNode", file: !16, line: 7, size: 64, elements: !23)
!23 = !{!24, !26}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !22, file: !16, line: 8, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !22, file: !16, line: 9, baseType: !25, size: 32, offset: 32)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !17, file: !16, line: 18, baseType: !20, size: 32, offset: 32)
!28 = !DIDerivedType(tag: DW_TAG_member, scope: !17, file: !16, line: 19, baseType: !29, size: 32, offset: 64)
!29 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !17, file: !16, line: 19, size: 32, elements: !30)
!30 = !{!31, !32}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !29, file: !16, line: 19, baseType: !12, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !29, file: !16, line: 19, baseType: !20, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !9, file: !8, line: 218, baseType: !34, size: 128, offset: 128)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRaysArg", file: !8, line: 125, baseType: !35)
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRaysArg", file: !8, line: 117, size: 128, elements: !36)
!36 = !{!37, !40, !41, !42, !43, !103, !120}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !35, file: !8, line: 118, baseType: !38, size: 8)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !39)
!39 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !35, file: !8, line: 119, baseType: !38, size: 8, offset: 8)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !35, file: !8, line: 120, baseType: !38, size: 8, offset: 16)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "unk3", scope: !35, file: !8, line: 121, baseType: !38, size: 8, offset: 24)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !35, file: !8, line: 122, baseType: !44, size: 32, offset: 32)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRaysDef", file: !8, line: 166, size: 9664, elements: !46)
!46 = !{!47, !101, !102}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "ray", scope: !45, file: !8, line: 167, baseType: !48, size: 9600)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 9600, elements: !99)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRaysRayDef", file: !8, line: 164, baseType: !50)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRaysRayDef", file: !8, line: 151, size: 960, elements: !51)
!51 = !{!52, !72, !81, !82, !84, !85, !86, !87, !88, !89, !92, !95}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !50, file: !8, line: 152, baseType: !53, size: 384)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 384, elements: !70)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRaysKey", file: !8, line: 143, baseType: !55)
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRaysKey", file: !8, line: 138, size: 128, elements: !56)
!56 = !{!57, !60, !61, !62}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !55, file: !8, line: 139, baseType: !58, size: 32)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !59)
!59 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !55, file: !8, line: 140, baseType: !58, size: 32, offset: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !55, file: !8, line: 141, baseType: !58, size: 32, offset: 64)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !55, file: !8, line: 142, baseType: !63, size: 32, offset: 96)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOColor", file: !8, line: 136, baseType: !64)
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOColor", file: !8, line: 134, size: 32, elements: !65)
!65 = !{!66, !67, !68, !69}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !64, file: !8, line: 135, baseType: !38, size: 8)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !64, file: !8, line: 135, baseType: !38, size: 8, offset: 8)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !64, file: !8, line: 135, baseType: !38, size: 8, offset: 16)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !64, file: !8, line: 135, baseType: !38, size: 8, offset: 24)
!70 = !{!71}
!71 = !DISubrange(count: 3)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !50, file: !8, line: 153, baseType: !73, size: 128, offset: 384)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !74, line: 13, baseType: !75)
!74 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!75 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !74, line: 8, size: 128, elements: !76)
!76 = !{!77, !78, !79, !80}
!77 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !75, file: !74, line: 9, baseType: !59, size: 32)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !75, file: !74, line: 10, baseType: !59, size: 32, offset: 32)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !75, file: !74, line: 11, baseType: !59, size: 32, offset: 64)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !75, file: !74, line: 12, baseType: !59, size: 32, offset: 96)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "flickTime", scope: !50, file: !8, line: 154, baseType: !58, size: 32, offset: 512)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "colA", scope: !50, file: !8, line: 155, baseType: !83, size: 96, offset: 544)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !58, size: 96, elements: !70)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "colB", scope: !50, file: !8, line: 156, baseType: !73, size: 128, offset: 640)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !50, file: !8, line: 157, baseType: !58, size: 32, offset: 768)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !50, file: !8, line: 158, baseType: !58, size: 32, offset: 800)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !50, file: !8, line: 159, baseType: !58, size: 32, offset: 832)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "keySplit", scope: !50, file: !8, line: 160, baseType: !58, size: 32, offset: 864)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !50, file: !8, line: 161, baseType: !90, size: 16, offset: 896)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !91)
!91 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !50, file: !8, line: 162, baseType: !93, size: 8, offset: 912)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !4, line: 13, baseType: !94)
!94 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "unk73", scope: !50, file: !8, line: 163, baseType: !96, size: 40, offset: 920)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 40, elements: !97)
!97 = !{!98}
!98 = !DISubrange(count: 5)
!99 = !{!100}
!100 = !DISubrange(count: 10)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !45, file: !8, line: 168, baseType: !12, size: 32, offset: 9600)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !45, file: !8, line: 169, baseType: !12, size: 32, offset: 9632)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !35, file: !8, line: 123, baseType: !104, size: 32, offset: 64)
!104 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 32)
!105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRaysTex", file: !8, line: 128, size: 576, elements: !106)
!106 = !{!107, !116, !117}
!107 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !105, file: !8, line: 129, baseType: !108, size: 512)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !109, size: 512, elements: !114)
!109 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOTexEntry", file: !8, line: 55, baseType: !110)
!110 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOTexEntry", file: !8, line: 52, size: 128, elements: !111)
!111 = !{!112, !113}
!112 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !110, file: !8, line: 53, baseType: !3, size: 64)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !110, file: !8, line: 54, baseType: !3, size: 64, offset: 64)
!114 = !{!115}
!115 = !DISubrange(count: 4)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !105, file: !8, line: 130, baseType: !12, size: 32, offset: 512)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "stepped", scope: !105, file: !8, line: 131, baseType: !118, size: 32, offset: 544)
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !119)
!119 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !35, file: !8, line: 124, baseType: !58, size: 32, offset: 96)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !9, file: !8, line: 219, baseType: !73, size: 128, offset: 256)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !9, file: !8, line: 220, baseType: !3, size: 64, offset: 384)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !9, file: !8, line: 221, baseType: !58, size: 32, offset: 448)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !9, file: !8, line: 222, baseType: !58, size: 32, offset: 480)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !9, file: !8, line: 223, baseType: !58, size: 32, offset: 512)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !9, file: !8, line: 224, baseType: !58, size: 32, offset: 544)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !9, file: !8, line: 225, baseType: !58, size: 32, offset: 576)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !9, file: !8, line: 226, baseType: !58, size: 32, offset: 608)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !9, file: !8, line: 227, baseType: !58, size: 32, offset: 640)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !9, file: !8, line: 228, baseType: !12, size: 32, offset: 672)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !9, file: !8, line: 229, baseType: !132, size: 64, offset: 704)
!132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 64, elements: !133)
!133 = !{!134}
!134 = !DISubrange(count: 2)
!135 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !136, size: 32)
!136 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRay", file: !8, line: 207, baseType: !137)
!137 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRay", file: !8, line: 186, size: 1024, elements: !138)
!138 = !{!139, !140, !148, !155, !156, !157, !158, !159, !160, !161, !162, !163, !165, !167, !168, !169, !170, !173, !174, !175}
!139 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !137, file: !8, line: 187, baseType: !21, size: 64)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "rect", scope: !137, file: !8, line: 188, baseType: !141, size: 128, offset: 64)
!141 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRaysRect", file: !8, line: 177, baseType: !142)
!142 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRaysRect", file: !8, line: 172, size: 128, elements: !143)
!143 = !{!144, !145, !146, !147}
!144 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !142, file: !8, line: 173, baseType: !63, size: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !142, file: !8, line: 174, baseType: !58, size: 32, offset: 32)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !142, file: !8, line: 175, baseType: !58, size: 32, offset: 64)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "ref", scope: !142, file: !8, line: 176, baseType: !58, size: 32, offset: 96)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !137, file: !8, line: 189, baseType: !149, size: 96, offset: 192)
!149 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRaysKeyAnim", file: !8, line: 183, baseType: !150)
!150 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRaysKeyAnim", file: !8, line: 179, size: 96, elements: !151)
!151 = !{!152, !153, !154}
!152 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !150, file: !8, line: 180, baseType: !58, size: 32)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !150, file: !8, line: 181, baseType: !58, size: 32, offset: 32)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "split", scope: !150, file: !8, line: 182, baseType: !58, size: 32, offset: 64)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !137, file: !8, line: 190, baseType: !12, size: 32, offset: 288)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !137, file: !8, line: 191, baseType: !58, size: 32, offset: 320)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !137, file: !8, line: 192, baseType: !58, size: 32, offset: 352)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "flickT", scope: !137, file: !8, line: 193, baseType: !58, size: 32, offset: 384)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "flickTime", scope: !137, file: !8, line: 194, baseType: !58, size: 32, offset: 416)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "lenA", scope: !137, file: !8, line: 195, baseType: !58, size: 32, offset: 448)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "lenB", scope: !137, file: !8, line: 196, baseType: !58, size: 32, offset: 480)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "flickDir", scope: !137, file: !8, line: 197, baseType: !12, size: 32, offset: 512)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !137, file: !8, line: 198, baseType: !164, size: 96, offset: 544)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 96, elements: !70)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !137, file: !8, line: 199, baseType: !166, size: 128, offset: 640)
!166 = !DICompositeType(tag: DW_TAG_array_type, baseType: !58, size: 128, elements: !114)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "pulseT", scope: !137, file: !8, line: 200, baseType: !58, size: 32, offset: 768)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "pulseTime", scope: !137, file: !8, line: 201, baseType: !58, size: 32, offset: 800)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "pulseDir", scope: !137, file: !8, line: 202, baseType: !12, size: 32, offset: 832)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "idx", scope: !137, file: !8, line: 203, baseType: !171, size: 16, offset: 864)
!171 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !172)
!172 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !137, file: !8, line: 204, baseType: !171, size: 16, offset: 880)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !137, file: !8, line: 205, baseType: !12, size: 32, offset: 896)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "unk74", scope: !137, file: !8, line: 206, baseType: !164, size: 96, offset: 928)
!176 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!177 = !{i32 7, !"Dwarf Version", i32 4}
!178 = !{i32 2, !"Debug Info Version", i32 3}
!179 = !{i32 1, !"wchar_size", i32 2}
!180 = !{i32 8, !"PIC Level", i32 2}
!181 = !{i32 7, !"uwtable", i32 2}
!182 = !{i32 1, !"MaxTLSAlign", i32 65536}
!183 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!184 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!185 = distinct !DISubprogram(name: "EftBolt_UpdateTex", scope: !186, file: !186, line: 92, type: !187, scopeLine: 92, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !230, keyInstructions: true)
!186 = !DIFile(filename: "src/battle/eft_o.c", directory: "/src")
!187 = !DISubroutineType(types: !188)
!188 = !{null, !189}
!189 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !190, size: 64)
!190 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOBoltWork", file: !8, line: 112, baseType: !191)
!191 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOBoltWork", file: !8, line: 101, size: 30080, elements: !192)
!192 = !{!193, !194, !195, !196, !210, !222, !223, !227, !228, !229}
!193 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !191, file: !8, line: 102, baseType: !12, size: 32)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !191, file: !8, line: 103, baseType: !12, size: 32, offset: 32)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !191, file: !8, line: 104, baseType: !132, size: 64, offset: 64)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !191, file: !8, line: 105, baseType: !197, size: 11520, offset: 128)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !198, size: 11520, elements: !99)
!198 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOBolt", file: !8, line: 93, baseType: !199)
!199 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOBolt", file: !8, line: 89, size: 1152, elements: !200)
!200 = !{!201, !205, !206}
!201 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !199, file: !8, line: 90, baseType: !202, size: 96)
!202 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 96, elements: !203)
!203 = !{!204}
!204 = !DISubrange(count: 12)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !199, file: !8, line: 91, baseType: !12, size: 32, offset: 96)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !199, file: !8, line: 92, baseType: !207, size: 1024, offset: 128)
!207 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 1024, elements: !208)
!208 = !{!209}
!209 = !DISubrange(count: 128)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !191, file: !8, line: 106, baseType: !211, size: 17920, offset: 11648)
!211 = !DICompositeType(tag: DW_TAG_array_type, baseType: !212, size: 17920, elements: !220)
!212 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOBoltFlash", file: !8, line: 98, baseType: !213)
!213 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOBoltFlash", file: !8, line: 95, size: 896, elements: !214)
!214 = !{!215, !216}
!215 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !213, file: !8, line: 96, baseType: !12, size: 32)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !213, file: !8, line: 97, baseType: !217, size: 864, offset: 32)
!217 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 864, elements: !218)
!218 = !{!219}
!219 = !DISubrange(count: 108)
!220 = !{!221}
!221 = !DISubrange(count: 20)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "paramFlags", scope: !191, file: !8, line: 107, baseType: !12, size: 32, offset: 29568)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "unkE74", scope: !191, file: !8, line: 108, baseType: !224, size: 288, offset: 29600)
!224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 288, elements: !225)
!225 = !{!226}
!226 = !DISubrange(count: 36)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !191, file: !8, line: 109, baseType: !3, size: 64, offset: 29888)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !191, file: !8, line: 110, baseType: !58, size: 32, offset: 29952)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "unkEA4", scope: !191, file: !8, line: 111, baseType: !202, size: 96, offset: 29984)
!230 = !{!231, !232, !243, !258, !259, !262, !263}
!231 = !DILocalVariable(name: "w", arg: 1, scope: !185, file: !186, line: 92, type: !189)
!232 = !DILocalVariable(name: "set", scope: !185, file: !186, line: 93, type: !233)
!233 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !234, size: 32)
!234 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOTexSet", file: !8, line: 61, baseType: !235)
!235 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOTexSet", file: !8, line: 57, size: 4160, elements: !236)
!236 = !{!237, !241, !242}
!237 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !235, file: !8, line: 58, baseType: !238, size: 4096)
!238 = !DICompositeType(tag: DW_TAG_array_type, baseType: !109, size: 4096, elements: !239)
!239 = !{!240}
!240 = !DISubrange(count: 32)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !235, file: !8, line: 59, baseType: !12, size: 32, offset: 4096)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "unk204", scope: !235, file: !8, line: 60, baseType: !12, size: 32, offset: 4128)
!243 = !DILocalVariable(name: "t", scope: !185, file: !186, line: 94, type: !244)
!244 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 32)
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOBoltTex", file: !8, line: 76, baseType: !246)
!246 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOBoltTex", file: !8, line: 66, size: 4480, elements: !247)
!247 = !{!248, !249, !250, !251, !252, !253, !254, !256, !257}
!248 = !DIDerivedType(tag: DW_TAG_member, name: "ready", scope: !246, file: !8, line: 67, baseType: !12, size: 32)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !246, file: !8, line: 68, baseType: !12, size: 32, offset: 32)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !246, file: !8, line: 69, baseType: !12, size: 32, offset: 64)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !246, file: !8, line: 70, baseType: !12, size: 32, offset: 96)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !246, file: !8, line: 71, baseType: !3, size: 64, offset: 128)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !246, file: !8, line: 72, baseType: !3, size: 64, offset: 192)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !246, file: !8, line: 73, baseType: !255, size: 32, offset: 256)
!255 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !246, file: !8, line: 74, baseType: !12, size: 32, offset: 288)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !246, file: !8, line: 75, baseType: !234, size: 4160, offset: 320)
!258 = !DILocalVariable(name: "frame", scope: !185, file: !186, line: 95, type: !3)
!259 = !DILocalVariable(name: "base", scope: !260, file: !186, line: 98, type: !3)
!260 = distinct !DILexicalBlock(scope: !261, file: !186, line: 97, column: 20)
!261 = distinct !DILexicalBlock(scope: !185, file: !186, line: 97, column: 9)
!262 = !DILocalVariable(name: "i", scope: !260, file: !186, line: 99, type: !12)
!263 = !DILocalVariable(name: "one", scope: !260, file: !186, line: 100, type: !12)
!264 = !DILocation(line: 0, scope: !185)
!265 = !DILocation(line: 93, column: 40, scope: !185)
!266 = !DILocation(line: 93, column: 54, scope: !185)
!267 = !DILocation(line: 93, column: 61, scope: !185, atomGroup: 1, atomRank: 2)
!268 = !DILocation(line: 97, column: 13, scope: !261)
!269 = !DILocation(line: 97, column: 10, scope: !261, atomGroup: 3, atomRank: 2)
!270 = !DILocation(line: 97, column: 9, scope: !261, atomGroup: 3, atomRank: 1)
!271 = !DILocation(line: 102, column: 36, scope: !260)
!272 = !DILocation(line: 102, column: 19, scope: !260, atomGroup: 4, atomRank: 2)
!273 = !DILocation(line: 102, column: 12, scope: !260)
!274 = !DILocation(line: 102, column: 17, scope: !260, atomGroup: 4, atomRank: 1)
!275 = !DILocation(line: 103, column: 17, scope: !260, atomGroup: 5, atomRank: 2)
!276 = !DILocation(line: 0, scope: !260)
!277 = !DILocation(line: 105, column: 22, scope: !260)
!278 = !DILocation(line: 105, column: 36, scope: !260)
!279 = !DILocation(line: 105, column: 27, scope: !260, atomGroup: 7, atomRank: 2)
!280 = !DILocation(line: 105, column: 12, scope: !260)
!281 = !DILocation(line: 105, column: 17, scope: !260, atomGroup: 7, atomRank: 1)
!282 = !DILocation(line: 106, column: 12, scope: !260)
!283 = !DILocation(line: 106, column: 18, scope: !260, atomGroup: 8, atomRank: 1)
!284 = !DILocation(line: 107, column: 18, scope: !260, atomGroup: 9, atomRank: 1)
!285 = !DILocation(line: 108, column: 12, scope: !260)
!286 = !DILocation(line: 108, column: 18, scope: !260, atomGroup: 10, atomRank: 1)
!287 = !DILocation(line: 109, column: 16, scope: !260)
!288 = !DILocation(line: 109, column: 37, scope: !260, atomGroup: 11, atomRank: 2)
!289 = !DILocation(line: 110, column: 33, scope: !260)
!290 = !DILocation(line: 110, column: 16, scope: !260, atomGroup: 12, atomRank: 2)
!291 = !DILocation(line: 111, column: 30, scope: !292)
!292 = distinct !DILexicalBlock(scope: !260, file: !186, line: 111, column: 9)
!293 = !DILocation(line: 111, column: 23, scope: !292, atomGroup: 52, atomRank: 1)
!294 = !DILocation(line: 111, column: 9, scope: !260, atomGroup: 53, atomRank: 1)
!295 = !DILocation(line: 112, column: 64, scope: !296)
!296 = distinct !DILexicalBlock(scope: !292, file: !186, line: 111, column: 42)
!297 = !DILocation(line: 112, column: 63, scope: !296)
!298 = !DILocation(line: 112, column: 47, scope: !296)
!299 = !DILocation(line: 112, column: 79, scope: !296)
!300 = !DILocation(line: 112, column: 39, scope: !296, atomGroup: 16, atomRank: 2)
!301 = !DILocation(line: 112, column: 32, scope: !296, atomGroup: 16, atomRank: 1)
!302 = !DILocation(line: 111, column: 38, scope: !292, atomGroup: 17, atomRank: 2)
!303 = !DILocation(line: 111, column: 23, scope: !292, atomGroup: 14, atomRank: 1)
!304 = !DILocation(line: 111, column: 9, scope: !260, atomGroup: 15, atomRank: 1)
!305 = distinct !{!305, !306, !307}
!306 = !DILocation(line: 111, column: 9, scope: !260)
!307 = !DILocation(line: 113, column: 9, scope: !260)
!308 = !DILocation(line: 115, column: 18, scope: !309)
!309 = distinct !DILexicalBlock(scope: !310, file: !186, line: 115, column: 13)
!310 = distinct !DILexicalBlock(scope: !261, file: !186, line: 114, column: 12)
!311 = !DILocation(line: 115, column: 24, scope: !309)
!312 = !DILocation(line: 115, column: 24, scope: !309, atomGroup: 19, atomRank: 2)
!313 = !DILocation(line: 115, column: 13, scope: !309, atomGroup: 19, atomRank: 1)
!314 = !DILocation(line: 116, column: 37, scope: !315)
!315 = distinct !DILexicalBlock(scope: !309, file: !186, line: 115, column: 30)
!316 = !DILocation(line: 116, column: 21, scope: !315, atomGroup: 20, atomRank: 2)
!317 = !DILocation(line: 117, column: 9, scope: !315)
!318 = !DILocation(line: 118, column: 24, scope: !319)
!319 = distinct !DILexicalBlock(scope: !309, file: !186, line: 117, column: 16)
!320 = !DILocation(line: 118, column: 24, scope: !319, atomGroup: 21, atomRank: 2)
!321 = !DILocation(line: 0, scope: !309)
!322 = !DILocation(line: 120, column: 22, scope: !310)
!323 = !DILocation(line: 120, column: 36, scope: !310)
!324 = !DILocation(line: 120, column: 27, scope: !310, atomGroup: 22, atomRank: 2)
!325 = !DILocation(line: 120, column: 12, scope: !310)
!326 = !DILocation(line: 120, column: 17, scope: !310, atomGroup: 22, atomRank: 1)
!327 = !DILocation(line: 122, column: 1, scope: !185, atomGroup: 23, atomRank: 1)
!328 = !DISubprogram(name: "EftVram_AddImage", scope: !186, file: !186, line: 67, type: !329, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!329 = !DISubroutineType(types: !330)
!330 = !{!3, !331, !12, !12}
!331 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!332 = !DISubprogram(name: "EftVram_AddClut", scope: !186, file: !186, line: 68, type: !333, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!333 = !DISubroutineType(types: !334)
!334 = !{!3, !331}
!335 = distinct !DISubprogram(name: "EftBolt_ReadChar", scope: !186, file: !186, line: 125, type: !336, scopeLine: 125, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !338, keyInstructions: true)
!336 = !DISubroutineType(types: !337)
!337 = !{null, !189, !12}
!338 = !{!339, !340}
!339 = !DILocalVariable(name: "w", arg: 1, scope: !335, file: !186, line: 125, type: !189)
!340 = !DILocalVariable(name: "objId", arg: 2, scope: !335, file: !186, line: 125, type: !12)
!341 = !DILocation(line: 0, scope: !335)
!342 = !DILocation(line: 126, column: 21, scope: !335, atomGroup: 1, atomRank: 2)
!343 = !DILocation(line: 126, column: 8, scope: !335)
!344 = !DILocation(line: 126, column: 19, scope: !335, atomGroup: 1, atomRank: 1)
!345 = !DILocation(line: 127, column: 16, scope: !335)
!346 = !DILocation(line: 127, column: 44, scope: !335, atomGroup: 2, atomRank: 2)
!347 = !DILocation(line: 127, column: 8, scope: !335)
!348 = !DILocation(line: 127, column: 14, scope: !335, atomGroup: 2, atomRank: 1)
!349 = !DILocation(line: 128, column: 1, scope: !335, atomGroup: 3, atomRank: 1)
!350 = !DISubprogram(name: "BtlCharApi_ObjGetParamFlags0", scope: !186, file: !186, line: 71, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!351 = !DISubroutineType(types: !352)
!352 = !{!12, !12}
!353 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !186, file: !186, line: 72, type: !354, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!354 = !DISubroutineType(types: !355)
!355 = !{!58, !12}
!356 = distinct !DISubprogram(name: "EftBoltTask_Init", scope: !186, file: !186, line: 131, type: !357, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !383, keyInstructions: true)
!357 = !DISubroutineType(types: !358)
!358 = !{null, !359, !382}
!359 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !360, size: 64)
!360 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOTask", file: !8, line: 49, baseType: !361)
!361 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOTask", file: !8, line: 36, size: 512, elements: !362)
!362 = !{!363, !364, !366, !367, !368, !372, !373, !377, !379, !380, !381}
!363 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !361, file: !8, line: 37, baseType: !38, size: 8)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !361, file: !8, line: 38, baseType: !365, size: 24, offset: 8)
!365 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 24, elements: !70)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !361, file: !8, line: 39, baseType: !12, size: 32, offset: 32)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !361, file: !8, line: 40, baseType: !90, size: 16, offset: 64)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !361, file: !8, line: 42, baseType: !369, size: 48, offset: 80)
!369 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 48, elements: !370)
!370 = !{!371}
!371 = !DISubrange(count: 6)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !361, file: !8, line: 43, baseType: !73, size: 128, offset: 128)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !361, file: !8, line: 44, baseType: !374, size: 64, offset: 256)
!374 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 64, elements: !375)
!375 = !{!376}
!376 = !DISubrange(count: 8)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !361, file: !8, line: 45, baseType: !378, size: 32, offset: 320)
!378 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !176, size: 32)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !361, file: !8, line: 46, baseType: !202, size: 96, offset: 352)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !361, file: !8, line: 47, baseType: !176, size: 32, offset: 448)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !361, file: !8, line: 48, baseType: !12, size: 32, offset: 480)
!382 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!383 = !{!384, !385, !386}
!384 = !DILocalVariable(name: "task", arg: 1, scope: !356, file: !186, line: 131, type: !359)
!385 = !DILocalVariable(name: "arg", arg: 2, scope: !356, file: !186, line: 131, type: !382)
!386 = !DILocalVariable(name: "w", scope: !356, file: !186, line: 132, type: !387)
!387 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !190, size: 32)
!388 = !DILocation(line: 0, scope: !356)
!389 = !DILocation(line: 132, column: 45, scope: !356)
!390 = !DILocation(line: 132, column: 45, scope: !356, atomGroup: 1, atomRank: 2)
!391 = !DILocation(line: 134, column: 12, scope: !356)
!392 = !DILocation(line: 134, column: 5, scope: !356)
!393 = !DILocation(line: 135, column: 16, scope: !356, atomGroup: 2, atomRank: 2)
!394 = !DILocation(line: 135, column: 8, scope: !356)
!395 = !DILocation(line: 135, column: 14, scope: !356, atomGroup: 2, atomRank: 1)
!396 = !DILocation(line: 136, column: 14, scope: !356)
!397 = !DILocation(line: 136, column: 14, scope: !356, atomGroup: 3, atomRank: 2)
!398 = !DILocation(line: 136, column: 14, scope: !356, atomGroup: 3, atomRank: 1)
!399 = !DILocation(line: 137, column: 25, scope: !356)
!400 = !DILocation(line: 0, scope: !335, inlinedAt: !401)
!401 = distinct !DILocation(line: 137, column: 5, scope: !356)
!402 = !DILocation(line: 126, column: 21, scope: !335, inlinedAt: !401, atomGroup: 1, atomRank: 2)
!403 = !DILocation(line: 126, column: 8, scope: !335, inlinedAt: !401)
!404 = !DILocation(line: 126, column: 19, scope: !335, inlinedAt: !401, atomGroup: 1, atomRank: 1)
!405 = !DILocation(line: 127, column: 16, scope: !335, inlinedAt: !401)
!406 = !DILocation(line: 127, column: 44, scope: !335, inlinedAt: !401, atomGroup: 2, atomRank: 2)
!407 = !DILocation(line: 127, column: 8, scope: !335, inlinedAt: !401)
!408 = !DILocation(line: 127, column: 14, scope: !335, inlinedAt: !401, atomGroup: 2, atomRank: 1)
!409 = !DILocation(line: 138, column: 1, scope: !356, atomGroup: 4, atomRank: 1)
!410 = !DISubprogram(name: "memset", scope: !186, file: !186, line: 33, type: !411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!411 = !DISubroutineType(types: !412)
!412 = !{!331, !331, !12, !118}
!413 = distinct !DISubprogram(name: "EftBoltTask_Term", scope: !186, file: !186, line: 141, type: !414, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !416, keyInstructions: true)
!414 = !DISubroutineType(types: !415)
!415 = !{null, !359}
!416 = !{!417, !418, !419, !421}
!417 = !DILocalVariable(name: "task", arg: 1, scope: !413, file: !186, line: 141, type: !359)
!418 = !DILocalVariable(name: "w", scope: !413, file: !186, line: 142, type: !387)
!419 = !DILocalVariable(name: "bolt", scope: !413, file: !186, line: 143, type: !420)
!420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !198, size: 32)
!421 = !DILocalVariable(name: "objId", scope: !413, file: !186, line: 144, type: !255)
!422 = !DILocation(line: 0, scope: !413)
!423 = !DILocation(line: 142, column: 45, scope: !413)
!424 = !DILocation(line: 142, column: 45, scope: !413, atomGroup: 1, atomRank: 2)
!425 = !DILocation(line: 143, column: 41, scope: !413)
!426 = !DILocation(line: 144, column: 38, scope: !413, atomGroup: 3, atomRank: 2)
!427 = !DILocation(line: 146, column: 22, scope: !413)
!428 = !DILocation(line: 146, column: 5, scope: !413)
!429 = !DILocation(line: 147, column: 11, scope: !413)
!430 = !DILocation(line: 147, column: 18, scope: !413, atomGroup: 4, atomRank: 1)
!431 = !DILocation(line: 148, column: 5, scope: !413)
!432 = !DILocation(line: 148, column: 19, scope: !413)
!433 = !DILocation(line: 148, column: 25, scope: !413)
!434 = !DILocation(line: 148, column: 33, scope: !413, atomGroup: 5, atomRank: 1)
!435 = !DILocation(line: 149, column: 1, scope: !413, atomGroup: 6, atomRank: 1)
!436 = !DISubprogram(name: "EftBolt_FreeSegs", scope: !186, file: !186, line: 77, type: !437, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!437 = !DISubroutineType(types: !438)
!438 = !{null, !439}
!439 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !198, size: 64)
!440 = distinct !DISubprogram(name: "EftBoltTask_Update", scope: !186, file: !186, line: 152, type: !414, scopeLine: 152, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !441, keyInstructions: true)
!441 = !{!442, !443, !444, !445, !446}
!442 = !DILocalVariable(name: "task", arg: 1, scope: !440, file: !186, line: 152, type: !359)
!443 = !DILocalVariable(name: "busy", scope: !440, file: !186, line: 153, type: !12)
!444 = !DILocalVariable(name: "w", scope: !440, file: !186, line: 154, type: !387)
!445 = !DILocalVariable(name: "objId", scope: !440, file: !186, line: 155, type: !255)
!446 = !DILocalVariable(name: "i", scope: !440, file: !186, line: 156, type: !12)
!447 = !DILocation(line: 0, scope: !440)
!448 = !DILocation(line: 154, column: 45, scope: !440)
!449 = !DILocation(line: 154, column: 45, scope: !440, atomGroup: 2, atomRank: 2)
!450 = !DILocation(line: 155, column: 38, scope: !440, atomGroup: 3, atomRank: 2)
!451 = !DILocation(line: 158, column: 31, scope: !452)
!452 = distinct !DILexicalBlock(scope: !440, file: !186, line: 158, column: 9)
!453 = !DILocation(line: 158, column: 9, scope: !452)
!454 = !DILocation(line: 158, column: 9, scope: !452, atomGroup: 4, atomRank: 2)
!455 = !DILocation(line: 161, column: 12, scope: !456)
!456 = distinct !DILexicalBlock(scope: !440, file: !186, line: 161, column: 9)
!457 = !DILocation(line: 158, column: 9, scope: !452, atomGroup: 4, atomRank: 1)
!458 = !DILocation(line: 159, column: 18, scope: !459, atomGroup: 5, atomRank: 2)
!459 = distinct !DILexicalBlock(scope: !452, file: !186, line: 158, column: 40)
!460 = !DILocation(line: 159, column: 18, scope: !459, atomGroup: 5, atomRank: 1)
!461 = !DILocation(line: 160, column: 5, scope: !459)
!462 = !DILocation(line: 161, column: 18, scope: !456)
!463 = !DILocation(line: 161, column: 18, scope: !456, atomGroup: 6, atomRank: 2)
!464 = !DILocation(line: 161, column: 18, scope: !456, atomGroup: 6, atomRank: 1)
!465 = !DILocation(line: 162, column: 26, scope: !466)
!466 = distinct !DILexicalBlock(scope: !456, file: !186, line: 161, column: 23)
!467 = !DILocation(line: 162, column: 29, scope: !466)
!468 = !DILocation(line: 0, scope: !335, inlinedAt: !469)
!469 = distinct !DILocation(line: 162, column: 9, scope: !466)
!470 = !DILocation(line: 126, column: 21, scope: !335, inlinedAt: !469, atomGroup: 1, atomRank: 2)
!471 = !DILocation(line: 126, column: 8, scope: !335, inlinedAt: !469)
!472 = !DILocation(line: 126, column: 19, scope: !335, inlinedAt: !469, atomGroup: 1, atomRank: 1)
!473 = !DILocation(line: 127, column: 16, scope: !335, inlinedAt: !469)
!474 = !DILocation(line: 127, column: 44, scope: !335, inlinedAt: !469, atomGroup: 2, atomRank: 2)
!475 = !DILocation(line: 127, column: 8, scope: !335, inlinedAt: !469)
!476 = !DILocation(line: 127, column: 14, scope: !335, inlinedAt: !469, atomGroup: 2, atomRank: 1)
!477 = !DILocation(line: 163, column: 18, scope: !466)
!478 = !DILocation(line: 163, column: 18, scope: !466, atomGroup: 7, atomRank: 2)
!479 = !DILocation(line: 163, column: 18, scope: !466, atomGroup: 7, atomRank: 1)
!480 = !DILocation(line: 164, column: 5, scope: !466)
!481 = !DILocation(line: 165, column: 11, scope: !482)
!482 = distinct !DILexicalBlock(scope: !440, file: !186, line: 165, column: 9)
!483 = !DILocation(line: 165, column: 29, scope: !482)
!484 = !DILocation(line: 165, column: 35, scope: !482)
!485 = !DILocation(line: 165, column: 35, scope: !482, atomGroup: 8, atomRank: 2)
!486 = !DILocation(line: 189, column: 12, scope: !487)
!487 = distinct !DILexicalBlock(scope: !440, file: !186, line: 189, column: 9)
!488 = !DILocation(line: 165, column: 9, scope: !482, atomGroup: 8, atomRank: 1)
!489 = !DILocation(line: 166, column: 24, scope: !490)
!490 = distinct !DILexicalBlock(scope: !491, file: !186, line: 166, column: 13)
!491 = distinct !DILexicalBlock(scope: !482, file: !186, line: 165, column: 45)
!492 = !DILocation(line: 166, column: 24, scope: !490, atomGroup: 9, atomRank: 2)
!493 = !DILocation(line: 166, column: 13, scope: !490, atomGroup: 9, atomRank: 1)
!494 = !DILocation(line: 167, column: 27, scope: !495)
!495 = distinct !DILexicalBlock(scope: !490, file: !186, line: 166, column: 30)
!496 = !DILocation(line: 167, column: 30, scope: !495)
!497 = !DILocation(line: 167, column: 13, scope: !495)
!498 = !DILocation(line: 168, column: 9, scope: !495)
!499 = !DILocation(line: 169, column: 27, scope: !491)
!500 = !DILocation(line: 169, column: 30, scope: !491)
!501 = !DILocation(line: 169, column: 9, scope: !491)
!502 = !DILocation(line: 170, column: 34, scope: !491)
!503 = !DILocation(line: 170, column: 9, scope: !491)
!504 = !DILocation(line: 171, column: 16, scope: !505)
!505 = distinct !DILexicalBlock(scope: !491, file: !186, line: 171, column: 13)
!506 = !DILocation(line: 171, column: 22, scope: !505)
!507 = !DILocation(line: 171, column: 22, scope: !505, atomGroup: 10, atomRank: 2)
!508 = !DILocation(line: 171, column: 22, scope: !505, atomGroup: 10, atomRank: 1)
!509 = !DILocation(line: 173, column: 29, scope: !510)
!510 = distinct !DILexicalBlock(scope: !511, file: !186, line: 173, column: 21)
!511 = distinct !DILexicalBlock(scope: !512, file: !186, line: 172, column: 38)
!512 = distinct !DILexicalBlock(scope: !513, file: !186, line: 172, column: 13)
!513 = distinct !DILexicalBlock(scope: !505, file: !186, line: 171, column: 27)
!514 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 14, atomRank: 2)
!515 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 14, atomRank: 1)
!516 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 59, atomRank: 2)
!517 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 59, atomRank: 1)
!518 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 63, atomRank: 2)
!519 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 63, atomRank: 1)
!520 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 67, atomRank: 2)
!521 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 67, atomRank: 1)
!522 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 71, atomRank: 2)
!523 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 71, atomRank: 1)
!524 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 75, atomRank: 2)
!525 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 75, atomRank: 1)
!526 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 79, atomRank: 2)
!527 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 79, atomRank: 1)
!528 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 83, atomRank: 2)
!529 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 83, atomRank: 1)
!530 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 87, atomRank: 2)
!531 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 87, atomRank: 1)
!532 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 91, atomRank: 2)
!533 = !DILocation(line: 173, column: 21, scope: !510, atomGroup: 91, atomRank: 1)
!534 = !DILocation(line: 179, column: 29, scope: !535)
!535 = distinct !DILexicalBlock(scope: !536, file: !186, line: 179, column: 21)
!536 = distinct !DILexicalBlock(scope: !537, file: !186, line: 178, column: 38)
!537 = distinct !DILexicalBlock(scope: !513, file: !186, line: 178, column: 13)
!538 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 22, atomRank: 2)
!539 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 22, atomRank: 1)
!540 = !DILocation(line: 179, column: 21, scope: !535)
!541 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 95, atomRank: 2)
!542 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 95, atomRank: 1)
!543 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 99, atomRank: 2)
!544 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 99, atomRank: 1)
!545 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 103, atomRank: 2)
!546 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 103, atomRank: 1)
!547 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 107, atomRank: 2)
!548 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 107, atomRank: 1)
!549 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 111, atomRank: 2)
!550 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 111, atomRank: 1)
!551 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 115, atomRank: 2)
!552 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 115, atomRank: 1)
!553 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 119, atomRank: 2)
!554 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 119, atomRank: 1)
!555 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 123, atomRank: 2)
!556 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 123, atomRank: 1)
!557 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 127, atomRank: 2)
!558 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 127, atomRank: 1)
!559 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 131, atomRank: 2)
!560 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 131, atomRank: 1)
!561 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 135, atomRank: 2)
!562 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 135, atomRank: 1)
!563 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 139, atomRank: 2)
!564 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 139, atomRank: 1)
!565 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 143, atomRank: 2)
!566 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 143, atomRank: 1)
!567 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 147, atomRank: 2)
!568 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 147, atomRank: 1)
!569 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 151, atomRank: 2)
!570 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 151, atomRank: 1)
!571 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 155, atomRank: 2)
!572 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 155, atomRank: 1)
!573 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 159, atomRank: 2)
!574 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 159, atomRank: 1)
!575 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 163, atomRank: 2)
!576 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 163, atomRank: 1)
!577 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 167, atomRank: 2)
!578 = !DILocation(line: 179, column: 21, scope: !535, atomGroup: 167, atomRank: 1)
!579 = !DILocation(line: 185, column: 26, scope: !580, atomGroup: 28, atomRank: 2)
!580 = distinct !DILexicalBlock(scope: !581, file: !186, line: 184, column: 24)
!581 = distinct !DILexicalBlock(scope: !513, file: !186, line: 184, column: 17)
!582 = !DILocation(line: 185, column: 26, scope: !580, atomGroup: 28, atomRank: 1)
!583 = !DILocation(line: 186, column: 13, scope: !580)
!584 = !DILocation(line: 189, column: 18, scope: !487)
!585 = !DILocation(line: 189, column: 18, scope: !487, atomGroup: 29, atomRank: 2)
!586 = !DILocation(line: 189, column: 18, scope: !487, atomGroup: 29, atomRank: 1)
!587 = !DILocation(line: 190, column: 9, scope: !588)
!588 = distinct !DILexicalBlock(scope: !487, file: !186, line: 189, column: 23)
!589 = !DILocation(line: 191, column: 5, scope: !588)
!590 = !DILocation(line: 192, column: 27, scope: !591)
!591 = distinct !DILexicalBlock(scope: !487, file: !186, line: 191, column: 12)
!592 = !DILocation(line: 192, column: 9, scope: !591)
!593 = !DILocation(line: 194, column: 1, scope: !440, atomGroup: 30, atomRank: 1)
!594 = !DISubprogram(name: "BtlCharApi_IsModelNew", scope: !186, file: !186, line: 74, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!595 = !DISubprogram(name: "Battle_GetWork", scope: !186, file: !186, line: 57, type: !596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!596 = !DISubroutineType(types: !597)
!597 = !{!598}
!598 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !599, size: 64)
!599 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOBattleWork", file: !186, line: 23, baseType: !600)
!600 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOBattleWork", file: !186, line: 20, size: 53184, elements: !601)
!601 = !{!602, !606}
!602 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !600, file: !186, line: 21, baseType: !603, size: 53120)
!603 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 53120, elements: !604)
!604 = !{!605}
!605 = !DISubrange(count: 6640)
!606 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !600, file: !186, line: 22, baseType: !3, size: 64, offset: 53120)
!607 = !DISubprogram(name: "EftBolt_Spawn", scope: !186, file: !186, line: 82, type: !336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!608 = !DISubprogram(name: "EftBolt_UpdateAll", scope: !186, file: !186, line: 78, type: !336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!609 = !DISubprogram(name: "EftBolt_UpdateFlashes", scope: !186, file: !186, line: 80, type: !336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!610 = !DISubprogram(name: "BtlTask_SetDead", scope: !186, file: !186, line: 65, type: !414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!611 = distinct !DISubprogram(name: "EftBoltTask_PostUpdate", scope: !186, file: !186, line: 197, type: !414, scopeLine: 197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !612, keyInstructions: true)
!612 = !{!613}
!613 = !DILocalVariable(name: "task", arg: 1, scope: !611, file: !186, line: 197, type: !359)
!614 = !DILocation(line: 0, scope: !611)
!615 = !DILocation(line: 198, column: 1, scope: !611, atomGroup: 1, atomRank: 1)
!616 = distinct !DISubprogram(name: "EftBoltTask_Reset", scope: !186, file: !186, line: 201, type: !414, scopeLine: 201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !617, keyInstructions: true)
!617 = !{!618, !619}
!618 = !DILocalVariable(name: "task", arg: 1, scope: !616, file: !186, line: 201, type: !359)
!619 = !DILocalVariable(name: "w", scope: !616, file: !186, line: 202, type: !387)
!620 = !DILocation(line: 0, scope: !616)
!621 = !DILocation(line: 202, column: 45, scope: !616)
!622 = !DILocation(line: 202, column: 45, scope: !616, atomGroup: 1, atomRank: 2)
!623 = !DILocation(line: 204, column: 5, scope: !616)
!624 = !DILocation(line: 204, column: 19, scope: !616)
!625 = !DILocation(line: 204, column: 28, scope: !616)
!626 = !DILocation(line: 204, column: 35, scope: !616, atomGroup: 2, atomRank: 1)
!627 = !DILocation(line: 205, column: 5, scope: !616)
!628 = !DILocation(line: 206, column: 1, scope: !616, atomGroup: 3, atomRank: 1)
!629 = distinct !DISubprogram(name: "EftBoltTask_Draw", scope: !186, file: !186, line: 209, type: !414, scopeLine: 209, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !630, keyInstructions: true)
!630 = !{!631, !632, !633, !634}
!631 = !DILocalVariable(name: "task", arg: 1, scope: !629, file: !186, line: 209, type: !359)
!632 = !DILocalVariable(name: "alpha", scope: !629, file: !186, line: 210, type: !58)
!633 = !DILocalVariable(name: "w", scope: !629, file: !186, line: 211, type: !387)
!634 = !DILocalVariable(name: "objId", scope: !629, file: !186, line: 212, type: !255)
!635 = !DILocation(line: 0, scope: !629)
!636 = !DILocation(line: 211, column: 45, scope: !629)
!637 = !DILocation(line: 211, column: 45, scope: !629, atomGroup: 2, atomRank: 2)
!638 = !DILocation(line: 212, column: 38, scope: !629, atomGroup: 3, atomRank: 2)
!639 = !DILocation(line: 214, column: 30, scope: !640)
!640 = distinct !DILexicalBlock(scope: !629, file: !186, line: 214, column: 9)
!641 = !DILocation(line: 214, column: 10, scope: !640)
!642 = !DILocation(line: 214, column: 10, scope: !640, atomGroup: 4, atomRank: 2)
!643 = !DILocation(line: 214, column: 9, scope: !640, atomGroup: 4, atomRank: 1)
!644 = !DILocation(line: 215, column: 35, scope: !645)
!645 = distinct !DILexicalBlock(scope: !646, file: !186, line: 215, column: 13)
!646 = distinct !DILexicalBlock(scope: !640, file: !186, line: 214, column: 39)
!647 = !DILocation(line: 215, column: 13, scope: !645)
!648 = !DILocation(line: 215, column: 13, scope: !645, atomGroup: 5, atomRank: 2)
!649 = !DILocation(line: 215, column: 43, scope: !645, atomGroup: 5, atomRank: 1)
!650 = !DILocation(line: 215, column: 74, scope: !645)
!651 = !DILocation(line: 215, column: 46, scope: !645)
!652 = !DILocation(line: 215, column: 46, scope: !645, atomGroup: 6, atomRank: 2)
!653 = !DILocation(line: 215, column: 43, scope: !645, atomGroup: 6, atomRank: 1)
!654 = !DILocation(line: 218, column: 25, scope: !646)
!655 = !DILocation(line: 218, column: 9, scope: !646)
!656 = !DILocation(line: 219, column: 9, scope: !646)
!657 = !DILocation(line: 220, column: 5, scope: !646)
!658 = !DILocation(line: 221, column: 1, scope: !629, atomGroup: 8, atomRank: 1)
!659 = !DISubprogram(name: "BtlCharApi_IsHidden", scope: !186, file: !186, line: 73, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!660 = !DISubprogram(name: "BtlScene_IsCharInView", scope: !186, file: !186, line: 60, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!661 = !DISubprogram(name: "BtlCharApi_ObjTestFlagBit21", scope: !186, file: !186, line: 75, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!662 = !DISubprogram(name: "EftBolt_DrawAll", scope: !186, file: !186, line: 79, type: !663, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!663 = !DISubroutineType(types: !664)
!664 = !{null, !189, !58}
!665 = !DISubprogram(name: "EftBolt_DrawFlashes", scope: !186, file: !186, line: 81, type: !663, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!666 = distinct !DISubprogram(name: "EftBoltMgr_Init", scope: !186, file: !186, line: 224, type: !414, scopeLine: 224, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !667, keyInstructions: true)
!667 = !{!668, !669, !670, !671, !673, !674, !676, !677, !679}
!668 = !DILocalVariable(name: "task", arg: 1, scope: !666, file: !186, line: 224, type: !359)
!669 = !DILocalVariable(name: "t", scope: !666, file: !186, line: 225, type: !244)
!670 = !DILocalVariable(name: "i", scope: !666, file: !186, line: 226, type: !12)
!671 = !DILocalVariable(name: "__r2l1", scope: !672, file: !186, line: 228, type: !5)
!672 = distinct !DILexicalBlock(scope: !666, file: !186, line: 228, column: 21)
!673 = !DILocalVariable(name: "__r2l2", scope: !672, file: !186, line: 228, type: !331)
!674 = !DILocalVariable(name: "__r2l3", scope: !675, file: !186, line: 232, type: !12)
!675 = distinct !DILexicalBlock(scope: !666, file: !186, line: 232, column: 27)
!676 = !DILocalVariable(name: "__r2l4", scope: !675, file: !186, line: 232, type: !331)
!677 = !DILocalVariable(name: "__r2l5", scope: !678, file: !186, line: 234, type: !13)
!678 = distinct !DILexicalBlock(scope: !666, file: !186, line: 234, column: 28)
!679 = !DILocalVariable(name: "__r2l6", scope: !678, file: !186, line: 234, type: !331)
!680 = !DILocation(line: 0, scope: !666)
!681 = !DILocation(line: 0, scope: !672)
!682 = !DILocation(line: 228, column: 90, scope: !672, atomGroup: 3, atomRank: 2)
!683 = !DILocation(line: 228, column: 113, scope: !672, atomGroup: 1, atomRank: 2)
!684 = !DILocation(line: 228, column: 20, scope: !666, atomGroup: 1, atomRank: 2)
!685 = !DILocation(line: 228, column: 18, scope: !666, atomGroup: 1, atomRank: 1)
!686 = !DILocation(line: 229, column: 5, scope: !666)
!687 = !DILocation(line: 230, column: 27, scope: !666, atomGroup: 4, atomRank: 2)
!688 = !DILocation(line: 230, column: 5, scope: !666)
!689 = !DILocation(line: 230, column: 25, scope: !666, atomGroup: 4, atomRank: 1)
!690 = !DILocation(line: 231, column: 25, scope: !666)
!691 = !DILocation(line: 231, column: 39, scope: !666)
!692 = !DILocation(line: 231, column: 45, scope: !666, atomGroup: 5, atomRank: 2)
!693 = !DILocation(line: 231, column: 19, scope: !666)
!694 = !DILocation(line: 231, column: 23, scope: !666, atomGroup: 5, atomRank: 1)
!695 = !DILocation(line: 232, column: 51, scope: !675)
!696 = !DILocation(line: 232, column: 65, scope: !675)
!697 = !DILocation(line: 232, column: 69, scope: !675, atomGroup: 7, atomRank: 2)
!698 = !DILocation(line: 0, scope: !675)
!699 = !DILocation(line: 232, column: 98, scope: !675, atomGroup: 8, atomRank: 2)
!700 = !DILocation(line: 232, column: 121, scope: !675, atomGroup: 6, atomRank: 2)
!701 = !DILocation(line: 232, column: 26, scope: !666, atomGroup: 6, atomRank: 2)
!702 = !DILocation(line: 232, column: 5, scope: !666)
!703 = !DILocation(line: 232, column: 19, scope: !666)
!704 = !DILocation(line: 232, column: 24, scope: !666, atomGroup: 6, atomRank: 1)
!705 = !DILocation(line: 233, column: 12, scope: !666)
!706 = !DILocation(line: 233, column: 26, scope: !666)
!707 = !DILocation(line: 233, column: 49, scope: !666)
!708 = !DILocation(line: 233, column: 53, scope: !666)
!709 = !DILocation(line: 233, column: 5, scope: !666)
!710 = !DILocation(line: 234, column: 52, scope: !678)
!711 = !DILocation(line: 234, column: 66, scope: !678)
!712 = !DILocation(line: 234, column: 72, scope: !678, atomGroup: 10, atomRank: 2)
!713 = !DILocation(line: 0, scope: !678)
!714 = !DILocation(line: 234, column: 100, scope: !678, atomGroup: 11, atomRank: 2)
!715 = !DILocation(line: 234, column: 123, scope: !678, atomGroup: 9, atomRank: 2)
!716 = !DILocation(line: 234, column: 27, scope: !666, atomGroup: 9, atomRank: 2)
!717 = !DILocation(line: 234, column: 5, scope: !666)
!718 = !DILocation(line: 234, column: 19, scope: !666)
!719 = !DILocation(line: 234, column: 25, scope: !666, atomGroup: 9, atomRank: 1)
!720 = !DILocation(line: 235, column: 12, scope: !666)
!721 = !DILocation(line: 235, column: 26, scope: !666)
!722 = !DILocation(line: 235, column: 50, scope: !666)
!723 = !DILocation(line: 235, column: 56, scope: !666)
!724 = !DILocation(line: 235, column: 5, scope: !666)
!725 = !DILocation(line: 236, column: 10, scope: !666)
!726 = !DILocation(line: 237, column: 15, scope: !666, atomGroup: 13, atomRank: 3)
!727 = !DILocation(line: 237, column: 15, scope: !666, atomGroup: 13, atomRank: 2)
!728 = !DILocation(line: 237, column: 8, scope: !666)
!729 = !DILocation(line: 237, column: 13, scope: !666, atomGroup: 13, atomRank: 1)
!730 = !DILocation(line: 238, column: 10, scope: !666)
!731 = !DILocation(line: 239, column: 15, scope: !666, atomGroup: 15, atomRank: 3)
!732 = !DILocation(line: 239, column: 15, scope: !666, atomGroup: 15, atomRank: 2)
!733 = !DILocation(line: 239, column: 8, scope: !666)
!734 = !DILocation(line: 239, column: 13, scope: !666, atomGroup: 15, atomRank: 1)
!735 = !DILocation(line: 241, column: 27, scope: !736)
!736 = distinct !DILexicalBlock(scope: !737, file: !186, line: 240, column: 29)
!737 = distinct !DILexicalBlock(scope: !666, file: !186, line: 240, column: 5)
!738 = !DILocation(line: 241, column: 48, scope: !736)
!739 = !DILocation(line: 241, column: 26, scope: !736)
!740 = !DILocation(line: 241, column: 74, scope: !736)
!741 = !DILocation(line: 241, column: 53, scope: !736)
!742 = !DILocation(line: 241, column: 9, scope: !736)
!743 = !DILocation(line: 243, column: 27, scope: !666, atomGroup: 21, atomRank: 3)
!744 = !DILocation(line: 243, column: 27, scope: !666, atomGroup: 21, atomRank: 2)
!745 = !DILocation(line: 243, column: 5, scope: !666)
!746 = !DILocation(line: 243, column: 19, scope: !666)
!747 = !DILocation(line: 243, column: 25, scope: !666, atomGroup: 21, atomRank: 1)
!748 = !DILocation(line: 244, column: 21, scope: !749)
!749 = distinct !DILexicalBlock(scope: !666, file: !186, line: 244, column: 5)
!750 = !DILocation(line: 244, column: 35, scope: !749)
!751 = !DILocation(line: 244, column: 19, scope: !749, atomGroup: 173, atomRank: 1)
!752 = !DILocation(line: 244, column: 5, scope: !666, atomGroup: 174, atomRank: 1)
!753 = !DILocation(line: 245, column: 23, scope: !754)
!754 = distinct !DILexicalBlock(scope: !749, file: !186, line: 244, column: 47)
!755 = !DILocation(line: 245, column: 9, scope: !754)
!756 = !DILocation(line: 245, column: 32, scope: !754, atomGroup: 25, atomRank: 1)
!757 = !DILocation(line: 244, column: 43, scope: !749, atomGroup: 26, atomRank: 2)
!758 = !DILocation(line: 244, column: 19, scope: !749, atomGroup: 23, atomRank: 1)
!759 = !DILocation(line: 244, column: 5, scope: !666, atomGroup: 24, atomRank: 1)
!760 = distinct !{!760, !761, !762}
!761 = !DILocation(line: 244, column: 5, scope: !666)
!762 = !DILocation(line: 246, column: 5, scope: !666)
!763 = !DILocation(line: 247, column: 20, scope: !666, atomGroup: 28, atomRank: 3)
!764 = !DILocation(line: 247, column: 20, scope: !666, atomGroup: 28, atomRank: 2)
!765 = !DILocation(line: 247, column: 18, scope: !666, atomGroup: 28, atomRank: 1)
!766 = !DILocation(line: 248, column: 1, scope: !666, atomGroup: 29, atomRank: 1)
!767 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !186, file: !186, line: 54, type: !768, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!768 = !DISubroutineType(types: !769)
!769 = !{!331}
!770 = !DISubprogram(name: "BtlPool_Alloc", scope: !186, file: !186, line: 55, type: !771, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!771 = !DISubroutineType(types: !772)
!772 = !{!331, !331, !12}
!773 = !DISubprogram(name: "BtlScene_GetCharCount", scope: !186, file: !186, line: 58, type: !774, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!774 = !DISubroutineType(types: !775)
!775 = !{!12}
!776 = !DISubprogram(name: "BtlScene_GetCommonEntry", scope: !186, file: !186, line: 59, type: !777, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!777 = !DISubroutineType(types: !778)
!778 = !{!382, !12}
!779 = !DISubprogram(name: "EftTexSet_Load32", scope: !186, file: !186, line: 69, type: !780, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!780 = !DISubroutineType(types: !781)
!781 = !{null, !331, !382}
!782 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !186, file: !186, line: 63, type: !783, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!783 = !DISubroutineType(types: !784)
!784 = !{!331, !359, !12, !12}
!785 = distinct !DISubprogram(name: "EftBoltMgr_Term", scope: !186, file: !186, line: 251, type: !786, scopeLine: 251, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !788, keyInstructions: true)
!786 = !DISubroutineType(types: !787)
!787 = !{null}
!788 = !{!789, !793, !794, !796, !797, !811}
!789 = !DILocalVariable(name: "__r2l7", scope: !790, file: !186, line: 252, type: !791)
!790 = distinct !DILexicalBlock(scope: !785, file: !186, line: 252, column: 6)
!791 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !792, size: 32)
!792 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !360, size: 32)
!793 = !DILocalVariable(name: "__r2l8", scope: !790, file: !186, line: 252, type: !331)
!794 = !DILocalVariable(name: "__r2l9", scope: !795, file: !186, line: 253, type: !176)
!795 = distinct !DILexicalBlock(scope: !785, file: !186, line: 253, column: 6)
!796 = !DILocalVariable(name: "__r2l10", scope: !795, file: !186, line: 253, type: !331)
!797 = !DILocalVariable(name: "__r2l11", scope: !798, file: !186, line: 254, type: !799)
!798 = distinct !DILexicalBlock(scope: !785, file: !186, line: 254, column: 6)
!799 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !800, size: 32)
!800 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOBoltPool", file: !8, line: 87, baseType: !801)
!801 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOBoltPool", file: !8, line: 79, size: 9152, elements: !802)
!802 = !{!803, !804, !805, !806, !807, !809, !810}
!803 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !801, file: !8, line: 80, baseType: !12, size: 32)
!804 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !801, file: !8, line: 81, baseType: !12, size: 32, offset: 32)
!805 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !801, file: !8, line: 82, baseType: !176, size: 32, offset: 64)
!806 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !801, file: !8, line: 83, baseType: !12, size: 32, offset: 96)
!807 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !801, file: !8, line: 84, baseType: !808, size: 8960, offset: 128)
!808 = !DICompositeType(tag: DW_TAG_array_type, baseType: !245, size: 8960, elements: !133)
!809 = !DIDerivedType(tag: DW_TAG_member, name: "tasks", scope: !801, file: !8, line: 85, baseType: !791, size: 32, offset: 9088)
!810 = !DIDerivedType(tag: DW_TAG_member, name: "pack4", scope: !801, file: !8, line: 86, baseType: !255, size: 32, offset: 9120)
!811 = !DILocalVariable(name: "__r2l12", scope: !798, file: !186, line: 254, type: !331)
!812 = !DILocation(line: 252, column: 30, scope: !790)
!813 = !DILocation(line: 252, column: 44, scope: !790)
!814 = !DILocation(line: 252, column: 44, scope: !790, atomGroup: 1, atomRank: 2)
!815 = !DILocation(line: 0, scope: !790)
!816 = !DILocation(line: 252, column: 74, scope: !790, atomGroup: 2, atomRank: 2)
!817 = !DILocation(line: 252, column: 118, scope: !790)
!818 = !DILocation(line: 252, column: 97, scope: !790)
!819 = !DILocation(line: 253, column: 30, scope: !795)
!820 = !DILocation(line: 253, column: 44, scope: !795)
!821 = !DILocation(line: 253, column: 44, scope: !795, atomGroup: 3, atomRank: 2)
!822 = !DILocation(line: 0, scope: !795)
!823 = !DILocation(line: 253, column: 74, scope: !795, atomGroup: 4, atomRank: 2)
!824 = !DILocation(line: 253, column: 119, scope: !795)
!825 = !DILocation(line: 253, column: 97, scope: !795)
!826 = !DILocation(line: 254, column: 31, scope: !798, atomGroup: 5, atomRank: 2)
!827 = !DILocation(line: 0, scope: !798)
!828 = !DILocation(line: 254, column: 69, scope: !798, atomGroup: 6, atomRank: 2)
!829 = !DILocation(line: 254, column: 114, scope: !798)
!830 = !DILocation(line: 254, column: 92, scope: !798)
!831 = !DILocation(line: 255, column: 18, scope: !785, atomGroup: 7, atomRank: 1)
!832 = !DILocation(line: 256, column: 1, scope: !785, atomGroup: 8, atomRank: 1)
!833 = !DISubprogram(name: "BtlPool_Free", scope: !186, file: !186, line: 56, type: !834, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!834 = !DISubroutineType(types: !835)
!835 = !{null, !331, !331}
!836 = distinct !DISubprogram(name: "EftBoltMgr_Update", scope: !186, file: !186, line: 259, type: !786, scopeLine: 259, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !837, keyInstructions: true)
!837 = !{!838}
!838 = !DILocalVariable(name: "i", scope: !836, file: !186, line: 260, type: !12)
!839 = !DILocation(line: 0, scope: !836)
!840 = !DILocation(line: 263, column: 9, scope: !841)
!841 = distinct !DILexicalBlock(scope: !842, file: !186, line: 262, column: 29)
!842 = distinct !DILexicalBlock(scope: !836, file: !186, line: 262, column: 5)
!843 = !DILocation(line: 263, column: 23, scope: !841)
!844 = !DILocation(line: 263, column: 36, scope: !841, atomGroup: 4, atomRank: 1)
!845 = !DILocation(line: 263, column: 36, scope: !841, atomGroup: 180, atomRank: 1)
!846 = !DILocation(line: 265, column: 1, scope: !836, atomGroup: 7, atomRank: 1)
!847 = distinct !DISubprogram(name: "EftBoltMgr_Reset", scope: !186, file: !186, line: 268, type: !786, scopeLine: 268, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!848 = !DILocation(line: 269, column: 1, scope: !847, atomGroup: 1, atomRank: 1)
!849 = distinct !DISubprogram(name: "EftBolt_Enable", scope: !186, file: !186, line: 272, type: !351, scopeLine: 272, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !850, keyInstructions: true)
!850 = !{!851, !852, !854}
!851 = !DILocalVariable(name: "objId", arg: 1, scope: !849, file: !186, line: 272, type: !12)
!852 = !DILocalVariable(name: "arg", scope: !849, file: !186, line: 273, type: !853)
!853 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 128, elements: !114)
!854 = !DILocalVariable(name: "t", scope: !849, file: !186, line: 274, type: !792)
!855 = distinct !DIAssignID()
!856 = !DILocation(line: 0, scope: !849)
!857 = !DILocation(line: 273, column: 5, scope: !849)
!858 = !DILocation(line: 276, column: 9, scope: !859)
!859 = distinct !DILexicalBlock(scope: !849, file: !186, line: 276, column: 9)
!860 = !DILocation(line: 276, column: 23, scope: !859)
!861 = !DILocation(line: 276, column: 36, scope: !859, atomGroup: 1, atomRank: 2)
!862 = !DILocation(line: 276, column: 36, scope: !859, atomGroup: 1, atomRank: 1)
!863 = !DILocation(line: 277, column: 16, scope: !864, atomGroup: 2, atomRank: 1)
!864 = distinct !DILexicalBlock(scope: !859, file: !186, line: 276, column: 42)
!865 = distinct !DIAssignID()
!866 = !DILocation(line: 278, column: 33, scope: !864)
!867 = !DILocation(line: 278, column: 13, scope: !864, atomGroup: 3, atomRank: 3)
!868 = !DILocation(line: 278, column: 13, scope: !864, atomGroup: 3, atomRank: 2)
!869 = !DILocation(line: 279, column: 15, scope: !870, atomGroup: 4, atomRank: 2)
!870 = distinct !DILexicalBlock(scope: !864, file: !186, line: 279, column: 13)
!871 = !DILocation(line: 279, column: 15, scope: !870, atomGroup: 4, atomRank: 1)
!872 = !DILocation(line: 282, column: 9, scope: !864)
!873 = !DILocation(line: 282, column: 23, scope: !864)
!874 = !DILocation(line: 282, column: 36, scope: !864, atomGroup: 6, atomRank: 1)
!875 = !DILocation(line: 283, column: 5, scope: !864)
!876 = !DILocation(line: 285, column: 1, scope: !849)
!877 = !DILocation(line: 285, column: 1, scope: !849, atomGroup: 8, atomRank: 1)
!878 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !186, file: !186, line: 64, type: !879, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!879 = !DISubroutineType(types: !880)
!880 = !{!359, !331, !331, !331}
!881 = distinct !DISubprogram(name: "EftBolt_Disable", scope: !186, file: !186, line: 288, type: !351, scopeLine: 288, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !882, keyInstructions: true)
!882 = !{!883, !884, !885}
!883 = !DILocalVariable(name: "objId", arg: 1, scope: !881, file: !186, line: 288, type: !12)
!884 = !DILocalVariable(name: "t", scope: !881, file: !186, line: 289, type: !792)
!885 = !DILocalVariable(name: "w", scope: !886, file: !186, line: 292, type: !387)
!886 = distinct !DILexicalBlock(scope: !887, file: !186, line: 291, column: 17)
!887 = distinct !DILexicalBlock(scope: !881, file: !186, line: 291, column: 9)
!888 = !DILocation(line: 0, scope: !881)
!889 = !DILocation(line: 289, column: 35, scope: !881)
!890 = !DILocation(line: 289, column: 49, scope: !881)
!891 = !DILocation(line: 289, column: 35, scope: !881, atomGroup: 1, atomRank: 2)
!892 = !DILocation(line: 291, column: 11, scope: !887, atomGroup: 2, atomRank: 2)
!893 = !DILocation(line: 291, column: 11, scope: !887, atomGroup: 2, atomRank: 1)
!894 = !DILocation(line: 292, column: 46, scope: !886)
!895 = !DILocation(line: 292, column: 46, scope: !886, atomGroup: 3, atomRank: 2)
!896 = !DILocation(line: 0, scope: !886)
!897 = !DILocation(line: 294, column: 18, scope: !898)
!898 = distinct !DILexicalBlock(scope: !886, file: !186, line: 294, column: 13)
!899 = !DILocation(line: 294, column: 24, scope: !898)
!900 = !DILocation(line: 294, column: 24, scope: !898, atomGroup: 4, atomRank: 2)
!901 = !DILocation(line: 294, column: 13, scope: !898, atomGroup: 4, atomRank: 1)
!902 = !DILocation(line: 297, column: 18, scope: !886, atomGroup: 6, atomRank: 2)
!903 = !DILocation(line: 297, column: 18, scope: !886, atomGroup: 6, atomRank: 1)
!904 = !DILocation(line: 300, column: 1, scope: !881, atomGroup: 8, atomRank: 1)
!905 = distinct !DISubprogram(name: "EftRays_Create", scope: !186, file: !186, line: 305, type: !906, scopeLine: 305, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !909, keyInstructions: true)
!906 = !DISubroutineType(types: !907)
!907 = !{!331, !908}
!908 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!909 = !{!910}
!910 = !DILocalVariable(name: "arg", arg: 1, scope: !905, file: !186, line: 305, type: !908)
!911 = !DILocation(line: 0, scope: !905)
!912 = !DILocation(line: 306, column: 32, scope: !905)
!913 = !DILocation(line: 306, column: 42, scope: !905)
!914 = !DILocation(line: 306, column: 12, scope: !905, atomGroup: 1, atomRank: 2)
!915 = !DILocation(line: 306, column: 5, scope: !905, atomGroup: 1, atomRank: 1)
!916 = distinct !DISubprogram(name: "EftRays_Stop", scope: !186, file: !186, line: 310, type: !414, scopeLine: 310, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !917, keyInstructions: true)
!917 = !{!918}
!918 = !DILocalVariable(name: "task", arg: 1, scope: !916, file: !186, line: 310, type: !359)
!919 = !DILocation(line: 0, scope: !916)
!920 = !DILocalVariable(name: "task", arg: 1, scope: !921, file: !186, line: 770, type: !359)
!921 = distinct !DISubprogram(name: "EftRays_IsTask", scope: !186, file: !186, line: 770, type: !922, scopeLine: 770, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !924, keyInstructions: true)
!922 = !DISubroutineType(types: !923)
!923 = !{!12, !359}
!924 = !{!920}
!925 = !DILocation(line: 0, scope: !921, inlinedAt: !926)
!926 = distinct !DILocation(line: 311, column: 9, scope: !927)
!927 = distinct !DILexicalBlock(scope: !916, file: !186, line: 311, column: 9)
!928 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !926, atomGroup: 1, atomRank: 2)
!929 = distinct !DILexicalBlock(scope: !921, file: !186, line: 771, column: 9)
!930 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !926, atomGroup: 1, atomRank: 1)
!931 = !DILocation(line: 774, column: 20, scope: !932, inlinedAt: !926)
!932 = distinct !DILexicalBlock(scope: !921, file: !186, line: 774, column: 9)
!933 = !DILocation(line: 774, column: 26, scope: !932, inlinedAt: !926)
!934 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !926, atomGroup: 3, atomRank: 2)
!935 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !926, atomGroup: 3, atomRank: 1)
!936 = !DILocation(line: 777, column: 18, scope: !921, inlinedAt: !926)
!937 = !DILocation(line: 777, column: 12, scope: !921, inlinedAt: !926)
!938 = !DILocation(line: 777, column: 25, scope: !921, inlinedAt: !926, atomGroup: 5, atomRank: 3)
!939 = !DILocation(line: 311, column: 9, scope: !927, atomGroup: 1, atomRank: 1)
!940 = !DILocation(line: 312, column: 43, scope: !941)
!941 = distinct !DILexicalBlock(scope: !927, file: !186, line: 311, column: 31)
!942 = !DILocation(line: 312, column: 50, scope: !941)
!943 = !DILocation(line: 312, column: 56, scope: !941)
!944 = !DILocation(line: 312, column: 56, scope: !941, atomGroup: 2, atomRank: 2)
!945 = !DILocation(line: 312, column: 56, scope: !941, atomGroup: 2, atomRank: 1)
!946 = !DILocation(line: 313, column: 5, scope: !941)
!947 = !DILocation(line: 314, column: 1, scope: !916, atomGroup: 3, atomRank: 1)
!948 = !DILocation(line: 0, scope: !921)
!949 = !DILocation(line: 771, column: 14, scope: !929, atomGroup: 1, atomRank: 2)
!950 = !DILocation(line: 771, column: 14, scope: !929, atomGroup: 1, atomRank: 1)
!951 = !DILocation(line: 774, column: 20, scope: !932)
!952 = !DILocation(line: 774, column: 26, scope: !932)
!953 = !DILocation(line: 774, column: 9, scope: !932, atomGroup: 3, atomRank: 2)
!954 = !DILocation(line: 774, column: 9, scope: !932, atomGroup: 3, atomRank: 1)
!955 = !DILocation(line: 777, column: 18, scope: !921)
!956 = !DILocation(line: 777, column: 12, scope: !921)
!957 = !DILocation(line: 777, column: 25, scope: !921, atomGroup: 5, atomRank: 3)
!958 = !DILocation(line: 777, column: 25, scope: !921, atomGroup: 5, atomRank: 2)
!959 = !DILocation(line: 777, column: 5, scope: !921, atomGroup: 5, atomRank: 1)
!960 = !DILocation(line: 778, column: 1, scope: !921, atomGroup: 6, atomRank: 1)
!961 = distinct !DISubprogram(name: "EftRays_Kill", scope: !186, file: !186, line: 317, type: !414, scopeLine: 317, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !962, keyInstructions: true)
!962 = !{!963}
!963 = !DILocalVariable(name: "task", arg: 1, scope: !961, file: !186, line: 317, type: !359)
!964 = !DILocation(line: 0, scope: !961)
!965 = !DILocation(line: 0, scope: !921, inlinedAt: !966)
!966 = distinct !DILocation(line: 318, column: 9, scope: !967)
!967 = distinct !DILexicalBlock(scope: !961, file: !186, line: 318, column: 9)
!968 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !966, atomGroup: 1, atomRank: 2)
!969 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !966, atomGroup: 1, atomRank: 1)
!970 = !DILocation(line: 774, column: 20, scope: !932, inlinedAt: !966)
!971 = !DILocation(line: 774, column: 26, scope: !932, inlinedAt: !966)
!972 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !966, atomGroup: 3, atomRank: 2)
!973 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !966, atomGroup: 3, atomRank: 1)
!974 = !DILocation(line: 777, column: 18, scope: !921, inlinedAt: !966)
!975 = !DILocation(line: 777, column: 12, scope: !921, inlinedAt: !966)
!976 = !DILocation(line: 777, column: 25, scope: !921, inlinedAt: !966, atomGroup: 5, atomRank: 3)
!977 = !DILocation(line: 318, column: 9, scope: !967, atomGroup: 1, atomRank: 1)
!978 = !DILocation(line: 319, column: 43, scope: !979)
!979 = distinct !DILexicalBlock(scope: !967, file: !186, line: 318, column: 31)
!980 = !DILocation(line: 319, column: 50, scope: !979)
!981 = !DILocation(line: 319, column: 56, scope: !979)
!982 = !DILocation(line: 319, column: 56, scope: !979, atomGroup: 2, atomRank: 2)
!983 = !DILocation(line: 319, column: 56, scope: !979, atomGroup: 2, atomRank: 1)
!984 = !DILocation(line: 320, column: 5, scope: !979)
!985 = !DILocation(line: 321, column: 1, scope: !961, atomGroup: 3, atomRank: 1)
!986 = distinct !DISubprogram(name: "EftRays_SetPos", scope: !186, file: !186, line: 324, type: !987, scopeLine: 324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !990, keyInstructions: true)
!987 = !DISubroutineType(types: !988)
!988 = !{null, !359, !989}
!989 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 64)
!990 = !{!991, !992}
!991 = !DILocalVariable(name: "task", arg: 1, scope: !986, file: !186, line: 324, type: !359)
!992 = !DILocalVariable(name: "pos", arg: 2, scope: !986, file: !186, line: 324, type: !989)
!993 = !DILocation(line: 0, scope: !986)
!994 = !DILocation(line: 0, scope: !921, inlinedAt: !995)
!995 = distinct !DILocation(line: 325, column: 9, scope: !996)
!996 = distinct !DILexicalBlock(scope: !986, file: !186, line: 325, column: 9)
!997 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !995, atomGroup: 1, atomRank: 2)
!998 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !995, atomGroup: 1, atomRank: 1)
!999 = !DILocation(line: 774, column: 20, scope: !932, inlinedAt: !995)
!1000 = !DILocation(line: 774, column: 26, scope: !932, inlinedAt: !995)
!1001 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !995, atomGroup: 3, atomRank: 2)
!1002 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !995, atomGroup: 3, atomRank: 1)
!1003 = !DILocation(line: 777, column: 18, scope: !921, inlinedAt: !995)
!1004 = !DILocation(line: 777, column: 12, scope: !921, inlinedAt: !995)
!1005 = !DILocation(line: 777, column: 25, scope: !921, inlinedAt: !995, atomGroup: 5, atomRank: 3)
!1006 = !DILocation(line: 325, column: 9, scope: !996, atomGroup: 1, atomRank: 1)
!1007 = !DILocation(line: 326, column: 54, scope: !1008)
!1008 = distinct !DILexicalBlock(scope: !996, file: !186, line: 325, column: 31)
!1009 = !DILocation(line: 326, column: 61, scope: !1008)
!1010 = !DILocation(line: 326, column: 19, scope: !1008)
!1011 = !DILocation(line: 326, column: 9, scope: !1008)
!1012 = !DILocation(line: 327, column: 5, scope: !1008)
!1013 = !DILocation(line: 328, column: 1, scope: !986, atomGroup: 2, atomRank: 1)
!1014 = !DISubprogram(name: "Vec4_Copy", scope: !186, file: !186, line: 36, type: !834, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1015 = distinct !DISubprogram(name: "EftRays_SetDelay", scope: !186, file: !186, line: 331, type: !1016, scopeLine: 331, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1018, keyInstructions: true)
!1016 = !DISubroutineType(types: !1017)
!1017 = !{null, !359, !58}
!1018 = !{!1019, !1020}
!1019 = !DILocalVariable(name: "task", arg: 1, scope: !1015, file: !186, line: 331, type: !359)
!1020 = !DILocalVariable(name: "frames", arg: 2, scope: !1015, file: !186, line: 331, type: !58)
!1021 = !DILocation(line: 0, scope: !1015)
!1022 = !DILocation(line: 0, scope: !921, inlinedAt: !1023)
!1023 = distinct !DILocation(line: 332, column: 9, scope: !1024)
!1024 = distinct !DILexicalBlock(scope: !1015, file: !186, line: 332, column: 9)
!1025 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !1023, atomGroup: 1, atomRank: 2)
!1026 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !1023, atomGroup: 1, atomRank: 1)
!1027 = !DILocation(line: 774, column: 20, scope: !932, inlinedAt: !1023)
!1028 = !DILocation(line: 774, column: 26, scope: !932, inlinedAt: !1023)
!1029 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !1023, atomGroup: 3, atomRank: 2)
!1030 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !1023, atomGroup: 3, atomRank: 1)
!1031 = !DILocation(line: 777, column: 18, scope: !921, inlinedAt: !1023)
!1032 = !DILocation(line: 777, column: 12, scope: !921, inlinedAt: !1023)
!1033 = !DILocation(line: 777, column: 25, scope: !921, inlinedAt: !1023, atomGroup: 5, atomRank: 3)
!1034 = !DILocation(line: 332, column: 9, scope: !1024, atomGroup: 1, atomRank: 1)
!1035 = !DILocation(line: 333, column: 43, scope: !1036)
!1036 = distinct !DILexicalBlock(scope: !1024, file: !186, line: 332, column: 31)
!1037 = !DILocation(line: 333, column: 50, scope: !1036)
!1038 = !DILocation(line: 333, column: 56, scope: !1036, atomGroup: 2, atomRank: 1)
!1039 = !DILocation(line: 334, column: 5, scope: !1036)
!1040 = !DILocation(line: 335, column: 1, scope: !1015, atomGroup: 3, atomRank: 1)
!1041 = distinct !DISubprogram(name: "EftRays_SetHold", scope: !186, file: !186, line: 338, type: !1016, scopeLine: 338, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1042, keyInstructions: true)
!1042 = !{!1043, !1044}
!1043 = !DILocalVariable(name: "task", arg: 1, scope: !1041, file: !186, line: 338, type: !359)
!1044 = !DILocalVariable(name: "frames", arg: 2, scope: !1041, file: !186, line: 338, type: !58)
!1045 = !DILocation(line: 0, scope: !1041)
!1046 = !DILocation(line: 0, scope: !921, inlinedAt: !1047)
!1047 = distinct !DILocation(line: 339, column: 9, scope: !1048)
!1048 = distinct !DILexicalBlock(scope: !1041, file: !186, line: 339, column: 9)
!1049 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !1047, atomGroup: 1, atomRank: 2)
!1050 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !1047, atomGroup: 1, atomRank: 1)
!1051 = !DILocation(line: 774, column: 20, scope: !932, inlinedAt: !1047)
!1052 = !DILocation(line: 774, column: 26, scope: !932, inlinedAt: !1047)
!1053 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !1047, atomGroup: 3, atomRank: 2)
!1054 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !1047, atomGroup: 3, atomRank: 1)
!1055 = !DILocation(line: 777, column: 18, scope: !921, inlinedAt: !1047)
!1056 = !DILocation(line: 777, column: 12, scope: !921, inlinedAt: !1047)
!1057 = !DILocation(line: 777, column: 25, scope: !921, inlinedAt: !1047, atomGroup: 5, atomRank: 3)
!1058 = !DILocation(line: 339, column: 9, scope: !1048, atomGroup: 1, atomRank: 1)
!1059 = !DILocation(line: 340, column: 43, scope: !1060)
!1060 = distinct !DILexicalBlock(scope: !1048, file: !186, line: 339, column: 31)
!1061 = !DILocation(line: 340, column: 50, scope: !1060)
!1062 = !DILocation(line: 340, column: 55, scope: !1060, atomGroup: 2, atomRank: 1)
!1063 = !DILocation(line: 341, column: 5, scope: !1060)
!1064 = !DILocation(line: 342, column: 1, scope: !1041, atomGroup: 3, atomRank: 1)
!1065 = distinct !DISubprogram(name: "EftRays_SetFade", scope: !186, file: !186, line: 345, type: !1016, scopeLine: 345, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1066, keyInstructions: true)
!1066 = !{!1067, !1068, !1069}
!1067 = !DILocalVariable(name: "task", arg: 1, scope: !1065, file: !186, line: 345, type: !359)
!1068 = !DILocalVariable(name: "frames", arg: 2, scope: !1065, file: !186, line: 345, type: !58)
!1069 = !DILocalVariable(name: "w", scope: !1070, file: !186, line: 347, type: !6)
!1070 = distinct !DILexicalBlock(scope: !1071, file: !186, line: 346, column: 31)
!1071 = distinct !DILexicalBlock(scope: !1065, file: !186, line: 346, column: 9)
!1072 = !DILocation(line: 0, scope: !1065)
!1073 = !DILocation(line: 0, scope: !921, inlinedAt: !1074)
!1074 = distinct !DILocation(line: 346, column: 9, scope: !1071)
!1075 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !1074, atomGroup: 1, atomRank: 2)
!1076 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !1074, atomGroup: 1, atomRank: 1)
!1077 = !DILocation(line: 774, column: 20, scope: !932, inlinedAt: !1074)
!1078 = !DILocation(line: 774, column: 26, scope: !932, inlinedAt: !1074)
!1079 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !1074, atomGroup: 3, atomRank: 2)
!1080 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !1074, atomGroup: 3, atomRank: 1)
!1081 = !DILocation(line: 777, column: 18, scope: !921, inlinedAt: !1074)
!1082 = !DILocation(line: 777, column: 12, scope: !921, inlinedAt: !1074)
!1083 = !DILocation(line: 777, column: 25, scope: !921, inlinedAt: !1074, atomGroup: 5, atomRank: 3)
!1084 = !DILocation(line: 346, column: 9, scope: !1071, atomGroup: 1, atomRank: 1)
!1085 = !DILocation(line: 347, column: 44, scope: !1070)
!1086 = !DILocation(line: 347, column: 44, scope: !1070, atomGroup: 2, atomRank: 2)
!1087 = !DILocation(line: 0, scope: !1070)
!1088 = !DILocation(line: 349, column: 12, scope: !1070)
!1089 = !DILocation(line: 349, column: 17, scope: !1070, atomGroup: 3, atomRank: 1)
!1090 = !DILocation(line: 350, column: 12, scope: !1070)
!1091 = !DILocation(line: 350, column: 21, scope: !1070, atomGroup: 4, atomRank: 1)
!1092 = !DILocation(line: 351, column: 5, scope: !1070)
!1093 = !DILocation(line: 352, column: 1, scope: !1065, atomGroup: 5, atomRank: 1)
!1094 = distinct !DISubprogram(name: "EftRays_IsAlive", scope: !186, file: !186, line: 355, type: !922, scopeLine: 355, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1095, keyInstructions: true)
!1095 = !{!1096, !1097}
!1096 = !DILocalVariable(name: "task", arg: 1, scope: !1094, file: !186, line: 355, type: !359)
!1097 = !DILocalVariable(name: "ret", scope: !1094, file: !186, line: 356, type: !12)
!1098 = !DILocation(line: 0, scope: !1094)
!1099 = !DILocation(line: 0, scope: !921, inlinedAt: !1100)
!1100 = distinct !DILocation(line: 356, column: 15, scope: !1094)
!1101 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !1100, atomGroup: 1, atomRank: 2)
!1102 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !1100, atomGroup: 1, atomRank: 1)
!1103 = !DILocation(line: 774, column: 20, scope: !932, inlinedAt: !1100)
!1104 = !DILocation(line: 774, column: 26, scope: !932, inlinedAt: !1100)
!1105 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !1100, atomGroup: 3, atomRank: 2)
!1106 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !1100, atomGroup: 3, atomRank: 1)
!1107 = !DILocation(line: 777, column: 18, scope: !921, inlinedAt: !1100)
!1108 = !DILocation(line: 777, column: 12, scope: !921, inlinedAt: !1100)
!1109 = !DILocation(line: 777, column: 25, scope: !921, inlinedAt: !1100, atomGroup: 5, atomRank: 3)
!1110 = !DILocation(line: 358, column: 9, scope: !1111, atomGroup: 2, atomRank: 1)
!1111 = distinct !DILexicalBlock(scope: !1094, file: !186, line: 358, column: 9)
!1112 = !DILocation(line: 359, column: 47, scope: !1113)
!1113 = distinct !DILexicalBlock(scope: !1114, file: !186, line: 359, column: 13)
!1114 = distinct !DILexicalBlock(scope: !1111, file: !186, line: 358, column: 14)
!1115 = !DILocation(line: 359, column: 54, scope: !1113)
!1116 = !DILocation(line: 359, column: 60, scope: !1113)
!1117 = !DILocation(line: 0, scope: !1114)
!1118 = !DILocation(line: 365, column: 1, scope: !1094, atomGroup: 7, atomRank: 1)
!1119 = distinct !DISubprogram(name: "EftRays_SetSize", scope: !186, file: !186, line: 368, type: !1016, scopeLine: 368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1120, keyInstructions: true)
!1120 = !{!1121, !1122}
!1121 = !DILocalVariable(name: "task", arg: 1, scope: !1119, file: !186, line: 368, type: !359)
!1122 = !DILocalVariable(name: "size", arg: 2, scope: !1119, file: !186, line: 368, type: !58)
!1123 = !DILocation(line: 0, scope: !1119)
!1124 = !DILocation(line: 0, scope: !921, inlinedAt: !1125)
!1125 = distinct !DILocation(line: 369, column: 9, scope: !1126)
!1126 = distinct !DILexicalBlock(scope: !1119, file: !186, line: 369, column: 9)
!1127 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !1125, atomGroup: 1, atomRank: 2)
!1128 = !DILocation(line: 771, column: 14, scope: !929, inlinedAt: !1125, atomGroup: 1, atomRank: 1)
!1129 = !DILocation(line: 774, column: 20, scope: !932, inlinedAt: !1125)
!1130 = !DILocation(line: 774, column: 26, scope: !932, inlinedAt: !1125)
!1131 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !1125, atomGroup: 3, atomRank: 2)
!1132 = !DILocation(line: 774, column: 9, scope: !932, inlinedAt: !1125, atomGroup: 3, atomRank: 1)
!1133 = !DILocation(line: 777, column: 18, scope: !921, inlinedAt: !1125)
!1134 = !DILocation(line: 777, column: 12, scope: !921, inlinedAt: !1125)
!1135 = !DILocation(line: 777, column: 25, scope: !921, inlinedAt: !1125, atomGroup: 5, atomRank: 3)
!1136 = !DILocation(line: 369, column: 9, scope: !1126, atomGroup: 1, atomRank: 1)
!1137 = !DILocation(line: 370, column: 43, scope: !1138)
!1138 = distinct !DILexicalBlock(scope: !1126, file: !186, line: 369, column: 31)
!1139 = !DILocation(line: 370, column: 50, scope: !1138)
!1140 = !DILocation(line: 370, column: 55, scope: !1138, atomGroup: 2, atomRank: 1)
!1141 = !DILocation(line: 371, column: 5, scope: !1138)
!1142 = !DILocation(line: 372, column: 1, scope: !1119, atomGroup: 3, atomRank: 1)
!1143 = distinct !DISubprogram(name: "EftRaysMgr_Init", scope: !186, file: !186, line: 375, type: !414, scopeLine: 375, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1144, keyInstructions: true)
!1144 = !{!1145, !1146, !1147, !1149}
!1145 = !DILocalVariable(name: "task", arg: 1, scope: !1143, file: !186, line: 375, type: !359)
!1146 = !DILocalVariable(name: "i", scope: !1143, file: !186, line: 376, type: !12)
!1147 = !DILocalVariable(name: "__r2l13", scope: !1148, file: !186, line: 378, type: !5)
!1148 = distinct !DILexicalBlock(scope: !1143, file: !186, line: 378, column: 17)
!1149 = !DILocalVariable(name: "__r2l14", scope: !1148, file: !186, line: 378, type: !331)
!1150 = !DILocation(line: 0, scope: !1143)
!1151 = !DILocation(line: 0, scope: !1148)
!1152 = !DILocation(line: 378, column: 86, scope: !1148, atomGroup: 3, atomRank: 2)
!1153 = !DILocation(line: 378, column: 109, scope: !1148, atomGroup: 1, atomRank: 2)
!1154 = !DILocation(line: 378, column: 16, scope: !1143, atomGroup: 1, atomRank: 2)
!1155 = !DILocation(line: 378, column: 14, scope: !1143, atomGroup: 1, atomRank: 1)
!1156 = !DILocation(line: 379, column: 5, scope: !1143)
!1157 = !DILocation(line: 380, column: 16, scope: !1143)
!1158 = !DILocation(line: 380, column: 26, scope: !1143)
!1159 = !DILocation(line: 380, column: 15, scope: !1143)
!1160 = !DILocation(line: 380, column: 5, scope: !1143)
!1161 = !DILocation(line: 381, column: 5, scope: !1143, atomGroup: 195, atomRank: 1)
!1162 = !DILocation(line: 382, column: 24, scope: !1163)
!1163 = distinct !DILexicalBlock(scope: !1164, file: !186, line: 381, column: 30)
!1164 = distinct !DILexicalBlock(scope: !1143, file: !186, line: 381, column: 5)
!1165 = !DILocation(line: 382, column: 34, scope: !1163)
!1166 = !DILocation(line: 382, column: 23, scope: !1163)
!1167 = !DILocation(line: 382, column: 41, scope: !1163)
!1168 = !DILocation(line: 382, column: 40, scope: !1163)
!1169 = !DILocation(line: 382, column: 9, scope: !1163)
!1170 = !DILocation(line: 381, column: 26, scope: !1164, atomGroup: 7, atomRank: 2)
!1171 = !DILocation(line: 381, column: 19, scope: !1164, atomGroup: 5, atomRank: 1)
!1172 = !DILocation(line: 381, column: 5, scope: !1143, atomGroup: 6, atomRank: 1)
!1173 = distinct !{!1173, !1174, !1175}
!1174 = !DILocation(line: 381, column: 5, scope: !1143)
!1175 = !DILocation(line: 383, column: 5, scope: !1143)
!1176 = !DILocation(line: 384, column: 22, scope: !1143, atomGroup: 9, atomRank: 3)
!1177 = !DILocation(line: 384, column: 22, scope: !1143, atomGroup: 9, atomRank: 2)
!1178 = !DILocation(line: 384, column: 5, scope: !1143)
!1179 = !DILocation(line: 384, column: 15, scope: !1143)
!1180 = !DILocation(line: 384, column: 20, scope: !1143, atomGroup: 9, atomRank: 1)
!1181 = !DILocation(line: 385, column: 1, scope: !1143, atomGroup: 10, atomRank: 1)
!1182 = !DISubprogram(name: "List_Init", scope: !16, file: !16, line: 37, type: !1183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1183 = !DISubroutineType(types: !1184)
!1184 = !{null, !1185}
!1185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!1186 = !DISubprogram(name: "List_PushBack", scope: !16, file: !16, line: 42, type: !1187, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1187 = !DISubroutineType(types: !1188)
!1188 = !{null, !1185, !1189}
!1189 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!1190 = distinct !DISubprogram(name: "EftRaysMgr_Term", scope: !186, file: !186, line: 388, type: !786, scopeLine: 388, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1191, keyInstructions: true)
!1191 = !{!1192, !1204}
!1192 = !DILocalVariable(name: "__r2l15", scope: !1193, file: !186, line: 390, type: !1196)
!1193 = distinct !DILexicalBlock(scope: !1194, file: !186, line: 390, column: 10)
!1194 = distinct !DILexicalBlock(scope: !1195, file: !186, line: 389, column: 24)
!1195 = distinct !DILexicalBlock(scope: !1190, file: !186, line: 389, column: 9)
!1196 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1197, size: 32)
!1197 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRaysMgr", file: !8, line: 237, baseType: !1198)
!1198 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRaysMgr", file: !8, line: 233, size: 20608, elements: !1199)
!1199 = !{!1200, !1202, !1203}
!1200 = !DIDerivedType(tag: DW_TAG_member, name: "ray", scope: !1198, file: !8, line: 234, baseType: !1201, size: 20480)
!1201 = !DICompositeType(tag: DW_TAG_array_type, baseType: !136, size: 20480, elements: !220)
!1202 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !1198, file: !8, line: 235, baseType: !15, size: 96, offset: 20480)
!1203 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !1198, file: !8, line: 236, baseType: !176, size: 32, offset: 20576)
!1204 = !DILocalVariable(name: "__r2l16", scope: !1193, file: !186, line: 390, type: !331)
!1205 = !DILocation(line: 389, column: 9, scope: !1195)
!1206 = !DILocation(line: 389, column: 18, scope: !1195, atomGroup: 1, atomRank: 2)
!1207 = !DILocation(line: 389, column: 18, scope: !1195, atomGroup: 1, atomRank: 1)
!1208 = !DILocation(line: 0, scope: !1193)
!1209 = !DILocation(line: 390, column: 69, scope: !1193, atomGroup: 3, atomRank: 2)
!1210 = !DILocation(line: 390, column: 114, scope: !1193)
!1211 = !DILocation(line: 390, column: 92, scope: !1193)
!1212 = !DILocation(line: 391, column: 18, scope: !1194, atomGroup: 4, atomRank: 1)
!1213 = !DILocation(line: 392, column: 5, scope: !1194)
!1214 = !DILocation(line: 393, column: 1, scope: !1190, atomGroup: 5, atomRank: 1)
!1215 = distinct !DISubprogram(name: "EftRaysMgr_Update", scope: !186, file: !186, line: 396, type: !786, scopeLine: 396, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1216 = !DILocation(line: 397, column: 1, scope: !1215, atomGroup: 1, atomRank: 1)
!1217 = distinct !DISubprogram(name: "EftRays_Init", scope: !186, file: !186, line: 400, type: !1218, scopeLine: 400, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1220, keyInstructions: true)
!1218 = !DISubroutineType(types: !1219)
!1219 = !{null, !359, !908}
!1220 = !{!1221, !1222, !1223, !1224, !1225, !1228, !1230, !1231}
!1221 = !DILocalVariable(name: "task", arg: 1, scope: !1217, file: !186, line: 400, type: !359)
!1222 = !DILocalVariable(name: "arg", arg: 2, scope: !1217, file: !186, line: 400, type: !908)
!1223 = !DILocalVariable(name: "one", scope: !1217, file: !186, line: 401, type: !58)
!1224 = !DILocalVariable(name: "w", scope: !1217, file: !186, line: 402, type: !6)
!1225 = !DILocalVariable(name: "def", scope: !1217, file: !186, line: 403, type: !1226)
!1226 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1227, size: 32)
!1227 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRaysDef", file: !8, line: 170, baseType: !45)
!1228 = !DILocalVariable(name: "list", scope: !1217, file: !186, line: 404, type: !1229)
!1229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!1230 = !DILocalVariable(name: "i", scope: !1217, file: !186, line: 405, type: !12)
!1231 = !DILocalVariable(name: "ray", scope: !1232, file: !186, line: 421, type: !135)
!1232 = distinct !DILexicalBlock(scope: !1233, file: !186, line: 420, column: 33)
!1233 = distinct !DILexicalBlock(scope: !1217, file: !186, line: 420, column: 5)
!1234 = !DILocation(line: 0, scope: !1217)
!1235 = !DILocation(line: 402, column: 40, scope: !1217)
!1236 = !DILocation(line: 402, column: 40, scope: !1217, atomGroup: 2, atomRank: 2)
!1237 = !DILocation(line: 407, column: 12, scope: !1217)
!1238 = !DILocation(line: 407, column: 5, scope: !1217)
!1239 = !DILocation(line: 408, column: 8, scope: !1217)
!1240 = !DILocation(line: 408, column: 14, scope: !1217, atomGroup: 3, atomRank: 1)
!1241 = !DILocation(line: 409, column: 8, scope: !1217)
!1242 = !DILocation(line: 409, column: 14, scope: !1217, atomGroup: 4, atomRank: 1)
!1243 = !DILocation(line: 410, column: 8, scope: !1217)
!1244 = !DILocation(line: 410, column: 13, scope: !1217, atomGroup: 5, atomRank: 1)
!1245 = !DILocation(line: 411, column: 8, scope: !1217)
!1246 = !DILocation(line: 411, column: 14, scope: !1217)
!1247 = !DILocation(line: 411, column: 14, scope: !1217, atomGroup: 6, atomRank: 2)
!1248 = !DILocation(line: 411, column: 14, scope: !1217, atomGroup: 6, atomRank: 1)
!1249 = !DILocation(line: 412, column: 14, scope: !1250)
!1250 = distinct !DILexicalBlock(scope: !1217, file: !186, line: 412, column: 9)
!1251 = !DILocation(line: 412, column: 19, scope: !1250, atomGroup: 7, atomRank: 2)
!1252 = !DILocation(line: 412, column: 19, scope: !1250, atomGroup: 7, atomRank: 1)
!1253 = !DILocation(line: 413, column: 29, scope: !1254, atomGroup: 8, atomRank: 2)
!1254 = distinct !DILexicalBlock(scope: !1250, file: !186, line: 412, column: 29)
!1255 = !DILocation(line: 413, column: 12, scope: !1254)
!1256 = !DILocation(line: 413, column: 17, scope: !1254, atomGroup: 8, atomRank: 1)
!1257 = !DILocation(line: 414, column: 18, scope: !1254, atomGroup: 9, atomRank: 2)
!1258 = !DILocation(line: 414, column: 18, scope: !1254, atomGroup: 9, atomRank: 1)
!1259 = !DILocation(line: 415, column: 5, scope: !1254)
!1260 = !DILocation(line: 416, column: 18, scope: !1217)
!1261 = !DILocation(line: 416, column: 18, scope: !1217, atomGroup: 10, atomRank: 2)
!1262 = !DILocation(line: 417, column: 16, scope: !1217, atomGroup: 11, atomRank: 2)
!1263 = !DILocation(line: 419, column: 15, scope: !1217)
!1264 = !DILocation(line: 419, column: 5, scope: !1217)
!1265 = !DILocation(line: 420, column: 21, scope: !1233)
!1266 = !DILocation(line: 420, column: 14, scope: !1233, atomGroup: 196, atomRank: 1)
!1267 = !DILocation(line: 420, column: 5, scope: !1217, atomGroup: 197, atomRank: 1)
!1268 = !DILocalVariable(name: "list", arg: 1, scope: !1269, file: !186, line: 677, type: !1185)
!1269 = distinct !DISubprogram(name: "EftRays_AllocRay", scope: !186, file: !186, line: 677, type: !1270, scopeLine: 677, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1273, keyInstructions: true)
!1270 = !DISubroutineType(types: !1271)
!1271 = !{!1272, !1185}
!1272 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !136, size: 64)
!1273 = !{!1268, !1274}
!1274 = !DILocalVariable(name: "ray", scope: !1269, file: !186, line: 678, type: !135)
!1275 = !DILocation(line: 0, scope: !1269, inlinedAt: !1276)
!1276 = distinct !DILocation(line: 421, column: 39, scope: !1232)
!1277 = !DILocation(line: 678, column: 76, scope: !1269, inlinedAt: !1276)
!1278 = !DILocation(line: 678, column: 86, scope: !1269, inlinedAt: !1276)
!1279 = !DILocation(line: 678, column: 75, scope: !1269, inlinedAt: !1276)
!1280 = !DILocation(line: 678, column: 61, scope: !1269, inlinedAt: !1276, atomGroup: 1, atomRank: 3)
!1281 = !DILocation(line: 678, column: 35, scope: !1269, inlinedAt: !1276, atomGroup: 1, atomRank: 2)
!1282 = !DILocation(line: 680, column: 13, scope: !1283, inlinedAt: !1276, atomGroup: 2, atomRank: 2)
!1283 = distinct !DILexicalBlock(scope: !1269, file: !186, line: 680, column: 9)
!1284 = !DILocation(line: 680, column: 13, scope: !1283, inlinedAt: !1276, atomGroup: 2, atomRank: 1)
!1285 = !DILocation(line: 683, column: 5, scope: !1269, inlinedAt: !1276)
!1286 = !DILocation(line: 684, column: 5, scope: !1269, inlinedAt: !1276, atomGroup: 4, atomRank: 1)
!1287 = !DILocation(line: 421, column: 39, scope: !1232, atomGroup: 15, atomRank: 2)
!1288 = !DILocation(line: 0, scope: !1232)
!1289 = !DILocation(line: 423, column: 17, scope: !1290, atomGroup: 16, atomRank: 2)
!1290 = distinct !DILexicalBlock(scope: !1232, file: !186, line: 423, column: 13)
!1291 = !DILocation(line: 423, column: 17, scope: !1290, atomGroup: 16, atomRank: 1)
!1292 = !DILocation(line: 426, column: 9, scope: !1232)
!1293 = !DILocation(line: 427, column: 20, scope: !1232, atomGroup: 18, atomRank: 2)
!1294 = !DILocation(line: 427, column: 14, scope: !1232)
!1295 = !DILocation(line: 427, column: 18, scope: !1232, atomGroup: 18, atomRank: 1)
!1296 = !DILocation(line: 428, column: 20, scope: !1232)
!1297 = !DILocation(line: 428, column: 39, scope: !1232)
!1298 = !DILocation(line: 428, column: 45, scope: !1232)
!1299 = !DILocation(line: 428, column: 61, scope: !1232, atomGroup: 19, atomRank: 2)
!1300 = !DILocation(line: 428, column: 14, scope: !1232)
!1301 = !DILocation(line: 428, column: 18, scope: !1232, atomGroup: 19, atomRank: 1)
!1302 = !DILocation(line: 429, column: 41, scope: !1232)
!1303 = !DILocation(line: 429, column: 41, scope: !1232, atomGroup: 20, atomRank: 2)
!1304 = !DILocation(line: 429, column: 14, scope: !1232)
!1305 = !DILocation(line: 429, column: 20, scope: !1232, atomGroup: 20, atomRank: 1)
!1306 = !DILocation(line: 430, column: 14, scope: !1232)
!1307 = !DILocation(line: 430, column: 21, scope: !1232, atomGroup: 21, atomRank: 1)
!1308 = !DILocation(line: 431, column: 45, scope: !1232)
!1309 = !DILocation(line: 431, column: 55, scope: !1232, atomGroup: 22, atomRank: 2)
!1310 = !DILocation(line: 431, column: 14, scope: !1232)
!1311 = !DILocation(line: 431, column: 24, scope: !1232, atomGroup: 22, atomRank: 1)
!1312 = !DILocation(line: 432, column: 40, scope: !1232)
!1313 = !DILocation(line: 432, column: 44, scope: !1232)
!1314 = !DILocation(line: 432, column: 71, scope: !1232)
!1315 = !DILocation(line: 432, column: 81, scope: !1232)
!1316 = !DILocation(line: 432, column: 76, scope: !1232)
!1317 = !DILocation(line: 432, column: 93, scope: !1232)
!1318 = !DILocation(line: 432, column: 73, scope: !1232)
!1319 = !DILocation(line: 432, column: 46, scope: !1232, atomGroup: 23, atomRank: 2)
!1320 = !DILocation(line: 432, column: 14, scope: !1232)
!1321 = !DILocation(line: 432, column: 19, scope: !1232, atomGroup: 23, atomRank: 1)
!1322 = !DILocation(line: 433, column: 35, scope: !1232)
!1323 = !DILocation(line: 433, column: 21, scope: !1232)
!1324 = !DILocation(line: 433, column: 44, scope: !1232)
!1325 = !DILocation(line: 433, column: 71, scope: !1232)
!1326 = !DILocation(line: 433, column: 81, scope: !1232)
!1327 = !DILocation(line: 433, column: 76, scope: !1232)
!1328 = !DILocation(line: 433, column: 93, scope: !1232)
!1329 = !DILocation(line: 433, column: 73, scope: !1232)
!1330 = !DILocation(line: 433, column: 46, scope: !1232, atomGroup: 24, atomRank: 2)
!1331 = !DILocation(line: 433, column: 14, scope: !1232)
!1332 = !DILocation(line: 433, column: 19, scope: !1232, atomGroup: 24, atomRank: 1)
!1333 = !DILocation(line: 434, column: 14, scope: !1232)
!1334 = !DILocation(line: 434, column: 23, scope: !1232, atomGroup: 25, atomRank: 1)
!1335 = !DILocation(line: 435, column: 14, scope: !1232)
!1336 = !DILocation(line: 435, column: 18, scope: !1232, atomGroup: 26, atomRank: 1)
!1337 = !DILocation(line: 436, column: 14, scope: !1232)
!1338 = !DILocation(line: 436, column: 21, scope: !1232, atomGroup: 27, atomRank: 1)
!1339 = !DILocation(line: 437, column: 40, scope: !1232)
!1340 = !DILocation(line: 437, column: 26, scope: !1232)
!1341 = !DILocation(line: 437, column: 50, scope: !1232)
!1342 = !DILocation(line: 437, column: 52, scope: !1232, atomGroup: 28, atomRank: 2)
!1343 = !DILocation(line: 437, column: 14, scope: !1232)
!1344 = !DILocation(line: 437, column: 24, scope: !1232, atomGroup: 28, atomRank: 1)
!1345 = !DILocation(line: 438, column: 14, scope: !1232)
!1346 = !DILocation(line: 438, column: 23, scope: !1232, atomGroup: 29, atomRank: 1)
!1347 = !DILocation(line: 439, column: 14, scope: !1232)
!1348 = !DILocation(line: 439, column: 21, scope: !1232, atomGroup: 30, atomRank: 1)
!1349 = !DILocation(line: 440, column: 9, scope: !1232)
!1350 = !DILocation(line: 440, column: 21, scope: !1232, atomGroup: 31, atomRank: 1)
!1351 = !DILocation(line: 441, column: 9, scope: !1232)
!1352 = !DILocation(line: 441, column: 21, scope: !1232, atomGroup: 32, atomRank: 1)
!1353 = !DILocation(line: 442, column: 9, scope: !1232)
!1354 = !DILocation(line: 442, column: 21, scope: !1232, atomGroup: 33, atomRank: 1)
!1355 = !DILocation(line: 443, column: 18, scope: !1356)
!1356 = distinct !DILexicalBlock(scope: !1232, file: !186, line: 443, column: 13)
!1357 = !DILocation(line: 443, column: 24, scope: !1356)
!1358 = !DILocation(line: 443, column: 24, scope: !1356, atomGroup: 34, atomRank: 2)
!1359 = !DILocalVariable(name: "ray", arg: 1, scope: !1360, file: !186, line: 709, type: !1272)
!1360 = distinct !DISubprogram(name: "EftRays_SetKey", scope: !186, file: !186, line: 709, type: !1361, scopeLine: 709, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1364, keyInstructions: true)
!1361 = !DISubroutineType(types: !1362)
!1362 = !{null, !1272, !1363, !12}
!1363 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1227, size: 64)
!1364 = !{!1359, !1365, !1366, !1367, !1369, !1371, !1373}
!1365 = !DILocalVariable(name: "def", arg: 2, scope: !1360, file: !186, line: 709, type: !1363)
!1366 = !DILocalVariable(name: "key", arg: 3, scope: !1360, file: !186, line: 709, type: !12)
!1367 = !DILocalVariable(name: "anim", scope: !1360, file: !186, line: 710, type: !1368)
!1368 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !149, size: 32)
!1369 = !DILocalVariable(name: "rect", scope: !1360, file: !186, line: 711, type: !1370)
!1370 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 32)
!1371 = !DILocalVariable(name: "k", scope: !1360, file: !186, line: 712, type: !1372)
!1372 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 32)
!1373 = !DILocalVariable(name: "rd", scope: !1360, file: !186, line: 713, type: !1374)
!1374 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 32)
!1375 = !DILocation(line: 0, scope: !1360, inlinedAt: !1376)
!1376 = distinct !DILocation(line: 446, column: 13, scope: !1377)
!1377 = distinct !DILexicalBlock(scope: !1356, file: !186, line: 445, column: 16)
!1378 = !DILocation(line: 0, scope: !1360, inlinedAt: !1379)
!1379 = distinct !DILocation(line: 444, column: 13, scope: !1380)
!1380 = distinct !DILexicalBlock(scope: !1356, file: !186, line: 443, column: 29)
!1381 = !DILocation(line: 710, column: 50, scope: !1360, inlinedAt: !1382, atomGroup: 198, atomRank: 1)
!1382 = !DILocation(line: 0, scope: !1356)
!1383 = !DILocation(line: 710, column: 44, scope: !1360, inlinedAt: !1382, atomGroup: 199, atomRank: 1)
!1384 = !DILocation(line: 711, column: 47, scope: !1360, inlinedAt: !1382, atomGroup: 200, atomRank: 1)
!1385 = !DILocation(line: 711, column: 41, scope: !1360, inlinedAt: !1382, atomGroup: 201, atomRank: 1)
!1386 = !DILocation(line: 715, column: 16, scope: !1360, inlinedAt: !1382, atomGroup: 202, atomRank: 1)
!1387 = !DILocation(line: 716, column: 33, scope: !1360, inlinedAt: !1382)
!1388 = !DILocation(line: 716, column: 19, scope: !1360, inlinedAt: !1382)
!1389 = !DILocation(line: 716, column: 38, scope: !1360, inlinedAt: !1382)
!1390 = !DILocation(line: 716, column: 46, scope: !1360, inlinedAt: !1382, atomGroup: 203, atomRank: 1)
!1391 = !DILocation(line: 716, column: 11, scope: !1360, inlinedAt: !1382)
!1392 = !DILocation(line: 716, column: 17, scope: !1360, inlinedAt: !1382, atomGroup: 204, atomRank: 1)
!1393 = !DILocation(line: 717, column: 47, scope: !1360, inlinedAt: !1382)
!1394 = !DILocation(line: 717, column: 33, scope: !1360, inlinedAt: !1382)
!1395 = !DILocation(line: 717, column: 52, scope: !1360, inlinedAt: !1382)
!1396 = !DILocation(line: 717, column: 31, scope: !1360, inlinedAt: !1382, atomGroup: 205, atomRank: 1)
!1397 = !DILocation(line: 717, column: 11, scope: !1360, inlinedAt: !1382)
!1398 = !DILocation(line: 717, column: 17, scope: !1360, inlinedAt: !1382, atomGroup: 206, atomRank: 1)
!1399 = !DILocation(line: 718, column: 24, scope: !1360, inlinedAt: !1382)
!1400 = !DILocation(line: 718, column: 10, scope: !1360, inlinedAt: !1382)
!1401 = !DILocation(line: 443, column: 24, scope: !1356, atomGroup: 34, atomRank: 1)
!1402 = !DILocation(line: 718, column: 9, scope: !1360, inlinedAt: !1382, atomGroup: 217, atomRank: 1)
!1403 = !DILocation(line: 719, column: 22, scope: !1360, inlinedAt: !1382)
!1404 = !DILocation(line: 719, column: 22, scope: !1360, inlinedAt: !1382, atomGroup: 216, atomRank: 1)
!1405 = !DILocation(line: 719, column: 22, scope: !1360, inlinedAt: !1382, atomGroup: 215, atomRank: 1)
!1406 = !DILocation(line: 720, column: 22, scope: !1360, inlinedAt: !1382)
!1407 = !DILocation(line: 720, column: 22, scope: !1360, inlinedAt: !1382, atomGroup: 214, atomRank: 1)
!1408 = !DILocation(line: 720, column: 11, scope: !1360, inlinedAt: !1382)
!1409 = !DILocation(line: 720, column: 17, scope: !1360, inlinedAt: !1382, atomGroup: 213, atomRank: 1)
!1410 = !DILocation(line: 721, column: 23, scope: !1360, inlinedAt: !1382, atomGroup: 212, atomRank: 1)
!1411 = !DILocation(line: 721, column: 11, scope: !1360, inlinedAt: !1382)
!1412 = !DILocation(line: 721, column: 18, scope: !1360, inlinedAt: !1382, atomGroup: 211, atomRank: 1)
!1413 = !DILocation(line: 722, column: 25, scope: !1360, inlinedAt: !1382)
!1414 = !DILocation(line: 722, column: 11, scope: !1360, inlinedAt: !1382)
!1415 = !DILocation(line: 722, column: 11, scope: !1360, inlinedAt: !1382, atomGroup: 210, atomRank: 1)
!1416 = !DILocation(line: 722, column: 10, scope: !1360, inlinedAt: !1382, atomGroup: 209, atomRank: 1)
!1417 = !DILocation(line: 723, column: 17, scope: !1360, inlinedAt: !1382)
!1418 = !DILocation(line: 723, column: 28, scope: !1360, inlinedAt: !1382, atomGroup: 208, atomRank: 1)
!1419 = !DILocation(line: 723, column: 11, scope: !1360, inlinedAt: !1382)
!1420 = !DILocation(line: 723, column: 15, scope: !1360, inlinedAt: !1382, atomGroup: 207, atomRank: 1)
!1421 = !DILocation(line: 420, column: 29, scope: !1233, atomGroup: 35, atomRank: 2)
!1422 = !DILocation(line: 420, column: 14, scope: !1233, atomGroup: 13, atomRank: 1)
!1423 = !DILocation(line: 420, column: 5, scope: !1217, atomGroup: 14, atomRank: 1)
!1424 = distinct !{!1424, !1425, !1426}
!1425 = !DILocation(line: 420, column: 5, scope: !1217)
!1426 = !DILocation(line: 448, column: 5, scope: !1217)
!1427 = !DILocation(line: 449, column: 1, scope: !1217, atomGroup: 37, atomRank: 1)
!1428 = !DILocation(line: 0, scope: !1269)
!1429 = !DILocation(line: 678, column: 76, scope: !1269)
!1430 = !DILocation(line: 678, column: 86, scope: !1269)
!1431 = !DILocation(line: 678, column: 75, scope: !1269)
!1432 = !DILocation(line: 678, column: 61, scope: !1269, atomGroup: 1, atomRank: 3)
!1433 = !DILocation(line: 678, column: 35, scope: !1269, atomGroup: 1, atomRank: 2)
!1434 = !DILocation(line: 680, column: 13, scope: !1283, atomGroup: 2, atomRank: 2)
!1435 = !DILocation(line: 680, column: 13, scope: !1283, atomGroup: 2, atomRank: 1)
!1436 = !DILocation(line: 683, column: 5, scope: !1269)
!1437 = !DILocation(line: 684, column: 5, scope: !1269, atomGroup: 4, atomRank: 1)
!1438 = !DILocation(line: 685, column: 1, scope: !1269, atomGroup: 5, atomRank: 1)
!1439 = !DISubprogram(name: "Port_Rand", scope: !186, file: !186, line: 34, type: !774, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1440 = !DILocation(line: 0, scope: !1360)
!1441 = !DILocation(line: 710, column: 50, scope: !1360, atomGroup: 1, atomRank: 3)
!1442 = !DILocation(line: 710, column: 44, scope: !1360, atomGroup: 1, atomRank: 2)
!1443 = !DILocation(line: 711, column: 47, scope: !1360, atomGroup: 2, atomRank: 3)
!1444 = !DILocation(line: 711, column: 41, scope: !1360, atomGroup: 2, atomRank: 2)
!1445 = !DILocation(line: 715, column: 16, scope: !1360, atomGroup: 3, atomRank: 1)
!1446 = !DILocation(line: 716, column: 33, scope: !1360)
!1447 = !DILocation(line: 716, column: 19, scope: !1360)
!1448 = !DILocation(line: 716, column: 38, scope: !1360)
!1449 = !DILocation(line: 716, column: 46, scope: !1360, atomGroup: 4, atomRank: 2)
!1450 = !DILocation(line: 716, column: 11, scope: !1360)
!1451 = !DILocation(line: 716, column: 17, scope: !1360, atomGroup: 4, atomRank: 1)
!1452 = !DILocation(line: 717, column: 47, scope: !1360)
!1453 = !DILocation(line: 717, column: 33, scope: !1360)
!1454 = !DILocation(line: 717, column: 52, scope: !1360)
!1455 = !DILocation(line: 717, column: 31, scope: !1360, atomGroup: 5, atomRank: 2)
!1456 = !DILocation(line: 717, column: 11, scope: !1360)
!1457 = !DILocation(line: 717, column: 17, scope: !1360, atomGroup: 5, atomRank: 1)
!1458 = !DILocation(line: 718, column: 24, scope: !1360)
!1459 = !DILocation(line: 718, column: 10, scope: !1360)
!1460 = !DILocation(line: 718, column: 10, scope: !1360, atomGroup: 6, atomRank: 3)
!1461 = !DILocation(line: 718, column: 9, scope: !1360, atomGroup: 6, atomRank: 2)
!1462 = !DILocation(line: 719, column: 22, scope: !1360)
!1463 = !DILocation(line: 719, column: 22, scope: !1360, atomGroup: 7, atomRank: 1)
!1464 = !DILocation(line: 720, column: 22, scope: !1360)
!1465 = !DILocation(line: 720, column: 22, scope: !1360, atomGroup: 8, atomRank: 2)
!1466 = !DILocation(line: 720, column: 11, scope: !1360)
!1467 = !DILocation(line: 720, column: 17, scope: !1360, atomGroup: 8, atomRank: 1)
!1468 = !DILocation(line: 721, column: 23, scope: !1360, atomGroup: 9, atomRank: 2)
!1469 = !DILocation(line: 721, column: 11, scope: !1360)
!1470 = !DILocation(line: 721, column: 18, scope: !1360, atomGroup: 9, atomRank: 1)
!1471 = !DILocation(line: 722, column: 25, scope: !1360)
!1472 = !DILocation(line: 722, column: 11, scope: !1360)
!1473 = !DILocation(line: 722, column: 11, scope: !1360, atomGroup: 10, atomRank: 3)
!1474 = !DILocation(line: 722, column: 10, scope: !1360, atomGroup: 10, atomRank: 2)
!1475 = !DILocation(line: 723, column: 17, scope: !1360)
!1476 = !DILocation(line: 723, column: 28, scope: !1360, atomGroup: 11, atomRank: 2)
!1477 = !DILocation(line: 723, column: 11, scope: !1360)
!1478 = !DILocation(line: 723, column: 15, scope: !1360, atomGroup: 11, atomRank: 1)
!1479 = !DILocation(line: 724, column: 1, scope: !1360, atomGroup: 12, atomRank: 1)
!1480 = distinct !DISubprogram(name: "EftRays_Term", scope: !186, file: !186, line: 452, type: !414, scopeLine: 452, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1481, keyInstructions: true)
!1481 = !{!1482, !1483, !1484}
!1482 = !DILocalVariable(name: "task", arg: 1, scope: !1480, file: !186, line: 452, type: !359)
!1483 = !DILocalVariable(name: "list", scope: !1480, file: !186, line: 453, type: !1229)
!1484 = !DILocalVariable(name: "ray", scope: !1480, file: !186, line: 454, type: !135)
!1485 = !DILocation(line: 0, scope: !1480)
!1486 = !DILocation(line: 453, column: 69, scope: !1480)
!1487 = !DILocation(line: 453, column: 76, scope: !1480, atomGroup: 1, atomRank: 2)
!1488 = !DILocation(line: 454, column: 74, scope: !1480)
!1489 = !DILocation(line: 454, column: 61, scope: !1480, atomGroup: 2, atomRank: 3)
!1490 = !DILocation(line: 456, column: 16, scope: !1480, atomGroup: 218, atomRank: 1)
!1491 = !DILocation(line: 456, column: 5, scope: !1480, atomGroup: 219, atomRank: 1)
!1492 = !DILocalVariable(name: "list", arg: 1, scope: !1493, file: !186, line: 688, type: !1185)
!1493 = distinct !DISubprogram(name: "EftRays_FreeRay", scope: !186, file: !186, line: 688, type: !1494, scopeLine: 688, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1496, keyInstructions: true)
!1494 = !DISubroutineType(types: !1495)
!1495 = !{!1272, !1185, !1272}
!1496 = !{!1492, !1497, !1498}
!1497 = !DILocalVariable(name: "ray", arg: 2, scope: !1493, file: !186, line: 688, type: !1272)
!1498 = !DILocalVariable(name: "next", scope: !1493, file: !186, line: 689, type: !135)
!1499 = !DILocation(line: 0, scope: !1493, inlinedAt: !1500)
!1500 = distinct !DILocation(line: 457, column: 15, scope: !1501)
!1501 = distinct !DILexicalBlock(scope: !1480, file: !186, line: 456, column: 22)
!1502 = !DILocation(line: 691, column: 13, scope: !1503, inlinedAt: !1500, atomGroup: 2, atomRank: 2)
!1503 = distinct !DILexicalBlock(scope: !1493, file: !186, line: 691, column: 9)
!1504 = !DILocation(line: 691, column: 13, scope: !1503, inlinedAt: !1500, atomGroup: 2, atomRank: 1)
!1505 = !DILocation(line: 692, column: 42, scope: !1506, inlinedAt: !1500, atomGroup: 3, atomRank: 3)
!1506 = distinct !DILexicalBlock(scope: !1503, file: !186, line: 691, column: 19)
!1507 = !DILocation(line: 692, column: 16, scope: !1506, inlinedAt: !1500, atomGroup: 3, atomRank: 2)
!1508 = !DILocation(line: 693, column: 9, scope: !1506, inlinedAt: !1500)
!1509 = !DILocation(line: 694, column: 24, scope: !1506, inlinedAt: !1500)
!1510 = !DILocation(line: 694, column: 34, scope: !1506, inlinedAt: !1500)
!1511 = !DILocation(line: 694, column: 23, scope: !1506, inlinedAt: !1500)
!1512 = !DILocation(line: 694, column: 9, scope: !1506, inlinedAt: !1500)
!1513 = !DILocation(line: 456, column: 16, scope: !1480, atomGroup: 3, atomRank: 1)
!1514 = !DILocation(line: 456, column: 5, scope: !1480, atomGroup: 4, atomRank: 1)
!1515 = distinct !{!1515, !1516, !1517}
!1516 = !DILocation(line: 456, column: 5, scope: !1480)
!1517 = !DILocation(line: 458, column: 5, scope: !1480)
!1518 = !DILocation(line: 459, column: 1, scope: !1480, atomGroup: 6, atomRank: 1)
!1519 = !DISubprogram(name: "List_GetHead", scope: !16, file: !16, line: 38, type: !1520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1520 = !DISubroutineType(types: !1521)
!1521 = !{!1189, !1185}
!1522 = !DILocation(line: 0, scope: !1493)
!1523 = !DILocation(line: 691, column: 13, scope: !1503, atomGroup: 2, atomRank: 2)
!1524 = !DILocation(line: 691, column: 13, scope: !1503, atomGroup: 2, atomRank: 1)
!1525 = !DILocation(line: 692, column: 42, scope: !1506, atomGroup: 3, atomRank: 3)
!1526 = !DILocation(line: 692, column: 16, scope: !1506, atomGroup: 3, atomRank: 2)
!1527 = !DILocation(line: 693, column: 9, scope: !1506)
!1528 = !DILocation(line: 694, column: 24, scope: !1506)
!1529 = !DILocation(line: 694, column: 34, scope: !1506)
!1530 = !DILocation(line: 694, column: 23, scope: !1506)
!1531 = !DILocation(line: 694, column: 9, scope: !1506)
!1532 = !DILocation(line: 695, column: 5, scope: !1506)
!1533 = !DILocation(line: 696, column: 12, scope: !1493, atomGroup: 5, atomRank: 2)
!1534 = !DILocation(line: 696, column: 5, scope: !1493, atomGroup: 5, atomRank: 1)
!1535 = distinct !DISubprogram(name: "EftRays_Update", scope: !186, file: !186, line: 462, type: !414, scopeLine: 462, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1536, keyInstructions: true)
!1536 = !{!1537, !1538, !1539, !1540}
!1537 = !DILocalVariable(name: "task", arg: 1, scope: !1535, file: !186, line: 462, type: !359)
!1538 = !DILocalVariable(name: "alpha", scope: !1535, file: !186, line: 463, type: !58)
!1539 = !DILocalVariable(name: "w", scope: !1535, file: !186, line: 464, type: !6)
!1540 = !DILocalVariable(name: "arg", scope: !1535, file: !186, line: 465, type: !1541)
!1541 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 32)
!1542 = !DILocation(line: 0, scope: !1535)
!1543 = !DILocation(line: 464, column: 40, scope: !1535)
!1544 = !DILocation(line: 464, column: 40, scope: !1535, atomGroup: 2, atomRank: 2)
!1545 = !DILocation(line: 465, column: 43, scope: !1535, atomGroup: 3, atomRank: 2)
!1546 = !DILocation(line: 467, column: 40, scope: !1547)
!1547 = distinct !DILexicalBlock(scope: !1535, file: !186, line: 467, column: 9)
!1548 = !DILocation(line: 467, column: 35, scope: !1547)
!1549 = !DILocation(line: 467, column: 50, scope: !1547)
!1550 = !DILocation(line: 467, column: 45, scope: !1547)
!1551 = !DILocation(line: 467, column: 10, scope: !1547)
!1552 = !DILocation(line: 467, column: 10, scope: !1547, atomGroup: 4, atomRank: 2)
!1553 = !DILocation(line: 467, column: 9, scope: !1547, atomGroup: 4, atomRank: 1)
!1554 = !DILocation(line: 496, column: 12, scope: !1555)
!1555 = distinct !DILexicalBlock(scope: !1535, file: !186, line: 496, column: 9)
!1556 = !DILocation(line: 468, column: 16, scope: !1557)
!1557 = distinct !DILexicalBlock(scope: !1558, file: !186, line: 468, column: 13)
!1558 = distinct !DILexicalBlock(scope: !1547, file: !186, line: 467, column: 57)
!1559 = !DILocation(line: 468, column: 22, scope: !1557, atomGroup: 5, atomRank: 2)
!1560 = !DILocation(line: 468, column: 22, scope: !1557, atomGroup: 5, atomRank: 1)
!1561 = !DILocation(line: 469, column: 26, scope: !1562)
!1562 = distinct !DILexicalBlock(scope: !1557, file: !186, line: 468, column: 33)
!1563 = !DILocation(line: 469, column: 13, scope: !1562)
!1564 = !DILocation(line: 470, column: 20, scope: !1565)
!1565 = distinct !DILexicalBlock(scope: !1562, file: !186, line: 470, column: 17)
!1566 = !DILocation(line: 470, column: 26, scope: !1565)
!1567 = !DILocation(line: 470, column: 26, scope: !1565, atomGroup: 6, atomRank: 2)
!1568 = !DILocation(line: 470, column: 26, scope: !1565, atomGroup: 6, atomRank: 1)
!1569 = !DILocation(line: 471, column: 20, scope: !1570)
!1570 = distinct !DILexicalBlock(scope: !1565, file: !186, line: 470, column: 34)
!1571 = !DILocation(line: 471, column: 25, scope: !1570)
!1572 = !DILocation(line: 471, column: 25, scope: !1570, atomGroup: 7, atomRank: 2)
!1573 = !DILocation(line: 471, column: 25, scope: !1570, atomGroup: 7, atomRank: 1)
!1574 = !DILocation(line: 472, column: 29, scope: !1575, atomGroup: 8, atomRank: 2)
!1575 = distinct !DILexicalBlock(scope: !1570, file: !186, line: 472, column: 21)
!1576 = !DILocation(line: 472, column: 29, scope: !1575, atomGroup: 8, atomRank: 1)
!1577 = !DILocation(line: 473, column: 30, scope: !1578, atomGroup: 9, atomRank: 2)
!1578 = distinct !DILexicalBlock(scope: !1575, file: !186, line: 472, column: 40)
!1579 = !DILocation(line: 473, column: 30, scope: !1578, atomGroup: 9, atomRank: 1)
!1580 = !DILocation(line: 474, column: 17, scope: !1578)
!1581 = !DILocation(line: 477, column: 22, scope: !1582, atomGroup: 10, atomRank: 2)
!1582 = distinct !DILexicalBlock(scope: !1557, file: !186, line: 476, column: 16)
!1583 = !DILocation(line: 477, column: 22, scope: !1582, atomGroup: 10, atomRank: 1)
!1584 = !DILocation(line: 479, column: 16, scope: !1585)
!1585 = distinct !DILexicalBlock(scope: !1558, file: !186, line: 479, column: 13)
!1586 = !DILocation(line: 479, column: 22, scope: !1585)
!1587 = !DILocation(line: 479, column: 22, scope: !1585, atomGroup: 11, atomRank: 2)
!1588 = !DILocation(line: 479, column: 22, scope: !1585, atomGroup: 11, atomRank: 1)
!1589 = !DILocation(line: 480, column: 29, scope: !1590)
!1590 = distinct !DILexicalBlock(scope: !1591, file: !186, line: 480, column: 17)
!1591 = distinct !DILexicalBlock(scope: !1585, file: !186, line: 479, column: 30)
!1592 = !DILocation(line: 480, column: 24, scope: !1590, atomGroup: 12, atomRank: 2)
!1593 = !DILocation(line: 480, column: 24, scope: !1590, atomGroup: 12, atomRank: 1)
!1594 = !DILocation(line: 481, column: 25, scope: !1595, atomGroup: 13, atomRank: 2)
!1595 = distinct !DILexicalBlock(scope: !1590, file: !186, line: 480, column: 35)
!1596 = !DILocation(line: 481, column: 25, scope: !1595, atomGroup: 13, atomRank: 1)
!1597 = !DILocation(line: 482, column: 13, scope: !1595)
!1598 = !DILocation(line: 483, column: 33, scope: !1599)
!1599 = distinct !DILexicalBlock(scope: !1600, file: !186, line: 483, column: 21)
!1600 = distinct !DILexicalBlock(scope: !1590, file: !186, line: 482, column: 20)
!1601 = !DILocation(line: 483, column: 28, scope: !1599, atomGroup: 14, atomRank: 2)
!1602 = !DILocation(line: 0, scope: !1600)
!1603 = !DILocation(line: 483, column: 28, scope: !1599, atomGroup: 14, atomRank: 1)
!1604 = !DILocation(line: 484, column: 37, scope: !1605, atomGroup: 15, atomRank: 2)
!1605 = distinct !DILexicalBlock(scope: !1599, file: !186, line: 483, column: 43)
!1606 = !DILocation(line: 485, column: 29, scope: !1605, atomGroup: 16, atomRank: 2)
!1607 = !DILocation(line: 485, column: 29, scope: !1605, atomGroup: 16, atomRank: 1)
!1608 = !DILocation(line: 486, column: 17, scope: !1605)
!1609 = !DILocation(line: 487, column: 24, scope: !1610)
!1610 = distinct !DILexicalBlock(scope: !1600, file: !186, line: 487, column: 21)
!1611 = !DILocation(line: 487, column: 29, scope: !1610, atomGroup: 17, atomRank: 2)
!1612 = !DILocation(line: 487, column: 29, scope: !1610, atomGroup: 17, atomRank: 1)
!1613 = !DILocation(line: 488, column: 30, scope: !1614)
!1614 = distinct !DILexicalBlock(scope: !1610, file: !186, line: 487, column: 40)
!1615 = !DILocation(line: 489, column: 30, scope: !1614, atomGroup: 19, atomRank: 2)
!1616 = !DILocation(line: 489, column: 30, scope: !1614, atomGroup: 19, atomRank: 1)
!1617 = !DILocation(line: 491, column: 17, scope: !1614)
!1618 = !DILocation(line: 492, column: 20, scope: !1600)
!1619 = !DILocation(line: 492, column: 26, scope: !1600, atomGroup: 21, atomRank: 1)
!1620 = !DILocation(line: 496, column: 18, scope: !1555)
!1621 = !DILocation(line: 496, column: 18, scope: !1555, atomGroup: 22, atomRank: 2)
!1622 = !DILocation(line: 496, column: 18, scope: !1555, atomGroup: 22, atomRank: 1)
!1623 = !DILocation(line: 497, column: 9, scope: !1624)
!1624 = distinct !DILexicalBlock(scope: !1555, file: !186, line: 496, column: 26)
!1625 = !DILocation(line: 498, column: 5, scope: !1624)
!1626 = !DILocation(line: 499, column: 39, scope: !1627)
!1627 = distinct !DILexicalBlock(scope: !1555, file: !186, line: 498, column: 12)
!1628 = !DILocation(line: 499, column: 34, scope: !1627)
!1629 = !DILocation(line: 499, column: 49, scope: !1627)
!1630 = !DILocation(line: 499, column: 44, scope: !1627)
!1631 = !DILocalVariable(name: "res", arg: 1, scope: !1632, file: !186, line: 700, type: !1635)
!1632 = distinct !DISubprogram(name: "EftRays_GetTex", scope: !186, file: !186, line: 700, type: !1633, scopeLine: 700, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1637, keyInstructions: true)
!1633 = !DISubroutineType(types: !1634)
!1634 = !{!3, !1635, !12}
!1635 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1636, size: 64)
!1636 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRaysTex", file: !8, line: 132, baseType: !105)
!1637 = !{!1631, !1638}
!1638 = !DILocalVariable(name: "n", arg: 2, scope: !1632, file: !186, line: 700, type: !12)
!1639 = !DILocation(line: 0, scope: !1632, inlinedAt: !1640)
!1640 = distinct !DILocation(line: 499, column: 19, scope: !1627)
!1641 = !DILocation(line: 701, column: 16, scope: !1642, inlinedAt: !1640)
!1642 = distinct !DILexicalBlock(scope: !1632, file: !186, line: 701, column: 9)
!1643 = !DILocation(line: 701, column: 30, scope: !1642, inlinedAt: !1640)
!1644 = !DILocation(line: 701, column: 24, scope: !1642, inlinedAt: !1640)
!1645 = !DILocation(line: 701, column: 24, scope: !1642, inlinedAt: !1640, atomGroup: 1, atomRank: 2)
!1646 = !DILocation(line: 701, column: 9, scope: !1642, inlinedAt: !1640, atomGroup: 1, atomRank: 1)
!1647 = !DILocation(line: 702, column: 46, scope: !1648, inlinedAt: !1640)
!1648 = distinct !DILexicalBlock(scope: !1642, file: !186, line: 701, column: 38)
!1649 = !DILocation(line: 702, column: 30, scope: !1648, inlinedAt: !1640, atomGroup: 2, atomRank: 2)
!1650 = !DILocation(line: 702, column: 28, scope: !1648, inlinedAt: !1640, atomGroup: 2, atomRank: 1)
!1651 = !DILocation(line: 703, column: 22, scope: !1648, inlinedAt: !1640)
!1652 = !DILocation(line: 703, column: 22, scope: !1648, inlinedAt: !1640, atomGroup: 3, atomRank: 2)
!1653 = !DILocation(line: 703, column: 22, scope: !1648, inlinedAt: !1640, atomGroup: 3, atomRank: 1)
!1654 = !DILocation(line: 704, column: 5, scope: !1648, inlinedAt: !1640)
!1655 = !DILocation(line: 705, column: 12, scope: !1632, inlinedAt: !1640)
!1656 = !DILocation(line: 705, column: 26, scope: !1632, inlinedAt: !1640, atomGroup: 4, atomRank: 2)
!1657 = !DILocation(line: 499, column: 12, scope: !1627)
!1658 = !DILocation(line: 499, column: 17, scope: !1627, atomGroup: 23, atomRank: 1)
!1659 = !DILocation(line: 501, column: 1, scope: !1535, atomGroup: 24, atomRank: 1)
!1660 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !186, file: !186, line: 61, type: !1661, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1661 = !DISubroutineType(types: !1662)
!1662 = !{!12, !12, !12}
!1663 = distinct !DISubprogram(name: "EftRays_Step", scope: !186, file: !186, line: 608, type: !1664, scopeLine: 608, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1667, keyInstructions: true)
!1664 = !DISubroutineType(types: !1665)
!1665 = !{null, !1666}
!1666 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!1667 = !{!1668, !1669, !1670, !1671, !1672, !1673}
!1668 = !DILocalVariable(name: "w", arg: 1, scope: !1663, file: !186, line: 608, type: !1666)
!1669 = !DILocalVariable(name: "t", scope: !1663, file: !186, line: 609, type: !58)
!1670 = !DILocalVariable(name: "d", scope: !1663, file: !186, line: 610, type: !166)
!1671 = !DILocalVariable(name: "def", scope: !1663, file: !186, line: 611, type: !1226)
!1672 = !DILocalVariable(name: "ray", scope: !1663, file: !186, line: 612, type: !135)
!1673 = !DILocalVariable(name: "rd", scope: !1674, file: !186, line: 615, type: !1374)
!1674 = distinct !DILexicalBlock(scope: !1663, file: !186, line: 614, column: 22)
!1675 = !DILocation(line: 0, scope: !1663)
!1676 = !DILocation(line: 611, column: 46, scope: !1663)
!1677 = !DILocation(line: 611, column: 46, scope: !1663, atomGroup: 2, atomRank: 2)
!1678 = !DILocation(line: 612, column: 78, scope: !1663)
!1679 = !DILocation(line: 612, column: 61, scope: !1663, atomGroup: 3, atomRank: 3)
!1680 = !DILocation(line: 614, column: 16, scope: !1663, atomGroup: 184, atomRank: 1)
!1681 = !DILocation(line: 614, column: 5, scope: !1663, atomGroup: 185, atomRank: 1)
!1682 = !DILocation(line: 615, column: 60, scope: !1674)
!1683 = !DILocation(line: 615, column: 46, scope: !1674, atomGroup: 6, atomRank: 2)
!1684 = !DILocation(line: 0, scope: !1674)
!1685 = !DILocation(line: 617, column: 14, scope: !1674)
!1686 = !DILocation(line: 617, column: 19, scope: !1674)
!1687 = !DILocation(line: 617, column: 19, scope: !1674, atomGroup: 7, atomRank: 2)
!1688 = !DILocation(line: 617, column: 19, scope: !1674, atomGroup: 7, atomRank: 1)
!1689 = !DILocation(line: 618, column: 24, scope: !1690, atomGroup: 8, atomRank: 2)
!1690 = distinct !DILexicalBlock(scope: !1674, file: !186, line: 618, column: 13)
!1691 = !DILocation(line: 618, column: 24, scope: !1690, atomGroup: 8, atomRank: 1)
!1692 = !DILocation(line: 619, column: 24, scope: !1693, atomGroup: 9, atomRank: 1)
!1693 = distinct !DILexicalBlock(scope: !1690, file: !186, line: 618, column: 30)
!1694 = !DILocation(line: 620, column: 18, scope: !1693)
!1695 = !DILocation(line: 620, column: 24, scope: !1693)
!1696 = !DILocation(line: 620, column: 24, scope: !1693, atomGroup: 10, atomRank: 2)
!1697 = !DILocation(line: 620, column: 24, scope: !1693, atomGroup: 10, atomRank: 1)
!1698 = !DILocation(line: 622, column: 13, scope: !1699, atomGroup: 11, atomRank: 1)
!1699 = distinct !DILexicalBlock(scope: !1674, file: !186, line: 622, column: 13)
!1700 = !DILocation(line: 622, column: 20, scope: !1699)
!1701 = !DILocation(line: 622, column: 26, scope: !1699)
!1702 = !DILocation(line: 622, column: 26, scope: !1699, atomGroup: 11, atomRank: 2)
!1703 = !DILocation(line: 626, column: 18, scope: !1704)
!1704 = distinct !DILexicalBlock(scope: !1674, file: !186, line: 626, column: 13)
!1705 = !DILocation(line: 626, column: 24, scope: !1704)
!1706 = !DILocation(line: 626, column: 24, scope: !1704, atomGroup: 14, atomRank: 2)
!1707 = !DILocation(line: 626, column: 24, scope: !1704, atomGroup: 14, atomRank: 1)
!1708 = !DILocation(line: 627, column: 13, scope: !1709)
!1709 = distinct !DILexicalBlock(scope: !1704, file: !186, line: 626, column: 29)
!1710 = !DILocation(line: 629, column: 18, scope: !1711)
!1711 = distinct !DILexicalBlock(scope: !1674, file: !186, line: 629, column: 13)
!1712 = !DILocation(line: 628, column: 9, scope: !1709)
!1713 = !DILocation(line: 629, column: 24, scope: !1711)
!1714 = !DILocation(line: 629, column: 24, scope: !1711, atomGroup: 15, atomRank: 2)
!1715 = !DILocation(line: 629, column: 24, scope: !1711, atomGroup: 15, atomRank: 1)
!1716 = !DILocation(line: 630, column: 22, scope: !1717)
!1717 = distinct !DILexicalBlock(scope: !1718, file: !186, line: 630, column: 17)
!1718 = distinct !DILexicalBlock(scope: !1711, file: !186, line: 629, column: 29)
!1719 = !DILocation(line: 630, column: 17, scope: !1717, atomGroup: 16, atomRank: 2)
!1720 = !DILocation(line: 0, scope: !1717)
!1721 = !DILocation(line: 635, column: 22, scope: !1722)
!1722 = distinct !DILexicalBlock(scope: !1718, file: !186, line: 635, column: 17)
!1723 = !DILocation(line: 635, column: 37, scope: !1722)
!1724 = !DILocation(line: 635, column: 29, scope: !1722, atomGroup: 19, atomRank: 2)
!1725 = !DILocation(line: 635, column: 29, scope: !1722, atomGroup: 19, atomRank: 1)
!1726 = !DILocation(line: 636, column: 29, scope: !1727, atomGroup: 20, atomRank: 1)
!1727 = distinct !DILexicalBlock(scope: !1722, file: !186, line: 635, column: 48)
!1728 = !DILocation(line: 637, column: 33, scope: !1727)
!1729 = !DILocation(line: 637, column: 37, scope: !1727)
!1730 = !DILocation(line: 637, column: 49, scope: !1727)
!1731 = !DILocation(line: 637, column: 59, scope: !1727)
!1732 = !DILocation(line: 637, column: 54, scope: !1727)
!1733 = !DILocation(line: 637, column: 71, scope: !1727)
!1734 = !DILocation(line: 637, column: 51, scope: !1727)
!1735 = !DILocation(line: 637, column: 39, scope: !1727, atomGroup: 21, atomRank: 2)
!1736 = !DILocation(line: 637, column: 22, scope: !1727)
!1737 = !DILocation(line: 637, column: 27, scope: !1727, atomGroup: 21, atomRank: 1)
!1738 = !DILocation(line: 638, column: 37, scope: !1727)
!1739 = !DILocation(line: 638, column: 49, scope: !1727)
!1740 = !DILocation(line: 638, column: 59, scope: !1727)
!1741 = !DILocation(line: 638, column: 54, scope: !1727)
!1742 = !DILocation(line: 638, column: 71, scope: !1727)
!1743 = !DILocation(line: 638, column: 51, scope: !1727)
!1744 = !DILocation(line: 638, column: 39, scope: !1727, atomGroup: 22, atomRank: 2)
!1745 = !DILocation(line: 638, column: 22, scope: !1727)
!1746 = !DILocation(line: 638, column: 27, scope: !1727, atomGroup: 22, atomRank: 1)
!1747 = !DILocation(line: 639, column: 31, scope: !1727)
!1748 = !DILocation(line: 639, column: 31, scope: !1727, atomGroup: 23, atomRank: 2)
!1749 = !DILocation(line: 639, column: 31, scope: !1727, atomGroup: 23, atomRank: 1)
!1750 = !DILocation(line: 640, column: 13, scope: !1727)
!1751 = !DILocation(line: 640, column: 36, scope: !1752, atomGroup: 24, atomRank: 2)
!1752 = distinct !DILexicalBlock(scope: !1722, file: !186, line: 640, column: 24)
!1753 = !DILocation(line: 640, column: 36, scope: !1752, atomGroup: 24, atomRank: 1)
!1754 = !DILocation(line: 647, column: 42, scope: !1718)
!1755 = !DILocation(line: 641, column: 29, scope: !1756, atomGroup: 25, atomRank: 1)
!1756 = distinct !DILexicalBlock(scope: !1752, file: !186, line: 640, column: 47)
!1757 = !DILocation(line: 642, column: 33, scope: !1756)
!1758 = !DILocation(line: 642, column: 37, scope: !1756)
!1759 = !DILocation(line: 642, column: 49, scope: !1756)
!1760 = !DILocation(line: 642, column: 59, scope: !1756)
!1761 = !DILocation(line: 642, column: 54, scope: !1756)
!1762 = !DILocation(line: 642, column: 71, scope: !1756)
!1763 = !DILocation(line: 642, column: 51, scope: !1756)
!1764 = !DILocation(line: 642, column: 39, scope: !1756, atomGroup: 26, atomRank: 2)
!1765 = !DILocation(line: 642, column: 22, scope: !1756)
!1766 = !DILocation(line: 642, column: 27, scope: !1756, atomGroup: 26, atomRank: 1)
!1767 = !DILocation(line: 643, column: 37, scope: !1756)
!1768 = !DILocation(line: 643, column: 49, scope: !1756)
!1769 = !DILocation(line: 643, column: 59, scope: !1756)
!1770 = !DILocation(line: 643, column: 54, scope: !1756)
!1771 = !DILocation(line: 643, column: 71, scope: !1756)
!1772 = !DILocation(line: 643, column: 51, scope: !1756)
!1773 = !DILocation(line: 643, column: 39, scope: !1756, atomGroup: 27, atomRank: 2)
!1774 = !DILocation(line: 643, column: 22, scope: !1756)
!1775 = !DILocation(line: 643, column: 27, scope: !1756, atomGroup: 27, atomRank: 1)
!1776 = !DILocation(line: 644, column: 31, scope: !1756)
!1777 = !DILocation(line: 644, column: 31, scope: !1756, atomGroup: 28, atomRank: 2)
!1778 = !DILocation(line: 644, column: 31, scope: !1756, atomGroup: 28, atomRank: 1)
!1779 = !DILocation(line: 645, column: 13, scope: !1756)
!1780 = !DILocation(line: 646, column: 22, scope: !1718)
!1781 = !DILocation(line: 646, column: 36, scope: !1718)
!1782 = !DILocation(line: 646, column: 29, scope: !1718, atomGroup: 29, atomRank: 2)
!1783 = !DILocation(line: 647, column: 29, scope: !1718)
!1784 = !DILocation(line: 647, column: 47, scope: !1718)
!1785 = !DILocation(line: 647, column: 60, scope: !1718)
!1786 = !DILocation(line: 647, column: 34, scope: !1718, atomGroup: 30, atomRank: 2)
!1787 = !DILocation(line: 647, column: 18, scope: !1718)
!1788 = !DILocation(line: 647, column: 22, scope: !1718, atomGroup: 30, atomRank: 1)
!1789 = !DILocation(line: 649, column: 18, scope: !1790)
!1790 = distinct !DILexicalBlock(scope: !1674, file: !186, line: 649, column: 13)
!1791 = !DILocation(line: 648, column: 9, scope: !1718)
!1792 = !DILocation(line: 649, column: 24, scope: !1790)
!1793 = !DILocation(line: 649, column: 24, scope: !1790, atomGroup: 31, atomRank: 2)
!1794 = !DILocation(line: 649, column: 24, scope: !1790, atomGroup: 31, atomRank: 1)
!1795 = !DILocation(line: 650, column: 22, scope: !1796)
!1796 = distinct !DILexicalBlock(scope: !1797, file: !186, line: 650, column: 17)
!1797 = distinct !DILexicalBlock(scope: !1790, file: !186, line: 649, column: 29)
!1798 = !DILocation(line: 650, column: 17, scope: !1796, atomGroup: 32, atomRank: 2)
!1799 = !DILocation(line: 0, scope: !1796)
!1800 = !DILocation(line: 655, column: 22, scope: !1801)
!1801 = distinct !DILexicalBlock(scope: !1797, file: !186, line: 655, column: 17)
!1802 = !DILocation(line: 655, column: 37, scope: !1801)
!1803 = !DILocation(line: 655, column: 29, scope: !1801, atomGroup: 35, atomRank: 2)
!1804 = !DILocation(line: 655, column: 29, scope: !1801, atomGroup: 35, atomRank: 1)
!1805 = !DILocation(line: 658, column: 36, scope: !1806, atomGroup: 38, atomRank: 2)
!1806 = distinct !DILexicalBlock(scope: !1801, file: !186, line: 658, column: 24)
!1807 = !DILocation(line: 658, column: 36, scope: !1806, atomGroup: 38, atomRank: 1)
!1808 = !DILocation(line: 0, scope: !1801)
!1809 = !DILocation(line: 662, column: 24, scope: !1797)
!1810 = !DILocation(line: 665, column: 22, scope: !1797)
!1811 = !DILocation(line: 662, column: 29, scope: !1797)
!1812 = !DILocation(line: 662, column: 37, scope: !1797)
!1813 = !DILocation(line: 662, column: 33, scope: !1797)
!1814 = !DILocation(line: 662, column: 31, scope: !1797, atomGroup: 41, atomRank: 2)
!1815 = !DILocation(line: 663, column: 29, scope: !1797)
!1816 = !DILocation(line: 663, column: 33, scope: !1797)
!1817 = !DILocation(line: 663, column: 31, scope: !1797, atomGroup: 42, atomRank: 2)
!1818 = !DILocation(line: 664, column: 29, scope: !1797)
!1819 = !DILocation(line: 664, column: 33, scope: !1797)
!1820 = !DILocation(line: 664, column: 31, scope: !1797, atomGroup: 43, atomRank: 2)
!1821 = !DILocation(line: 665, column: 29, scope: !1797, atomGroup: 44, atomRank: 2)
!1822 = !DILocation(line: 666, column: 46, scope: !1797)
!1823 = !DILocation(line: 666, column: 39, scope: !1797, atomGroup: 45, atomRank: 2)
!1824 = !DILocation(line: 666, column: 18, scope: !1797)
!1825 = !DILocation(line: 666, column: 25, scope: !1797, atomGroup: 45, atomRank: 1)
!1826 = !DILocation(line: 667, column: 27, scope: !1797)
!1827 = !DILocation(line: 667, column: 46, scope: !1797)
!1828 = !DILocation(line: 667, column: 39, scope: !1797, atomGroup: 46, atomRank: 2)
!1829 = !DILocation(line: 667, column: 13, scope: !1797)
!1830 = !DILocation(line: 667, column: 25, scope: !1797, atomGroup: 46, atomRank: 1)
!1831 = !DILocation(line: 668, column: 27, scope: !1797)
!1832 = !DILocation(line: 668, column: 46, scope: !1797)
!1833 = !DILocation(line: 668, column: 39, scope: !1797, atomGroup: 47, atomRank: 2)
!1834 = !DILocation(line: 668, column: 13, scope: !1797)
!1835 = !DILocation(line: 668, column: 25, scope: !1797, atomGroup: 47, atomRank: 1)
!1836 = !DILocation(line: 669, column: 9, scope: !1797)
!1837 = !DILocation(line: 670, column: 25, scope: !1674)
!1838 = !DILocation(line: 670, column: 14, scope: !1674)
!1839 = !DILocation(line: 670, column: 18, scope: !1674)
!1840 = !DILocation(line: 670, column: 18, scope: !1674, atomGroup: 48, atomRank: 2)
!1841 = !DILocation(line: 670, column: 18, scope: !1674, atomGroup: 48, atomRank: 1)
!1842 = !DILocation(line: 671, column: 20, scope: !1674, atomGroup: 49, atomRank: 2)
!1843 = !DILocation(line: 671, column: 18, scope: !1674, atomGroup: 49, atomRank: 1)
!1844 = !DILocation(line: 673, column: 5, scope: !1663)
!1845 = !DILocation(line: 614, column: 16, scope: !1663, atomGroup: 4, atomRank: 1)
!1846 = !DILocation(line: 614, column: 5, scope: !1663, atomGroup: 5, atomRank: 1)
!1847 = !DILocation(line: 674, column: 1, scope: !1663, atomGroup: 51, atomRank: 1)
!1848 = !DILocation(line: 0, scope: !1632)
!1849 = !DILocation(line: 701, column: 16, scope: !1642)
!1850 = !DILocation(line: 701, column: 30, scope: !1642)
!1851 = !DILocation(line: 701, column: 24, scope: !1642)
!1852 = !DILocation(line: 701, column: 24, scope: !1642, atomGroup: 1, atomRank: 2)
!1853 = !DILocation(line: 701, column: 9, scope: !1642, atomGroup: 1, atomRank: 1)
!1854 = !DILocation(line: 702, column: 46, scope: !1648)
!1855 = !DILocation(line: 702, column: 30, scope: !1648, atomGroup: 2, atomRank: 2)
!1856 = !DILocation(line: 702, column: 28, scope: !1648, atomGroup: 2, atomRank: 1)
!1857 = !DILocation(line: 703, column: 22, scope: !1648)
!1858 = !DILocation(line: 703, column: 22, scope: !1648, atomGroup: 3, atomRank: 2)
!1859 = !DILocation(line: 703, column: 22, scope: !1648, atomGroup: 3, atomRank: 1)
!1860 = !DILocation(line: 704, column: 5, scope: !1648)
!1861 = !DILocation(line: 705, column: 12, scope: !1632)
!1862 = !DILocation(line: 705, column: 26, scope: !1632, atomGroup: 4, atomRank: 2)
!1863 = !DILocation(line: 705, column: 5, scope: !1632, atomGroup: 4, atomRank: 1)
!1864 = distinct !DISubprogram(name: "EftRays_Reset", scope: !186, file: !186, line: 504, type: !414, scopeLine: 504, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1865, keyInstructions: true)
!1865 = !{!1866}
!1866 = !DILocalVariable(name: "task", arg: 1, scope: !1864, file: !186, line: 504, type: !359)
!1867 = !DILocation(line: 0, scope: !1864)
!1868 = !DILocation(line: 505, column: 5, scope: !1864)
!1869 = !DILocation(line: 506, column: 1, scope: !1864, atomGroup: 1, atomRank: 1)
!1870 = distinct !DISubprogram(name: "EftRays_Draw", scope: !186, file: !186, line: 509, type: !414, scopeLine: 509, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1871, keyInstructions: true)
!1871 = !{!1872, !1873, !1874, !1875}
!1872 = !DILocalVariable(name: "task", arg: 1, scope: !1870, file: !186, line: 509, type: !359)
!1873 = !DILocalVariable(name: "w", scope: !1870, file: !186, line: 510, type: !6)
!1874 = !DILocalVariable(name: "arg", scope: !1870, file: !186, line: 511, type: !1541)
!1875 = !DILocalVariable(name: "ray", scope: !1870, file: !186, line: 512, type: !135)
!1876 = !DILocation(line: 0, scope: !1870)
!1877 = !DILocation(line: 510, column: 40, scope: !1870)
!1878 = !DILocation(line: 510, column: 40, scope: !1870, atomGroup: 1, atomRank: 2)
!1879 = !DILocation(line: 511, column: 43, scope: !1870, atomGroup: 2, atomRank: 2)
!1880 = !DILocation(line: 514, column: 39, scope: !1881)
!1881 = distinct !DILexicalBlock(scope: !1870, file: !186, line: 514, column: 9)
!1882 = !DILocation(line: 514, column: 34, scope: !1881)
!1883 = !DILocation(line: 514, column: 49, scope: !1881)
!1884 = !DILocation(line: 514, column: 44, scope: !1881)
!1885 = !DILocation(line: 514, column: 10, scope: !1881)
!1886 = !DILocation(line: 514, column: 10, scope: !1881, atomGroup: 3, atomRank: 2)
!1887 = !DILocation(line: 514, column: 9, scope: !1881, atomGroup: 3, atomRank: 1)
!1888 = !DILocation(line: 515, column: 58, scope: !1889)
!1889 = distinct !DILexicalBlock(scope: !1881, file: !186, line: 514, column: 56)
!1890 = !DILocation(line: 515, column: 54, scope: !1889)
!1891 = !DILocation(line: 515, column: 41, scope: !1889, atomGroup: 4, atomRank: 3)
!1892 = !DILocation(line: 516, column: 9, scope: !1889)
!1893 = !DILocation(line: 517, column: 25, scope: !1889)
!1894 = !DILocation(line: 517, column: 38, scope: !1889)
!1895 = !DILocation(line: 517, column: 24, scope: !1889)
!1896 = !DILocation(line: 517, column: 9, scope: !1889)
!1897 = !DILocation(line: 0, scope: !1889)
!1898 = !DILocation(line: 518, column: 20, scope: !1899, atomGroup: 228, atomRank: 1)
!1899 = distinct !DILexicalBlock(scope: !1889, file: !186, line: 518, column: 9)
!1900 = !DILocation(line: 518, column: 9, scope: !1889, atomGroup: 229, atomRank: 1)
!1901 = !DILocation(line: 519, column: 22, scope: !1902)
!1902 = distinct !DILexicalBlock(scope: !1903, file: !186, line: 519, column: 17)
!1903 = distinct !DILexicalBlock(scope: !1899, file: !186, line: 518, column: 84)
!1904 = !DILocation(line: 519, column: 28, scope: !1902)
!1905 = !DILocation(line: 519, column: 28, scope: !1902, atomGroup: 7, atomRank: 2)
!1906 = !DILocation(line: 519, column: 28, scope: !1902, atomGroup: 7, atomRank: 1)
!1907 = !DILocation(line: 520, column: 17, scope: !1908)
!1908 = distinct !DILexicalBlock(scope: !1902, file: !186, line: 519, column: 33)
!1909 = !DILocation(line: 521, column: 13, scope: !1908)
!1910 = !DILocation(line: 518, column: 58, scope: !1899, atomGroup: 8, atomRank: 3)
!1911 = !DILocation(line: 518, column: 20, scope: !1899, atomGroup: 5, atomRank: 1)
!1912 = !DILocation(line: 518, column: 9, scope: !1889, atomGroup: 6, atomRank: 1)
!1913 = distinct !{!1913, !1914, !1915}
!1914 = !DILocation(line: 518, column: 9, scope: !1889)
!1915 = !DILocation(line: 522, column: 9, scope: !1889)
!1916 = !DILocation(line: 523, column: 9, scope: !1889)
!1917 = !DILocation(line: 524, column: 5, scope: !1889)
!1918 = !DILocation(line: 525, column: 1, scope: !1870, atomGroup: 10, atomRank: 1)
!1919 = !DISubprogram(name: "BtlScene_IsEffectHidden", scope: !186, file: !186, line: 62, type: !1661, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1920 = !DISubprogram(name: "Vu0Cur_Push", scope: !186, file: !186, line: 45, type: !786, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1921 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !186, file: !186, line: 47, type: !1922, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1922 = !DISubroutineType(types: !1923)
!1923 = !{null, !1924}
!1924 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1925, size: 64)
!1925 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !74, line: 27, baseType: !1926)
!1926 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !74, line: 25, size: 512, elements: !1927)
!1927 = !{!1928}
!1928 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !1926, file: !74, line: 26, baseType: !1929, size: 512)
!1929 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 512, elements: !1930)
!1930 = !{!115, !115}
!1931 = distinct !DISubprogram(name: "EftRays_DrawRay", scope: !186, file: !186, line: 533, type: !1932, scopeLine: 533, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1934, keyInstructions: true)
!1932 = !DISubroutineType(types: !1933)
!1933 = !{null, !1666, !1272}
!1934 = !{!1935, !1936, !1937, !1938, !1939, !1941, !1942, !1943, !1948, !1949, !1950, !1951, !1952, !1953, !1954, !1956, !1957, !1958, !1959}
!1935 = !DILocalVariable(name: "w", arg: 1, scope: !1931, file: !186, line: 533, type: !1666)
!1936 = !DILocalVariable(name: "ray", arg: 2, scope: !1931, file: !186, line: 533, type: !1272)
!1937 = !DILocalVariable(name: "m", scope: !1931, file: !186, line: 534, type: !1925)
!1938 = !DILocalVariable(name: "cam", scope: !1931, file: !186, line: 535, type: !1925)
!1939 = !DILocalVariable(name: "out", scope: !1931, file: !186, line: 536, type: !1940)
!1940 = !DICompositeType(tag: DW_TAG_array_type, baseType: !73, size: 512, elements: !114)
!1941 = !DILocalVariable(name: "corner", scope: !1931, file: !186, line: 537, type: !1940)
!1942 = !DILocalVariable(name: "uv", scope: !1931, file: !186, line: 538, type: !1940)
!1943 = !DILocalVariable(name: "verts", scope: !1931, file: !186, line: 539, type: !1944)
!1944 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 3456, elements: !1945)
!1945 = !{!1946, !1947}
!1946 = !DISubrange(count: 9)
!1947 = !DISubrange(count: 48)
!1948 = !DILocalVariable(name: "p", scope: !1931, file: !186, line: 540, type: !73)
!1949 = !DILocalVariable(name: "q", scope: !1931, file: !186, line: 541, type: !73)
!1950 = !DILocalVariable(name: "scale", scope: !1931, file: !186, line: 542, type: !73)
!1951 = !DILocalVariable(name: "color", scope: !1931, file: !186, line: 543, type: !73)
!1952 = !DILocalVariable(name: "scr", scope: !1931, file: !186, line: 544, type: !1940)
!1953 = !DILocalVariable(name: "def", scope: !1931, file: !186, line: 545, type: !1226)
!1954 = !DILocalVariable(name: "pos", scope: !1931, file: !186, line: 546, type: !1955)
!1955 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 32)
!1956 = !DILocalVariable(name: "i", scope: !1931, file: !186, line: 547, type: !12)
!1957 = !DILocalVariable(name: "rect", scope: !1931, file: !186, line: 548, type: !1370)
!1958 = !DILocalVariable(name: "grow", scope: !1931, file: !186, line: 549, type: !58)
!1959 = !DILocalVariable(name: "ratio", scope: !1931, file: !186, line: 550, type: !58)
!1960 = distinct !DIAssignID()
!1961 = !DILocation(line: 0, scope: !1931)
!1962 = distinct !DIAssignID()
!1963 = distinct !DIAssignID()
!1964 = distinct !DIAssignID()
!1965 = distinct !DIAssignID()
!1966 = distinct !DIAssignID()
!1967 = distinct !DIAssignID()
!1968 = distinct !DIAssignID()
!1969 = distinct !DIAssignID()
!1970 = distinct !DIAssignID()
!1971 = distinct !DIAssignID()
!1972 = !DILocation(line: 534, column: 5, scope: !1931)
!1973 = !DILocation(line: 535, column: 5, scope: !1931)
!1974 = !DILocation(line: 536, column: 5, scope: !1931)
!1975 = !DILocation(line: 537, column: 5, scope: !1931)
!1976 = !DILocation(line: 538, column: 5, scope: !1931)
!1977 = !DILocation(line: 539, column: 5, scope: !1931)
!1978 = !DILocation(line: 540, column: 5, scope: !1931)
!1979 = !DILocation(line: 541, column: 5, scope: !1931)
!1980 = !DILocation(line: 542, column: 5, scope: !1931)
!1981 = !DILocation(line: 543, column: 5, scope: !1931)
!1982 = !DILocation(line: 544, column: 5, scope: !1931)
!1983 = !DILocation(line: 548, column: 47, scope: !1931, atomGroup: 2, atomRank: 3)
!1984 = !DILocation(line: 548, column: 41, scope: !1931, atomGroup: 2, atomRank: 2)
!1985 = !DILocation(line: 552, column: 18, scope: !1931)
!1986 = !DILocation(line: 552, column: 18, scope: !1931, atomGroup: 3, atomRank: 2)
!1987 = !DILocation(line: 553, column: 5, scope: !1931)
!1988 = !DILocation(line: 554, column: 15, scope: !1931)
!1989 = !DILocation(line: 554, column: 5, scope: !1931)
!1990 = !DILocation(line: 555, column: 15, scope: !1931)
!1991 = !DILocation(line: 555, column: 5, scope: !1931)
!1992 = !DILocation(line: 556, column: 15, scope: !1931)
!1993 = !DILocation(line: 556, column: 5, scope: !1931)
!1994 = !DILocation(line: 557, column: 5, scope: !1931)
!1995 = !DILocation(line: 558, column: 15, scope: !1931)
!1996 = !DILocation(line: 558, column: 5, scope: !1931)
!1997 = !DILocation(line: 559, column: 15, scope: !1931)
!1998 = !DILocation(line: 559, column: 5, scope: !1931)
!1999 = !DILocation(line: 560, column: 15, scope: !1931)
!2000 = !DILocation(line: 560, column: 5, scope: !1931)
!2001 = !DILocation(line: 561, column: 5, scope: !1931)
!2002 = !DILocation(line: 562, column: 5, scope: !1931)
!2003 = !DILocation(line: 563, column: 15, scope: !1931, atomGroup: 4, atomRank: 3)
!2004 = !DILocation(line: 564, column: 24, scope: !1931)
!2005 = !DILocation(line: 564, column: 37, scope: !1931)
!2006 = !DILocation(line: 564, column: 23, scope: !1931)
!2007 = !DILocation(line: 564, column: 5, scope: !1931)
!2008 = !DILocation(line: 565, column: 5, scope: !1931)
!2009 = !DILocation(line: 565, column: 15, scope: !1931, atomGroup: 5, atomRank: 1)
!2010 = distinct !DIAssignID()
!2011 = !DILocation(line: 566, column: 5, scope: !1931)
!2012 = !DILocation(line: 566, column: 15, scope: !1931, atomGroup: 6, atomRank: 1)
!2013 = distinct !DIAssignID()
!2014 = !DILocation(line: 567, column: 5, scope: !1931)
!2015 = !DILocation(line: 567, column: 15, scope: !1931, atomGroup: 7, atomRank: 1)
!2016 = distinct !DIAssignID()
!2017 = !DILocation(line: 568, column: 5, scope: !1931)
!2018 = !DILocation(line: 569, column: 19, scope: !1931)
!2019 = !DILocation(line: 569, column: 34, scope: !1931)
!2020 = !DILocation(line: 569, column: 26, scope: !1931, atomGroup: 8, atomRank: 2)
!2021 = !DILocation(line: 570, column: 5, scope: !1931)
!2022 = !DILocation(line: 570, column: 17, scope: !1931, atomGroup: 9, atomRank: 1)
!2023 = distinct !DIAssignID()
!2024 = !DILocation(line: 571, column: 5, scope: !1931)
!2025 = !DILocation(line: 571, column: 17, scope: !1931, atomGroup: 10, atomRank: 1)
!2026 = distinct !DIAssignID()
!2027 = !DILocation(line: 572, column: 17, scope: !1931, atomGroup: 11, atomRank: 1)
!2028 = distinct !DIAssignID()
!2029 = !DILocation(line: 574, column: 5, scope: !1931, atomGroup: 223, atomRank: 1)
!2030 = !DILocation(line: 575, column: 24, scope: !2031)
!2031 = distinct !DILexicalBlock(scope: !2032, file: !186, line: 574, column: 24)
!2032 = distinct !DILexicalBlock(scope: !1931, file: !186, line: 574, column: 5)
!2033 = !DILocation(line: 575, column: 9, scope: !2031)
!2034 = !DILocation(line: 576, column: 9, scope: !2031)
!2035 = !DILocation(line: 577, column: 26, scope: !2031)
!2036 = !DILocation(line: 577, column: 39, scope: !2031)
!2037 = !DILocation(line: 577, column: 32, scope: !2031)
!2038 = !DILocation(line: 577, column: 43, scope: !2031)
!2039 = !DILocation(line: 577, column: 56, scope: !2031)
!2040 = !DILocation(line: 577, column: 51, scope: !2031, atomGroup: 15, atomRank: 2)
!2041 = !DILocation(line: 577, column: 17, scope: !2031, atomGroup: 15, atomRank: 1)
!2042 = distinct !DIAssignID()
!2043 = !DILocation(line: 578, column: 26, scope: !2031)
!2044 = !DILocation(line: 578, column: 33, scope: !2031)
!2045 = !DILocation(line: 578, column: 41, scope: !2031, atomGroup: 16, atomRank: 2)
!2046 = !DILocation(line: 578, column: 17, scope: !2031, atomGroup: 16, atomRank: 1)
!2047 = distinct !DIAssignID()
!2048 = !DILocation(line: 579, column: 42, scope: !2031, atomGroup: 17, atomRank: 2)
!2049 = !DILocation(line: 579, column: 17, scope: !2031, atomGroup: 17, atomRank: 1)
!2050 = distinct !DIAssignID()
!2051 = !DILocation(line: 580, column: 17, scope: !2031, atomGroup: 18, atomRank: 1)
!2052 = distinct !DIAssignID()
!2053 = !DILocation(line: 581, column: 9, scope: !2031)
!2054 = !DILocation(line: 582, column: 34, scope: !2031)
!2055 = !DILocation(line: 582, column: 9, scope: !2031)
!2056 = !DILocation(line: 583, column: 9, scope: !2031)
!2057 = !DILocation(line: 584, column: 22, scope: !2031)
!2058 = !DILocation(line: 584, column: 9, scope: !2031)
!2059 = !DILocation(line: 585, column: 9, scope: !2031)
!2060 = !DILocation(line: 586, column: 16, scope: !2031)
!2061 = !DILocation(line: 586, column: 18, scope: !2031, atomGroup: 19, atomRank: 1)
!2062 = !DILocation(line: 574, column: 20, scope: !2032, atomGroup: 20, atomRank: 2)
!2063 = !DILocation(line: 574, column: 14, scope: !2032, atomGroup: 13, atomRank: 1)
!2064 = !DILocation(line: 574, column: 5, scope: !1931, atomGroup: 14, atomRank: 1)
!2065 = distinct !{!2065, !2066, !2067}
!2066 = !DILocation(line: 574, column: 5, scope: !1931)
!2067 = !DILocation(line: 587, column: 5, scope: !1931)
!2068 = !DILocation(line: 588, column: 27, scope: !1931)
!2069 = !DILocation(line: 588, column: 15, scope: !1931)
!2070 = !DILocation(line: 588, column: 36, scope: !1931)
!2071 = !DILocation(line: 588, column: 31, scope: !1931)
!2072 = !DILocation(line: 588, column: 29, scope: !1931, atomGroup: 22, atomRank: 2)
!2073 = distinct !DIAssignID()
!2074 = !DILocation(line: 589, column: 27, scope: !1931)
!2075 = !DILocation(line: 589, column: 15, scope: !1931)
!2076 = !DILocation(line: 589, column: 31, scope: !1931)
!2077 = !DILocation(line: 589, column: 29, scope: !1931, atomGroup: 23, atomRank: 2)
!2078 = !DILocation(line: 589, column: 11, scope: !1931)
!2079 = distinct !DIAssignID()
!2080 = !DILocation(line: 590, column: 27, scope: !1931)
!2081 = !DILocation(line: 590, column: 15, scope: !1931)
!2082 = !DILocation(line: 590, column: 31, scope: !1931)
!2083 = !DILocation(line: 590, column: 29, scope: !1931, atomGroup: 24, atomRank: 2)
!2084 = !DILocation(line: 590, column: 11, scope: !1931)
!2085 = distinct !DIAssignID()
!2086 = !DILocation(line: 591, column: 27, scope: !1931)
!2087 = !DILocation(line: 591, column: 15, scope: !1931)
!2088 = !DILocation(line: 591, column: 34, scope: !1931)
!2089 = !DILocation(line: 591, column: 29, scope: !1931, atomGroup: 25, atomRank: 2)
!2090 = !DILocation(line: 591, column: 11, scope: !1931)
!2091 = distinct !DIAssignID()
!2092 = !DILocation(line: 592, column: 26, scope: !1931, atomGroup: 27, atomRank: 2)
!2093 = !DILocation(line: 592, column: 16, scope: !1931, atomGroup: 27, atomRank: 1)
!2094 = !DILocation(line: 592, column: 13, scope: !1931, atomGroup: 26, atomRank: 1)
!2095 = distinct !DIAssignID()
!2096 = !DILocation(line: 593, column: 26, scope: !1931, atomGroup: 30, atomRank: 2)
!2097 = !DILocation(line: 593, column: 16, scope: !1931, atomGroup: 30, atomRank: 1)
!2098 = !DILocation(line: 593, column: 13, scope: !1931, atomGroup: 29, atomRank: 1)
!2099 = distinct !DIAssignID()
!2100 = !DILocation(line: 594, column: 26, scope: !1931, atomGroup: 33, atomRank: 2)
!2101 = !DILocation(line: 594, column: 16, scope: !1931, atomGroup: 33, atomRank: 1)
!2102 = !DILocation(line: 594, column: 13, scope: !1931, atomGroup: 32, atomRank: 1)
!2103 = distinct !DIAssignID()
!2104 = !DILocation(line: 595, column: 26, scope: !1931, atomGroup: 36, atomRank: 2)
!2105 = !DILocation(line: 595, column: 16, scope: !1931, atomGroup: 36, atomRank: 1)
!2106 = !DILocation(line: 595, column: 13, scope: !1931, atomGroup: 35, atomRank: 1)
!2107 = distinct !DIAssignID()
!2108 = !DILocation(line: 596, column: 5, scope: !1931)
!2109 = !DILocation(line: 598, column: 9, scope: !2110)
!2110 = distinct !DILexicalBlock(scope: !2111, file: !186, line: 597, column: 29)
!2111 = distinct !DILexicalBlock(scope: !1931, file: !186, line: 597, column: 5)
!2112 = !DILocation(line: 599, column: 32, scope: !2110)
!2113 = !DILocation(line: 599, column: 9, scope: !2110)
!2114 = !DILocation(line: 600, column: 32, scope: !2110)
!2115 = !DILocation(line: 600, column: 9, scope: !2110)
!2116 = !DILocation(line: 601, column: 55, scope: !2110)
!2117 = !DILocation(line: 601, column: 41, scope: !2110)
!2118 = !DILocation(line: 601, column: 60, scope: !2110)
!2119 = !DILocation(line: 601, column: 82, scope: !2110)
!2120 = !DILocation(line: 601, column: 9, scope: !2110)
!2121 = !DILocation(line: 603, column: 1, scope: !1931)
!2122 = !DILocation(line: 603, column: 1, scope: !1931, atomGroup: 43, atomRank: 1)
!2123 = !DISubprogram(name: "List_GetNext", scope: !16, file: !16, line: 51, type: !2124, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2124 = !DISubroutineType(types: !2125)
!2125 = !{!1189, !1189}
!2126 = !DISubprogram(name: "Vu0Cur_Pop", scope: !186, file: !186, line: 46, type: !786, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2127 = !DISubprogram(name: "Vec4_Set", scope: !186, file: !186, line: 37, type: !2128, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2128 = !DISubroutineType(types: !2129)
!2129 = !{null, !331, !58, !58, !58, !58}
!2130 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !186, file: !186, line: 39, type: !1922, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2131 = !DISubprogram(name: "Mtx_InverseRT", scope: !186, file: !186, line: 42, type: !2132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2132 = !DISubroutineType(types: !2133)
!2133 = !{null, !1924, !1924}
!2134 = !DISubprogram(name: "Mtx_Mul", scope: !186, file: !186, line: 41, type: !2135, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2135 = !DISubroutineType(types: !2136)
!2136 = !{null, !1924, !1924, !1924}
!2137 = !DISubprogram(name: "Mtx_ScaleDiag", scope: !186, file: !186, line: 44, type: !2138, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2138 = !DISubroutineType(types: !2139)
!2139 = !{null, !1924, !1924, !331}
!2140 = !DISubprogram(name: "Mtx_RotateZ", scope: !186, file: !186, line: 43, type: !2141, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2141 = !DISubroutineType(types: !2142)
!2142 = !{null, !1924, !1924, !58}
!2143 = !DISubprogram(name: "Mtx_MulVec4", scope: !186, file: !186, line: 40, type: !2144, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2144 = !DISubroutineType(types: !2145)
!2145 = !{null, !331, !1924, !331}
!2146 = !DISubprogram(name: "Vec4_Add", scope: !186, file: !186, line: 38, type: !2147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2147 = !DISubroutineType(types: !2148)
!2148 = !{null, !331, !331, !331}
!2149 = !DISubprogram(name: "Vu0Cur_ProjectPoints", scope: !186, file: !186, line: 48, type: !2150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2150 = !DISubroutineType(types: !2151)
!2151 = !{!12, !331, !331, !12}
!2152 = !DISubprogram(name: "ClipVtx_Set", scope: !186, file: !186, line: 49, type: !2153, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2153 = !DISubroutineType(types: !2154)
!2154 = !{null, !331, !331, !331, !331}
!2155 = !DISubprogram(name: "EftGfx_DrawPolyAvgZFront", scope: !186, file: !186, line: 51, type: !2156, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2156 = !DISubroutineType(types: !2157)
!2157 = !{null, !331, !12, !12, !12, !12, !12, !3, !12}
!2158 = distinct !DISubprogram(name: "EftRays_LerpKey", scope: !186, file: !186, line: 729, type: !2159, scopeLine: 729, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2161, keyInstructions: true)
!2159 = !DISubroutineType(types: !2160)
!2160 = !{null, !1272, !1363}
!2161 = !{!2162, !2163, !2164, !2165, !2166, !2167, !2168, !2169, !2170, !2171, !2172, !2173}
!2162 = !DILocalVariable(name: "ray", arg: 1, scope: !2158, file: !186, line: 729, type: !1272)
!2163 = !DILocalVariable(name: "def", arg: 2, scope: !2158, file: !186, line: 729, type: !1363)
!2164 = !DILocalVariable(name: "anim", scope: !2158, file: !186, line: 730, type: !1368)
!2165 = !DILocalVariable(name: "rays", scope: !2158, file: !186, line: 731, type: !1374)
!2166 = !DILocalVariable(name: "rect", scope: !2158, file: !186, line: 732, type: !1370)
!2167 = !DILocalVariable(name: "d", scope: !2158, file: !186, line: 733, type: !58)
!2168 = !DILocalVariable(name: "di", scope: !2158, file: !186, line: 734, type: !12)
!2169 = !DILocalVariable(name: "a", scope: !2158, file: !186, line: 735, type: !1372)
!2170 = !DILocalVariable(name: "b", scope: !2158, file: !186, line: 736, type: !1372)
!2171 = !DILocalVariable(name: "ka", scope: !2158, file: !186, line: 737, type: !12)
!2172 = !DILocalVariable(name: "kb", scope: !2158, file: !186, line: 738, type: !12)
!2173 = !DILocalVariable(name: "t", scope: !2158, file: !186, line: 739, type: !58)
!2174 = !DILocation(line: 0, scope: !2158)
!2175 = !DILocation(line: 730, column: 50, scope: !2158, atomGroup: 1, atomRank: 3)
!2176 = !DILocation(line: 730, column: 44, scope: !2158, atomGroup: 1, atomRank: 2)
!2177 = !DILocation(line: 741, column: 16, scope: !2158)
!2178 = !DILocation(line: 741, column: 16, scope: !2158, atomGroup: 4, atomRank: 2)
!2179 = !DILocation(line: 741, column: 16, scope: !2158, atomGroup: 4, atomRank: 1)
!2180 = !DILocation(line: 742, column: 15, scope: !2181)
!2181 = distinct !DILexicalBlock(scope: !2158, file: !186, line: 742, column: 9)
!2182 = !DILocation(line: 742, column: 21, scope: !2181, atomGroup: 5, atomRank: 2)
!2183 = !DILocation(line: 742, column: 21, scope: !2181, atomGroup: 5, atomRank: 1)
!2184 = !DILocation(line: 743, column: 20, scope: !2185, atomGroup: 6, atomRank: 1)
!2185 = distinct !DILexicalBlock(scope: !2181, file: !186, line: 742, column: 35)
!2186 = !DILocation(line: 744, column: 5, scope: !2185)
!2187 = !DILocation(line: 745, column: 15, scope: !2188)
!2188 = distinct !DILexicalBlock(scope: !2158, file: !186, line: 745, column: 9)
!2189 = !DILocation(line: 745, column: 28, scope: !2188)
!2190 = !DILocation(line: 745, column: 20, scope: !2188, atomGroup: 7, atomRank: 2)
!2191 = !DILocation(line: 745, column: 20, scope: !2188, atomGroup: 7, atomRank: 1)
!2192 = !DILocation(line: 746, column: 24, scope: !2193, atomGroup: 8, atomRank: 2)
!2193 = distinct !DILexicalBlock(scope: !2188, file: !186, line: 745, column: 35)
!2194 = !DILocation(line: 749, column: 5, scope: !2193)
!2195 = !DILocation(line: 751, column: 24, scope: !2196, atomGroup: 12, atomRank: 2)
!2196 = distinct !DILexicalBlock(scope: !2188, file: !186, line: 749, column: 12)
!2197 = !DILocation(line: 753, column: 20, scope: !2196)
!2198 = !DILocation(line: 753, column: 26, scope: !2196)
!2199 = !DILocation(line: 753, column: 11, scope: !2196, atomGroup: 14, atomRank: 2)
!2200 = !DILocation(line: 0, scope: !2188)
!2201 = !DILocation(line: 732, column: 47, scope: !2158, atomGroup: 3, atomRank: 3)
!2202 = !DILocation(line: 732, column: 41, scope: !2158, atomGroup: 3, atomRank: 2)
!2203 = !DILocation(line: 731, column: 43, scope: !2158, atomGroup: 2, atomRank: 2)
!2204 = !DILocation(line: 755, column: 20, scope: !2158)
!2205 = !DILocation(line: 755, column: 10, scope: !2158)
!2206 = !DILocation(line: 755, column: 10, scope: !2158, atomGroup: 15, atomRank: 2)
!2207 = !DILocation(line: 756, column: 10, scope: !2158, atomGroup: 16, atomRank: 2)
!2208 = !DILocation(line: 757, column: 13, scope: !2158)
!2209 = !DILocation(line: 757, column: 19, scope: !2158)
!2210 = !DILocation(line: 757, column: 10, scope: !2158)
!2211 = !DILocation(line: 757, column: 26, scope: !2158)
!2212 = !DILocation(line: 757, column: 32, scope: !2158)
!2213 = !DILocation(line: 757, column: 23, scope: !2158)
!2214 = !DILocation(line: 757, column: 21, scope: !2158, atomGroup: 17, atomRank: 2)
!2215 = !DILocation(line: 758, column: 40, scope: !2158)
!2216 = !DILocation(line: 758, column: 48, scope: !2158)
!2217 = !DILocation(line: 758, column: 34, scope: !2158)
!2218 = !DILocation(line: 758, column: 21, scope: !2158, atomGroup: 18, atomRank: 2)
!2219 = !DILocation(line: 758, column: 19, scope: !2158, atomGroup: 18, atomRank: 1)
!2220 = !DILocation(line: 759, column: 19, scope: !2158)
!2221 = !DILocation(line: 759, column: 10, scope: !2158)
!2222 = !DILocation(line: 759, column: 32, scope: !2158)
!2223 = !DILocation(line: 759, column: 23, scope: !2158)
!2224 = !DILocation(line: 759, column: 21, scope: !2158, atomGroup: 19, atomRank: 2)
!2225 = !DILocation(line: 760, column: 40, scope: !2158)
!2226 = !DILocation(line: 760, column: 48, scope: !2158)
!2227 = !DILocation(line: 760, column: 34, scope: !2158)
!2228 = !DILocation(line: 760, column: 21, scope: !2158, atomGroup: 20, atomRank: 2)
!2229 = !DILocation(line: 760, column: 17, scope: !2158)
!2230 = !DILocation(line: 760, column: 19, scope: !2158, atomGroup: 20, atomRank: 1)
!2231 = !DILocation(line: 761, column: 19, scope: !2158)
!2232 = !DILocation(line: 761, column: 10, scope: !2158)
!2233 = !DILocation(line: 761, column: 32, scope: !2158)
!2234 = !DILocation(line: 761, column: 23, scope: !2158)
!2235 = !DILocation(line: 761, column: 21, scope: !2158, atomGroup: 21, atomRank: 2)
!2236 = !DILocation(line: 762, column: 40, scope: !2158)
!2237 = !DILocation(line: 762, column: 48, scope: !2158)
!2238 = !DILocation(line: 762, column: 34, scope: !2158)
!2239 = !DILocation(line: 762, column: 21, scope: !2158, atomGroup: 22, atomRank: 2)
!2240 = !DILocation(line: 762, column: 17, scope: !2158)
!2241 = !DILocation(line: 762, column: 19, scope: !2158, atomGroup: 22, atomRank: 1)
!2242 = !DILocation(line: 763, column: 12, scope: !2158)
!2243 = !DILocation(line: 763, column: 23, scope: !2158)
!2244 = !DILocation(line: 763, column: 18, scope: !2158, atomGroup: 23, atomRank: 2)
!2245 = !DILocation(line: 764, column: 32, scope: !2158)
!2246 = !DILocation(line: 764, column: 28, scope: !2158, atomGroup: 24, atomRank: 2)
!2247 = !DILocation(line: 764, column: 11, scope: !2158)
!2248 = !DILocation(line: 764, column: 17, scope: !2158, atomGroup: 24, atomRank: 1)
!2249 = !DILocation(line: 765, column: 12, scope: !2158)
!2250 = !DILocation(line: 765, column: 24, scope: !2158)
!2251 = !DILocation(line: 765, column: 19, scope: !2158, atomGroup: 25, atomRank: 2)
!2252 = !DILocation(line: 766, column: 34, scope: !2158)
!2253 = !DILocation(line: 766, column: 30, scope: !2158, atomGroup: 26, atomRank: 2)
!2254 = !DILocation(line: 766, column: 11, scope: !2158)
!2255 = !DILocation(line: 766, column: 18, scope: !2158, atomGroup: 26, atomRank: 1)
!2256 = !DILocation(line: 767, column: 1, scope: !2158, atomGroup: 27, atomRank: 1)
!2257 = !DISubprogram(name: "EftMath_WrapAngle", scope: !186, file: !186, line: 50, type: !2258, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2258 = !DISubroutineType(types: !2259)
!2259 = !{!58, !58}
!2260 = !DISubprogram(name: "List_PopFront", scope: !16, file: !16, line: 48, type: !1520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2261 = !DISubprogram(name: "List_Remove", scope: !16, file: !16, line: 47, type: !2262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2262 = !DISubroutineType(types: !2263)
!2263 = !{!1189, !1185, !1189}
!2264 = !DISubprogram(name: "EftVram_AddTex", scope: !186, file: !186, line: 66, type: !329, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

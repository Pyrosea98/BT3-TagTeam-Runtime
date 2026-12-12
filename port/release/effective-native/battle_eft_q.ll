; ModuleID = '/src/src/battle/eft_q.c'
source_filename = "/src/src/battle/eft_q.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftFlashArg = type { %struct.EftQVec, float, float, float, i32, i32, [12 x i8] }
%struct.EftQVec = type { float, float, float, float }
%struct.Vec4 = type { float, float, float, float }
%struct.EftQTex = type { i64, i64 }
%struct.EftQEmitGroup = type { i32, [12 x i8] }
%struct.EftCharEntry = type { i32, i32, [10 x i32] }
%struct.EftRushBurstArg = type { %struct.EftQVec, i32, i32, float, i32 }
%struct.EftTrail = type { i32, i32, i8, float, float, float, float, float, float, i32, i32, i32, i32, [12 x i8], %struct.Vec4, %struct.Vec4, %struct.Vec4, [20 x %struct.Vec4], i32, i32, i32, i32, [4 x %struct.EftQTex], [4 x i64] }
%struct.EftQVert = type { [48 x i8] }
%struct.EftQScr = type { i32, i32, i32, i32 }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%struct.EftCharaFxArg = type { i32, float }

@gEftGlow = external local_unnamed_addr global i32, align 4
@gEftGlowCfg = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gEftGlowCfg2 = external local_unnamed_addr global i32, align 4
@gEftGlowList = external local_unnamed_addr global i32, align 4
@gEftGlowClass = external global [24 x i8], align 16
@gEftRushBurstClass = external global [24 x i8], align 16
@gEftChar = external local_unnamed_addr global i32, align 4
@gEftCharClass = external global [24 x i8], align 16
@D_002C3E00 = external global [24 x i8], align 16
@gEftKiBombMgrClass = external global [24 x i8], align 16
@gEftCharKindClass = external local_unnamed_addr global [11 x i32], align 16
@gEftCharNullClass = external global [24 x i8], align 16
@gEftFlash = external local_unnamed_addr global i32, align 4
@gEftFlashClass = external global [24 x i8], align 16
@__const.EftFlashMgr_Update.arg = private unnamed_addr constant %struct.EftFlashArg { %struct.EftQVec { float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 1.280000e+02 }, float 5.000000e-01, float 1.000000e+00, float 5.000000e-01, i32 -1, i32 0, [12 x i8] zeroinitializer }, align 16
@__const.EftFlash_Draw.clear = private unnamed_addr constant %struct.EftQVec { float 2.550000e+02, float 2.550000e+02, float 2.550000e+02, float 0.000000e+00 }, align 16
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtLast = external local_unnamed_addr global i32, align 4
@gEftTrail = external local_unnamed_addr global i32, align 4
@gEftTrailClass = external global [24 x i8], align 16
@gEftTrailOrigin = external global %struct.Vec4, align 4
@__const.EftTrail_Draw.uv = private unnamed_addr constant [4 x %struct.EftQVec] [%struct.EftQVec { float 1.000000e+00, float 0.000000e+00, float 1.000000e+00, float 1.000000e+00 }, %struct.EftQVec { float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00 }, %struct.EftQVec { float 0.000000e+00, float 0.000000e+00, float 1.000000e+00, float 1.000000e+00 }, %struct.EftQVec { float 0.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00 }], align 16
@gOtZ = external local_unnamed_addr global i32, align 4
@gEftCharaFxClass = external global [24 x i8], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_UpdateTextures(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !264 {
    #dbg_value(ptr %0, !270, !DIExpression(), !340)
  %2 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !341
    #dbg_value(ptr addrspace(271) %2, !271, !DIExpression(), !340)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 704, !dbg !342
    #dbg_value(ptr addrspace(271) %3, !326, !DIExpression(), !340)
  %4 = load i32, ptr %0, align 8, !dbg !343
  %5 = and i32 %4, 32, !dbg !344
  %6 = icmp eq i32 %5, 0, !dbg !345
  br i1 %6, label %35, label %7, !dbg !346

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 832, !dbg !347
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !348
  %10 = tail call i64 @EftVram_AddImage(ptr noundef %9, i32 noundef 1, i32 noundef 0) #12, !dbg !349
    #dbg_value(i64 %10, !331, !DIExpression(), !350)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !351
    #dbg_value(i32 poison, !330, !DIExpression(), !340)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 44
  %13 = load i32, ptr %12, align 4, !dbg !352
  %14 = icmp sgt i32 %13, 0, !dbg !353
  br i1 %14, label %15, label %47, !dbg !354

15:                                               ; preds = %7
  %16 = load i32, ptr %11, align 8, !dbg !355
    #dbg_value(i32 %16, !330, !DIExpression(), !340)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %18 = addrspacecast ptr %17 to ptr addrspace(271)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 672
  br label %20, !dbg !354

20:                                               ; preds = %15, %20
  %21 = phi i32 [ %16, %15 ], [ %30, %20 ]
    #dbg_value(i32 %21, !330, !DIExpression(), !340)
    #dbg_value(ptr addrspace(271) %18, !334, !DIExpression(), !356)
  %22 = getelementptr inbounds %struct.EftQTex, ptr addrspace(271) %3, i32 %21, !dbg !357
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !358
  %24 = tail call i64 @EftVram_AddClut(ptr noundef %23) #12, !dbg !359
  %25 = shl i64 %24, 37, !dbg !360
  %26 = or i64 %25, %10, !dbg !361
  %27 = load i32, ptr %11, align 8, !dbg !362
  %28 = sub nsw i32 %21, %27, !dbg !363
  %29 = getelementptr inbounds i64, ptr addrspace(271) %19, i32 %28, !dbg !364
  store i64 %26, ptr addrspace(271) %29, align 8, !dbg !365
  %30 = add nsw i32 %21, 1, !dbg !366
    #dbg_value(i32 %30, !330, !DIExpression(), !340)
  %31 = load i32, ptr %11, align 8, !dbg !367
  %32 = load i32, ptr %12, align 4, !dbg !352
  %33 = add nsw i32 %32, %31, !dbg !368
  %34 = icmp slt i32 %30, %33, !dbg !369
  br i1 %34, label %20, label %47, !dbg !370, !llvm.loop !371

35:                                               ; preds = %1
  %36 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !374
  %37 = tail call i64 @EftVram_AddImage(ptr noundef %36, i32 noundef 1, i32 noundef 0) #12, !dbg !376
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 672, !dbg !377
  store i64 %37, ptr %38, align 8, !dbg !378
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !379
  %40 = load i32, ptr %39, align 4, !dbg !379
  %41 = getelementptr inbounds %struct.EftQTex, ptr addrspace(271) %3, i32 %40, !dbg !380
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !381
  %43 = tail call i64 @EftVram_AddClut(ptr noundef %42) #12, !dbg !382
  %44 = shl i64 %43, 37, !dbg !383
  %45 = load i64, ptr %38, align 8, !dbg !384
  %46 = or i64 %45, %44, !dbg !385
  store i64 %46, ptr %38, align 8, !dbg !386
  br label %47

47:                                               ; preds = %20, %7, %35
  %48 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !387
    #dbg_value(ptr addrspace(271) %48, !271, !DIExpression(), !340)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1224, !dbg !388
    #dbg_value(ptr addrspace(271) %49, !328, !DIExpression(), !340)
  %50 = load i32, ptr addrspace(271) %49, align 8, !dbg !389
  %51 = icmp eq i32 %50, 0, !dbg !390
  br i1 %51, label %52, label %66, !dbg !391

52:                                               ; preds = %47
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1256, !dbg !392
    #dbg_value(ptr addrspace(271) %53, !337, !DIExpression(), !393)
    #dbg_value(i32 0, !330, !DIExpression(), !340)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1768
  %55 = load i32, ptr addrspace(271) %54, align 8, !dbg !394
  %56 = icmp sgt i32 %55, 0, !dbg !396
  br i1 %56, label %57, label %65, !dbg !397

57:                                               ; preds = %52, %57
  %58 = phi i32 [ %62, %57 ], [ 0, %52 ]
    #dbg_value(i32 %58, !330, !DIExpression(), !340)
  %59 = getelementptr inbounds nuw %struct.EftQTex, ptr addrspace(271) %53, i32 %58, !dbg !398
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !400
  %61 = tail call i64 @EftVram_AddTex(ptr noundef %60, i32 noundef 1, i32 noundef 0) #12, !dbg !401
  store i64 %61, ptr addrspace(271) %59, align 8, !dbg !402
  %62 = add nuw nsw i32 %58, 1, !dbg !403
    #dbg_value(i32 %62, !330, !DIExpression(), !340)
  %63 = load i32, ptr addrspace(271) %54, align 8, !dbg !394
  %64 = icmp slt i32 %62, %63, !dbg !404
  br i1 %64, label %57, label %65, !dbg !405, !llvm.loop !406

65:                                               ; preds = %57, %52
  store i32 1, ptr addrspace(271) %49, align 8, !dbg !409
  br label %66, !dbg !410

66:                                               ; preds = %65, %47
  ret void, !dbg !411
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !412 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !416 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !419 dso_local i64 @EftVram_AddTex(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_SetType(ptr noundef initializes((8, 12), (28, 40)) %0, i32 %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !420 {
    #dbg_value(ptr %0, !424, !DIExpression(), !436)
    #dbg_value(i32 poison, !425, !DIExpression(), !436)
    #dbg_value(i32 %2, !426, !DIExpression(), !436)
    #dbg_value(i32 %3, !427, !DIExpression(), !436)
    #dbg_value(i32 0, !428, !DIExpression(), !436)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !437
  store i32 %3, ptr %5, align 8, !dbg !438
  %6 = load i32, ptr %0, align 8, !dbg !439
  %7 = and i32 %6, -33, !dbg !440
  store i32 %7, ptr %0, align 8, !dbg !441
  %8 = add i32 %2, -11, !dbg !442
  %9 = icmp ult i32 %8, -3, !dbg !442
  br i1 %9, label %23, label %10, !dbg !444

10:                                               ; preds = %4
  %11 = or i32 %6, 32, !dbg !445
  store i32 %11, ptr %0, align 8, !dbg !447
    #dbg_value(i32 8, !426, !DIExpression(), !436)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !448
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !449
  store i32 8, ptr %13, align 8, !dbg !451
  store i32 2, ptr %12, align 4, !dbg !452
    #dbg_value(i32 0, !428, !DIExpression(), !436)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !453
  store i32 8, ptr %14, align 4, !dbg !454
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !455
  store i32 8, ptr %15, align 8, !dbg !456
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !457
    #dbg_value(i32 poison, !430, !DIExpression(), !436)
  store i32 2, ptr %16, align 4, !dbg !458
    #dbg_value(ptr %0, !460, !DIExpression(), !467)
    #dbg_value(i32 poison, !465, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !467)
    #dbg_value(i32 0, !466, !DIExpression(), !467)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 400, !dbg !469
  %18 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !469
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 2288, !dbg !471
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !473
  tail call void @Vec4_Scale(ptr noundef nonnull %17, ptr noundef %20, float noundef 0x3F70101000000000) #12, !dbg !474
  %21 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !475
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2288, !dbg !476
  br label %38, !dbg !477

23:                                               ; preds = %4
    #dbg_value(i32 0, !428, !DIExpression(), !436)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !453
  store i32 %2, ptr %24, align 4, !dbg !478
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !455
  store i32 %2, ptr %25, align 8, !dbg !479
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !457
    #dbg_value(i32 poison, !430, !DIExpression(), !436)
  store i32 1, ptr %26, align 4, !dbg !458
    #dbg_value(ptr %0, !460, !DIExpression(), !467)
    #dbg_value(i32 poison, !465, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !467)
    #dbg_value(i32 0, !466, !DIExpression(), !467)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 400, !dbg !469
  %28 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !469
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 1568, !dbg !480
  %30 = mul nsw i32 %2, 80, !dbg !482
  %31 = getelementptr inbounds i8, ptr addrspace(271) %29, i32 %30, !dbg !482
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !483
  tail call void @Vec4_Scale(ptr noundef nonnull %27, ptr noundef %32, float noundef 0x3F70101000000000) #12, !dbg !484
  %33 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !485
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1568, !dbg !486
  %35 = load i32, ptr %24, align 4, !dbg !487
  %36 = mul nsw i32 %35, 80, !dbg !485
  %37 = getelementptr inbounds i8, ptr addrspace(271) %34, i32 %36, !dbg !485
  br label %38

38:                                               ; preds = %10, %23
  %39 = phi ptr [ %24, %23 ], [ %14, %10 ]
  %40 = phi ptr addrspace(271) [ %37, %23 ], [ %22, %10 ]
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 416, !dbg !469
  %42 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !469
  tail call void @Vec4_Scale(ptr noundef nonnull %41, ptr noundef %42, float noundef 0x3F70101000000000) #12, !dbg !469
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 428, !dbg !469
  store float 0.000000e+00, ptr %43, align 4, !dbg !469
    #dbg_value(i32 0, !429, !DIExpression(), !436)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 608
    #dbg_value(i64 0, !429, !DIExpression(), !436)
  %45 = load i32, ptr %0, align 8, !dbg !488
  %46 = and i32 %45, 32, !dbg !489
  %47 = icmp eq i32 %46, 0, !dbg !490
  br i1 %47, label %51, label %48, !dbg !491

48:                                               ; preds = %38
  %49 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !492
  %50 = getelementptr i8, ptr addrspace(271) %49, i32 2304, !dbg !492
    #dbg_value(ptr %44, !494, !DIExpression(), !501)
    #dbg_value(ptr %59, !500, !DIExpression(), !501)
  br label %57, !dbg !503

51:                                               ; preds = %38
  %52 = load i32, ptr %39, align 4, !dbg !504
    #dbg_value(i32 0, !431, !DIExpression(), !506)
  %53 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !507
  %54 = getelementptr i8, ptr addrspace(271) %53, i32 1584, !dbg !507
  %55 = mul i32 %52, 80, !dbg !507
  %56 = getelementptr i8, ptr addrspace(271) %54, i32 %55, !dbg !507
    #dbg_value(ptr %44, !494, !DIExpression(), !508)
    #dbg_value(ptr %59, !500, !DIExpression(), !508)
  br label %57

57:                                               ; preds = %48, %51
  %58 = phi ptr addrspace(271) [ %50, %48 ], [ %56, %51 ]
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !510
  tail call void @Vec4_Scale(ptr noundef nonnull %44, ptr noundef %59, float noundef 0x3F70101000000000) #12, !dbg !511
    #dbg_value(i64 1, !429, !DIExpression(), !436)
  %60 = load i32, ptr %0, align 8, !dbg !488
  %61 = and i32 %60, 32, !dbg !489
  %62 = icmp eq i32 %61, 0, !dbg !512
  br i1 %62, label %66, label %63, !dbg !513

63:                                               ; preds = %57
  %64 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !492
  %65 = getelementptr i8, ptr addrspace(271) %64, i32 2320, !dbg !492
    #dbg_value(ptr %0, !494, !DIExpression(DW_OP_plus_uconst, 624, DW_OP_stack_value), !501)
    #dbg_value(ptr %78, !500, !DIExpression(), !501)
  br label %75, !dbg !503

66:                                               ; preds = %57
  %67 = load i32, ptr %39, align 4, !dbg !504
  %68 = icmp sgt i32 %67, 7, !dbg !514
  %69 = zext i1 %68 to i32
    #dbg_value(i32 %69, !431, !DIExpression(), !506)
  %70 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !507
  %71 = getelementptr i8, ptr addrspace(271) %70, i32 1584, !dbg !507
  %72 = mul i32 %67, 80, !dbg !507
  %73 = getelementptr i8, ptr addrspace(271) %71, i32 %72, !dbg !507
  %74 = getelementptr %struct.Vec4, ptr addrspace(271) %73, i32 %69, !dbg !507
    #dbg_value(ptr %0, !494, !DIExpression(DW_OP_plus_uconst, 624, DW_OP_stack_value), !508)
    #dbg_value(ptr %78, !500, !DIExpression(), !508)
  br label %75

75:                                               ; preds = %66, %63
  %76 = phi ptr addrspace(271) [ %74, %66 ], [ %65, %63 ]
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 624, !dbg !510
  %78 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !510
  tail call void @Vec4_Scale(ptr noundef nonnull %77, ptr noundef %78, float noundef 0x3F70101000000000) #12, !dbg !511
    #dbg_value(i64 2, !429, !DIExpression(), !436)
  %79 = load i32, ptr %0, align 8, !dbg !488
  %80 = and i32 %79, 32, !dbg !489
  %81 = icmp eq i32 %80, 0, !dbg !515
  br i1 %81, label %85, label %82, !dbg !516

82:                                               ; preds = %75
  %83 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !492
  %84 = getelementptr i8, ptr addrspace(271) %83, i32 2336, !dbg !492
    #dbg_value(ptr %0, !494, !DIExpression(DW_OP_plus_uconst, 640, DW_OP_stack_value), !501)
    #dbg_value(ptr %97, !500, !DIExpression(), !501)
  br label %94, !dbg !503

85:                                               ; preds = %75
  %86 = load i32, ptr %39, align 4, !dbg !504
  %87 = icmp slt i32 %86, 8, !dbg !517
  %88 = select i1 %87, i32 0, i32 2
    #dbg_value(i32 %88, !431, !DIExpression(), !506)
  %89 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !507
  %90 = getelementptr i8, ptr addrspace(271) %89, i32 1584, !dbg !507
  %91 = mul i32 %86, 80, !dbg !507
  %92 = getelementptr i8, ptr addrspace(271) %90, i32 %91, !dbg !507
  %93 = getelementptr %struct.Vec4, ptr addrspace(271) %92, i32 %88, !dbg !507
    #dbg_value(ptr %0, !494, !DIExpression(DW_OP_plus_uconst, 640, DW_OP_stack_value), !508)
    #dbg_value(ptr %97, !500, !DIExpression(), !508)
  br label %94

94:                                               ; preds = %85, %82
  %95 = phi ptr addrspace(271) [ %93, %85 ], [ %84, %82 ]
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 640, !dbg !510
  %97 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !510
  tail call void @Vec4_Scale(ptr noundef nonnull %96, ptr noundef %97, float noundef 0x3F70101000000000) #12, !dbg !511
    #dbg_value(i64 3, !429, !DIExpression(), !436)
  %98 = load i32, ptr %0, align 8, !dbg !488
  %99 = and i32 %98, 32, !dbg !489
  %100 = icmp eq i32 %99, 0, !dbg !518
  br i1 %100, label %104, label %101, !dbg !519

101:                                              ; preds = %94
  %102 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !492
  %103 = getelementptr i8, ptr addrspace(271) %102, i32 2352, !dbg !492
    #dbg_value(ptr %0, !494, !DIExpression(DW_OP_plus_uconst, 656, DW_OP_stack_value), !501)
    #dbg_value(ptr %116, !500, !DIExpression(), !501)
  br label %113, !dbg !503

104:                                              ; preds = %94
  %105 = load i32, ptr %39, align 4, !dbg !504
  %106 = icmp slt i32 %105, 8, !dbg !520
  %107 = select i1 %106, i32 0, i32 3
    #dbg_value(i32 %107, !431, !DIExpression(), !506)
  %108 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !507
  %109 = getelementptr i8, ptr addrspace(271) %108, i32 1584, !dbg !507
  %110 = mul i32 %105, 80, !dbg !507
  %111 = getelementptr i8, ptr addrspace(271) %109, i32 %110, !dbg !507
  %112 = getelementptr %struct.Vec4, ptr addrspace(271) %111, i32 %107, !dbg !507
    #dbg_value(ptr %0, !494, !DIExpression(DW_OP_plus_uconst, 656, DW_OP_stack_value), !508)
    #dbg_value(ptr %116, !500, !DIExpression(), !508)
  br label %113

113:                                              ; preds = %104, %101
  %114 = phi ptr addrspace(271) [ %112, %104 ], [ %103, %101 ]
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 656, !dbg !510
  %116 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !510
  tail call void @Vec4_Scale(ptr noundef nonnull %115, ptr noundef %116, float noundef 0x3F70101000000000) #12, !dbg !511
    #dbg_value(i64 4, !429, !DIExpression(), !436)
  ret void, !dbg !521
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_Setup(ptr noundef initializes((8, 12), (28, 40)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !522 {
    #dbg_value(ptr %0, !526, !DIExpression(), !530)
    #dbg_value(i32 %1, !527, !DIExpression(), !530)
  %3 = tail call i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef %1) #12, !dbg !531
    #dbg_value(i32 %3, !528, !DIExpression(), !530)
  %4 = tail call i32 @BtlCharApi_GetAuraType(i32 noundef %1) #12, !dbg !532
    #dbg_value(i32 %4, !529, !DIExpression(), !530)
  tail call void @EftGlow_SetType(ptr noundef %0, i32 poison, i32 noundef %4, i32 noundef %3) #13, !dbg !533
  %5 = tail call float @BtlCharApi_GetHeight(i32 noundef %1) #12, !dbg !534
  %6 = fdiv float %5, 0x4033599980000000, !dbg !535
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !536
  store float %6, ptr %7, align 8, !dbg !537
  ret void, !dbg !538
}

; Function Attrs: noimplicitfloat
declare !dbg !539 dso_local i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !542 dso_local i32 @BtlCharApi_GetAuraType(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !543 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlowTask_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !546 {
    #dbg_value(ptr %0, !552, !DIExpression(), !555)
    #dbg_value(ptr %1, !553, !DIExpression(), !555)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !556
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !557
    #dbg_value(ptr addrspace(271) %4, !554, !DIExpression(), !555)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !558
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 736) #12, !dbg !559
  %7 = load i32, ptr %1, align 4, !dbg !560
    #dbg_value(ptr %5, !526, !DIExpression(), !561)
    #dbg_value(i32 %7, !527, !DIExpression(), !561)
  %8 = tail call i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef %7) #12, !dbg !563
    #dbg_value(i32 %8, !528, !DIExpression(), !561)
  %9 = tail call i32 @BtlCharApi_GetAuraType(i32 noundef %7) #12, !dbg !564
    #dbg_value(i32 %9, !529, !DIExpression(), !561)
  tail call void @EftGlow_SetType(ptr noundef %5, i32 poison, i32 noundef %9, i32 noundef %8) #13, !dbg !565
  %10 = tail call float @BtlCharApi_GetHeight(i32 noundef %7) #12, !dbg !566
  %11 = fdiv float %10, 0x4033599980000000, !dbg !567
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 72, !dbg !568
  store float %11, ptr %12, align 8, !dbg !569
  tail call void @EftGlow_Begin(ptr noundef %5, ptr noundef nonnull %1) #12, !dbg !570
  %13 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !571
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !572
  %15 = load i32, ptr addrspace(271) %14, align 8, !dbg !573
  %16 = add nsw i32 %15, 1, !dbg !574
  store i32 %16, ptr addrspace(271) %14, align 8, !dbg !575
  ret void, !dbg !576
}

; Function Attrs: noimplicitfloat
declare !dbg !577 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !581 dso_local void @EftGlow_Begin(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlowTask_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !584 {
    #dbg_value(ptr %0, !588, !DIExpression(), !591)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !592
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !593
    #dbg_value(ptr addrspace(271) %3, !589, !DIExpression(), !591)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76, !dbg !594
    #dbg_value(ptr addrspace(271) %4, !590, !DIExpression(), !591)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !595
  tail call void @EftGlow_FreeParts(i32 noundef %5) #12, !dbg !596
  store i32 0, ptr addrspace(271) %3, align 8, !dbg !597
  %6 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !598
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !599
  %8 = load i32, ptr addrspace(271) %7, align 8, !dbg !600
  %9 = add nsw i32 %8, -1, !dbg !601
  store i32 %9, ptr addrspace(271) %7, align 8, !dbg !602
  %10 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !603
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1776, !dbg !604
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 8, !dbg !604
  %13 = load i32, ptr addrspace(271) %4, align 4, !dbg !605
  %14 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %12, i32 %13, !dbg !603
  store ptr addrspace(271) null, ptr addrspace(271) %14, align 4, !dbg !606
  ret void, !dbg !607
}

; Function Attrs: noimplicitfloat
declare !dbg !608 dso_local void @EftGlow_FreeParts(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlowTask_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !611 {
    #dbg_value(ptr %0, !613, !DIExpression(), !616)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !617
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !618
    #dbg_value(ptr addrspace(271) %3, !614, !DIExpression(), !616)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76, !dbg !619
    #dbg_value(ptr addrspace(271) %4, !615, !DIExpression(), !616)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !620
  %6 = tail call i32 @BtlCharApi_IsModelNew(i32 noundef %5) #12, !dbg !622
  %7 = icmp eq i32 %6, 0, !dbg !623
  br i1 %7, label %11, label %8, !dbg !624

8:                                                ; preds = %1
  %9 = load i32, ptr addrspace(271) %3, align 8, !dbg !625
  %10 = or i32 %9, 16, !dbg !627
  store i32 %10, ptr addrspace(271) %3, align 8, !dbg !628
  br label %11, !dbg !629

11:                                               ; preds = %8, %1
  %12 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !630
  %13 = load i32, ptr addrspace(271) %4, align 4, !dbg !631
    #dbg_value(ptr %12, !526, !DIExpression(), !632)
    #dbg_value(i32 %13, !527, !DIExpression(), !632)
  %14 = tail call i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef %13) #12, !dbg !634
    #dbg_value(i32 %14, !528, !DIExpression(), !632)
  %15 = tail call i32 @BtlCharApi_GetAuraType(i32 noundef %13) #12, !dbg !635
    #dbg_value(i32 %15, !529, !DIExpression(), !632)
  tail call void @EftGlow_SetType(ptr noundef %12, i32 poison, i32 noundef %15, i32 noundef %14) #13, !dbg !636
  %16 = tail call float @BtlCharApi_GetHeight(i32 noundef %13) #12, !dbg !637
  %17 = fdiv float %16, 0x4033599980000000, !dbg !638
  %18 = getelementptr inbounds nuw i8, ptr %12, i64 72, !dbg !639
  store float %17, ptr %18, align 8, !dbg !640
  %19 = load i32, ptr addrspace(271) %3, align 8, !dbg !641
  %20 = and i32 %19, -17, !dbg !642
  store i32 %20, ptr addrspace(271) %3, align 8, !dbg !643
  %21 = tail call ptr @Battle_GetWork() #12, !dbg !644
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 6640, !dbg !646
  %23 = load i64, ptr %22, align 8, !dbg !646
  %24 = and i64 %23, 256, !dbg !647
  %25 = icmp eq i64 %24, 0, !dbg !648
  br i1 %25, label %26, label %35, !dbg !649

26:                                               ; preds = %11
  %27 = load i32, ptr addrspace(271) %4, align 4, !dbg !650
  tail call void @EftGlow_Step(ptr noundef nonnull %12, i32 noundef %27) #12, !dbg !652
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !653
  %29 = load i32, ptr addrspace(271) %28, align 8, !dbg !654
  switch i32 %29, label %33 [
    i32 0, label %31
    i32 1, label %30
  ], !dbg !655

30:                                               ; preds = %26
  br label %31, !dbg !656

31:                                               ; preds = %26, %30
  %32 = phi i32 [ 2, %30 ], [ 1, %26 ]
  store i32 %32, ptr addrspace(271) %28, align 8, !dbg !658
  br label %33, !dbg !659

33:                                               ; preds = %31, %26
  %34 = load i32, ptr addrspace(271) %4, align 4, !dbg !659
  tail call void @EftGlow_StepParts(ptr noundef nonnull %12, i32 noundef %34) #12, !dbg !660
  br label %35, !dbg !661

35:                                               ; preds = %33, %11
  %36 = load i32, ptr addrspace(271) %3, align 8, !dbg !662
  %37 = and i32 %36, 4, !dbg !664
  %38 = icmp eq i32 %37, 0, !dbg !665
  br i1 %38, label %40, label %39, !dbg !666

39:                                               ; preds = %35
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !667
  br label %41, !dbg !669

40:                                               ; preds = %35
  tail call void @EftGlow_UpdateTextures(ptr noundef nonnull %12) #13, !dbg !670
  br label %41

41:                                               ; preds = %40, %39
  ret void, !dbg !672
}

; Function Attrs: noimplicitfloat
declare !dbg !673 dso_local i32 @BtlCharApi_IsModelNew(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !674 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !686 dso_local void @EftGlow_Step(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !687 dso_local void @EftGlow_StepParts(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !688 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlowTask_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !689 {
    #dbg_value(ptr %0, !691, !DIExpression(), !692)
  %2 = tail call ptr @Battle_GetWork() #12, !dbg !693
  ret void, !dbg !695
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlowTask_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !696 {
    #dbg_value(ptr %0, !698, !DIExpression(), !699)
  tail call void @BtlTask_SetDead(ptr noundef %0) #12, !dbg !700
  ret void, !dbg !701
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlowTask_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !702 {
    #dbg_value(ptr %0, !704, !DIExpression(), !708)
    #dbg_value(float 1.000000e+00, !705, !DIExpression(), !708)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !709
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !710
    #dbg_value(ptr addrspace(271) %3, !706, !DIExpression(), !708)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76, !dbg !711
    #dbg_value(ptr addrspace(271) %4, !707, !DIExpression(), !708)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !712
  %6 = tail call i32 @BtlCharApi_IsHidden(i32 noundef %5) #12, !dbg !714
  %7 = icmp eq i32 %6, 0, !dbg !715
  br i1 %7, label %8, label %24, !dbg !716

8:                                                ; preds = %1
  %9 = load i32, ptr addrspace(271) %4, align 4, !dbg !717
  %10 = tail call i32 @BtlScene_IsCharInView(i32 noundef %9) #12, !dbg !719
  %11 = icmp eq i32 %10, 0, !dbg !720
  br i1 %11, label %17, label %12, !dbg !721

12:                                               ; preds = %8
  %13 = load i32, ptr addrspace(271) %4, align 4, !dbg !722
  %14 = tail call i32 @BtlCharApi_ObjTestFlagBit21(i32 noundef %13) #12, !dbg !723
  %15 = icmp eq i32 %14, 0, !dbg !724
  %16 = select i1 %15, float 1.000000e+00, float 0x3FD3333320000000, !dbg !725
  br label %17, !dbg !725

17:                                               ; preds = %12, %8
  %18 = phi float [ 1.000000e+00, %8 ], [ %16, %12 ], !dbg !708
    #dbg_value(float %18, !705, !DIExpression(), !708)
  tail call void @Vu0Cur_Push() #12, !dbg !726
  %19 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !727
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 320, !dbg !728
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !729
  tail call void @Vu0Cur_LoadMtx(ptr noundef %21) #12, !dbg !730
  %22 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !731
  %23 = load i32, ptr addrspace(271) %4, align 4, !dbg !732
  tail call void @EftGlow_DrawParts(ptr noundef %22, i32 noundef %23, float noundef %18) #12, !dbg !733
  tail call void @Vu0Cur_Pop() #12, !dbg !734
  br label %24, !dbg !735

24:                                               ; preds = %1, %17
  ret void, !dbg !736
}

; Function Attrs: noimplicitfloat
declare !dbg !737 dso_local i32 @BtlCharApi_IsHidden(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !738 dso_local i32 @BtlScene_IsCharInView(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !739 dso_local i32 @BtlCharApi_ObjTestFlagBit21(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !740 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !743 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !753 dso_local void @EftGlow_DrawParts(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !756 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlowMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !757 {
    #dbg_value(ptr %0, !759, !DIExpression(), !770)
    #dbg_value(i64 1792, !761, !DIExpression(), !771)
  %2 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !772
    #dbg_value(i32 %2, !763, !DIExpression(), !771)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 1792) #12, !dbg !773
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !774
  store ptr addrspace(271) %4, ptr @gEftGlow, align 4, !dbg !775
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 1792) #12, !dbg !776
  %6 = tail call i32 @BtlScene_GetCharCount() #12, !dbg !777
  %7 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !778
  store i32 %6, ptr addrspace(271) %7, align 8, !dbg !779
  %8 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !780
  %9 = load i32, ptr addrspace(271) %8, align 8, !dbg !781
  %10 = mul nsw i32 %9, 70, !dbg !782
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !783
  store i32 %10, ptr addrspace(271) %11, align 4, !dbg !784
  %12 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !785
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !786
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !787
  %14 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !788
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !789
  store i32 0, ptr addrspace(271) %15, align 8, !dbg !790
  %16 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !791
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 20, !dbg !792
  store i32 0, ptr addrspace(271) %17, align 4, !dbg !793
  %18 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !794
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !795
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !795
  %21 = mul nsw i32 %20, 192, !dbg !796
    #dbg_value(i32 %21, !764, !DIExpression(), !797)
  %22 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !798
    #dbg_value(i32 %22, !766, !DIExpression(), !797)
  %23 = tail call ptr @BtlPool_Alloc(i32 noundef %22, i32 noundef %21) #12, !dbg !799
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !800
  %25 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !801
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !802
  store ptr addrspace(271) %24, ptr addrspace(271) %26, align 8, !dbg !803
  %27 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !804
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !805
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 8, !dbg !805
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !804
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !806
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !806
  %33 = mul nsw i32 %32, 192, !dbg !807
  %34 = tail call ptr @memset(ptr noundef %30, i32 noundef 0, i32 noundef %33) #12, !dbg !808
  %35 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !809
  %36 = load i32, ptr addrspace(271) %35, align 8, !dbg !810
  %37 = shl nsw i32 %36, 2, !dbg !811
    #dbg_value(i32 %37, !767, !DIExpression(), !812)
  %38 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !813
    #dbg_value(i32 %38, !769, !DIExpression(), !812)
  %39 = tail call ptr @BtlPool_Alloc(i32 noundef %38, i32 noundef %37) #12, !dbg !814
  %40 = addrspacecast ptr %39 to ptr addrspace(271), !dbg !815
  %41 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !816
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1776, !dbg !817
  store ptr addrspace(271) %40, ptr addrspace(271) %42, align 8, !dbg !818
  %43 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !819
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 1776, !dbg !820
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 8, !dbg !820
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !819
  %47 = load i32, ptr addrspace(271) %43, align 8, !dbg !821
  %48 = shl nsw i32 %47, 2, !dbg !822
  %49 = tail call ptr @memset(ptr noundef %46, i32 noundef 0, i32 noundef %48) #12, !dbg !823
  %50 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 9) #12, !dbg !824
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !825
  %52 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !826
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 696, !dbg !827
  store ptr addrspace(271) %51, ptr addrspace(271) %53, align 8, !dbg !828
  %54 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 8) #12, !dbg !829
  %55 = addrspacecast ptr %54 to ptr addrspace(271), !dbg !830
  %56 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !831
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 1248, !dbg !832
  store ptr addrspace(271) %55, ptr addrspace(271) %57, align 8, !dbg !833
    #dbg_value(i32 0, !760, !DIExpression(), !770)
  %58 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !834
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 704, !dbg !837
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !838
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 696, !dbg !839
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 8, !dbg !839
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !840
  tail call void @EftTexSet_Load32(ptr noundef %60, ptr noundef %63) #12, !dbg !841
    #dbg_value(i32 1, !760, !DIExpression(), !770)
  %64 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !834
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 1256, !dbg !837
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !838
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 1248, !dbg !839
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 8, !dbg !839
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !840
  tail call void @EftTexSet_Load32(ptr noundef %66, ptr noundef %69) #12, !dbg !841
    #dbg_value(i32 2, !760, !DIExpression(), !770)
  %70 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 7) #12, !dbg !842
  %71 = addrspacecast ptr %70 to ptr addrspace(271), !dbg !843
  %72 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !844
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 1780, !dbg !845
  store ptr addrspace(271) %71, ptr addrspace(271) %73, align 4, !dbg !846
  %74 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !847
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 1780, !dbg !848
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !849
  store ptr addrspace(271) %76, ptr @gEftGlowCfg, align 4, !dbg !850
  store ptr addrspace(271) %76, ptr @gEftGlowCfg2, align 4, !dbg !851
    #dbg_value(i32 0, !760, !DIExpression(), !770)
  %77 = load i32, ptr addrspace(271) %74, align 8, !dbg !852
  %78 = icmp sgt i32 %77, 0, !dbg !854
  br i1 %78, label %79, label %89, !dbg !855

79:                                               ; preds = %1, %79
  %80 = phi ptr addrspace(271) [ %86, %79 ], [ %74, %1 ]
  %81 = phi i32 [ %85, %79 ], [ 0, %1 ]
    #dbg_value(i32 %81, !760, !DIExpression(), !770)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 1776, !dbg !856
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 8, !dbg !856
  %84 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %83, i32 %81, !dbg !858
  store ptr addrspace(271) null, ptr addrspace(271) %84, align 4, !dbg !859
  %85 = add nuw nsw i32 %81, 1, !dbg !860
    #dbg_value(i32 %85, !760, !DIExpression(), !770)
  %86 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !861
  %87 = load i32, ptr addrspace(271) %86, align 8, !dbg !852
  %88 = icmp slt i32 %85, %87, !dbg !862
  br i1 %88, label %79, label %89, !dbg !863, !llvm.loop !864

89:                                               ; preds = %79, %1
  tail call void @EftGlow_BuildTables() #12, !dbg !867
  %90 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !868
  %91 = load i32, ptr addrspace(271) %90, align 8, !dbg !869
  %92 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef %91, i32 noundef 736) #12, !dbg !870
  %93 = addrspacecast ptr %92 to ptr addrspace(271), !dbg !871
  store ptr addrspace(271) %93, ptr @gEftGlowList, align 4, !dbg !872
  ret void, !dbg !873
}

; Function Attrs: noimplicitfloat
declare !dbg !874 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !877 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !880 dso_local i32 @BtlScene_GetCharCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !881 dso_local ptr @BtlScene_GetCommonEntry(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !884 dso_local void @EftTexSet_Load32(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !888 dso_local void @EftGlow_BuildTables() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !889 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlowMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !892 {
    #dbg_value(ptr %0, !894, !DIExpression(), !904)
  %2 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !905
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1776, !dbg !906
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !907
    #dbg_value(ptr addrspace(271) %4, !895, !DIExpression(), !908)
  %5 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !909
    #dbg_value(i32 %5, !897, !DIExpression(), !908)
  %6 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !910
  tail call void @BtlPool_Free(i32 noundef %5, ptr noundef %6) #12, !dbg !911
  %7 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !912
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !913
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !914
    #dbg_value(ptr addrspace(271) %9, !898, !DIExpression(), !915)
  %10 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !916
    #dbg_value(i32 %10, !900, !DIExpression(), !915)
  %11 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !917
  tail call void @BtlPool_Free(i32 noundef %10, ptr noundef %11) #12, !dbg !918
  %12 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !919
    #dbg_value(ptr addrspace(271) %12, !901, !DIExpression(), !920)
  %13 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !921
    #dbg_value(i32 %13, !903, !DIExpression(), !920)
  %14 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !922
  tail call void @BtlPool_Free(i32 noundef %13, ptr noundef %14) #12, !dbg !923
  store ptr addrspace(271) null, ptr @gEftGlow, align 4, !dbg !924
  ret void, !dbg !925
}

; Function Attrs: noimplicitfloat
declare !dbg !926 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftGlowMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !929 {
    #dbg_value(ptr %0, !931, !DIExpression(), !933)
    #dbg_value(i32 0, !932, !DIExpression(), !933)
    #dbg_value(i32 0, !932, !DIExpression(), !933)
  %2 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !934
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 672, !dbg !937
  store i32 0, ptr addrspace(271) %3, align 8, !dbg !938
    #dbg_value(i32 1, !932, !DIExpression(), !933)
  %4 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !934
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1224, !dbg !934
  store i32 0, ptr addrspace(271) %5, align 8, !dbg !939
    #dbg_value(i32 2, !932, !DIExpression(), !933)
  ret void, !dbg !940
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftGlow_Start(i32 noundef %0) local_unnamed_addr #0 !dbg !941 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !950
    #dbg_assign(i1 poison, !944, !DIExpression(), !950, ptr %2, !DIExpression(), !951)
    #dbg_value(i32 %0, !943, !DIExpression(), !951)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !952
  %3 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !953
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1776, !dbg !954
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !954
  %6 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %5, i32 %0, !dbg !953
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !953
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !955
  br i1 %8, label %9, label %20, !dbg !956

9:                                                ; preds = %1
  store i32 %0, ptr %2, align 16, !dbg !957, !DIAssignID !959
    #dbg_assign(i32 %0, !944, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !959, ptr %2, !DIExpression(), !951)
  %10 = load ptr addrspace(271), ptr @gEftGlowList, align 4, !dbg !960
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !960
  %12 = call ptr @BtlTaskList_AddTail(ptr noundef %11, ptr noundef nonnull @gEftGlowClass, ptr noundef nonnull %2) #12, !dbg !961
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !962
    #dbg_value(ptr addrspace(271) %13, !946, !DIExpression(), !951)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !963
  br i1 %14, label %26, label %15, !dbg !965

15:                                               ; preds = %9
  %16 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !966
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 1776, !dbg !967
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 8, !dbg !967
  %19 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %18, i32 %0, !dbg !966
  store ptr addrspace(271) %13, ptr addrspace(271) %19, align 4, !dbg !968
  br label %26, !dbg !969

20:                                               ; preds = %1
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 56, !dbg !970
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !971
    #dbg_value(ptr addrspace(271) %22, !947, !DIExpression(), !972)
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !973
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 76, !dbg !974
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !975
  tail call void @EftGlow_Begin(ptr noundef %23, ptr noundef %25) #12, !dbg !976
  br label %26

26:                                               ; preds = %15, %20, %9
  %27 = phi i32 [ 0, %9 ], [ 1, %20 ], [ 1, %15 ], !dbg !951
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !977
  ret i32 %27, !dbg !978
}

; Function Attrs: noimplicitfloat
declare !dbg !979 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftGlow_FadeOut(i32 noundef %0) local_unnamed_addr #4 !dbg !982 {
    #dbg_value(i32 %0, !984, !DIExpression(), !989)
  %2 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !990
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1776, !dbg !991
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !991
  %5 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %4, i32 %0, !dbg !990
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !992
    #dbg_value(ptr addrspace(271) %6, !985, !DIExpression(), !989)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !993
  br i1 %7, label %23, label %8, !dbg !994

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !995
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !996
    #dbg_value(ptr addrspace(271) %10, !986, !DIExpression(), !997)
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !998
  %12 = and i32 %11, 3, !dbg !1000
  %13 = icmp eq i32 %12, 1, !dbg !1000
  br i1 %13, label %14, label %23, !dbg !1000

14:                                               ; preds = %8
  %15 = or disjoint i32 %11, 2, !dbg !1001
  store i32 %15, ptr addrspace(271) %10, align 8, !dbg !1002
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 52, !dbg !1003
  store i32 2, ptr addrspace(271) %16, align 4, !dbg !1004
  %17 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1005
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 428, !dbg !1006
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !1007
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !1008
  store float %19, ptr addrspace(271) %20, align 8, !dbg !1009
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 60, !dbg !1010
  store float 1.000000e+00, ptr addrspace(271) %21, align 4, !dbg !1011
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !1012
  store i32 9, ptr addrspace(271) %22, align 4, !dbg !1013
  br label %23

23:                                               ; preds = %8, %1, %14
  %24 = phi i32 [ 1, %1 ], [ 1, %14 ], [ 0, %8 ], !dbg !989
  ret i32 %24, !dbg !1014
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftGlow_Kill(i32 noundef %0) local_unnamed_addr #4 !dbg !1015 {
    #dbg_value(i32 %0, !1017, !DIExpression(), !1022)
  %2 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !1023
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1776, !dbg !1024
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !1024
  %5 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %4, i32 %0, !dbg !1023
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1025
    #dbg_value(ptr addrspace(271) %6, !1018, !DIExpression(), !1022)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1026
  br i1 %7, label %16, label %8, !dbg !1027

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !1028
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1029
    #dbg_value(ptr addrspace(271) %10, !1019, !DIExpression(), !1030)
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !1031
  %12 = and i32 %11, 1, !dbg !1033
  %13 = icmp eq i32 %12, 0, !dbg !1034
  br i1 %13, label %16, label %14, !dbg !1035

14:                                               ; preds = %8
  %15 = or i32 %11, 4, !dbg !1036
  store i32 %15, ptr addrspace(271) %10, align 8, !dbg !1037
  br label %16

16:                                               ; preds = %1, %14, %8
  %17 = phi i32 [ 0, %8 ], [ 1, %14 ], [ 1, %1 ]
  ret i32 %17, !dbg !1038
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftGlow_Request(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1039 {
  %3 = alloca [4 x i32], align 16, !DIAssignID !1045
    #dbg_value(i32 %0, !1043, !DIExpression(), !1046)
    #dbg_value(i32 %1, !1044, !DIExpression(), !1046)
  %4 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !1047
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1049
  br i1 %5, label %66, label %6, !dbg !1050

6:                                                ; preds = %2
  switch i32 %1, label %66 [
    i32 0, label %7
    i32 1, label %31
    i32 2, label %52
  ], !dbg !1051

7:                                                ; preds = %6
    #dbg_assign(i1 poison, !944, !DIExpression(), !1045, ptr %3, !DIExpression(), !1052)
    #dbg_value(i32 %0, !943, !DIExpression(), !1052)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !1055
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1776, !dbg !1056
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !1056
  %10 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %9, i32 %0, !dbg !1057
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1057
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !1058
  br i1 %12, label %13, label %24, !dbg !1059

13:                                               ; preds = %7
  store i32 %0, ptr %3, align 16, !dbg !1060, !DIAssignID !1061
    #dbg_assign(i32 %0, !944, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1061, ptr %3, !DIExpression(), !1052)
  %14 = load ptr addrspace(271), ptr @gEftGlowList, align 4, !dbg !1062
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1062
  %16 = call ptr @BtlTaskList_AddTail(ptr noundef %15, ptr noundef nonnull @gEftGlowClass, ptr noundef nonnull %3) #12, !dbg !1063
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1064
    #dbg_value(ptr addrspace(271) %17, !946, !DIExpression(), !1052)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1065
  br i1 %18, label %30, label %19, !dbg !1066

19:                                               ; preds = %13
  %20 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !1067
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1776, !dbg !1068
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 8, !dbg !1068
  %23 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %22, i32 %0, !dbg !1067
  store ptr addrspace(271) %17, ptr addrspace(271) %23, align 4, !dbg !1069
  br label %30, !dbg !1070

24:                                               ; preds = %7
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 56, !dbg !1071
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !1072
    #dbg_value(ptr addrspace(271) %26, !947, !DIExpression(), !1073)
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1074
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 76, !dbg !1075
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1076
  tail call void @EftGlow_Begin(ptr noundef %27, ptr noundef %29) #12, !dbg !1077
  br label %30

30:                                               ; preds = %13, %19, %24
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !1078
  br label %66, !dbg !1079

31:                                               ; preds = %6
    #dbg_value(i32 %0, !984, !DIExpression(), !1080)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1776, !dbg !1082
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 8, !dbg !1082
  %34 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %33, i32 %0, !dbg !1083
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !1084
    #dbg_value(ptr addrspace(271) %35, !985, !DIExpression(), !1080)
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !1085
  br i1 %36, label %66, label %37, !dbg !1086

37:                                               ; preds = %31
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 56, !dbg !1087
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !1088
    #dbg_value(ptr addrspace(271) %39, !986, !DIExpression(), !1089)
  %40 = load i32, ptr addrspace(271) %39, align 8, !dbg !1090
  %41 = and i32 %40, 3, !dbg !1091
  %42 = icmp eq i32 %41, 1, !dbg !1091
  br i1 %42, label %43, label %66, !dbg !1091

43:                                               ; preds = %37
  %44 = or disjoint i32 %40, 2, !dbg !1092
  store i32 %44, ptr addrspace(271) %39, align 8, !dbg !1093
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 52, !dbg !1094
  store i32 2, ptr addrspace(271) %45, align 4, !dbg !1095
  %46 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1096
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 428, !dbg !1097
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !1098
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 56, !dbg !1099
  store float %48, ptr addrspace(271) %49, align 8, !dbg !1100
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 60, !dbg !1101
  store float 1.000000e+00, ptr addrspace(271) %50, align 4, !dbg !1102
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 20, !dbg !1103
  store i32 9, ptr addrspace(271) %51, align 4, !dbg !1104
  br label %66

52:                                               ; preds = %6
    #dbg_value(i32 %0, !1017, !DIExpression(), !1105)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1776, !dbg !1107
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 8, !dbg !1107
  %55 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %54, i32 %0, !dbg !1108
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !1109
    #dbg_value(ptr addrspace(271) %56, !1018, !DIExpression(), !1105)
  %57 = icmp eq ptr addrspace(271) %56, null, !dbg !1110
  br i1 %57, label %66, label %58, !dbg !1111

58:                                               ; preds = %52
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 56, !dbg !1112
  %60 = load ptr addrspace(271), ptr addrspace(271) %59, align 4, !dbg !1113
    #dbg_value(ptr addrspace(271) %60, !1019, !DIExpression(), !1114)
  %61 = load i32, ptr addrspace(271) %60, align 8, !dbg !1115
  %62 = and i32 %61, 1, !dbg !1116
  %63 = icmp eq i32 %62, 0, !dbg !1117
  br i1 %63, label %66, label %64, !dbg !1118

64:                                               ; preds = %58
  %65 = or i32 %61, 4, !dbg !1119
  store i32 %65, ptr addrspace(271) %60, align 8, !dbg !1120
  br label %66

66:                                               ; preds = %64, %58, %52, %43, %37, %31, %30, %6, %2
  %67 = phi i32 [ 0, %2 ], [ 1, %6 ], [ 1, %43 ], [ 1, %30 ], [ 1, %31 ], [ 1, %37 ], [ 1, %52 ], [ 1, %58 ], [ 1, %64 ], !dbg !1046
  ret i32 %67, !dbg !1121
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftGlow_IsActive(i32 noundef %0) local_unnamed_addr #5 !dbg !1122 {
    #dbg_value(i32 %0, !1124, !DIExpression(), !1127)
    #dbg_value(i32 1, !1125, !DIExpression(), !1127)
  %2 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !1128
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1130
  br i1 %3, label %15, label %4, !dbg !1131

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1776, !dbg !1132
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 8, !dbg !1132
  %7 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %6, i32 %0, !dbg !1133
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1134
    #dbg_value(ptr addrspace(271) %8, !1126, !DIExpression(), !1127)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1135
  br i1 %9, label %15, label %10, !dbg !1137

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !1138
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1138
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !1141
  %14 = and i32 %13, 1, !dbg !1142
    #dbg_value(i32 %14, !1125, !DIExpression(), !1127)
  br label %15, !dbg !1143

15:                                               ; preds = %4, %1, %10
  %16 = phi i32 [ 0, %1 ], [ %14, %10 ], [ 0, %4 ], !dbg !1127
  ret i32 %16, !dbg !1144
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGlow_ChangeType(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1145 {
    #dbg_value(i32 %0, !1149, !DIExpression(), !1152)
    #dbg_value(i32 %1, !1150, !DIExpression(), !1152)
    #dbg_value(i32 %2, !1151, !DIExpression(), !1152)
  %4 = icmp sgt i32 %0, 1, !dbg !1153
  %5 = load ptr addrspace(271), ptr @gEftGlow, align 4
  %6 = icmp eq ptr addrspace(271) %5, null
  %7 = select i1 %4, i1 true, i1 %6, !dbg !1155
  %8 = icmp slt i32 %1, 0
  %9 = or i1 %8, %7, !dbg !1155
  br i1 %9, label %20, label %10, !dbg !1155

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1776, !dbg !1156
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 8, !dbg !1156
  %13 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %12, i32 %0, !dbg !1159
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1159
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1160
  br i1 %15, label %20, label %16, !dbg !1161

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !1162
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !1162
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1163
  tail call void @EftGlow_SetType(ptr noundef %19, i32 poison, i32 noundef %1, i32 noundef %2) #13, !dbg !1164
  br label %20, !dbg !1165

20:                                               ; preds = %10, %16, %3
  ret void, !dbg !1166
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftGlow_GetColors(i32 noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !1167 {
    #dbg_value(i32 %0, !1171, !DIExpression(), !1173)
    #dbg_value(i32 %1, !1172, !DIExpression(), !1173)
  %3 = load ptr addrspace(271), ptr @gEftGlow, align 4, !dbg !1174
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1176
  %5 = icmp slt i32 %0, 0
  %6 = or i1 %5, %4, !dbg !1177
  br i1 %6, label %26, label %7, !dbg !1177

7:                                                ; preds = %2
  %8 = and i32 %1, 94, !dbg !1178
  %9 = icmp eq i32 %8, 0, !dbg !1180
  br i1 %9, label %10, label %18, !dbg !1181

10:                                               ; preds = %7
  %11 = icmp samesign ugt i32 %0, 8, !dbg !1182
  br i1 %11, label %26, label %12, !dbg !1185

12:                                               ; preds = %10
  %13 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1186
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1568, !dbg !1187
  %15 = mul nuw nsw i32 %0, 80, !dbg !1188
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 %15, !dbg !1188
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1189
  br label %26, !dbg !1190

18:                                               ; preds = %7
  %19 = icmp samesign ugt i32 %0, 4, !dbg !1191
  br i1 %19, label %26, label %20, !dbg !1193

20:                                               ; preds = %18
  %21 = load ptr addrspace(271), ptr @gEftGlowCfg, align 4, !dbg !1194
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2288, !dbg !1195
  %23 = mul nuw nsw i32 %0, 80, !dbg !1196
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 %23, !dbg !1196
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1197
  br label %26, !dbg !1198

26:                                               ; preds = %18, %10, %2, %20, %12
  %27 = phi ptr [ %17, %12 ], [ null, %2 ], [ null, %10 ], [ %25, %20 ], [ null, %18 ], !dbg !1173
  ret ptr %27, !dbg !1199
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRushBurst_Emit(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1200 {
    #dbg_value(i32 %0, !1231, !DIExpression(), !1280)
    #dbg_value(ptr %1, !1232, !DIExpression(), !1280)
    #dbg_value(ptr %2, !1233, !DIExpression(), !1280)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1281
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !1282
    #dbg_value(ptr addrspace(271) %5, !1234, !DIExpression(), !1280)
    #dbg_value(i32 0, !1270, !DIExpression(), !1280)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 68
  %8 = addrspacecast ptr addrspace(271) %7 to ptr
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1376
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1384
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 784
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = addrspacecast ptr addrspace(271) %5 to ptr
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16
  %15 = addrspacecast ptr addrspace(271) %14 to ptr
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1380
  br label %17, !dbg !1283

17:                                               ; preds = %3, %45
  %18 = phi i64 [ 0, %3 ], [ %46, %45 ]
    #dbg_value(i64 %18, !1270, !DIExpression(), !1280)
  %19 = load ptr addrspace(271), ptr %2, align 4, !dbg !1284
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1285
  %21 = trunc nuw nsw i64 %18 to i32, !dbg !1286
  %22 = shl nuw nsw i32 1, %21, !dbg !1286
  %23 = and i32 %20, %22, !dbg !1287
  %24 = icmp eq i32 %23, 0, !dbg !1288
  br i1 %24, label %45, label %25, !dbg !1289

25:                                               ; preds = %17
  %26 = getelementptr inbounds nuw %struct.EftQEmitGroup, ptr %6, i64 %18, !dbg !1290
  %27 = load ptr addrspace(271), ptr %26, align 4, !dbg !1291
    #dbg_value(ptr addrspace(271) %27, !1272, !DIExpression(), !1292)
    #dbg_value(i32 0, !1271, !DIExpression(), !1280)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !1293
  %30 = icmp eq i8 %29, 0, !dbg !1294
  br i1 %30, label %45, label %31, !dbg !1295

31:                                               ; preds = %25, %40
  %32 = phi i32 [ %41, %40 ], [ 0, %25 ]
    #dbg_value(i32 %32, !1271, !DIExpression(), !1280)
  %33 = load i32, ptr addrspace(271) %9, align 16, !dbg !1296
  %34 = and i32 %33, 2, !dbg !1297
  %35 = load i32, ptr addrspace(271) %10, align 8, !dbg !1298
  %36 = tail call i32 @EftEmit_GetFlagsFromMask(ptr noundef nonnull %2, ptr noundef %8, i32 noundef %0, i32 noundef %21, i32 noundef %32, i32 noundef %34, i32 noundef 0, i32 noundef %35) #12, !dbg !1299
    #dbg_value(i32 %36, !1277, !DIExpression(), !1300)
  %37 = icmp eq i32 %36, 0, !dbg !1301
  br i1 %37, label %40, label %38, !dbg !1303

38:                                               ; preds = %31
  %39 = load float, ptr addrspace(271) %16, align 4, !dbg !1304
  tail call void @EftEmit_Spawn(ptr noundef nonnull %2, ptr noundef %8, ptr noundef %12, ptr noundef %13, ptr noundef %15, i32 noundef %0, i32 noundef 0, i32 noundef 3, i32 noundef %21, i32 noundef %32, i32 noundef %36, float noundef %39) #12, !dbg !1306
  br label %40, !dbg !1307

40:                                               ; preds = %38, %31
  %41 = add nuw nsw i32 %32, 1, !dbg !1308
    #dbg_value(i32 %41, !1271, !DIExpression(), !1280)
  %42 = load i8, ptr addrspace(271) %28, align 1, !dbg !1293
  %43 = zext i8 %42 to i32, !dbg !1309
  %44 = icmp samesign ult i32 %41, %43, !dbg !1310
  br i1 %44, label %31, label %45, !dbg !1311, !llvm.loop !1312

45:                                               ; preds = %40, %25, %17
  %46 = add nuw nsw i64 %18, 1, !dbg !1315
    #dbg_value(i64 %46, !1270, !DIExpression(), !1280)
  %47 = icmp eq i64 %46, 19, !dbg !1316
  br i1 %47, label %48, label %17, !dbg !1317, !llvm.loop !1318

48:                                               ; preds = %45
  ret void, !dbg !1321
}

; Function Attrs: noimplicitfloat
declare !dbg !1322 dso_local i32 @EftEmit_GetFlagsFromMask(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1326 dso_local void @EftEmit_Spawn(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRushBurst_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1329 {
    #dbg_value(ptr %0, !1334, !DIExpression(), !1345)
    #dbg_value(ptr %1, !1335, !DIExpression(), !1345)
  %3 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #12, !dbg !1346
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !1347
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !1348
    #dbg_value(ptr addrspace(271) %5, !1336, !DIExpression(), !1345)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1349
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !1350
    #dbg_value(ptr addrspace(271) %7, !1342, !DIExpression(), !1345)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1351
    #dbg_value(ptr addrspace(271) %8, !1343, !DIExpression(), !1345)
  %9 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1352
    #dbg_value(ptr addrspace(271) %9, !1344, !DIExpression(), !1345)
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1353
  %11 = tail call ptr @memset(ptr noundef %10, i32 noundef 0, i32 noundef 1408) #12, !dbg !1354
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !1355
  %p32fix.1 = addrspacecast ptr addrspace(271) %12 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %p32fix.1, ptr noundef nonnull align 16 dereferenceable(32) %1, i64 32, i1 false), !dbg !1356
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1376, !dbg !1357
  %14 = load i32, ptr addrspace(271) %13, align 16, !dbg !1358
  %15 = or i32 %14, 1, !dbg !1359
  store i32 %15, ptr addrspace(271) %13, align 16, !dbg !1360
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1361
  %17 = load float, ptr %16, align 8, !dbg !1362
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1380, !dbg !1363
  store float %17, ptr addrspace(271) %18, align 4, !dbg !1364
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1365
  %20 = load i32, ptr %19, align 16, !dbg !1365
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1366
  %22 = load i32, ptr %21, align 4, !dbg !1366
  tail call void @BtlCharApi_GetNodePos(i32 noundef %20, i32 noundef %22, ptr noundef %10) #12, !dbg !1367
  %23 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1368
  tail call void @Vec4_Copy(ptr noundef %23, ptr noundef nonnull %1) #12, !dbg !1369
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 28, !dbg !1370
  store float 1.000000e+00, ptr addrspace(271) %24, align 4, !dbg !1371
  tail call void @Vec3_Normalize(ptr noundef %23, ptr noundef %23) #12, !dbg !1372
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !1373
  store ptr addrspace(271) %9, ptr addrspace(271) %25, align 16, !dbg !1374
  %26 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1375
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 68, !dbg !1376
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !1377
  tail call void @EftEmit_InitState(ptr noundef %26, ptr noundef %28) #12, !dbg !1378
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1384, !dbg !1379
  %30 = load i32, ptr addrspace(271) %29, align 8, !dbg !1380
  %31 = or i32 %30, 1, !dbg !1381
  store i32 %31, ptr addrspace(271) %29, align 8, !dbg !1382
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 784, !dbg !1383
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1384
  %34 = load i32, ptr %21, align 4, !dbg !1385
  tail call void @EftEmit_SetNode(ptr noundef %33, i32 noundef 0, i32 noundef %34, ptr noundef null) #12, !dbg !1386
  %35 = load i32, ptr addrspace(271) %13, align 16, !dbg !1387
  %36 = or i32 %35, 32, !dbg !1388
  store i32 %36, ptr addrspace(271) %13, align 16, !dbg !1389
  %37 = load ptr addrspace(271), ptr addrspace(271) %25, align 16, !dbg !1390
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !1391
  %39 = tail call i32 @EftEmit_GetEndFrames(ptr noundef %38) #12, !dbg !1392
  %40 = sitofp i32 %39 to float, !dbg !1393
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1392, !dbg !1394
  store float %40, ptr addrspace(271) %41, align 16, !dbg !1395
  %42 = load i32, ptr %19, align 16, !dbg !1396
  %43 = icmp eq i32 %42, 0, !dbg !1397
  br i1 %43, label %50, label %44, !dbg !1398

44:                                               ; preds = %2
  %45 = add i32 %42, -2, !dbg !1399
  %46 = icmp ult i32 %45, 14, !dbg !1400
  br i1 %46, label %47, label %50, !dbg !1401

47:                                               ; preds = %44
  %48 = shl nuw nsw i32 %42, 20, !dbg !1402
  %49 = add nsw i32 %48, -1048576, !dbg !1402
  br label %50, !dbg !1403

50:                                               ; preds = %47, %44, %2
  %51 = phi i32 [ 2048, %2 ], [ %49, %47 ], [ 4096, %44 ], !dbg !1404
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %51) #12, !dbg !1405
  ret void, !dbg !1406
}

; Function Attrs: noimplicitfloat
declare !dbg !1407 dso_local ptr @BtlTask_GetParent(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #7

; Function Attrs: noimplicitfloat
declare !dbg !1410 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1413 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1414 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1415 dso_local void @EftEmit_InitState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1418 dso_local void @EftEmit_SetNode(ptr noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1421 dso_local i32 @EftEmit_GetEndFrames(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1424 dso_local void @BtlTask_SetOwnerTag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRushBurst_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1427 {
    #dbg_value(ptr %0, !1429, !DIExpression(), !1433)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1434
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1435
    #dbg_value(ptr addrspace(271) %3, !1430, !DIExpression(), !1433)
    #dbg_value(ptr addrspace(271) %3, !1431, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1433)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1436
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !1436
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1437
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 68, !dbg !1438
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1439
  tail call void @EftEmit_TermState(ptr noundef %6, ptr noundef %8) #12, !dbg !1440
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1376, !dbg !1441
  store i32 0, ptr addrspace(271) %9, align 16, !dbg !1442
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !1443
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !1443
  tail call void @EftCharSlot_Clear2(i32 noundef %11) #12, !dbg !1444
  ret void, !dbg !1445
}

; Function Attrs: noimplicitfloat
declare !dbg !1446 dso_local void @EftEmit_TermState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1447 dso_local void @EftCharSlot_Clear2(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRushBurst_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !1448 {
    #dbg_value(ptr %0, !1450, !DIExpression(), !1454)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1455
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1456
    #dbg_value(ptr addrspace(271) %3, !1451, !DIExpression(), !1454)
    #dbg_value(ptr addrspace(271) %3, !1452, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1454)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !1457
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !1457
  %6 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %5, i32 noundef 3) #12, !dbg !1459
  %7 = icmp eq i32 %6, 0, !dbg !1460
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1376
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !1454
  br i1 %7, label %10, label %54, !dbg !1461

10:                                               ; preds = %1
  %11 = and i32 %9, 4, !dbg !1462
  %12 = icmp eq i32 %11, 0, !dbg !1465
  br i1 %12, label %28, label %13, !dbg !1466

13:                                               ; preds = %10
  %14 = and i32 %9, 8, !dbg !1467
  %15 = icmp eq i32 %14, 0, !dbg !1470
  br i1 %15, label %16, label %26, !dbg !1471

16:                                               ; preds = %13
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1384, !dbg !1472
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !1474
  %19 = or i32 %18, 2, !dbg !1475
  store i32 %19, ptr addrspace(271) %17, align 8, !dbg !1476
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 784, !dbg !1477
    #dbg_value(ptr addrspace(271) %20, !1453, !DIExpression(), !1454)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1478
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !1479
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1479
  tail call void @EftEmit_SetNode(ptr noundef %21, i32 noundef 1, i32 noundef %23, ptr noundef null) #12, !dbg !1480
  %24 = load i32, ptr addrspace(271) %8, align 16, !dbg !1481
  %25 = or i32 %24, 8, !dbg !1482
  store i32 %25, ptr addrspace(271) %8, align 16, !dbg !1483
  br label %30, !dbg !1484

26:                                               ; preds = %13
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 784, !dbg !1485
    #dbg_value(ptr addrspace(271) %27, !1453, !DIExpression(), !1454)
  br label %30

28:                                               ; preds = %10
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 784, !dbg !1487
    #dbg_value(ptr addrspace(271) %29, !1453, !DIExpression(), !1454)
  br label %30

30:                                               ; preds = %16, %26, %28
  %31 = phi ptr addrspace(271) [ %27, %26 ], [ %20, %16 ], [ %29, %28 ], !dbg !1489
    #dbg_value(ptr addrspace(271) %31, !1453, !DIExpression(), !1454)
  %32 = load i32, ptr addrspace(271) %4, align 16, !dbg !1490
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !1491
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1491
  %35 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1492
  tail call void @BtlCharApi_GetNodePos(i32 noundef %32, i32 noundef %34, ptr noundef %35) #12, !dbg !1493
  %36 = load i32, ptr addrspace(271) %4, align 16, !dbg !1494
  %37 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1495
  tail call void @EftEmit_RefreshFixedNodes(i32 noundef %36, ptr noundef %37) #12, !dbg !1496
  %38 = load i32, ptr addrspace(271) %4, align 16, !dbg !1497
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1498
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 16, !dbg !1498
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1499
  tail call void @EftRushBurst_Emit(i32 noundef %38, ptr noundef nonnull %0, ptr noundef %41) #13, !dbg !1500
  %42 = load i32, ptr addrspace(271) %8, align 16, !dbg !1501
  %43 = and i32 %42, 2, !dbg !1503
  %44 = icmp eq i32 %43, 0, !dbg !1504
  br i1 %44, label %54, label %45, !dbg !1505

45:                                               ; preds = %30
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1388, !dbg !1506
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !1508
  %48 = fadd float %47, 1.000000e+00, !dbg !1509
  store float %48, ptr addrspace(271) %46, align 4, !dbg !1510
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1392, !dbg !1511
  %50 = load float, ptr addrspace(271) %49, align 16, !dbg !1511
  %51 = fcmp ult float %48, %50, !dbg !1513
  br i1 %51, label %54, label %52, !dbg !1514

52:                                               ; preds = %45
  %53 = or i32 %42, 16, !dbg !1515
  store i32 %53, ptr addrspace(271) %8, align 16, !dbg !1517
  br label %54, !dbg !1518

54:                                               ; preds = %1, %30, %52, %45
  %55 = phi i32 [ %42, %45 ], [ %42, %30 ], [ %53, %52 ], [ %9, %1 ], !dbg !1519
  %56 = and i32 %55, 16, !dbg !1521
  %57 = icmp eq i32 %56, 0, !dbg !1522
  br i1 %57, label %59, label %58, !dbg !1523

58:                                               ; preds = %54
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !1524
  br label %59, !dbg !1526

59:                                               ; preds = %58, %54
  ret void, !dbg !1527
}

; Function Attrs: noimplicitfloat
declare !dbg !1528 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1529 dso_local void @EftEmit_RefreshFixedNodes(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRushBurst_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1530 {
    #dbg_value(ptr %0, !1532, !DIExpression(), !1534)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1535
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1536
    #dbg_value(ptr addrspace(271) %3, !1533, !DIExpression(), !1534)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1376, !dbg !1537
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !1537
  %6 = and i32 %5, 128, !dbg !1539
  %7 = icmp eq i32 %6, 0, !dbg !1540
  br i1 %7, label %8, label %15, !dbg !1541

8:                                                ; preds = %1
  %9 = or disjoint i32 %5, 128, !dbg !1542
  store i32 %9, ptr addrspace(271) %4, align 16, !dbg !1544
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1545
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 16, !dbg !1545
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1546
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 68, !dbg !1547
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1548
  tail call void @EftEmit_KillAll(ptr noundef %12, ptr noundef %14) #12, !dbg !1549
  br label %15, !dbg !1550

15:                                               ; preds = %8, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !1551
  ret void, !dbg !1552
}

; Function Attrs: noimplicitfloat
declare !dbg !1553 dso_local void @EftEmit_KillAll(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRushBurst_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1554 {
    #dbg_value(ptr %0, !1556, !DIExpression(), !1558)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1559
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1560
    #dbg_value(ptr addrspace(271) %3, !1557, !DIExpression(), !1558)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1376, !dbg !1561
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !1561
  %6 = and i32 %5, 64, !dbg !1563
  %7 = icmp eq i32 %6, 0, !dbg !1564
  br i1 %7, label %21, label %8, !dbg !1565

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1566
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 16, !dbg !1566
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1569
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 68, !dbg !1570
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1571
  %14 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %11, ptr noundef %13) #12, !dbg !1572
  %15 = icmp eq i32 %14, 0, !dbg !1573
  %16 = load i32, ptr addrspace(271) %4, align 16, !dbg !1574
  %17 = and i32 %16, -33, !dbg !1575
  %18 = select i1 %15, i32 0, i32 32, !dbg !1575
  %19 = or disjoint i32 %17, %18, !dbg !1575
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1384, !dbg !1576
  store i32 0, ptr addrspace(271) %20, align 8, !dbg !1577
  br label %21, !dbg !1578

21:                                               ; preds = %8, %1
  %22 = phi i32 [ %19, %8 ], [ %5, %1 ], !dbg !1579
  %23 = or i32 %22, 64, !dbg !1580
  store i32 %23, ptr addrspace(271) %4, align 16, !dbg !1581
  ret void, !dbg !1582
}

; Function Attrs: noimplicitfloat
declare !dbg !1583 dso_local i32 @EftEmit_UpdateAlive(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftRushBurst_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #8 !dbg !1586 {
    #dbg_value(ptr %0, !1588, !DIExpression(), !1589)
  ret void, !dbg !1590
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRushBurstMgr_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1591 {
    #dbg_value(ptr %0, !1593, !DIExpression(), !1602)
    #dbg_value(ptr %1, !1594, !DIExpression(), !1602)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1603
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1604
    #dbg_value(ptr addrspace(271) %4, !1595, !DIExpression(), !1602)
    #dbg_value(i64 804, !1599, !DIExpression(), !1605)
  %5 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !1606
    #dbg_value(i32 %5, !1601, !DIExpression(), !1605)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 804) #12, !dbg !1607
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1608
  store ptr addrspace(271) %7, ptr addrspace(271) %4, align 4, !dbg !1609
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 804) #12, !dbg !1610
  %9 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1611
    #dbg_value(ptr addrspace(271) %9, !1596, !DIExpression(), !1602)
  %10 = load i32, ptr %1, align 4, !dbg !1612
  %11 = tail call ptr @BtlScene_GetCharPackEntry(i32 noundef %10, i32 noundef 7) #12, !dbg !1613
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !1614
    #dbg_value(ptr addrspace(271) %12, !1597, !DIExpression(), !1602)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 800, !dbg !1615
  store ptr addrspace(271) %12, ptr addrspace(271) %13, align 4, !dbg !1616
  %14 = icmp eq ptr addrspace(271) %12, null, !dbg !1617
  br i1 %14, label %17, label %15, !dbg !1619

15:                                               ; preds = %2
  %16 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1620
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %16, i32 noundef 0, ptr noundef %11, i32 noundef 2, i32 noundef 1) #12, !dbg !1622
  br label %17, !dbg !1623

17:                                               ; preds = %15, %2
  %18 = tail call ptr @BtlTask_CreateChildList(ptr noundef nonnull %0, i32 noundef 4, i32 noundef 1408) #12, !dbg !1624
    #dbg_value(ptr addrspace(271) poison, !1598, !DIExpression(), !1602)
  %19 = load i32, ptr %1, align 4, !dbg !1625
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1626
  %21 = load i32, ptr %20, align 4, !dbg !1626
    #dbg_value(i32 %19, !1627, !DIExpression(), !1645)
    #dbg_value(i32 %21, !1632, !DIExpression(), !1645)
    #dbg_value(ptr %18, !1633, !DIExpression(), !1645)
  %22 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1647
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !1648
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !1648
  %25 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %24, i32 %19, !dbg !1649
    #dbg_value(ptr addrspace(271) %25, !1634, !DIExpression(), !1645)
  %26 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !1650
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !1651
  %28 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %27, i32 %21, !dbg !1652
  store ptr addrspace(271) %26, ptr addrspace(271) %28, align 4, !dbg !1653
  ret void, !dbg !1654
}

; Function Attrs: noimplicitfloat
declare !dbg !1655 dso_local ptr @BtlScene_GetCharPackEntry(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1658 dso_local void @EftEmit_LoadSet(ptr noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftChar_SetList(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #4 !dbg !1628 {
    #dbg_value(i32 %0, !1627, !DIExpression(), !1661)
    #dbg_value(i32 %1, !1632, !DIExpression(), !1661)
    #dbg_value(ptr %2, !1633, !DIExpression(), !1661)
  %4 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1662
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1663
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1663
  %7 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %6, i32 %0, !dbg !1664
    #dbg_value(ptr addrspace(271) %7, !1634, !DIExpression(), !1661)
  %8 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1665
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !1666
  %10 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %9, i32 %1, !dbg !1667
  store ptr addrspace(271) %8, ptr addrspace(271) %10, align 4, !dbg !1668
  ret void, !dbg !1669
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRushBurstMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1670 {
    #dbg_value(ptr %0, !1672, !DIExpression(), !1679)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1680
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1681
    #dbg_value(ptr addrspace(271) %3, !1673, !DIExpression(), !1679)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1682
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !1684
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1684
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1685
  br i1 %7, label %11, label %8, !dbg !1686

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1687
  tail call void @EftEmit_FreeSet(ptr noundef %9) #12, !dbg !1689
  %10 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1690
  br label %11, !dbg !1691

11:                                               ; preds = %8, %1
  %12 = phi ptr addrspace(271) [ %10, %8 ], [ %4, %1 ], !dbg !1690
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !1692
  br i1 %13, label %17, label %14, !dbg !1693

14:                                               ; preds = %11
    #dbg_value(ptr addrspace(271) %12, !1674, !DIExpression(), !1694)
  %15 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !1695
    #dbg_value(i32 %15, !1678, !DIExpression(), !1694)
  %16 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1696
  tail call void @BtlPool_Free(i32 noundef %15, ptr noundef %16) #12, !dbg !1697
  br label %17, !dbg !1698

17:                                               ; preds = %14, %11
  ret void, !dbg !1699
}

; Function Attrs: noimplicitfloat
declare !dbg !1700 dso_local void @EftEmit_FreeSet(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRushBurstMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1703 {
    #dbg_value(ptr %0, !1705, !DIExpression(), !1707)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1708
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1709
    #dbg_value(ptr addrspace(271) %3, !1706, !DIExpression(), !1707)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1710
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !1712
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1712
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1713
  br i1 %7, label %10, label %8, !dbg !1714

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1715
  tail call void @EftEmit_BeginFrame(ptr noundef %9) #12, !dbg !1717
  br label %10, !dbg !1718

10:                                               ; preds = %8, %1
  ret void, !dbg !1719
}

; Function Attrs: noimplicitfloat
declare !dbg !1720 dso_local void @EftEmit_BeginFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRushBurst_Start(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1721 {
  %2 = alloca %struct.EftRushBurstArg, align 16, !DIAssignID !1729
    #dbg_assign(i1 poison, !1726, !DIExpression(), !1729, ptr %2, !DIExpression(), !1730)
    #dbg_value(ptr %0, !1725, !DIExpression(), !1730)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !1731
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %2, ptr noundef nonnull align 16 dereferenceable(32) %0, i64 32, i1 false), !dbg !1732, !DIAssignID !1733
    #dbg_assign(i1 poison, !1726, !DIExpression(), !1733, ptr %2, !DIExpression(), !1730)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1734
  %4 = load i32, ptr %3, align 16, !dbg !1734
    #dbg_value(i32 %4, !1735, !DIExpression(), !1740)
    #dbg_value(i32 5, !1738, !DIExpression(), !1740)
  %5 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1742
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1743
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1743
  %8 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %7, i32 %4, !dbg !1744
    #dbg_value(ptr addrspace(271) %8, !1739, !DIExpression(), !1740)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !1745
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1746
    #dbg_value(ptr addrspace(271) %10, !1727, !DIExpression(), !1730)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !1747
  br i1 %11, label %19, label %12, !dbg !1749

12:                                               ; preds = %1
  %13 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1750
  %14 = call ptr @BtlTaskList_AddTail(ptr noundef %13, ptr noundef nonnull @gEftRushBurstClass, ptr noundef nonnull %2) #12, !dbg !1751
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !1753
    #dbg_value(ptr addrspace(271) %15, !1728, !DIExpression(), !1730)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !1754
  br i1 %16, label %19, label %17, !dbg !1756

17:                                               ; preds = %12
  %18 = load i32, ptr %3, align 16, !dbg !1757
  call void @EftCharSlot_Set2(i32 noundef %18, ptr noundef %14) #12, !dbg !1759
  br label %19, !dbg !1760

19:                                               ; preds = %12, %17, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !1761
  ret void, !dbg !1762
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #7

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftChar_GetList(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 !dbg !1736 {
    #dbg_value(i32 %0, !1735, !DIExpression(), !1763)
    #dbg_value(i32 %1, !1738, !DIExpression(), !1763)
  %3 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1764
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1765
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1765
  %6 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %5, i32 %0, !dbg !1766
    #dbg_value(ptr addrspace(271) %6, !1739, !DIExpression(), !1763)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !1767
  %8 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %7, i32 %1, !dbg !1768
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1769
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1770
  ret ptr %10, !dbg !1771
}

; Function Attrs: noimplicitfloat
declare !dbg !1772 dso_local void @EftCharSlot_Set2(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftRushBurst_Stage2(i32 noundef %0) local_unnamed_addr #0 !dbg !1775 {
    #dbg_value(i32 %0, !1777, !DIExpression(), !1780)
  %2 = tail call ptr @EftCharSlot_Get2(i32 noundef %0) #12, !dbg !1781
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1782
    #dbg_value(ptr addrspace(271) %3, !1778, !DIExpression(), !1780)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1783
  br i1 %4, label %14, label %5, !dbg !1785

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !1786
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1787
    #dbg_value(ptr addrspace(271) %7, !1779, !DIExpression(), !1780)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1376, !dbg !1788
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !1788
  %10 = and i32 %9, 1, !dbg !1790
  %11 = icmp eq i32 %10, 0, !dbg !1791
  br i1 %11, label %14, label %12, !dbg !1792

12:                                               ; preds = %5
  %13 = or i32 %9, 4, !dbg !1793
  store i32 %13, ptr addrspace(271) %8, align 16, !dbg !1794
  br label %14, !dbg !1795

14:                                               ; preds = %5, %1, %12
  %15 = phi i32 [ 0, %1 ], [ 1, %12 ], [ 0, %5 ], !dbg !1780
  ret i32 %15, !dbg !1796
}

; Function Attrs: noimplicitfloat
declare !dbg !1797 dso_local ptr @EftCharSlot_Get2(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftRushBurst_Stop(i32 noundef %0) local_unnamed_addr #0 !dbg !1800 {
    #dbg_value(i32 %0, !1802, !DIExpression(), !1805)
  %2 = tail call ptr @EftCharSlot_Get2(i32 noundef %0) #12, !dbg !1806
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1807
    #dbg_value(ptr addrspace(271) %3, !1803, !DIExpression(), !1805)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1808
  br i1 %4, label %14, label %5, !dbg !1810

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !1811
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1812
    #dbg_value(ptr addrspace(271) %7, !1804, !DIExpression(), !1805)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1376, !dbg !1813
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !1813
  %10 = and i32 %9, 1, !dbg !1815
  %11 = icmp eq i32 %10, 0, !dbg !1816
  br i1 %11, label %14, label %12, !dbg !1817

12:                                               ; preds = %5
  %13 = or i32 %9, 2, !dbg !1818
  store i32 %13, ptr addrspace(271) %8, align 16, !dbg !1819
  br label %14, !dbg !1820

14:                                               ; preds = %5, %1, %12
  %15 = phi i32 [ 0, %1 ], [ 1, %12 ], [ 0, %5 ], !dbg !1805
  ret i32 %15, !dbg !1821
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftRushBurst_Nop() local_unnamed_addr #8 !dbg !1822 {
  ret void, !dbg !1823
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharRoot_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !1824 {
    #dbg_value(ptr %0, !1826, !DIExpression(), !1838)
  tail call void @BtlPool_SetCurrent(i32 noundef 6) #12, !dbg !1839
    #dbg_value(i64 12, !1829, !DIExpression(), !1840)
  %2 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !1841
    #dbg_value(i32 %2, !1831, !DIExpression(), !1840)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 12) #12, !dbg !1842
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1843
  store ptr addrspace(271) %4, ptr @gEftChar, align 4, !dbg !1844
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 12) #12, !dbg !1845
  %6 = tail call i32 @BtlScene_GetCharCount() #12, !dbg !1846
  %7 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1847
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !1848
  store i32 %6, ptr addrspace(271) %8, align 4, !dbg !1849
  %9 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1850
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !1851
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1851
  %12 = mul i32 %11, 48, !dbg !1852
    #dbg_value(i32 %12, !1828, !DIExpression(), !1838)
    #dbg_value(i32 %12, !1832, !DIExpression(), !1853)
  %13 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !1854
    #dbg_value(i32 %13, !1834, !DIExpression(), !1853)
  %14 = tail call ptr @BtlPool_Alloc(i32 noundef %13, i32 noundef %12) #12, !dbg !1855
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !1856
  %16 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1857
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !1858
  store ptr addrspace(271) %15, ptr addrspace(271) %17, align 4, !dbg !1859
  %18 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1860
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !1861
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !1861
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1860
  %22 = tail call ptr @memset(ptr noundef %21, i32 noundef 0, i32 noundef %12) #12, !dbg !1862
  %23 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1863
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !1864
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1864
  %26 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef %25, i32 noundef 0) #12, !dbg !1865
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !1866
  %28 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1867
  store ptr addrspace(271) %27, ptr addrspace(271) %28, align 4, !dbg !1868
    #dbg_value(i32 0, !1827, !DIExpression(), !1838)
  %29 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1869
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !1870
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1870
  %32 = icmp sgt i32 %31, 0, !dbg !1871
  br i1 %32, label %33, label %50, !dbg !1872

33:                                               ; preds = %1, %33
  %34 = phi ptr addrspace(271) [ %46, %33 ], [ %29, %1 ]
  %35 = phi i32 [ %45, %33 ], [ 0, %1 ]
    #dbg_value(i32 %35, !1827, !DIExpression(), !1838)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 4, !dbg !1873
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !1873
  %38 = getelementptr inbounds nuw %struct.EftCharEntry, ptr addrspace(271) %37, i32 %35, !dbg !1874
    #dbg_value(ptr addrspace(271) %38, !1835, !DIExpression(), !1875)
  %39 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !1876
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !1877
  %41 = inttoptr i32 %35 to ptr addrspace(271), !dbg !1878
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !1878
  %43 = tail call ptr @BtlTaskList_AddTail(ptr noundef %40, ptr noundef nonnull @gEftCharClass, ptr noundef %42) #12, !dbg !1879
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !1880
  store ptr addrspace(271) %44, ptr addrspace(271) %38, align 4, !dbg !1881
  %45 = add nuw nsw i32 %35, 1, !dbg !1882
    #dbg_value(i32 %45, !1827, !DIExpression(), !1838)
  %46 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1869
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 8, !dbg !1870
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1870
  %49 = icmp slt i32 %45, %48, !dbg !1883
  br i1 %49, label %33, label %50, !dbg !1884, !llvm.loop !1885

50:                                               ; preds = %33, %1
  ret void, !dbg !1888
}

; Function Attrs: noimplicitfloat
declare !dbg !1889 dso_local void @BtlPool_SetCurrent(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharRoot_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !1890 {
    #dbg_value(ptr %0, !1892, !DIExpression(), !1908)
  tail call void @BtlPool_SetCurrent(i32 noundef 6) #12, !dbg !1909
  %2 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1910
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !1911
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1912
    #dbg_value(ptr addrspace(271) %4, !1893, !DIExpression(), !1913)
  %5 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !1914
    #dbg_value(i32 %5, !1895, !DIExpression(), !1913)
  %6 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1915
  tail call void @BtlPool_Free(i32 noundef %5, ptr noundef %6) #12, !dbg !1916
  %7 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1917
    #dbg_value(ptr addrspace(271) %7, !1896, !DIExpression(), !1918)
  %8 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !1919
    #dbg_value(i32 %8, !1905, !DIExpression(), !1918)
  %9 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1920
  tail call void @BtlPool_Free(i32 noundef %8, ptr noundef %9) #12, !dbg !1921
  store ptr addrspace(271) null, ptr @gEftChar, align 4, !dbg !1922
  tail call void @BtlPool_Reset(i32 noundef 6) #12, !dbg !1923
  tail call void @BtlPool_Reset(i32 noundef 7) #12, !dbg !1924
  tail call void @BtlPool_Reset(i32 noundef 8) #12, !dbg !1925
    #dbg_value(i32 0, !1906, !DIExpression(), !1926)
    #dbg_value(i32 0, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 10) #12, !dbg !1927
    #dbg_value(i32 1, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 12) #12, !dbg !1927
    #dbg_value(i32 2, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 14) #12, !dbg !1927
    #dbg_value(i32 3, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 16) #12, !dbg !1927
    #dbg_value(i32 4, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 18) #12, !dbg !1927
    #dbg_value(i32 5, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 20) #12, !dbg !1927
    #dbg_value(i32 6, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 22) #12, !dbg !1927
    #dbg_value(i32 7, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 24) #12, !dbg !1927
    #dbg_value(i32 8, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 26) #12, !dbg !1927
    #dbg_value(i32 9, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 28) #12, !dbg !1927
    #dbg_value(i32 10, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 30) #12, !dbg !1927
    #dbg_value(i32 11, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 32) #12, !dbg !1927
    #dbg_value(i32 12, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 34) #12, !dbg !1927
    #dbg_value(i32 13, !1906, !DIExpression(), !1926)
  tail call void @BtlPool_Reset(i32 noundef 36) #12, !dbg !1927
    #dbg_value(i32 14, !1906, !DIExpression(), !1926)
  ret void, !dbg !1930
}

; Function Attrs: noimplicitfloat
declare !dbg !1931 dso_local void @BtlPool_Reset(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftCharRoot_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #8 !dbg !1932 {
    #dbg_value(ptr %0, !1934, !DIExpression(), !1935)
  ret void, !dbg !1936
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChar_Init(ptr noundef initializes((1, 2)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1937 {
  %3 = alloca [2 x i32], align 4, !DIAssignID !1945
    #dbg_value(ptr %0, !1939, !DIExpression(), !1946)
    #dbg_value(i32 %1, !1940, !DIExpression(), !1946)
    #dbg_value(i32 %1, !1947, !DIExpression(), !1950)
  %4 = icmp eq i32 %1, 0, !dbg !1952
  %5 = icmp sgt i32 %1, 1, !dbg !1953
  %6 = shl nuw i32 %1, 1, !dbg !1953
  %7 = add i32 %6, 6, !dbg !1953
  %8 = select i1 %5, i32 %7, i32 8, !dbg !1953
  %9 = select i1 %4, i32 7, i32 %8, !dbg !1953
  tail call void @BtlPool_SetCurrent(i32 noundef %9) #12, !dbg !1954
  %10 = trunc i32 %1 to i8, !dbg !1955
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !1956
  store i8 %10, ptr %11, align 1, !dbg !1957
  %12 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !1958
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !1959
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1959
  %15 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %14, i32 %1, !dbg !1960
    #dbg_value(ptr addrspace(271) %15, !1941, !DIExpression(), !1946)
  %16 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 10, i32 noundef 4) #12, !dbg !1961
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1962
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !1963
  store ptr addrspace(271) %17, ptr addrspace(271) %18, align 4, !dbg !1964
    #dbg_value(i32 0, !1942, !DIExpression(), !1946)
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 4
  br label %20, !dbg !1965

20:                                               ; preds = %2, %71
  %21 = phi i64 [ 0, %2 ], [ %72, %71 ]
    #dbg_value(i64 %21, !1942, !DIExpression(), !1946)
    #dbg_value(i32 0, !1944, !DIExpression(), !1946)
  %22 = icmp eq i64 %21, 3, !dbg !1966
  br i1 %22, label %28, label %23, !dbg !1970

23:                                               ; preds = %20
  %24 = icmp eq i64 %21, 6, !dbg !1971
  br i1 %24, label %32, label %25, !dbg !1973

25:                                               ; preds = %23
  %26 = trunc i64 %21 to i32, !dbg !1974
  %27 = add i32 %26, 1, !dbg !1974
    #dbg_value(i32 %30, !1943, !DIExpression(), !1946)
  br label %28

28:                                               ; preds = %20, %25
  %29 = phi i32 [ %27, %25 ], [ 3, %20 ]
  %30 = call i32 @BtlScene_TestCharPackBit(i32 noundef %1, i32 noundef %29) #12, !dbg !1976
  %31 = icmp eq i32 %30, 0, !dbg !1977
  br label %32, !dbg !1979

32:                                               ; preds = %28, %23
  %33 = phi i1 [ true, %23 ], [ %31, %28 ], !dbg !1976
    #dbg_value(i32 poison, !1943, !DIExpression(), !1946)
  %34 = call i32 @BtlCharApi_HasKiBlastType2(i32 noundef %1) #12, !dbg !1979
  %35 = icmp eq i32 %34, 0, !dbg !1981
  %36 = icmp ne i64 %21, 1
  %37 = or i1 %36, %35, !dbg !1982
    #dbg_value(i32 poison, !1944, !DIExpression(), !1946)
    #dbg_value(i32 poison, !1943, !DIExpression(), !1946)
  %38 = call i32 @BtlCharApi_HasKiBlastType3(i32 noundef %1) #12, !dbg !1983
  %39 = icmp eq i32 %38, 0, !dbg !1985
  %40 = icmp ne i64 %21, 2
  %41 = or i1 %40, %39, !dbg !1986
  %42 = select i1 %41, i1 %37, i1 false, !dbg !1986
    #dbg_value(i32 poison, !1944, !DIExpression(), !1946)
    #dbg_value(i32 poison, !1943, !DIExpression(), !1946)
  %43 = call i32 @BtlCharApi_HasKiBlastType3(i32 noundef %1) #12, !dbg !1987
  %44 = icmp ne i32 %43, 0, !dbg !1989
  %45 = and i1 %22, %44, !dbg !1990
    #dbg_value(i32 poison, !1943, !DIExpression(), !1946)
  %46 = select i1 %42, i1 %33, i1 false, !dbg !1977
  %47 = select i1 %45, i1 true, i1 %46, !dbg !1977
  br i1 %47, label %71, label %48, !dbg !1991

48:                                               ; preds = %32
    #dbg_assign(i1 poison, !1992, !DIExpression(), !1945, ptr %3, !DIExpression(), !2001)
    #dbg_value(i32 %1, !1995, !DIExpression(), !2001)
    #dbg_value(i64 %21, !1996, !DIExpression(), !2001)
    #dbg_value(i32 poison, !1997, !DIExpression(), !2001)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !2004
  %49 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !2005
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 4, !dbg !2006
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !2006
    #dbg_value(!DIArgList(ptr addrspace(271) %51, i32 %1), !1998, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 48, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2001)
    #dbg_value(ptr addrspace(271) null, !1999, !DIExpression(), !2001)
  br i1 %42, label %57, label %52, !dbg !2007

52:                                               ; preds = %48
  %53 = xor i1 %41, true, !dbg !2009
  %54 = select i1 %53, i1 true, i1 %37, !dbg !2009
  %55 = select i1 %54, ptr addrspace(271) null, ptr addrspace(271) addrspacecast (ptr @D_002C3E00 to ptr addrspace(271)), !dbg !2012
    #dbg_value(ptr addrspace(271) %55, !1999, !DIExpression(), !2001)
  %56 = select i1 %41, ptr addrspace(271) %55, ptr addrspace(271) addrspacecast (ptr @gEftKiBombMgrClass to ptr addrspace(271)), !dbg !2013
  br label %60, !dbg !2013

57:                                               ; preds = %48
  %58 = getelementptr inbounds nuw ptr addrspace(271), ptr @gEftCharKindClass, i64 %21, !dbg !2015
  %59 = load ptr addrspace(271), ptr %58, align 4, !dbg !2017
    #dbg_value(ptr addrspace(271) %59, !1999, !DIExpression(), !2001)
  br label %60

60:                                               ; preds = %52, %57
  %61 = phi ptr addrspace(271) [ %59, %57 ], [ %56, %52 ], !dbg !2018
  %62 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %51, i32 %1, !dbg !2019
    #dbg_value(ptr addrspace(271) %62, !1998, !DIExpression(), !2001)
    #dbg_value(ptr addrspace(271) %61, !1999, !DIExpression(), !2001)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 8, !dbg !2020
  %64 = trunc nuw nsw i64 %21 to i32, !dbg !2021
  %65 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %63, i32 %64, !dbg !2021
  store ptr addrspace(271) null, ptr addrspace(271) %65, align 4, !dbg !2022
  store i32 %1, ptr %3, align 4, !dbg !2023, !DIAssignID !2024
    #dbg_assign(i32 %1, !1992, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2024, ptr %3, !DIExpression(), !2001)
  store i32 %64, ptr %19, align 4, !dbg !2025, !DIAssignID !2026
    #dbg_assign(i64 %21, !1992, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2026, ptr %19, !DIExpression(), !2001)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 4, !dbg !2027
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !2027
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !2028
  %69 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !2029
  %70 = call ptr @BtlTaskList_AddTail(ptr noundef %68, ptr noundef %69, ptr noundef nonnull %3) #12, !dbg !2030
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !2031
  br label %71, !dbg !2032

71:                                               ; preds = %32, %60
  %72 = add nuw nsw i64 %21, 1, !dbg !2033
    #dbg_value(i64 %72, !1942, !DIExpression(), !1946)
  %73 = icmp eq i64 %72, 10, !dbg !2034
  br i1 %73, label %74, label %20, !dbg !2035, !llvm.loop !2036

74:                                               ; preds = %71
  ret void, !dbg !2039
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChar_SetPool(i32 noundef %0) local_unnamed_addr #0 !dbg !1948 {
    #dbg_value(i32 %0, !1947, !DIExpression(), !2040)
  %2 = icmp eq i32 %0, 0, !dbg !2041
  %3 = icmp sgt i32 %0, 1, !dbg !2042
  %4 = shl nuw i32 %0, 1, !dbg !2042
  %5 = add i32 %4, 6, !dbg !2042
  %6 = select i1 %3, i32 %5, i32 8, !dbg !2042
  %7 = select i1 %2, i32 7, i32 %6, !dbg !2042
  tail call void @BtlPool_SetCurrent(i32 noundef %7) #12, !dbg !2043
  ret void, !dbg !2044
}

; Function Attrs: noimplicitfloat
declare !dbg !2045 dso_local i32 @BtlScene_TestCharPackBit(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2046 dso_local i32 @BtlCharApi_HasKiBlastType2(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2047 dso_local i32 @BtlCharApi_HasKiBlastType3(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChar_CreateKind(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1993 {
  %4 = alloca [2 x i32], align 4, !DIAssignID !2048
    #dbg_assign(i1 poison, !1992, !DIExpression(), !2048, ptr %4, !DIExpression(), !2049)
    #dbg_value(i32 %0, !1995, !DIExpression(), !2049)
    #dbg_value(i32 %1, !1996, !DIExpression(), !2049)
    #dbg_value(i32 %2, !1997, !DIExpression(), !2049)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #14, !dbg !2050
  %5 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !2051
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !2052
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2052
    #dbg_value(!DIArgList(ptr addrspace(271) %7, i32 %0), !1998, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 48, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2049)
    #dbg_value(ptr addrspace(271) null, !1999, !DIExpression(), !2049)
  %8 = icmp eq i32 %2, 0, !dbg !2053
  br i1 %8, label %16, label %9, !dbg !2054

9:                                                ; preds = %3
  %10 = and i32 %2, 2, !dbg !2055
  %11 = icmp eq i32 %10, 0, !dbg !2056
  %12 = select i1 %11, ptr addrspace(271) null, ptr addrspace(271) addrspacecast (ptr @D_002C3E00 to ptr addrspace(271)), !dbg !2057
    #dbg_value(ptr addrspace(271) %12, !1999, !DIExpression(), !2049)
  %13 = and i32 %2, 4, !dbg !2058
  %14 = icmp eq i32 %13, 0, !dbg !2059
  %15 = select i1 %14, ptr addrspace(271) %12, ptr addrspace(271) addrspacecast (ptr @gEftKiBombMgrClass to ptr addrspace(271)), !dbg !2060
  br label %20, !dbg !2060

16:                                               ; preds = %3
  %17 = sext i32 %1 to i64, !dbg !2061
  %18 = getelementptr inbounds ptr addrspace(271), ptr @gEftCharKindClass, i64 %17, !dbg !2061
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !2062
    #dbg_value(ptr addrspace(271) %19, !1999, !DIExpression(), !2049)
  br label %20

20:                                               ; preds = %9, %16
  %21 = phi ptr addrspace(271) [ %19, %16 ], [ %15, %9 ], !dbg !2063
  %22 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %7, i32 %0, !dbg !2064
    #dbg_value(ptr addrspace(271) %22, !1998, !DIExpression(), !2049)
    #dbg_value(ptr addrspace(271) %21, !1999, !DIExpression(), !2049)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !2065
  %24 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %23, i32 %1, !dbg !2066
  store ptr addrspace(271) null, ptr addrspace(271) %24, align 4, !dbg !2067
  store i32 %0, ptr %4, align 4, !dbg !2068, !DIAssignID !2069
    #dbg_assign(i32 %0, !1992, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2069, ptr %4, !DIExpression(), !2049)
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2070
  store i32 %1, ptr %25, align 4, !dbg !2071, !DIAssignID !2072
    #dbg_assign(i32 %1, !1992, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2072, ptr %25, !DIExpression(), !2049)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !2073
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !2073
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !2074
  %29 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2075
  %30 = call ptr @BtlTaskList_AddTail(ptr noundef %28, ptr noundef %29, ptr noundef nonnull %4) #12, !dbg !2076
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #14, !dbg !2077
  ret void, !dbg !2078
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChar_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2079 {
    #dbg_value(ptr %0, !2081, !DIExpression(), !2087)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !2088
  %3 = load i8, ptr %2, align 1, !dbg !2089
    #dbg_value(i8 %3, !2082, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2087)
  %4 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !2090
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2091
  br i1 %5, label %6, label %8, !dbg !2092

6:                                                ; preds = %1
  %7 = zext i8 %3 to i32, !dbg !2093
  br label %23, !dbg !2092

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !2094
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2094
  %11 = zext i8 %3 to i32, !dbg !2095
  %12 = getelementptr inbounds nuw %struct.EftCharEntry, ptr addrspace(271) %10, i32 %11, !dbg !2095
    #dbg_value(ptr addrspace(271) %12, !2084, !DIExpression(), !2096)
    #dbg_value(i32 9, !2083, !DIExpression(), !2087)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8
    #dbg_value(i32 9, !2083, !DIExpression(), !2087)
    #dbg_value(i32 9, !2083, !DIExpression(), !2087)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 44, !dbg !2097
  store ptr addrspace(271) null, ptr addrspace(271) %14, align 4, !dbg !2100
    #dbg_value(i32 8, !2083, !DIExpression(), !2087)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !2097
  store ptr addrspace(271) null, ptr addrspace(271) %15, align 4, !dbg !2101
    #dbg_value(i32 7, !2083, !DIExpression(), !2087)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 36, !dbg !2097
  store ptr addrspace(271) null, ptr addrspace(271) %16, align 4, !dbg !2102
    #dbg_value(i32 6, !2083, !DIExpression(), !2087)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !2097
  store ptr addrspace(271) null, ptr addrspace(271) %17, align 4, !dbg !2103
    #dbg_value(i32 5, !2083, !DIExpression(), !2087)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 28, !dbg !2097
  store ptr addrspace(271) null, ptr addrspace(271) %18, align 4, !dbg !2104
    #dbg_value(i32 4, !2083, !DIExpression(), !2087)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 24, !dbg !2097
  store ptr addrspace(271) null, ptr addrspace(271) %19, align 4, !dbg !2105
    #dbg_value(i32 3, !2083, !DIExpression(), !2087)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20, !dbg !2097
  store ptr addrspace(271) null, ptr addrspace(271) %20, align 4, !dbg !2106
    #dbg_value(i32 2, !2083, !DIExpression(), !2087)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !2097
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !2107
    #dbg_value(i32 1, !2083, !DIExpression(), !2087)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !2097
  store ptr addrspace(271) null, ptr addrspace(271) %22, align 4, !dbg !2108
    #dbg_value(i32 0, !2083, !DIExpression(), !2087)
  store ptr addrspace(271) null, ptr addrspace(271) %13, align 4, !dbg !2109
    #dbg_value(i32 -1, !2083, !DIExpression(), !2087)
  br label %23, !dbg !2093

23:                                               ; preds = %6, %8
  %24 = phi i32 [ %7, %6 ], [ %11, %8 ], !dbg !2093
    #dbg_value(i32 %24, !2082, !DIExpression(), !2087)
    #dbg_value(i32 %24, !2110, !DIExpression(), !2113)
  %25 = icmp eq i8 %3, 0, !dbg !2115
  %26 = icmp ugt i8 %3, 1, !dbg !2116
  %27 = shl nuw nsw i32 %24, 1, !dbg !2116
  %28 = add nuw nsw i32 %27, 6, !dbg !2116
  %29 = select i1 %26, i32 %28, i32 8, !dbg !2116
  %30 = select i1 %25, i32 7, i32 %29, !dbg !2116
  tail call void @BtlPool_Reset(i32 noundef %30) #12, !dbg !2117
  ret void, !dbg !2118
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChar_ResetPool(i32 noundef %0) local_unnamed_addr #0 !dbg !2111 {
    #dbg_value(i32 %0, !2110, !DIExpression(), !2119)
  %2 = icmp eq i32 %0, 0, !dbg !2120
  %3 = icmp sgt i32 %0, 1, !dbg !2121
  %4 = shl nuw i32 %0, 1, !dbg !2121
  %5 = add i32 %4, 6, !dbg !2121
  %6 = select i1 %3, i32 %5, i32 8, !dbg !2121
  %7 = select i1 %2, i32 7, i32 %6, !dbg !2121
  tail call void @BtlPool_Reset(i32 noundef %7) #12, !dbg !2122
  ret void, !dbg !2123
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftChar_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #8 !dbg !2124 {
    #dbg_value(ptr %0, !2126, !DIExpression(), !2127)
  ret void, !dbg !2128
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChar_Kill(i32 noundef %0) local_unnamed_addr #0 !dbg !2129 {
    #dbg_value(i32 %0, !2131, !DIExpression(), !2133)
  %2 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !2134
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !2135
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2135
  %5 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %4, i32 %0, !dbg !2136
    #dbg_value(ptr addrspace(271) %5, !2132, !DIExpression(), !2133)
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2137
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2139
  br i1 %7, label %22, label %8, !dbg !2140

8:                                                ; preds = %1
  %9 = icmp eq i32 %0, 0, !dbg !2141
  %10 = add i32 %0, -2, !dbg !2143
  %11 = icmp ult i32 %10, 14, !dbg !2143
  %12 = add nuw nsw i32 %0, 3, !dbg !2143
  %13 = select i1 %11, i32 %12, i32 3, !dbg !2143
  %14 = select i1 %9, i32 2, i32 %13, !dbg !2143
  tail call void @BtlScene_Reset(i32 noundef %14) #12, !dbg !2144
    #dbg_value(i32 %0, !1947, !DIExpression(), !2145)
  %15 = icmp sgt i32 %0, 1, !dbg !2147
  %16 = shl nuw i32 %0, 1, !dbg !2147
  %17 = add i32 %16, 6, !dbg !2147
  %18 = select i1 %15, i32 %17, i32 8, !dbg !2147
  %19 = select i1 %9, i32 7, i32 %18, !dbg !2147
  tail call void @BtlPool_SetCurrent(i32 noundef %19) #12, !dbg !2148
  %20 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2149
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !2150
  tail call void @BtlTask_Kill(ptr noundef %21) #12, !dbg !2151
  store ptr addrspace(271) null, ptr addrspace(271) %5, align 4, !dbg !2152
  br label %22, !dbg !2153

22:                                               ; preds = %8, %1
  ret void, !dbg !2154
}

; Function Attrs: noimplicitfloat
declare !dbg !2155 dso_local void @BtlScene_Reset(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2156 dso_local void @BtlTask_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChar_Create(i32 noundef %0) local_unnamed_addr #0 !dbg !2157 {
    #dbg_value(i32 %0, !2159, !DIExpression(), !2161)
  %2 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !2162
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !2163
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2163
  %5 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %4, i32 %0, !dbg !2164
    #dbg_value(ptr addrspace(271) %5, !2160, !DIExpression(), !2161)
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2165
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2167
  br i1 %7, label %8, label %15, !dbg !2168

8:                                                ; preds = %1
  %9 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2169
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2171
  %11 = inttoptr i32 %0 to ptr addrspace(271), !dbg !2172
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2172
  %13 = tail call ptr @BtlTaskList_AddTail(ptr noundef %10, ptr noundef nonnull @gEftCharClass, ptr noundef %12) #12, !dbg !2173
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !2174
  store ptr addrspace(271) %14, ptr addrspace(271) %5, align 4, !dbg !2175
  br label %15, !dbg !2176

15:                                               ; preds = %8, %1
  ret void, !dbg !2177
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftCharNull_Start(i32 noundef %0) local_unnamed_addr #0 !dbg !2178 {
    #dbg_value(i32 %0, !2180, !DIExpression(), !2182)
    #dbg_value(i32 %0, !1735, !DIExpression(), !2183)
    #dbg_value(i32 0, !1738, !DIExpression(), !2183)
  %2 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !2185
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !2186
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2186
  %5 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %4, i32 %0, !dbg !2187
    #dbg_value(ptr addrspace(271) %5, !1739, !DIExpression(), !2183)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !2188
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2189
    #dbg_value(ptr addrspace(271) %7, !2181, !DIExpression(), !2182)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !2190
  br i1 %8, label %14, label %9, !dbg !2192

9:                                                ; preds = %1
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2193
  %11 = inttoptr i32 %0 to ptr addrspace(271), !dbg !2194
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2194
  %13 = tail call ptr @BtlTaskList_AddTail(ptr noundef %10, ptr noundef nonnull @gEftCharNullClass, ptr noundef %12) #12, !dbg !2196
  br label %14, !dbg !2197

14:                                               ; preds = %1, %9
  %15 = phi ptr [ %13, %9 ], [ undef, %1 ]
  ret ptr %15, !dbg !2198
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharNullMgr_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !2199 {
    #dbg_value(ptr %0, !2201, !DIExpression(), !2207)
    #dbg_value(ptr %1, !2202, !DIExpression(), !2207)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2208
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2209
    #dbg_value(ptr addrspace(271) %4, !2203, !DIExpression(), !2207)
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !2210
  %5 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !2211
    #dbg_value(i32 %5, !2205, !DIExpression(), !2212)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 4) #12, !dbg !2213
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2214
  store ptr addrspace(271) %7, ptr addrspace(271) %4, align 4, !dbg !2215
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 4) #12, !dbg !2216
  %9 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 1, i32 noundef 4) #12, !dbg !2217
    #dbg_value(ptr addrspace(271) poison, !2204, !DIExpression(), !2207)
  %10 = load i32, ptr %1, align 4, !dbg !2218
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2219
  %12 = load i32, ptr %11, align 4, !dbg !2219
    #dbg_value(i32 %10, !1627, !DIExpression(), !2220)
    #dbg_value(i32 %12, !1632, !DIExpression(), !2220)
    #dbg_value(ptr %9, !1633, !DIExpression(), !2220)
  %13 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !2222
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !2223
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2223
  %16 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %15, i32 %10, !dbg !2224
    #dbg_value(ptr addrspace(271) %16, !1634, !DIExpression(), !2220)
  %17 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !2225
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !2226
  %19 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %18, i32 %12, !dbg !2227
  store ptr addrspace(271) %17, ptr addrspace(271) %19, align 4, !dbg !2228
  ret void, !dbg !2229
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharNullMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2230 {
    #dbg_value(ptr %0, !2232, !DIExpression(), !2239)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2240
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2241
    #dbg_value(ptr addrspace(271) %3, !2233, !DIExpression(), !2239)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2242
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2243
  br i1 %5, label %9, label %6, !dbg !2244

6:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %4, !2234, !DIExpression(), !2245)
  %7 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !2246
    #dbg_value(i32 %7, !2238, !DIExpression(), !2245)
  %8 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2247
  tail call void @BtlPool_Free(i32 noundef %7, ptr noundef %8) #12, !dbg !2248
  store ptr addrspace(271) null, ptr addrspace(271) %3, align 4, !dbg !2249
  br label %9, !dbg !2250

9:                                                ; preds = %6, %1
  ret void, !dbg !2251
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftCharNullMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #8 !dbg !2252 {
    #dbg_value(ptr %0, !2254, !DIExpression(), !2255)
  ret void, !dbg !2256
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharNull_Init(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2257 {
    #dbg_value(ptr %0, !2259, !DIExpression(), !2262)
    #dbg_value(i32 %1, !2260, !DIExpression(), !2262)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2263
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2264
    #dbg_value(ptr addrspace(271) %4, !2261, !DIExpression(), !2262)
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2265
  %5 = icmp eq i32 %1, 0, !dbg !2266
  br i1 %5, label %12, label %6, !dbg !2267

6:                                                ; preds = %2
  %7 = add i32 %1, -2, !dbg !2268
  %8 = icmp ult i32 %7, 14, !dbg !2269
  %9 = shl nuw nsw i32 %1, 20, !dbg !2270
  %10 = add nsw i32 %9, -1048576, !dbg !2270
  %11 = select i1 %8, i32 %10, i32 4096, !dbg !2270
  br label %12, !dbg !2271

12:                                               ; preds = %2, %6
  %13 = phi i32 [ %11, %6 ], [ 2048, %2 ], !dbg !2271
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %13) #12, !dbg !2272
  ret void, !dbg !2273
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftCharNull_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #8 !dbg !2274 {
    #dbg_value(ptr %0, !2276, !DIExpression(), !2277)
  ret void, !dbg !2278
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharNull_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !2279 {
    #dbg_value(ptr %0, !2281, !DIExpression(), !2282)
  tail call void @BtlTask_SetDead(ptr noundef %0) #12, !dbg !2283
  ret void, !dbg !2284
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharNull_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !2285 {
    #dbg_value(ptr %0, !2287, !DIExpression(), !2288)
  tail call void @BtlTask_SetDead(ptr noundef %0) #12, !dbg !2289
  ret void, !dbg !2290
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftCharNull_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #8 !dbg !2291 {
    #dbg_value(ptr %0, !2293, !DIExpression(), !2294)
  ret void, !dbg !2295
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftCharNull_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #8 !dbg !2296 {
    #dbg_value(ptr %0, !2298, !DIExpression(), !2299)
  ret void, !dbg !2300
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftFlash_Start(ptr noundef initializes((28, 32)) %0) local_unnamed_addr #0 !dbg !2301 {
    #dbg_value(ptr %0, !2306, !DIExpression(), !2307)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !2308
  store i32 -1, ptr %2, align 4, !dbg !2309
  %3 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2310
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2311
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2310
  %6 = tail call ptr @BtlTaskList_AddTail(ptr noundef %5, ptr noundef nonnull @gEftFlashClass, ptr noundef %0) #12, !dbg !2312
  ret ptr %6, !dbg !2313
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftFlash_StartOwned(ptr noundef %0) local_unnamed_addr #0 !dbg !2314 {
    #dbg_value(ptr %0, !2316, !DIExpression(), !2317)
  %2 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2318
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2319
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2318
  %5 = tail call ptr @BtlTaskList_AddTail(ptr noundef %4, ptr noundef nonnull @gEftFlashClass, ptr noundef %0) #12, !dbg !2320
  ret ptr %5, !dbg !2321
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @EftFlash_GetPhase(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #5 !dbg !2322 {
    #dbg_value(ptr %0, !2326, !DIExpression(), !2327)
  %2 = icmp eq ptr %0, null, !dbg !2328
  br i1 %2, label %18, label %3, !dbg !2330

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2331
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2331
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2333
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftFlash_Update to ptr addrspace(271)), !dbg !2334
  br i1 %7, label %8, label %18, !dbg !2335

8:                                                ; preds = %3
  %9 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2336
  %10 = load i8, ptr addrspace(271) %9, align 4, !dbg !2336
  %11 = and i8 %10, 1, !dbg !2336
  %12 = icmp eq i8 %11, 0, !dbg !2338
  br i1 %12, label %13, label %18, !dbg !2339

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2340
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !2340
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 64, !dbg !2341
  %17 = load i32, ptr addrspace(271) %16, align 16, !dbg !2342
  br label %18, !dbg !2343

18:                                               ; preds = %8, %3, %1, %13
  %19 = phi i32 [ %17, %13 ], [ 0, %1 ], [ 0, %3 ], [ 0, %8 ], !dbg !2327
  ret i32 %19, !dbg !2344
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFlash_Update(ptr noundef %0) #0 !dbg !2345 {
    #dbg_value(ptr %0, !2347, !DIExpression(), !2354)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2355
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2356
    #dbg_value(ptr addrspace(271) %3, !2348, !DIExpression(), !2354)
  %4 = tail call ptr @Battle_GetWork() #12, !dbg !2357
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !2359
  %6 = load i64, ptr %5, align 8, !dbg !2359
  %7 = and i64 %6, 256, !dbg !2360
  %8 = icmp eq i64 %7, 0, !dbg !2361
  br i1 %8, label %9, label %101, !dbg !2362

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !2363
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2363
  %12 = icmp eq i32 %11, 0, !dbg !2365
  br i1 %12, label %13, label %101, !dbg !2366

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !2367
  %15 = load i8, ptr %14, align 1, !dbg !2368
  switch i8 %15, label %101 [
    i8 0, label %16
    i8 1, label %27
    i8 2, label %89
  ], !dbg !2369

16:                                               ; preds = %13
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2370
  %18 = load float, ptr addrspace(271) %17, align 16, !dbg !2371
  %19 = fadd float %18, -1.000000e+00, !dbg !2372
  store float %19, ptr addrspace(271) %17, align 16, !dbg !2373
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !2374
  store i32 1, ptr addrspace(271) %20, align 16, !dbg !2375
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !2376
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !2376
  %23 = fdiv float %19, %22, !dbg !2377
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !2378
  store float %23, ptr addrspace(271) %24, align 16, !dbg !2379
  %25 = fcmp ugt float %19, 0.000000e+00, !dbg !2380
  br i1 %25, label %101, label %26, !dbg !2382

26:                                               ; preds = %16
  store float 0.000000e+00, ptr addrspace(271) %17, align 16, !dbg !2383
  store i8 1, ptr %14, align 1, !dbg !2385
  br label %101, !dbg !2386

27:                                               ; preds = %13
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 68, !dbg !2387
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !2388
  %30 = add nsw i32 %29, 1, !dbg !2389
  store i32 %30, ptr addrspace(271) %28, align 4, !dbg !2390
  %31 = icmp sgt i32 %29, 178, !dbg !2391
  br i1 %31, label %32, label %33, !dbg !2393

32:                                               ; preds = %27
  store i8 2, ptr %14, align 1, !dbg !2394
  br label %33, !dbg !2396

33:                                               ; preds = %32, %27
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !2397
  %35 = load i32, ptr addrspace(271) %34, align 16, !dbg !2397
  %36 = icmp eq i32 %35, 0, !dbg !2398
  %37 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2399
  br i1 %36, label %43, label %38, !dbg !2400

38:                                               ; preds = %33
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 8, !dbg !2401
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !2401
  %41 = icmp eq i32 %40, 2, !dbg !2404
  br i1 %41, label %42, label %82, !dbg !2405

42:                                               ; preds = %38
  store i8 2, ptr %14, align 1, !dbg !2406
  br label %101, !dbg !2408

43:                                               ; preds = %33
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !2409
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !2409
  %46 = ashr i32 %45, 8, !dbg !2410
  %47 = add nsw i32 %46, -1, !dbg !2411
    #dbg_value(i32 %47, !2349, !DIExpression(), !2412)
  %48 = icmp sgt i32 %46, 2, !dbg !2413
  br i1 %48, label %49, label %59, !dbg !2415

49:                                               ; preds = %43
  %50 = tail call i32 @BtlScene_GetCharCount() #12, !dbg !2416
  %51 = icmp sgt i32 %46, %50, !dbg !2419
  br i1 %51, label %101, label %52, !dbg !2420

52:                                               ; preds = %49
  %53 = tail call i32 @BtlCharApi_GetMemberUnk60(i32 noundef %47) #12, !dbg !2421
  %54 = icmp eq i32 %53, 0, !dbg !2422
  br i1 %54, label %101, label %55, !dbg !2423

55:                                               ; preds = %52
  %56 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2424
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !2426
  br label %64, !dbg !2423

59:                                               ; preds = %43
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 8, !dbg !2427
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !2427
  %62 = and i32 %61, -3, !dbg !2429
  %63 = icmp eq i32 %62, 0, !dbg !2429
  br i1 %63, label %64, label %101, !dbg !2429

64:                                               ; preds = %55, %59
  %65 = phi i32 [ %58, %55 ], [ %45, %59 ], !dbg !2426
  %66 = and i32 %65, 2, !dbg !2430
  %67 = icmp eq i32 %66, 0, !dbg !2431
  br i1 %67, label %75, label %68, !dbg !2432

68:                                               ; preds = %64
  %69 = tail call i32 @BtlCharApi_GetMemberUnk60(i32 noundef 0) #12, !dbg !2433
  %70 = icmp eq i32 %69, 0, !dbg !2436
  br i1 %70, label %101, label %71, !dbg !2437

71:                                               ; preds = %68
  %72 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2438
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 4
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !2440
  br label %75, !dbg !2437

75:                                               ; preds = %71, %64
  %76 = phi i32 [ %74, %71 ], [ %65, %64 ], !dbg !2440
  %77 = and i32 %76, 4, !dbg !2441
  %78 = icmp eq i32 %77, 0, !dbg !2442
  br i1 %78, label %82, label %79, !dbg !2443

79:                                               ; preds = %75
  %80 = tail call i32 @BtlCharApi_GetMemberUnk60(i32 noundef 1) #12, !dbg !2444
  %81 = icmp eq i32 %80, 0, !dbg !2447
  br i1 %81, label %101, label %82, !dbg !2448

82:                                               ; preds = %75, %79, %38
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !2449
  %84 = load float, ptr addrspace(271) %83, align 4, !dbg !2450
  %85 = fadd float %84, -1.000000e+00, !dbg !2451
  store float %85, ptr addrspace(271) %83, align 4, !dbg !2452
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !2453
  store i32 2, ptr addrspace(271) %86, align 16, !dbg !2454
  %87 = fcmp ugt float %85, 0.000000e+00, !dbg !2455
  br i1 %87, label %101, label %88, !dbg !2457

88:                                               ; preds = %82
  store float 0.000000e+00, ptr addrspace(271) %83, align 4, !dbg !2458
  store i8 2, ptr %14, align 1, !dbg !2460
  br label %101, !dbg !2461

89:                                               ; preds = %13
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !2462
  %91 = load float, ptr addrspace(271) %90, align 8, !dbg !2463
  %92 = fadd float %91, -1.000000e+00, !dbg !2464
  store float %92, ptr addrspace(271) %90, align 8, !dbg !2465
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !2466
  store i32 4, ptr addrspace(271) %93, align 16, !dbg !2467
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !2468
  %95 = load float, ptr addrspace(271) %94, align 8, !dbg !2468
  %96 = fdiv float %92, %95, !dbg !2469
  %97 = fsub float 1.000000e+00, %96, !dbg !2470
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !2471
  store float %97, ptr addrspace(271) %98, align 16, !dbg !2472
  %99 = fcmp ugt float %92, 0.000000e+00, !dbg !2473
  br i1 %99, label %101, label %100, !dbg !2475

100:                                              ; preds = %89
  store float 0.000000e+00, ptr addrspace(271) %90, align 8, !dbg !2476
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !2478
  br label %101, !dbg !2479

101:                                              ; preds = %52, %59, %49, %42, %13, %26, %16, %68, %79, %88, %82, %100, %89, %9, %1
  ret void, !dbg !2480
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftFlash_SetPause(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !2481 {
    #dbg_value(ptr %0, !2483, !DIExpression(), !2485)
    #dbg_value(i32 %1, !2484, !DIExpression(), !2485)
  %3 = icmp eq ptr %0, null, !dbg !2486
  br i1 %3, label %18, label %4, !dbg !2488

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2489
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2489
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2491
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftFlash_Update to ptr addrspace(271)), !dbg !2492
  br i1 %8, label %9, label %18, !dbg !2493

9:                                                ; preds = %4
  %10 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2494
  %11 = load i8, ptr addrspace(271) %10, align 4, !dbg !2494
  %12 = and i8 %11, 1, !dbg !2494
  %13 = icmp eq i8 %12, 0, !dbg !2496
  br i1 %13, label %14, label %18, !dbg !2497

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2498
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !2498
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 60, !dbg !2499
  store i32 %1, ptr addrspace(271) %17, align 4, !dbg !2500
  br label %18, !dbg !2501

18:                                               ; preds = %9, %4, %2, %14
  ret void, !dbg !2502
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFlashMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !2503 {
    #dbg_value(ptr %0, !2505, !DIExpression(), !2509)
    #dbg_value(i64 16, !2506, !DIExpression(), !2510)
  %2 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !2511
    #dbg_value(i32 %2, !2508, !DIExpression(), !2510)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 16) #12, !dbg !2512
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2513
  store ptr addrspace(271) %4, ptr @gEftFlash, align 4, !dbg !2514
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 16) #12, !dbg !2515
  %6 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 1, i32 noundef 80) #12, !dbg !2516
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2517
  %8 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2518
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 4, !dbg !2519
  ret void, !dbg !2520
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFlashMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !2521 {
    #dbg_value(ptr %0, !2523, !DIExpression(), !2535)
  %2 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2536
    #dbg_value(ptr addrspace(271) %2, !2524, !DIExpression(), !2537)
  %3 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !2538
    #dbg_value(i32 %3, !2534, !DIExpression(), !2537)
  %4 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2539
  tail call void @BtlPool_Free(i32 noundef %3, ptr noundef %4) #12, !dbg !2540
  store ptr addrspace(271) null, ptr @gEftFlash, align 4, !dbg !2541
  ret void, !dbg !2542
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFlashMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !2543 {
  %2 = alloca %struct.EftFlashArg, align 16, !DIAssignID !2553
    #dbg_assign(i1 poison, !2548, !DIExpression(), !2553, ptr %2, !DIExpression(), !2554)
    #dbg_value(ptr %0, !2545, !DIExpression(), !2555)
  %3 = tail call i32 @BtlScene_GetCharCount() #12, !dbg !2556
    #dbg_value(i32 %3, !2546, !DIExpression(), !2555)
  %4 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2557
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2559
  br i1 %5, label %53, label %6, !dbg !2560

6:                                                ; preds = %1
    #dbg_value(i32 0, !2547, !DIExpression(), !2555)
  %7 = icmp sgt i32 %3, 0, !dbg !2561
  br i1 %7, label %8, label %43, !dbg !2562

8:                                                ; preds = %6
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 28
  br label %10, !dbg !2562

10:                                               ; preds = %8, %38
  %11 = phi i32 [ 0, %8 ], [ %39, %38 ]
    #dbg_value(i32 %11, !2547, !DIExpression(), !2555)
  %12 = call i32 @BtlCharApi_IsFlag8Action104(i32 noundef %11) #12, !dbg !2563
  %13 = icmp eq i32 %12, 0, !dbg !2564
  br i1 %13, label %38, label %14, !dbg !2565

14:                                               ; preds = %10
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !2566
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %2, ptr noundef nonnull align 16 dereferenceable(48) @__const.EftFlashMgr_Update.arg, i64 48, i1 false), !dbg !2567, !DIAssignID !2568
    #dbg_assign(i1 poison, !2548, !DIExpression(), !2568, ptr %2, !DIExpression(), !2554)
  %15 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2569
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !2571
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !2571
  %18 = and i32 %17, 1, !dbg !2572
  %19 = icmp eq i32 %18, 0, !dbg !2573
  br i1 %19, label %20, label %37, !dbg !2574

20:                                               ; preds = %14
  store i32 %11, ptr %9, align 4, !dbg !2575, !DIAssignID !2577
    #dbg_assign(i32 %11, !2548, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2577, ptr %9, !DIExpression(), !2554)
    #dbg_value(ptr %2, !2316, !DIExpression(), !2578)
  %21 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !2580
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2581
  %23 = call ptr @BtlTaskList_AddTail(ptr noundef %22, ptr noundef nonnull @gEftFlashClass, ptr noundef nonnull %2) #12, !dbg !2582
  %24 = shl i32 %11, 8, !dbg !2583
  %25 = add i32 %24, 256, !dbg !2583
  %26 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2584
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4, !dbg !2585
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !2586
  %29 = or i32 %28, %25, !dbg !2587
  store i32 %29, ptr addrspace(271) %27, align 4, !dbg !2588
  switch i32 %11, label %37 [
    i32 0, label %31
    i32 1, label %30
  ], !dbg !2589

30:                                               ; preds = %20
  br label %31, !dbg !2591

31:                                               ; preds = %20, %30
  %32 = phi i32 [ 4, %30 ], [ 2, %20 ]
  %33 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2594
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !2594
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !2594
  %36 = or i32 %35, %32, !dbg !2594
  store i32 %36, ptr addrspace(271) %34, align 4, !dbg !2594
  br label %37, !dbg !2595

37:                                               ; preds = %31, %20, %14
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !2595
  br label %38, !dbg !2596

38:                                               ; preds = %10, %37
  %39 = add nuw nsw i32 %11, 1, !dbg !2597
    #dbg_value(i32 %39, !2547, !DIExpression(), !2555)
  %40 = icmp eq i32 %39, %3, !dbg !2598
  br i1 %40, label %41, label %10, !dbg !2599, !llvm.loop !2600

41:                                               ; preds = %38
  %42 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2603
  br label %43, !dbg !2603

43:                                               ; preds = %41, %6
  %44 = phi ptr addrspace(271) [ %42, %41 ], [ %4, %6 ], !dbg !2603
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !2605
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !2605
  %47 = and i32 %46, 1, !dbg !2606
  %48 = icmp eq i32 %47, 0, !dbg !2607
  br i1 %48, label %53, label %49, !dbg !2608

49:                                               ; preds = %43
  %50 = call i32 @EftFlash_GetRushState() #13, !dbg !2609
  %51 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2611
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 8, !dbg !2612
  store i32 %50, ptr addrspace(271) %52, align 4, !dbg !2613
  br label %53, !dbg !2614

53:                                               ; preds = %43, %49, %1
  ret void, !dbg !2615
}

; Function Attrs: noimplicitfloat
declare !dbg !2616 dso_local i32 @BtlCharApi_IsFlag8Action104(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 3) i32 @EftFlash_GetRushState() local_unnamed_addr #0 !dbg !2617 {
    #dbg_value(i32 0, !2619, !DIExpression(), !2630)
    #dbg_value(i32 0, !2620, !DIExpression(), !2630)
  %1 = tail call i32 @BtlScene_GetCharCount() #12, !dbg !2631
    #dbg_value(i32 %1, !2621, !DIExpression(), !2630)
  %2 = icmp sgt i32 %1, 0, !dbg !2632
  br i1 %2, label %3, label %51, !dbg !2633

3:                                                ; preds = %0
    #dbg_value(i32 0, !2619, !DIExpression(), !2630)
  %4 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef 0) #12, !dbg !2634
  %5 = icmp eq i32 %4, 0, !dbg !2635
  br i1 %5, label %21, label %6, !dbg !2636

6:                                                ; preds = %3
  %7 = tail call i32 @BtlCharApi_GetRushFinishPhase(i32 noundef 0) #12, !dbg !2637
    #dbg_value(i32 %7, !2622, !DIExpression(), !2638)
  switch i32 %7, label %24 [
    i32 1, label %16
    i32 -1, label %13
    i32 2, label %8
  ], !dbg !2639

8:                                                ; preds = %6
    #dbg_label(!2628, !2641)
  %9 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2642
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !2645
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2646
  %12 = or i32 %11, 4, !dbg !2647
  store i32 %12, ptr addrspace(271) %10, align 4, !dbg !2648
  br label %24, !dbg !2649

13:                                               ; preds = %6
    #dbg_label(!2629, !2650)
  %14 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2651
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !2652
  store i32 0, ptr addrspace(271) %15, align 4, !dbg !2653
  br label %24, !dbg !2654

16:                                               ; preds = %6
    #dbg_label(!2627, !2655)
  %17 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2656
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !2659
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2660
  %20 = or i32 %19, 1, !dbg !2661
  store i32 %20, ptr addrspace(271) %18, align 4, !dbg !2662
  br label %24, !dbg !2663

21:                                               ; preds = %3
  %22 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2664
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !2666
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !2667
  br label %24

24:                                               ; preds = %21, %16, %13, %8, %6
    #dbg_value(i32 1, !2619, !DIExpression(), !2630)
  %25 = icmp eq i32 %1, 1, !dbg !2668
  br i1 %25, label %51, label %26, !dbg !2669

26:                                               ; preds = %24, %48
  %27 = phi i32 [ %49, %48 ], [ 1, %24 ]
    #dbg_value(i32 %27, !2619, !DIExpression(), !2630)
  %28 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %27) #12, !dbg !2634
  %29 = icmp eq i32 %28, 0, !dbg !2670
  br i1 %29, label %45, label %30, !dbg !2671

30:                                               ; preds = %26
  %31 = tail call i32 @BtlCharApi_GetRushFinishPhase(i32 noundef %27) #12, !dbg !2672
    #dbg_value(i32 %31, !2622, !DIExpression(), !2638)
  switch i32 %31, label %48 [
    i32 1, label %32
    i32 -1, label %42
    i32 2, label %37
  ], !dbg !2673

32:                                               ; preds = %30
    #dbg_label(!2627, !2655)
  %33 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2674
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !2676
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !2677
  %36 = or i32 %35, 2, !dbg !2678
  store i32 %36, ptr addrspace(271) %34, align 4, !dbg !2679
  br label %48

37:                                               ; preds = %30
    #dbg_label(!2628, !2641)
  %38 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2680
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 12, !dbg !2682
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !2683
  %41 = or i32 %40, 8, !dbg !2684
  store i32 %41, ptr addrspace(271) %39, align 4, !dbg !2685
  br label %48

42:                                               ; preds = %30
    #dbg_label(!2629, !2650)
  %43 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2651
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 12, !dbg !2652
  store i32 0, ptr addrspace(271) %44, align 4, !dbg !2686
  br label %48, !dbg !2654

45:                                               ; preds = %26
  %46 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2664
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 12, !dbg !2666
  store i32 0, ptr addrspace(271) %47, align 4, !dbg !2687
  br label %48

48:                                               ; preds = %42, %30, %32, %37, %45
  %49 = add nuw nsw i32 %27, 1, !dbg !2688
    #dbg_value(i32 %49, !2619, !DIExpression(), !2630)
  %50 = icmp eq i32 %49, %1, !dbg !2689
  br i1 %50, label %51, label %26, !dbg !2690, !llvm.loop !2691

51:                                               ; preds = %48, %24, %0
  %52 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2695
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 12, !dbg !2697
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !2697
  %55 = icmp eq i32 %54, 0, !dbg !2698
  br i1 %55, label %90, label %56, !dbg !2699

56:                                               ; preds = %51
  %57 = and i32 %54, 3, !dbg !2700
  switch i32 %57, label %89 [
    i32 1, label %58
    i32 2, label %62
    i32 3, label %66
    i32 0, label %90
  ], !dbg !2702

58:                                               ; preds = %56
    #dbg_value(i32 1, !2620, !DIExpression(), !2630)
  %59 = tail call i32 @BtlCharApi_TestFlag2B(i32 noundef 0) #12, !dbg !2703
  %60 = icmp eq i32 %59, 0, !dbg !2706
  %61 = select i1 %60, i32 1, i32 2, !dbg !2707
  br label %90, !dbg !2707

62:                                               ; preds = %56
    #dbg_value(i32 1, !2620, !DIExpression(), !2630)
  %63 = tail call i32 @BtlCharApi_TestFlag2B(i32 noundef 1) #12, !dbg !2708
  %64 = icmp eq i32 %63, 0, !dbg !2712
  %65 = select i1 %64, i32 1, i32 2, !dbg !2713
  br label %90, !dbg !2713

66:                                               ; preds = %56
    #dbg_value(i32 1, !2620, !DIExpression(), !2630)
  %67 = tail call i32 @BtlCharApi_TestFlag2B(i32 noundef 0) #12, !dbg !2714
  %68 = icmp eq i32 %67, 0, !dbg !2718
  br i1 %68, label %74, label %69, !dbg !2719

69:                                               ; preds = %66
  %70 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2720
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 12, !dbg !2722
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !2723
  %73 = or i32 %72, 4, !dbg !2724
  store i32 %73, ptr addrspace(271) %71, align 4, !dbg !2725
  br label %74, !dbg !2726

74:                                               ; preds = %69, %66
  %75 = tail call i32 @BtlCharApi_TestFlag2B(i32 noundef 1) #12, !dbg !2727
  %76 = icmp eq i32 %75, 0, !dbg !2729
  br i1 %76, label %82, label %77, !dbg !2730

77:                                               ; preds = %74
  %78 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2731
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 12, !dbg !2733
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !2734
  %81 = or i32 %80, 8, !dbg !2735
  store i32 %81, ptr addrspace(271) %79, align 4, !dbg !2736
  br label %82, !dbg !2737

82:                                               ; preds = %77, %74
  %83 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2738
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 12, !dbg !2740
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !2740
  %86 = and i32 %85, 12, !dbg !2741
  %87 = icmp eq i32 %86, 12, !dbg !2742
  %88 = select i1 %87, i32 2, i32 1, !dbg !2743
  br label %90, !dbg !2743

89:                                               ; preds = %56
  unreachable

90:                                               ; preds = %82, %62, %58, %56, %51
  %91 = phi i32 [ %57, %56 ], [ 0, %51 ], [ %65, %62 ], [ %61, %58 ], [ %88, %82 ], !dbg !2630
    #dbg_value(i32 %91, !2620, !DIExpression(), !2630)
  ret i32 %91, !dbg !2744
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftFlashMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !2745 {
    #dbg_value(ptr %0, !2747, !DIExpression(), !2748)
  %2 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2749
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2751
  br i1 %3, label %6, label %4, !dbg !2752

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !2753
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !2755
  br label %6, !dbg !2756

6:                                                ; preds = %4, %1
  ret void, !dbg !2757
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFlash_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !2758 {
    #dbg_value(ptr %0, !2762, !DIExpression(), !2765)
    #dbg_value(ptr %1, !2763, !DIExpression(), !2765)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2766
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2767
    #dbg_value(ptr addrspace(271) %4, !2764, !DIExpression(), !2765)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2768
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 80) #12, !dbg !2769
  %p32fix.2 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(48) %p32fix.2, ptr noundef nonnull align 16 dereferenceable(48) %1, i64 48, i1 false), !dbg !2770
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2771
  %8 = load float, ptr addrspace(271) %7, align 16, !dbg !2772
  %9 = fmul float %8, 3.000000e+01, !dbg !2773
  store float %9, ptr addrspace(271) %7, align 16, !dbg !2774
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !2775
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !2776
  %12 = fmul float %11, 3.000000e+01, !dbg !2777
  store float %12, ptr addrspace(271) %10, align 4, !dbg !2778
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !2779
  %14 = load float, ptr addrspace(271) %13, align 8, !dbg !2780
  %15 = fmul float %14, 3.000000e+01, !dbg !2781
  store float %15, ptr addrspace(271) %13, align 8, !dbg !2782
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !2783
  store float %9, ptr addrspace(271) %16, align 4, !dbg !2784
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !2785
  store float %15, ptr addrspace(271) %17, align 8, !dbg !2786
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2787
  store float 1.000000e+00, ptr addrspace(271) %18, align 16, !dbg !2788
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !2789
  store i32 1, ptr addrspace(271) %19, align 16, !dbg !2790
  %20 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2791
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !2792
  store i32 1, ptr addrspace(271) %21, align 4, !dbg !2793
  %22 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2794
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !2795
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !2796
  %24 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2797
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 8, !dbg !2798
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !2799
  ret void, !dbg !2800
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftFlash_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !2801 {
    #dbg_value(ptr %0, !2803, !DIExpression(), !2804)
  %2 = load ptr addrspace(271), ptr @gEftFlash, align 4, !dbg !2805
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !2806
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !2807
  ret void, !dbg !2808
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFlash_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !2809 {
    #dbg_value(ptr %0, !2811, !DIExpression(), !2812)
  tail call void @BtlTask_SetDead(ptr noundef %0) #12, !dbg !2813
  ret void, !dbg !2814
}

; Function Attrs: noimplicitfloat
declare !dbg !2815 dso_local i32 @BtlCharApi_GetMemberUnk60(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftFlash_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2816 {
  %2 = alloca %struct.EftQVec, align 16, !DIAssignID !2830
    #dbg_assign(i1 poison, !2820, !DIExpression(), !2830, ptr %2, !DIExpression(), !2831)
  %3 = alloca %struct.EftQVec, align 16, !DIAssignID !2832
    #dbg_assign(i1 poison, !2821, !DIExpression(), !2832, ptr %3, !DIExpression(), !2831)
    #dbg_value(ptr %0, !2818, !DIExpression(), !2831)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2833
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2834
    #dbg_value(ptr addrspace(271) %5, !2819, !DIExpression(), !2831)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !2835
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !2836
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftFlash_Draw.clear, i64 16, i1 false), !dbg !2837, !DIAssignID !2838
    #dbg_assign(i1 poison, !2821, !DIExpression(), !2838, ptr %3, !DIExpression(), !2831)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 28, !dbg !2839
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2839
  %8 = icmp sgt i32 %7, -1, !dbg !2842
  br i1 %8, label %9, label %12, !dbg !2843

9:                                                ; preds = %1
  %10 = tail call i32 @Port_StoryActive() #12, !dbg !2844
  %11 = icmp eq i32 %10, 0, !dbg !2845
  br i1 %11, label %12, label %46, !dbg !2846

12:                                               ; preds = %9, %1
  %13 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2847
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !2848
  %15 = load float, ptr addrspace(271) %14, align 16, !dbg !2848
  call void @Vec4_Lerp(ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef %13, float noundef %15) #12, !dbg !2849
  %16 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !2850
    #dbg_value(ptr addrspace(271) %16, !2822, !DIExpression(), !2831)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 64, !dbg !2851
  store ptr addrspace(271) %17, ptr @gOtCur, align 4, !dbg !2852
  store i32 536870915, ptr addrspace(271) %16, align 8, !dbg !2853
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !2854
  store i32 1342177283, ptr addrspace(271) %18, align 4, !dbg !2855
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 32, !dbg !2856
  store i64 70, ptr addrspace(271) %19, align 8, !dbg !2857
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !2858
  store i32 268435456, ptr addrspace(271) %20, align 8, !dbg !2859
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !2860
  store i64 4899916394579132417, ptr addrspace(271) %21, align 8, !dbg !2861
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 24, !dbg !2862
  store i64 17424, ptr addrspace(271) %22, align 8, !dbg !2863
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !2864
  store ptr addrspace(271) null, ptr addrspace(271) %23, align 4, !dbg !2865
  %24 = load float, ptr %2, align 16, !dbg !2866
  %25 = fptoui float %24 to i8, !dbg !2867
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 40, !dbg !2868
  store i8 %25, ptr addrspace(271) %26, align 8, !dbg !2869
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2870
  %28 = load float, ptr %27, align 4, !dbg !2871
  %29 = fptoui float %28 to i8, !dbg !2872
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 41, !dbg !2873
  store i8 %29, ptr addrspace(271) %30, align 1, !dbg !2874
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2875
  %32 = load float, ptr %31, align 8, !dbg !2876
  %33 = fptoui float %32 to i8, !dbg !2877
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 42, !dbg !2878
  store i8 %33, ptr addrspace(271) %34, align 2, !dbg !2879
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2880
  %36 = load float, ptr %35, align 4, !dbg !2881
  %37 = fptoui float %36 to i8, !dbg !2882
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 43, !dbg !2883
  store i8 %37, ptr addrspace(271) %38, align 1, !dbg !2884
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 48, !dbg !2885
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 56, !dbg !2886
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 44, !dbg !2887
  store float 1.000000e+00, ptr addrspace(271) %41, align 4, !dbg !2888
  store i64 -2382336000, ptr addrspace(271) %39, align 8, !dbg !2889
  store i64 -1912565760, ptr addrspace(271) %40, align 8, !dbg !2890
  %42 = load ptr addrspace(271), ptr @gOtLast, align 4, !dbg !2891
    #dbg_value(ptr addrspace(271) %42, !2823, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !2831)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 12, !dbg !2892
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !2892
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !2893
  store ptr addrspace(271) %16, ptr addrspace(271) %45, align 4, !dbg !2894
  store ptr addrspace(271) %16, ptr addrspace(271) %43, align 4, !dbg !2895
  br label %46, !dbg !2896

46:                                               ; preds = %9, %12
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !2896
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !2896
  ret void, !dbg !2897
}

; Function Attrs: noimplicitfloat
declare !dbg !2898 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2901 dso_local void @Vec4_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2904 dso_local i32 @BtlCharApi_IsInRushSequence(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2905 dso_local i32 @BtlCharApi_GetRushFinishPhase(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2906 dso_local i32 @BtlCharApi_TestFlag2B(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTrail_Start(ptr noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7) local_unnamed_addr #0 !dbg !2907 {
  %9 = alloca %struct.EftTrail, align 8, !DIAssignID !2921
    #dbg_assign(i1 poison, !2919, !DIExpression(), !2921, ptr %9, !DIExpression(), !2922)
    #dbg_value(ptr %0, !2911, !DIExpression(), !2922)
    #dbg_value(ptr %1, !2912, !DIExpression(), !2922)
    #dbg_value(i32 %2, !2913, !DIExpression(), !2922)
    #dbg_value(ptr %3, !2914, !DIExpression(), !2922)
    #dbg_value(float %4, !2915, !DIExpression(), !2922)
    #dbg_value(float %5, !2916, !DIExpression(), !2922)
    #dbg_value(float %6, !2917, !DIExpression(), !2922)
    #dbg_value(float %7, !2918, !DIExpression(), !2922)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #14, !dbg !2923
  %10 = call ptr @memset(ptr noundef nonnull %9, i32 noundef 0, i32 noundef 544) #12, !dbg !2924
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 432, !dbg !2925
  store i32 20, ptr %11, align 8, !dbg !2926, !DIAssignID !2927
    #dbg_assign(i32 20, !2919, !DIExpression(DW_OP_LLVM_fragment, 3456, 32), !2927, ptr %11, !DIExpression(), !2922)
  %12 = call i32 @Battle_IsSplitScreen() #12, !dbg !2928
  %13 = icmp eq i32 %12, 0, !dbg !2930
  br i1 %13, label %15, label %14, !dbg !2931

14:                                               ; preds = %8
  store i32 15, ptr %11, align 8, !dbg !2932, !DIAssignID !2934
    #dbg_assign(i32 15, !2919, !DIExpression(DW_OP_LLVM_fragment, 3456, 32), !2934, ptr %11, !DIExpression(), !2922)
  br label %15, !dbg !2935

15:                                               ; preds = %14, %8
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 64, !dbg !2936
  call void @Vec4_Copy(ptr noundef nonnull %16, ptr noundef %0) #12, !dbg !2937
    #dbg_value(i32 0, !2920, !DIExpression(), !2922)
  %17 = load i32, ptr %11, align 8, !dbg !2938
  %18 = icmp sgt i32 %17, 0, !dbg !2940
  br i1 %18, label %19, label %28, !dbg !2941

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr %9, i64 112
  br label %21, !dbg !2941

21:                                               ; preds = %19, %21
  %22 = phi i64 [ 0, %19 ], [ %24, %21 ]
    #dbg_value(i64 %22, !2920, !DIExpression(), !2922)
  %23 = getelementptr inbounds nuw %struct.Vec4, ptr %20, i64 %22, !dbg !2942
  call void @Vec4_Copy(ptr noundef nonnull %23, ptr noundef %0) #12, !dbg !2944
  %24 = add nuw nsw i64 %22, 1, !dbg !2945
    #dbg_value(i64 %24, !2920, !DIExpression(), !2922)
  %25 = load i32, ptr %11, align 8, !dbg !2938
  %26 = sext i32 %25 to i64, !dbg !2946
  %27 = icmp slt i64 %24, %26, !dbg !2946
  br i1 %27, label %21, label %28, !dbg !2947, !llvm.loop !2948

28:                                               ; preds = %21, %15
  %29 = getelementptr inbounds nuw i8, ptr %9, i64 80, !dbg !2951
  call void @Vec4_Copy(ptr noundef nonnull %29, ptr noundef %1) #12, !dbg !2952
  call void @Vec3_Normalize(ptr noundef nonnull %29, ptr noundef nonnull %29) #12, !dbg !2953
  %30 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !2954
  store float %4, ptr %30, align 4, !dbg !2955, !DIAssignID !2956
    #dbg_assign(float %4, !2919, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2956, ptr %30, !DIExpression(), !2922)
  %31 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !2957
  store float %5, ptr %31, align 8, !dbg !2958, !DIAssignID !2959
    #dbg_assign(float %5, !2919, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2959, ptr %31, !DIExpression(), !2922)
  %32 = getelementptr inbounds nuw i8, ptr %9, i64 20, !dbg !2960
  store float %6, ptr %32, align 4, !dbg !2961, !DIAssignID !2962
    #dbg_assign(float %6, !2919, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2962, ptr %32, !DIExpression(), !2922)
  %33 = getelementptr inbounds nuw i8, ptr %9, i64 24, !dbg !2963
  store float %7, ptr %33, align 8, !dbg !2964, !DIAssignID !2965
    #dbg_assign(float %7, !2919, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2965, ptr %33, !DIExpression(), !2922)
  %34 = getelementptr inbounds nuw i8, ptr %9, i64 36, !dbg !2966
  store i32 %2, ptr %34, align 4, !dbg !2967, !DIAssignID !2968
    #dbg_assign(i32 %2, !2919, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2968, ptr %34, !DIExpression(), !2922)
  %35 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2969
  %36 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !2970
  store ptr addrspace(271) %35, ptr %36, align 8, !dbg !2971, !DIAssignID !2972
    #dbg_assign(ptr addrspace(271) %35, !2919, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2972, ptr %36, !DIExpression(), !2922)
  %37 = getelementptr inbounds nuw i8, ptr %9, i64 440, !dbg !2973
  store i32 4, ptr %37, align 8, !dbg !2974, !DIAssignID !2975
    #dbg_assign(i32 4, !2919, !DIExpression(DW_OP_LLVM_fragment, 3520, 32), !2975, ptr %37, !DIExpression(), !2922)
  %38 = load ptr addrspace(271), ptr @gEftTrail, align 4, !dbg !2976
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2977
  store ptr addrspace(271) %39, ptr %9, align 8, !dbg !2978, !DIAssignID !2979
    #dbg_assign(ptr addrspace(271) %39, !2919, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2979, ptr %9, !DIExpression(), !2922)
  %40 = getelementptr inbounds nuw i8, ptr %9, i64 436, !dbg !2980
  store i32 0, ptr %40, align 4, !dbg !2981, !DIAssignID !2982
    #dbg_assign(i32 0, !2919, !DIExpression(DW_OP_LLVM_fragment, 3488, 32), !2982, ptr %40, !DIExpression(), !2922)
  %41 = load ptr addrspace(271), ptr addrspace(271) %38, align 8, !dbg !2983
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !2984
  %43 = call ptr @BtlTaskList_AddTail(ptr noundef %42, ptr noundef nonnull @gEftTrailClass, ptr noundef nonnull %9) #12, !dbg !2985
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #14, !dbg !2986
  ret void, !dbg !2987
}

; Function Attrs: noimplicitfloat
declare !dbg !2988 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTrail_StartOwned(i8 noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, float noundef %5) local_unnamed_addr #0 !dbg !2989 {
  %7 = alloca %struct.EftTrail, align 8, !DIAssignID !3003
    #dbg_assign(i1 poison, !3000, !DIExpression(), !3003, ptr %7, !DIExpression(), !3004)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !3005
    #dbg_assign(i1 poison, !3001, !DIExpression(), !3005, ptr %8, !DIExpression(), !3004)
    #dbg_value(i8 %0, !2994, !DIExpression(), !3004)
    #dbg_value(i32 %1, !2995, !DIExpression(), !3004)
    #dbg_value(ptr %2, !2996, !DIExpression(), !3004)
    #dbg_value(ptr %3, !2997, !DIExpression(), !3004)
    #dbg_value(ptr %4, !2998, !DIExpression(), !3004)
    #dbg_value(float %5, !2999, !DIExpression(), !3004)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #14, !dbg !3006
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #14, !dbg !3007
  %9 = call ptr @memset(ptr noundef nonnull %8, i32 noundef 0, i32 noundef 16) #12, !dbg !3008
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !3009
  store float 1.000000e+00, ptr %10, align 4, !dbg !3010, !DIAssignID !3011
    #dbg_assign(float 1.000000e+00, !3001, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3011, ptr %10, !DIExpression(), !3004)
  %11 = call ptr @memset(ptr noundef nonnull %7, i32 noundef 0, i32 noundef 544) #12, !dbg !3012
  %12 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !3013
  store i32 %1, ptr %12, align 4, !dbg !3014, !DIAssignID !3015
    #dbg_assign(i32 %1, !3000, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3015, ptr %12, !DIExpression(), !3004)
  %13 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !3016
  store i8 %0, ptr %13, align 8, !dbg !3017, !DIAssignID !3018
    #dbg_assign(i8 %0, !3000, !DIExpression(DW_OP_LLVM_fragment, 64, 8), !3018, ptr %13, !DIExpression(), !3004)
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 432, !dbg !3019
  store i32 20, ptr %14, align 8, !dbg !3020, !DIAssignID !3021
    #dbg_assign(i32 20, !3000, !DIExpression(DW_OP_LLVM_fragment, 3456, 32), !3021, ptr %14, !DIExpression(), !3004)
  %15 = call i32 @Battle_IsSplitScreen() #12, !dbg !3022
  %16 = icmp eq i32 %15, 0, !dbg !3024
  br i1 %16, label %18, label %17, !dbg !3025

17:                                               ; preds = %6
  store i32 8, ptr %14, align 8, !dbg !3026, !DIAssignID !3028
    #dbg_assign(i32 8, !3000, !DIExpression(DW_OP_LLVM_fragment, 3456, 32), !3028, ptr %14, !DIExpression(), !3004)
  br label %18, !dbg !3029

18:                                               ; preds = %17, %6
  %19 = getelementptr inbounds nuw i8, ptr %7, i64 64, !dbg !3030
  call void @Vec4_Copy(ptr noundef nonnull %19, ptr noundef %2) #12, !dbg !3031
    #dbg_value(i32 0, !3002, !DIExpression(), !3004)
  %20 = load i32, ptr %14, align 8, !dbg !3032
  %21 = icmp sgt i32 %20, 0, !dbg !3034
  br i1 %21, label %22, label %31, !dbg !3035

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %7, i64 112
  br label %24, !dbg !3035

24:                                               ; preds = %22, %24
  %25 = phi i64 [ 0, %22 ], [ %27, %24 ]
    #dbg_value(i64 %25, !3002, !DIExpression(), !3004)
  %26 = getelementptr inbounds nuw %struct.Vec4, ptr %23, i64 %25, !dbg !3036
  call void @Vec4_Copy(ptr noundef nonnull %26, ptr noundef %2) #12, !dbg !3038
  %27 = add nuw nsw i64 %25, 1, !dbg !3039
    #dbg_value(i64 %27, !3002, !DIExpression(), !3004)
  %28 = load i32, ptr %14, align 8, !dbg !3032
  %29 = sext i32 %28 to i64, !dbg !3040
  %30 = icmp slt i64 %27, %29, !dbg !3040
  br i1 %30, label %24, label %31, !dbg !3041, !llvm.loop !3042

31:                                               ; preds = %24, %18
  %32 = getelementptr inbounds nuw i8, ptr %7, i64 80, !dbg !3045
  call void @Vec4_Copy(ptr noundef nonnull %32, ptr noundef nonnull %8) #12, !dbg !3046
  call void @Vec3_Normalize(ptr noundef nonnull %32, ptr noundef nonnull %32) #12, !dbg !3047
  %33 = getelementptr inbounds nuw i8, ptr %7, i64 96, !dbg !3048
  call void @Vec4_Copy(ptr noundef nonnull %33, ptr noundef %3) #12, !dbg !3049
  %34 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !3050
  store float 1.000000e+00, ptr %34, align 4, !dbg !3051, !DIAssignID !3052
    #dbg_assign(float 1.000000e+00, !3000, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3052, ptr %34, !DIExpression(), !3004)
  %35 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !3053
  store float 1.000000e+00, ptr %35, align 8, !dbg !3054, !DIAssignID !3055
    #dbg_assign(float 1.000000e+00, !3000, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3055, ptr %35, !DIExpression(), !3004)
  %36 = getelementptr inbounds nuw i8, ptr %7, i64 20, !dbg !3056
  store float 0x3FC9999980000000, ptr %36, align 4, !dbg !3057, !DIAssignID !3058
    #dbg_assign(float 0x3FC9999980000000, !3000, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3058, ptr %36, !DIExpression(), !3004)
  %37 = getelementptr inbounds nuw i8, ptr %7, i64 24, !dbg !3059
  store float 0x3F847AE140000000, ptr %37, align 8, !dbg !3060, !DIAssignID !3061
    #dbg_assign(float 0x3F847AE140000000, !3000, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3061, ptr %37, !DIExpression(), !3004)
  %38 = getelementptr inbounds nuw i8, ptr %7, i64 28, !dbg !3062
  store float %5, ptr %38, align 4, !dbg !3063, !DIAssignID !3064
    #dbg_assign(float %5, !3000, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3064, ptr %38, !DIExpression(), !3004)
  %39 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !3065
  store float %5, ptr %39, align 8, !dbg !3066, !DIAssignID !3067
    #dbg_assign(float %5, !3000, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3067, ptr %39, !DIExpression(), !3004)
  %40 = getelementptr inbounds nuw i8, ptr %7, i64 36, !dbg !3068
  store i32 -1, ptr %40, align 4, !dbg !3069, !DIAssignID !3070
    #dbg_assign(i32 -1, !3000, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3070, ptr %40, !DIExpression(), !3004)
  %41 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3071
  store ptr addrspace(271) %41, ptr %7, align 8, !dbg !3072, !DIAssignID !3073
    #dbg_assign(ptr addrspace(271) %41, !3000, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3073, ptr %7, !DIExpression(), !3004)
  %42 = getelementptr inbounds nuw i8, ptr %7, i64 436, !dbg !3074
  store i32 0, ptr %42, align 4, !dbg !3075, !DIAssignID !3076
    #dbg_assign(i32 0, !3000, !DIExpression(DW_OP_LLVM_fragment, 3488, 32), !3076, ptr %42, !DIExpression(), !3004)
  %43 = getelementptr inbounds nuw i8, ptr %7, i64 440, !dbg !3077
  store i32 4, ptr %43, align 8, !dbg !3078, !DIAssignID !3079
    #dbg_assign(i32 4, !3000, !DIExpression(DW_OP_LLVM_fragment, 3520, 32), !3079, ptr %43, !DIExpression(), !3004)
  %44 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !3080
  store ptr addrspace(271) addrspacecast (ptr @gEftTrailOrigin to ptr addrspace(271)), ptr %44, align 8, !dbg !3081, !DIAssignID !3082
    #dbg_assign(ptr addrspace(271) addrspacecast (ptr @gEftTrailOrigin to ptr addrspace(271)), !3000, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !3082, ptr %44, !DIExpression(), !3004)
    #dbg_value(ptr %7, !3083, !DIExpression(), !3091)
    #dbg_value(ptr %4, !3089, !DIExpression(), !3091)
    #dbg_value(i32 0, !3090, !DIExpression(), !3091)
  %45 = getelementptr inbounds nuw i8, ptr %7, i64 448
    #dbg_value(i64 0, !3090, !DIExpression(), !3091)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %45, ptr noundef nonnull readonly align 8 dereferenceable(16) %4, i64 16, i1 false), !dbg !3093, !DIAssignID !3096
    #dbg_assign(i1 poison, !3000, !DIExpression(DW_OP_LLVM_fragment, 3584, 128), !3096, ptr %45, !DIExpression(), !3004)
    #dbg_value(i64 1, !3090, !DIExpression(), !3091)
  %46 = getelementptr inbounds nuw i8, ptr %7, i64 464, !dbg !3097
  %47 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !3098
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %46, ptr noundef nonnull readonly align 8 dereferenceable(16) %47, i64 16, i1 false), !dbg !3099, !DIAssignID !3100
    #dbg_assign(i1 poison, !3000, !DIExpression(DW_OP_LLVM_fragment, 3712, 128), !3100, ptr %46, !DIExpression(), !3004)
    #dbg_value(i64 2, !3090, !DIExpression(), !3091)
  %48 = getelementptr inbounds nuw i8, ptr %7, i64 480, !dbg !3097
  %49 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !3098
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %48, ptr noundef nonnull readonly align 8 dereferenceable(16) %49, i64 16, i1 false), !dbg !3101, !DIAssignID !3102
    #dbg_assign(i1 poison, !3000, !DIExpression(DW_OP_LLVM_fragment, 3840, 128), !3102, ptr %48, !DIExpression(), !3004)
    #dbg_value(i64 3, !3090, !DIExpression(), !3091)
  %50 = getelementptr inbounds nuw i8, ptr %7, i64 496, !dbg !3097
  %51 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !3098
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %50, ptr noundef nonnull readonly align 8 dereferenceable(16) %51, i64 16, i1 false), !dbg !3103, !DIAssignID !3104
    #dbg_assign(i1 poison, !3000, !DIExpression(DW_OP_LLVM_fragment, 3968, 128), !3104, ptr %50, !DIExpression(), !3004)
    #dbg_value(i64 4, !3090, !DIExpression(), !3091)
  %52 = load ptr addrspace(271), ptr @gEftTrail, align 4, !dbg !3105
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 8, !dbg !3106
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !3105
  %55 = call ptr @BtlTaskList_AddTail(ptr noundef %54, ptr noundef nonnull @gEftTrailClass, ptr noundef nonnull %7) #12, !dbg !3107
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #14, !dbg !3108
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #14, !dbg !3108
  ret void, !dbg !3109
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftTrail_SetTextures(ptr noundef writeonly captures(none) initializes((448, 512)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #9 !dbg !3084 {
    #dbg_value(ptr %0, !3083, !DIExpression(), !3110)
    #dbg_value(ptr %1, !3089, !DIExpression(), !3110)
    #dbg_value(i32 0, !3090, !DIExpression(), !3110)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 448
    #dbg_value(i32 0, !3090, !DIExpression(), !3110)
    #dbg_value(i64 0, !3090, !DIExpression(), !3110)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) %1, i64 16, i1 false), !dbg !3111
    #dbg_value(i64 1, !3090, !DIExpression(), !3110)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !3112
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3113
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, ptr noundef nonnull align 8 dereferenceable(16) %5, i64 16, i1 false), !dbg !3114
    #dbg_value(i64 2, !3090, !DIExpression(), !3110)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 480, !dbg !3112
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3113
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(16) %7, i64 16, i1 false), !dbg !3115
    #dbg_value(i64 3, !3090, !DIExpression(), !3110)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 496, !dbg !3112
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3113
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %8, ptr noundef nonnull align 8 dereferenceable(16) %9, i64 16, i1 false), !dbg !3116
    #dbg_value(i64 4, !3090, !DIExpression(), !3110)
  ret void, !dbg !3117
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftTrail_End(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !3118 {
    #dbg_value(ptr %0, !3120, !DIExpression(), !3123)
    #dbg_value(i32 %1, !3121, !DIExpression(), !3123)
  %3 = icmp eq ptr %0, null, !dbg !3124
  br i1 %3, label %16, label %4, !dbg !3126

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3127
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !3127
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !3129
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftTrail_Update to ptr addrspace(271)), !dbg !3130
  br i1 %8, label %9, label %16, !dbg !3131

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3132
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !3133
    #dbg_value(ptr addrspace(271) %11, !3122, !DIExpression(), !3123)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !3134
  store i32 %1, ptr addrspace(271) %12, align 4, !dbg !3135
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 40, !dbg !3136
  %14 = load i32, ptr addrspace(271) %13, align 8, !dbg !3137
  %15 = or i32 %14, 1, !dbg !3138
  store i32 %15, ptr addrspace(271) %13, align 8, !dbg !3139
  br label %16, !dbg !3140

16:                                               ; preds = %4, %2, %9
  ret void, !dbg !3141
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTrail_Update(ptr noundef %0) #0 !dbg !3142 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3154
    #dbg_assign(i1 poison, !3146, !DIExpression(), !3154, ptr %2, !DIExpression(), !3155)
    #dbg_value(ptr %0, !3144, !DIExpression(), !3155)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3156
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3157
    #dbg_value(ptr addrspace(271) %4, !3145, !DIExpression(), !3155)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !3158
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !3159
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !3159
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !3160
  %8 = load i8, ptr addrspace(271) %7, align 8, !dbg !3160
  %9 = zext i8 %8 to i32, !dbg !3161
  %10 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %6, i32 noundef %9) #12, !dbg !3162
  %11 = icmp eq i32 %10, 0, !dbg !3163
  br i1 %11, label %12, label %83, !dbg !3164

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !3165
  %14 = load i32, ptr addrspace(271) %13, align 8, !dbg !3165
  %15 = and i32 %14, 1, !dbg !3166
  %16 = icmp eq i32 %15, 0, !dbg !3167
  br i1 %16, label %17, label %49, !dbg !3168

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 432, !dbg !3169
  %19 = load i32, ptr addrspace(271) %18, align 8, !dbg !3169
    #dbg_value(i32 %19, !3147, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3155)
  %20 = icmp sgt i32 %19, 1, !dbg !3170
  br i1 %20, label %21, label %32, !dbg !3172

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112
  br label %23, !dbg !3172

23:                                               ; preds = %21, %23
  %24 = phi i32 [ %19, %21 ], [ %25, %23 ]
    #dbg_value(i32 %24, !3147, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3155)
  %25 = add nsw i32 %24, -1, !dbg !3173
    #dbg_value(i32 %25, !3147, !DIExpression(), !3155)
  %26 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %22, i32 %25, !dbg !3174
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !3176
  %28 = getelementptr %struct.Vec4, ptr addrspace(271) %22, i32 %24, !dbg !3177
  %29 = getelementptr i8, ptr addrspace(271) %28, i32 -32, !dbg !3177
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !3178
  tail call void @Vec4_Copy(ptr noundef %27, ptr noundef %30) #12, !dbg !3179
    #dbg_value(i32 %25, !3147, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3155)
  %31 = icmp samesign ugt i32 %24, 2, !dbg !3180
  br i1 %31, label %23, label %32, !dbg !3181, !llvm.loop !3182

32:                                               ; preds = %23, %17
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !3185
    #dbg_value(ptr addrspace(271) %33, !3148, !DIExpression(), !3186)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !3187
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 8, !dbg !3187
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !3188
  %37 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !3189
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef %36, ptr noundef %37) #12, !dbg !3190
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !3191
    #dbg_value(ptr addrspace(271) %38, !3153, !DIExpression(), !3186)
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #12, !dbg !3192
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !3193
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !3193
  call void @Vec3_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %40) #12, !dbg !3194
  %41 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !3195
  call void @Vec3_Add(ptr noundef %41, ptr noundef %41, ptr noundef nonnull %2) #12, !dbg !3196
  call void @Vec3_Normalize(ptr noundef %41, ptr noundef %41) #12, !dbg !3197
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !3198
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !3198
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef %41, float noundef %43) #12, !dbg !3199
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !3200
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !3201
  call void @Vec4_Copy(ptr noundef %45, ptr noundef %37) #12, !dbg !3202
  %46 = load i32, ptr addrspace(271) %13, align 8, !dbg !3203
  %47 = and i32 %46, 1, !dbg !3205
  %48 = icmp eq i32 %47, 0, !dbg !3206
  br label %49, !dbg !3207

49:                                               ; preds = %32, %12
  %50 = phi i1 [ %48, %32 ], [ false, %12 ], !dbg !3205
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !3208
  %52 = load float, ptr addrspace(271) %51, align 8, !dbg !3208
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !3209
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !3210
  %55 = fadd float %52, %54, !dbg !3211
  %56 = fcmp ogt float %55, 1.000000e+02, !dbg !3212
  %57 = select i1 %56, float 1.000000e+02, float %55, !dbg !3214
  store float %57, ptr addrspace(271) %53, align 4, !dbg !3215
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !3216
  %59 = load float, ptr addrspace(271) %58, align 8, !dbg !3216
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !3217
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !3218
  %62 = fadd float %59, %61, !dbg !3219
  store float %62, ptr addrspace(271) %60, align 4, !dbg !3220
  br i1 %50, label %75, label %63, !dbg !3221

63:                                               ; preds = %49
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !3222
  %65 = load float, ptr addrspace(271) %64, align 8, !dbg !3222
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 44, !dbg !3224
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !3224
  %68 = sitofp i32 %67 to float, !dbg !3225
  %69 = fdiv float %65, %68, !dbg !3226
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !3227
  %71 = load float, ptr addrspace(271) %70, align 4, !dbg !3228
  %72 = fsub float %71, %69, !dbg !3229
  store float %72, ptr addrspace(271) %70, align 4, !dbg !3230
  %73 = fcmp ugt float %72, 0x3FB9999980000000, !dbg !3231
  br i1 %73, label %75, label %74, !dbg !3233

74:                                               ; preds = %63
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !3234
  br label %75, !dbg !3236

75:                                               ; preds = %63, %74, %49
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !3237
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !3237
  %78 = icmp sgt i32 %77, -1, !dbg !3239
  br i1 %78, label %79, label %83, !dbg !3240

79:                                               ; preds = %75
  %80 = add nsw i32 %77, -1, !dbg !3241
  store i32 %80, ptr addrspace(271) %76, align 4, !dbg !3244
  %81 = icmp samesign ult i32 %77, 2, !dbg !3245
  br i1 %81, label %82, label %83, !dbg !3246

82:                                               ; preds = %79
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !3247
  br label %83, !dbg !3249

83:                                               ; preds = %75, %82, %79, %1
  %84 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3250
    #dbg_value(ptr %84, !3251, !DIExpression(), !3257)
  %85 = load ptr addrspace(271), ptr %84, align 8, !dbg !3259
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 260, !dbg !3261
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !3261
  %88 = getelementptr inbounds nuw i8, ptr %84, i64 436, !dbg !3262
  %89 = load i32, ptr %88, align 4, !dbg !3262
  %90 = shl nuw i32 1, %89, !dbg !3263
  %91 = and i32 %90, %87, !dbg !3264
  %92 = icmp eq i32 %91, 0, !dbg !3265
  %93 = getelementptr inbounds nuw i8, ptr %84, i64 440
  %94 = load i32, ptr %93, align 8
    #dbg_value(i32 0, !3256, !DIExpression(), !3257)
  %95 = icmp sgt i32 %94, 0, !dbg !3266
  br i1 %92, label %105, label %96, !dbg !3267

96:                                               ; preds = %83
  br i1 %95, label %97, label %175, !dbg !3268

97:                                               ; preds = %96
  %98 = getelementptr %struct.EftQTex, ptr addrspace(271) %85, i32 %89
  %99 = getelementptr inbounds nuw i8, ptr %84, i64 512
  %100 = zext nneg i32 %94 to i64, !dbg !3270
  %101 = and i64 %100, 3, !dbg !3272
  %102 = icmp ult i32 %94, 4, !dbg !3272
  br i1 %102, label %162, label %103, !dbg !3272

103:                                              ; preds = %97
  %104 = and i64 %100, 2147483644, !dbg !3268
  br label %135, !dbg !3268

105:                                              ; preds = %83
  br i1 %95, label %106, label %129, !dbg !3273

106:                                              ; preds = %105
  %107 = getelementptr inbounds nuw i8, ptr %84, i64 448
  %108 = getelementptr inbounds nuw i8, ptr %84, i64 512
  br label %109, !dbg !3273

109:                                              ; preds = %109, %106
  %110 = phi i64 [ 0, %106 ], [ %119, %109 ]
    #dbg_value(i64 %110, !3256, !DIExpression(), !3257)
  %111 = getelementptr inbounds nuw %struct.EftQTex, ptr %107, i64 %110, !dbg !3275
  %112 = call i64 @EftVram_AddTex(ptr noundef nonnull %111, i32 noundef 1, i32 noundef 0) #12, !dbg !3278
  %113 = getelementptr inbounds nuw i64, ptr %108, i64 %110, !dbg !3279
  store i64 %112, ptr %113, align 8, !dbg !3280
  %114 = load ptr addrspace(271), ptr %84, align 8, !dbg !3281
  %115 = load i32, ptr %88, align 4, !dbg !3282
  %116 = getelementptr %struct.EftQTex, ptr addrspace(271) %114, i32 %115, !dbg !3283
  %117 = trunc nuw nsw i64 %110 to i32, !dbg !3283
  %118 = getelementptr %struct.EftQTex, ptr addrspace(271) %116, i32 %117, !dbg !3283
  store i64 %112, ptr addrspace(271) %118, align 8, !dbg !3284
  %119 = add nuw nsw i64 %110, 1, !dbg !3285
    #dbg_value(i64 %119, !3256, !DIExpression(), !3257)
  %120 = load i32, ptr %93, align 8, !dbg !3286
  %121 = sext i32 %120 to i64, !dbg !3287
  %122 = icmp slt i64 %119, %121, !dbg !3287
  br i1 %122, label %109, label %123, !dbg !3288, !llvm.loop !3289

123:                                              ; preds = %109
  %124 = load i32, ptr %88, align 4, !dbg !3292
  %125 = load ptr addrspace(271), ptr %84, align 8, !dbg !3293
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 260
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !3294
  %128 = shl nuw i32 1, %124, !dbg !3295
  br label %129, !dbg !3292

129:                                              ; preds = %123, %105
  %130 = phi i32 [ %128, %123 ], [ %90, %105 ], !dbg !3295
  %131 = phi i32 [ %127, %123 ], [ %87, %105 ], !dbg !3294
  %132 = phi ptr addrspace(271) [ %125, %123 ], [ %85, %105 ], !dbg !3293
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 260, !dbg !3296
  %134 = or i32 %131, %130, !dbg !3297
  store i32 %134, ptr addrspace(271) %133, align 4, !dbg !3298
  br label %175, !dbg !3299

135:                                              ; preds = %135, %103
  %136 = phi i64 [ 0, %103 ], [ %157, %135 ]
  %137 = phi i64 [ 0, %103 ], [ %158, %135 ]
    #dbg_value(i64 %136, !3256, !DIExpression(), !3257)
  %138 = trunc nuw nsw i64 %136 to i32, !dbg !3300
  %139 = getelementptr %struct.EftQTex, ptr addrspace(271) %98, i32 %138, !dbg !3300
  %140 = load i64, ptr addrspace(271) %139, align 8, !dbg !3302
  %141 = getelementptr inbounds nuw i64, ptr %99, i64 %136, !dbg !3303
  store i64 %140, ptr %141, align 8, !dbg !3304
  %142 = or disjoint i64 %136, 1, !dbg !3305
    #dbg_value(i64 %142, !3256, !DIExpression(), !3257)
  %143 = trunc nuw nsw i64 %142 to i32, !dbg !3300
  %144 = getelementptr %struct.EftQTex, ptr addrspace(271) %98, i32 %143, !dbg !3300
  %145 = load i64, ptr addrspace(271) %144, align 8, !dbg !3306
  %146 = getelementptr inbounds nuw i64, ptr %99, i64 %142, !dbg !3303
  store i64 %145, ptr %146, align 8, !dbg !3307
  %147 = or disjoint i64 %136, 2, !dbg !3308
    #dbg_value(i64 %147, !3256, !DIExpression(), !3257)
  %148 = trunc nuw nsw i64 %147 to i32, !dbg !3300
  %149 = getelementptr %struct.EftQTex, ptr addrspace(271) %98, i32 %148, !dbg !3300
  %150 = load i64, ptr addrspace(271) %149, align 8, !dbg !3309
  %151 = getelementptr inbounds nuw i64, ptr %99, i64 %147, !dbg !3303
  store i64 %150, ptr %151, align 8, !dbg !3310
  %152 = or disjoint i64 %136, 3, !dbg !3311
    #dbg_value(i64 %152, !3256, !DIExpression(), !3257)
  %153 = trunc nuw nsw i64 %152 to i32, !dbg !3300
  %154 = getelementptr %struct.EftQTex, ptr addrspace(271) %98, i32 %153, !dbg !3300
  %155 = load i64, ptr addrspace(271) %154, align 8, !dbg !3312
  %156 = getelementptr inbounds nuw i64, ptr %99, i64 %152, !dbg !3303
  store i64 %155, ptr %156, align 8, !dbg !3313
  %157 = add nuw nsw i64 %136, 4, !dbg !3314
    #dbg_value(i64 %157, !3256, !DIExpression(), !3257)
  %158 = add i64 %137, 4, !dbg !3315
  %159 = icmp eq i64 %158, %104, !dbg !3315
  br i1 %159, label %160, label %135, !dbg !3315, !llvm.loop !3316

160:                                              ; preds = %135
  %161 = icmp eq i64 %101, 0, !dbg !3272
  br i1 %161, label %175, label %162, !dbg !3272

162:                                              ; preds = %160, %97
  %163 = phi i64 [ 0, %97 ], [ %157, %160 ]
  %164 = icmp ne i64 %101, 0, !dbg !3318
  call void @llvm.assume(i1 %164), !dbg !3318
  br label %165, !dbg !3318

165:                                              ; preds = %165, %162
  %166 = phi i64 [ %163, %162 ], [ %172, %165 ]
  %167 = phi i64 [ 0, %162 ], [ %173, %165 ]
    #dbg_value(i64 %166, !3256, !DIExpression(), !3257)
  %168 = trunc nuw nsw i64 %166 to i32, !dbg !3300
  %169 = getelementptr %struct.EftQTex, ptr addrspace(271) %98, i32 %168, !dbg !3300
  %170 = load i64, ptr addrspace(271) %169, align 8, !dbg !3319
  %171 = getelementptr inbounds nuw i64, ptr %99, i64 %166, !dbg !3303
  store i64 %170, ptr %171, align 8, !dbg !3320
  %172 = add nuw nsw i64 %166, 1, !dbg !3321
    #dbg_value(i64 %172, !3256, !DIExpression(), !3257)
  %173 = add i64 %167, 1, !dbg !3322
  %174 = icmp eq i64 %173, %101, !dbg !3322
  br i1 %174, label %175, label %165, !dbg !3322, !llvm.loop !3323

175:                                              ; preds = %160, %165, %96, %129
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !3325
  ret void, !dbg !3326
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTrail_SetColor(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3327 {
    #dbg_value(ptr %0, !3331, !DIExpression(), !3333)
    #dbg_value(ptr %1, !3332, !DIExpression(), !3333)
  %3 = icmp eq ptr %0, null, !dbg !3334
  br i1 %3, label %14, label %4, !dbg !3336

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3337
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !3337
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !3339
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftTrail_Update to ptr addrspace(271)), !dbg !3340
  br i1 %8, label %9, label %14, !dbg !3341

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3342
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !3342
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 96, !dbg !3343
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !3344
  tail call void @Vec4_Copy(ptr noundef %13, ptr noundef %1) #12, !dbg !3345
  br label %14, !dbg !3346

14:                                               ; preds = %4, %2, %9
  ret void, !dbg !3347
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTrail_GetPos(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3348 {
    #dbg_value(ptr %0, !3350, !DIExpression(), !3352)
    #dbg_value(ptr %1, !3351, !DIExpression(), !3352)
  %3 = icmp eq ptr %0, null, !dbg !3353
  br i1 %3, label %14, label %4, !dbg !3355

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3356
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !3356
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !3358
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftTrail_Update to ptr addrspace(271)), !dbg !3359
  br i1 %8, label %9, label %14, !dbg !3360

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3361
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !3361
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !3362
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !3363
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %13) #12, !dbg !3364
  br label %14, !dbg !3365

14:                                               ; preds = %4, %2, %9
  ret void, !dbg !3366
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTrail_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3367 {
    #dbg_value(ptr %0, !3369, !DIExpression(), !3371)
    #dbg_value(ptr %1, !3370, !DIExpression(), !3371)
  %3 = icmp eq ptr %0, null, !dbg !3372
  br i1 %3, label %14, label %4, !dbg !3374

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3375
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !3375
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !3377
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftTrail_Update to ptr addrspace(271)), !dbg !3378
  br i1 %8, label %9, label %14, !dbg !3379

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3380
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !3380
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !3381
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !3382
  tail call void @Vec4_Copy(ptr noundef %13, ptr noundef %1) #12, !dbg !3383
  br label %14, !dbg !3384

14:                                               ; preds = %4, %2, %9
  ret void, !dbg !3385
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftTrail_SetWidth(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #4 !dbg !3386 {
    #dbg_value(ptr %0, !3390, !DIExpression(), !3393)
    #dbg_value(float %1, !3391, !DIExpression(), !3393)
  %3 = icmp eq ptr %0, null, !dbg !3394
  br i1 %3, label %14, label %4, !dbg !3396

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3397
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !3397
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !3399
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftTrail_Update to ptr addrspace(271)), !dbg !3400
  br i1 %8, label %9, label %14, !dbg !3401

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3402
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !3403
    #dbg_value(ptr addrspace(271) %11, !3392, !DIExpression(), !3393)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 28, !dbg !3404
  store float %1, ptr addrspace(271) %12, align 4, !dbg !3405
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 32, !dbg !3406
  store float %1, ptr addrspace(271) %13, align 8, !dbg !3407
  br label %14, !dbg !3408

14:                                               ; preds = %4, %2, %9
  ret void, !dbg !3409
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTrailMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !3410 {
    #dbg_value(ptr %0, !3412, !DIExpression(), !3416)
    #dbg_value(i64 272, !3413, !DIExpression(), !3417)
  %2 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !3418
    #dbg_value(i32 %2, !3415, !DIExpression(), !3417)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 272) #12, !dbg !3419
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3420
  store ptr addrspace(271) %4, ptr @gEftTrail, align 4, !dbg !3421
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 272) #12, !dbg !3422
  %6 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 15, i32 noundef 544) #12, !dbg !3423
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3424
  %8 = load ptr addrspace(271), ptr @gEftTrail, align 4, !dbg !3425
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 8, !dbg !3426
  ret void, !dbg !3427
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTrailMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !3428 {
    #dbg_value(ptr %0, !3430, !DIExpression(), !3441)
  %2 = load ptr addrspace(271), ptr @gEftTrail, align 4, !dbg !3442
    #dbg_value(ptr addrspace(271) %2, !3431, !DIExpression(), !3443)
  %3 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !3444
    #dbg_value(i32 %3, !3440, !DIExpression(), !3443)
  %4 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !3445
  tail call void @BtlPool_Free(i32 noundef %3, ptr noundef %4) #12, !dbg !3446
  store ptr addrspace(271) null, ptr @gEftTrail, align 4, !dbg !3447
  ret void, !dbg !3448
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftTrailMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !3449 {
    #dbg_value(ptr %0, !3451, !DIExpression(), !3452)
  %2 = load ptr addrspace(271), ptr @gEftTrail, align 4, !dbg !3453
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 268, !dbg !3454
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !3455
  ret void, !dbg !3456
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftTrail_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #4 !dbg !3457 {
    #dbg_value(ptr %0, !3461, !DIExpression(), !3464)
    #dbg_value(ptr %1, !3462, !DIExpression(), !3464)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3465
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3466
    #dbg_value(ptr addrspace(271) %4, !3463, !DIExpression(), !3464)
  %p32fix.3 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 8 dereferenceable(544) %p32fix.3, ptr noundef nonnull align 8 dereferenceable(544) %1, i64 544, i1 false), !dbg !3467
  ret void, !dbg !3468
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftTrail_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #8 !dbg !3469 {
    #dbg_value(ptr %0, !3471, !DIExpression(), !3472)
  ret void, !dbg !3473
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTrail_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !3474 {
    #dbg_value(ptr %0, !3476, !DIExpression(), !3477)
  tail call void @BtlTask_SetDead(ptr noundef %0) #12, !dbg !3478
  ret void, !dbg !3479
}

; Function Attrs: noimplicitfloat
declare !dbg !3480 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3483 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3486 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3487 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTrail_UpdateTextures(ptr noundef %0) local_unnamed_addr #0 !dbg !3252 {
    #dbg_value(ptr %0, !3251, !DIExpression(), !3488)
  %2 = load ptr addrspace(271), ptr %0, align 8, !dbg !3489
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 260, !dbg !3490
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !3490
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 436, !dbg !3491
  %6 = load i32, ptr %5, align 4, !dbg !3491
  %7 = shl nuw i32 1, %6, !dbg !3492
  %8 = and i32 %7, %4, !dbg !3493
  %9 = icmp eq i32 %8, 0, !dbg !3494
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 440
  %11 = load i32, ptr %10, align 8
    #dbg_value(i32 0, !3256, !DIExpression(), !3488)
    #dbg_value(i32 0, !3256, !DIExpression(), !3488)
  %12 = icmp sgt i32 %11, 0, !dbg !3495
  br i1 %9, label %22, label %13, !dbg !3496

13:                                               ; preds = %1
  br i1 %12, label %14, label %92, !dbg !3497

14:                                               ; preds = %13
  %15 = getelementptr %struct.EftQTex, ptr addrspace(271) %2, i32 %6
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 512
  %17 = zext nneg i32 %11 to i64, !dbg !3498
  %18 = and i64 %17, 3, !dbg !3499
  %19 = icmp ult i32 %11, 4, !dbg !3499
  br i1 %19, label %79, label %20, !dbg !3499

20:                                               ; preds = %14
  %21 = and i64 %17, 2147483644, !dbg !3497
  br label %52, !dbg !3497

22:                                               ; preds = %1
  br i1 %12, label %23, label %46, !dbg !3500

23:                                               ; preds = %22
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 448
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 512
  br label %26, !dbg !3500

26:                                               ; preds = %23, %26
  %27 = phi i64 [ 0, %23 ], [ %36, %26 ]
    #dbg_value(i64 %27, !3256, !DIExpression(), !3488)
  %28 = getelementptr inbounds nuw %struct.EftQTex, ptr %24, i64 %27, !dbg !3501
  %29 = tail call i64 @EftVram_AddTex(ptr noundef nonnull %28, i32 noundef 1, i32 noundef 0) #12, !dbg !3502
  %30 = getelementptr inbounds nuw i64, ptr %25, i64 %27, !dbg !3503
  store i64 %29, ptr %30, align 8, !dbg !3504
  %31 = load ptr addrspace(271), ptr %0, align 8, !dbg !3505
  %32 = load i32, ptr %5, align 4, !dbg !3506
  %33 = getelementptr %struct.EftQTex, ptr addrspace(271) %31, i32 %32, !dbg !3507
  %34 = trunc nuw nsw i64 %27 to i32, !dbg !3507
  %35 = getelementptr %struct.EftQTex, ptr addrspace(271) %33, i32 %34, !dbg !3507
  store i64 %29, ptr addrspace(271) %35, align 8, !dbg !3508
  %36 = add nuw nsw i64 %27, 1, !dbg !3509
    #dbg_value(i64 %36, !3256, !DIExpression(), !3488)
  %37 = load i32, ptr %10, align 8, !dbg !3510
  %38 = sext i32 %37 to i64, !dbg !3511
  %39 = icmp slt i64 %36, %38, !dbg !3511
  br i1 %39, label %26, label %40, !dbg !3512, !llvm.loop !3513

40:                                               ; preds = %26
  %41 = load i32, ptr %5, align 4, !dbg !3516
  %42 = load ptr addrspace(271), ptr %0, align 8, !dbg !3517
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 260
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !3518
  %45 = shl nuw i32 1, %41, !dbg !3519
  br label %46, !dbg !3516

46:                                               ; preds = %40, %22
  %47 = phi i32 [ %45, %40 ], [ %7, %22 ], !dbg !3519
  %48 = phi i32 [ %44, %40 ], [ %4, %22 ], !dbg !3518
  %49 = phi ptr addrspace(271) [ %42, %40 ], [ %2, %22 ], !dbg !3517
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 260, !dbg !3520
  %51 = or i32 %48, %47, !dbg !3521
  store i32 %51, ptr addrspace(271) %50, align 4, !dbg !3522
  br label %92, !dbg !3523

52:                                               ; preds = %52, %20
  %53 = phi i64 [ 0, %20 ], [ %74, %52 ]
  %54 = phi i64 [ 0, %20 ], [ %75, %52 ]
    #dbg_value(i64 %53, !3256, !DIExpression(), !3488)
  %55 = trunc nuw nsw i64 %53 to i32, !dbg !3524
  %56 = getelementptr %struct.EftQTex, ptr addrspace(271) %15, i32 %55, !dbg !3524
  %57 = load i64, ptr addrspace(271) %56, align 8, !dbg !3525
  %58 = getelementptr inbounds nuw i64, ptr %16, i64 %53, !dbg !3526
  store i64 %57, ptr %58, align 8, !dbg !3527
  %59 = or disjoint i64 %53, 1, !dbg !3528
    #dbg_value(i64 %59, !3256, !DIExpression(), !3488)
  %60 = trunc nuw nsw i64 %59 to i32, !dbg !3524
  %61 = getelementptr %struct.EftQTex, ptr addrspace(271) %15, i32 %60, !dbg !3524
  %62 = load i64, ptr addrspace(271) %61, align 8, !dbg !3529
  %63 = getelementptr inbounds nuw i64, ptr %16, i64 %59, !dbg !3526
  store i64 %62, ptr %63, align 8, !dbg !3530
  %64 = or disjoint i64 %53, 2, !dbg !3531
    #dbg_value(i64 %64, !3256, !DIExpression(), !3488)
  %65 = trunc nuw nsw i64 %64 to i32, !dbg !3524
  %66 = getelementptr %struct.EftQTex, ptr addrspace(271) %15, i32 %65, !dbg !3524
  %67 = load i64, ptr addrspace(271) %66, align 8, !dbg !3532
  %68 = getelementptr inbounds nuw i64, ptr %16, i64 %64, !dbg !3526
  store i64 %67, ptr %68, align 8, !dbg !3533
  %69 = or disjoint i64 %53, 3, !dbg !3534
    #dbg_value(i64 %69, !3256, !DIExpression(), !3488)
  %70 = trunc nuw nsw i64 %69 to i32, !dbg !3524
  %71 = getelementptr %struct.EftQTex, ptr addrspace(271) %15, i32 %70, !dbg !3524
  %72 = load i64, ptr addrspace(271) %71, align 8, !dbg !3535
  %73 = getelementptr inbounds nuw i64, ptr %16, i64 %69, !dbg !3526
  store i64 %72, ptr %73, align 8, !dbg !3536
  %74 = add nuw nsw i64 %53, 4, !dbg !3537
    #dbg_value(i64 %74, !3256, !DIExpression(), !3488)
  %75 = add i64 %54, 4, !dbg !3538
  %76 = icmp eq i64 %75, %21, !dbg !3538
  br i1 %76, label %77, label %52, !dbg !3538, !llvm.loop !3539

77:                                               ; preds = %52
  %78 = icmp eq i64 %18, 0, !dbg !3499
  br i1 %78, label %92, label %79, !dbg !3499

79:                                               ; preds = %77, %14
  %80 = phi i64 [ 0, %14 ], [ %74, %77 ]
  %81 = icmp ne i64 %18, 0, !dbg !3541
  tail call void @llvm.assume(i1 %81), !dbg !3541
  br label %82, !dbg !3541

82:                                               ; preds = %82, %79
  %83 = phi i64 [ %80, %79 ], [ %89, %82 ]
  %84 = phi i64 [ 0, %79 ], [ %90, %82 ]
    #dbg_value(i64 %83, !3256, !DIExpression(), !3488)
  %85 = trunc nuw nsw i64 %83 to i32, !dbg !3524
  %86 = getelementptr %struct.EftQTex, ptr addrspace(271) %15, i32 %85, !dbg !3524
  %87 = load i64, ptr addrspace(271) %86, align 8, !dbg !3542
  %88 = getelementptr inbounds nuw i64, ptr %16, i64 %83, !dbg !3526
  store i64 %87, ptr %88, align 8, !dbg !3543
  %89 = add nuw nsw i64 %83, 1, !dbg !3544
    #dbg_value(i64 %89, !3256, !DIExpression(), !3488)
  %90 = add i64 %84, 1, !dbg !3545
  %91 = icmp eq i64 %90, %18, !dbg !3545
  br i1 %91, label %92, label %82, !dbg !3545, !llvm.loop !3546

92:                                               ; preds = %77, %82, %13, %46
  ret void, !dbg !3547
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTrail_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3548 {
  %2 = alloca [9 x %struct.EftQVert], align 16, !DIAssignID !3601
    #dbg_assign(i1 poison, !3557, !DIExpression(), !3601, ptr %2, !DIExpression(), !3602)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3603
    #dbg_assign(i1 poison, !3568, !DIExpression(), !3603, ptr %3, !DIExpression(), !3602)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3604
    #dbg_assign(i1 poison, !3569, !DIExpression(), !3604, ptr %4, !DIExpression(), !3602)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !3605
    #dbg_assign(i1 poison, !3571, !DIExpression(), !3605, ptr %5, !DIExpression(), !3602)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !3606
    #dbg_assign(i1 poison, !3572, !DIExpression(), !3606, ptr %6, !DIExpression(), !3602)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !3607
    #dbg_assign(i1 poison, !3573, !DIExpression(), !3607, ptr %7, !DIExpression(), !3602)
  %8 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !3608
    #dbg_assign(i1 poison, !3574, !DIExpression(), !3608, ptr %8, !DIExpression(), !3602)
  %9 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !3609
    #dbg_assign(i1 poison, !3575, !DIExpression(), !3609, ptr %9, !DIExpression(), !3602)
  %10 = alloca [4 x %struct.EftQScr], align 16, !DIAssignID !3610
    #dbg_assign(i1 poison, !3576, !DIExpression(), !3610, ptr %10, !DIExpression(), !3602)
  %11 = alloca [4 x %struct.EftQVec], align 16, !DIAssignID !3611
    #dbg_assign(i1 poison, !3585, !DIExpression(), !3611, ptr %11, !DIExpression(), !3602)
    #dbg_value(ptr %0, !3550, !DIExpression(), !3602)
    #dbg_value(i32 1, !3552, !DIExpression(), !3602)
    #dbg_value(float 0x3FEA3D70A0000000, !3553, !DIExpression(), !3602)
    #dbg_value(i32 -7, !3554, !DIExpression(), !3602)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3612
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !3613
    #dbg_value(ptr addrspace(271) %13, !3555, !DIExpression(), !3602)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 28, !dbg !3614
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !3615
    #dbg_value(float %15, !3556, !DIExpression(), !3602)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !3616
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !3617
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #14, !dbg !3618
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #14, !dbg !3619
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #14, !dbg !3620
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #14, !dbg !3621
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #14, !dbg !3622
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #14, !dbg !3623
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #14, !dbg !3624
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #14, !dbg !3625
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %11, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftTrail_Draw.uv, i64 64, i1 false), !dbg !3626, !DIAssignID !3627
    #dbg_assign(i1 poison, !3585, !DIExpression(), !3627, ptr %11, !DIExpression(), !3602)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !3628
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3628
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !3630
  %19 = load i8, ptr addrspace(271) %18, align 8, !dbg !3630
  %20 = zext i8 %19 to i32, !dbg !3631
  %21 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %17, i32 noundef %20) #12, !dbg !3632
  %22 = icmp eq i32 %21, 0, !dbg !3633
  br i1 %22, label %23, label %174, !dbg !3634

23:                                               ; preds = %1
  tail call void @Vu0Cur_Push() #12, !dbg !3635
    #dbg_value(ptr addrspace(271) %13, !3587, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !3602)
    #dbg_value(i32 0, !3551, !DIExpression(), !3602)
  %24 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3636
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 320, !dbg !3637
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !3638
  tail call void @Vu0Cur_LoadMtx(ptr noundef %26) #12, !dbg !3639
  %27 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3640
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 544, !dbg !3641
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !3642
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %29) #12, !dbg !3643
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 432
    #dbg_value(i32 poison, !3552, !DIExpression(), !3602)
  %31 = load i32, ptr addrspace(271) %30, align 8, !dbg !3644
  %32 = icmp sgt i32 %31, 1, !dbg !3645
  br i1 %32, label %33, label %173, !dbg !3646

33:                                               ; preds = %23
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 112, !dbg !3647
    #dbg_value(ptr addrspace(271) %34, !3587, !DIExpression(), !3602)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 96
  %36 = addrspacecast ptr addrspace(271) %35 to ptr
  %37 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %38 = fneg float %15
  %39 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 40
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 108
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 100
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 104
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 536
  %45 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %46 = getelementptr inbounds nuw i8, ptr %8, i64 32
  %47 = getelementptr inbounds nuw i8, ptr %8, i64 48
  %48 = getelementptr inbounds nuw i8, ptr %8, i64 60
  %49 = getelementptr inbounds nuw i8, ptr %8, i64 44
  %50 = getelementptr inbounds nuw i8, ptr %8, i64 28
  %51 = getelementptr inbounds nuw i8, ptr %8, i64 12
  %52 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %53 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %54 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %55 = getelementptr inbounds nuw i8, ptr %10, i64 56
  %56 = getelementptr inbounds nuw i8, ptr %2, i64 48
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 96
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 512
  %59 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %60 = getelementptr inbounds nuw i8, ptr %11, i64 32
  %61 = getelementptr inbounds nuw i8, ptr %11, i64 48
  br label %62, !dbg !3646

62:                                               ; preds = %33, %154
  %63 = phi i32 [ %31, %33 ], [ %170, %154 ]
  %64 = phi i32 [ 0, %33 ], [ %169, %154 ]
  %65 = phi i1 [ false, %33 ], [ true, %154 ]
  %66 = phi ptr addrspace(271) [ %34, %33 ], [ %70, %154 ]
    #dbg_value(i32 %64, !3551, !DIExpression(), !3602)
    #dbg_value(ptr addrspace(271) %66, !3587, !DIExpression(), !3602)
    #dbg_value(i32 1, !3589, !DIExpression(), !3602)
  %67 = icmp eq i32 %64, 0, !dbg !3648
    #dbg_value(i32 poison, !3589, !DIExpression(), !3602)
  %68 = add nsw i32 %63, -2, !dbg !3650
  %69 = icmp eq i32 %64, %68, !dbg !3652
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %36) #12, !dbg !3653
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 16, !dbg !3654
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !3655
  %72 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !3656
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef %71, ptr noundef %72) #12, !dbg !3657
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef %72, ptr noundef nonnull %6) #12, !dbg !3658
  call void @Vec3_Cross(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %7) #12, !dbg !3659
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #12, !dbg !3660
  br i1 %65, label %74, label %73, !dbg !3661

73:                                               ; preds = %62
  call void @Vec3_ScaleAdd(ptr noundef nonnull %8, ptr noundef nonnull %3, ptr noundef %72, float noundef %15) #12, !dbg !3662
  call void @Vec3_ScaleAdd(ptr noundef nonnull %37, ptr noundef nonnull %3, ptr noundef %72, float noundef %38) #12, !dbg !3664
    #dbg_value(i32 0, !3552, !DIExpression(), !3602)
  br label %154, !dbg !3665

74:                                               ; preds = %62
  %75 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %4) #12, !dbg !3666
  %76 = fcmp olt float %75, 0.000000e+00, !dbg !3668
  br i1 %76, label %77, label %78, !dbg !3669

77:                                               ; preds = %74
  call void @Vec3_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef -1.000000e+00) #12, !dbg !3670
  br label %78, !dbg !3672

78:                                               ; preds = %77, %74
  %79 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %4) #12, !dbg !3673
  %80 = call float @llvm.fabs.f32(float %79), !dbg !3674
  %81 = fcmp olt float %80, 0x3FEA3D70A0000000, !dbg !3675
  br i1 %81, label %82, label %153, !dbg !3676

82:                                               ; preds = %78
  store float 0.000000e+00, ptr %39, align 4, !dbg !3677, !DIAssignID !3678
    #dbg_assign(float 0.000000e+00, !3571, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3678, ptr %39, !DIExpression(), !3602)
  %83 = load i32, ptr addrspace(271) %40, align 8, !dbg !3679
  %84 = and i32 %83, 1, !dbg !3681
  %85 = icmp eq i32 %84, 0, !dbg !3682
  br i1 %85, label %88, label %86, !dbg !3683

86:                                               ; preds = %82
  %87 = load float, ptr addrspace(271) %41, align 4, !dbg !3684
  store float %87, ptr %39, align 4, !dbg !3686, !DIAssignID !3687
    #dbg_assign(float %87, !3571, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3687, ptr %39, !DIExpression(), !3602)
  br label %88, !dbg !3688

88:                                               ; preds = %86, %82
  %89 = call float @Vec3_Dist(ptr noundef %72, ptr noundef %71) #12, !dbg !3689
  %90 = fcmp ogt float %89, 0x3FE9999980000000, !dbg !3690
  br i1 %90, label %91, label %153, !dbg !3691

91:                                               ; preds = %88
    #dbg_value(float -7.000000e+00, !3591, !DIExpression(), !3692)
  %92 = load float, ptr addrspace(271) %66, align 4, !dbg !3693
  %93 = load float, ptr addrspace(271) %70, align 4, !dbg !3694
  %94 = fadd float %92, %93, !dbg !3695
  %95 = fmul float %94, 5.000000e-01, !dbg !3696
    #dbg_value(float %95, !3570, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3602)
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 4, !dbg !3697
  %97 = load float, ptr addrspace(271) %96, align 4, !dbg !3697
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 20, !dbg !3698
  %99 = load float, ptr addrspace(271) %98, align 4, !dbg !3698
  %100 = fadd float %97, %99, !dbg !3699
  %101 = fmul float %100, 5.000000e-01, !dbg !3700
    #dbg_value(float %101, !3570, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3602)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 8, !dbg !3701
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !3701
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 24, !dbg !3702
  %105 = load float, ptr addrspace(271) %104, align 4, !dbg !3702
  %106 = fadd float %103, %105, !dbg !3703
  %107 = fmul float %106, 5.000000e-01, !dbg !3704
    #dbg_value(float %107, !3570, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3602)
    #dbg_value(float 0x4022EB3A60000000, !3600, !DIExpression(), !3692)
  %108 = load float, ptr addrspace(271) %35, align 8, !dbg !3705
  %109 = fadd float %108, -7.000000e+00, !dbg !3706
  %110 = fptoui float %109 to i8, !dbg !3707
  %111 = load float, ptr addrspace(271) %42, align 4, !dbg !3708
  %112 = fadd float %111, -7.000000e+00, !dbg !3709
  %113 = fptoui float %112 to i8, !dbg !3710
  %114 = load float, ptr addrspace(271) %43, align 8, !dbg !3711
  %115 = fadd float %114, -7.000000e+00, !dbg !3712
  %116 = fptoui float %115 to i8, !dbg !3713
  %117 = load float, ptr addrspace(271) %41, align 4, !dbg !3714
  %118 = fmul float %117, 0x3FE9999980000000, !dbg !3715
  %119 = fptoui float %118 to i8, !dbg !3716
  %120 = load float, ptr addrspace(271) %14, align 4, !dbg !3717
  %121 = load i64, ptr addrspace(271) %44, align 8, !dbg !3718
  call void @EftTrail_DrawSprite(i8 noundef %110, i8 noundef %113, i8 noundef %116, i8 noundef %119, float noundef %92, float noundef %97, float noundef %103, float noundef 0x4022EB3A60000000, float noundef 0x4022EB3A60000000, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef %120, float noundef 0.000000e+00, i32 noundef 1, i64 noundef %121) #13, !dbg !3719
  %122 = load float, ptr addrspace(271) %35, align 8, !dbg !3720
  %123 = fadd float %122, -7.000000e+00, !dbg !3721
  %124 = fptoui float %123 to i8, !dbg !3722
  %125 = load float, ptr addrspace(271) %42, align 4, !dbg !3723
  %126 = fadd float %125, -7.000000e+00, !dbg !3724
  %127 = fptoui float %126 to i8, !dbg !3725
  %128 = load float, ptr addrspace(271) %43, align 8, !dbg !3726
  %129 = fadd float %128, -7.000000e+00, !dbg !3727
  %130 = fptoui float %129 to i8, !dbg !3728
  %131 = load float, ptr addrspace(271) %41, align 4, !dbg !3729
  %132 = fmul float %131, 0x3FE9999980000000, !dbg !3730
  %133 = fptoui float %132 to i8, !dbg !3731
  %134 = load float, ptr addrspace(271) %14, align 4, !dbg !3732
  %135 = load i64, ptr addrspace(271) %44, align 8, !dbg !3733
  call void @EftTrail_DrawSprite(i8 noundef %124, i8 noundef %127, i8 noundef %130, i8 noundef %133, float noundef %95, float noundef %101, float noundef %107, float noundef 0x4022EB3A60000000, float noundef 0x4022EB3A60000000, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef %134, float noundef 0.000000e+00, i32 noundef 1, i64 noundef %135) #13, !dbg !3734
  %136 = load float, ptr addrspace(271) %35, align 8, !dbg !3735
  %137 = fadd float %136, -7.000000e+00, !dbg !3736
  %138 = fptoui float %137 to i8, !dbg !3737
  %139 = load float, ptr addrspace(271) %42, align 4, !dbg !3738
  %140 = fadd float %139, -7.000000e+00, !dbg !3739
  %141 = fptoui float %140 to i8, !dbg !3740
  %142 = load float, ptr addrspace(271) %43, align 8, !dbg !3741
  %143 = fadd float %142, -7.000000e+00, !dbg !3742
  %144 = fptoui float %143 to i8, !dbg !3743
  %145 = load float, ptr addrspace(271) %41, align 4, !dbg !3744
  %146 = fmul float %145, 0x3FE9999980000000, !dbg !3745
  %147 = fptoui float %146 to i8, !dbg !3746
  %148 = load float, ptr addrspace(271) %70, align 4, !dbg !3747
  %149 = load float, ptr addrspace(271) %98, align 4, !dbg !3748
  %150 = load float, ptr addrspace(271) %104, align 4, !dbg !3749
  %151 = load float, ptr addrspace(271) %14, align 4, !dbg !3750
  %152 = load i64, ptr addrspace(271) %44, align 8, !dbg !3751
  call void @EftTrail_DrawSprite(i8 noundef %138, i8 noundef %141, i8 noundef %144, i8 noundef %147, float noundef %148, float noundef %149, float noundef %150, float noundef 0x4022EB3A60000000, float noundef 0x4022EB3A60000000, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef %151, float noundef 0.000000e+00, i32 noundef 1, i64 noundef %152) #13, !dbg !3752
  br label %153, !dbg !3753

153:                                              ; preds = %88, %91, %78
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %9) #12, !dbg !3754
  call void @Vec4_Copy(ptr noundef nonnull %37, ptr noundef nonnull %45) #12, !dbg !3755
  br label %154

154:                                              ; preds = %153, %73
    #dbg_value(i32 0, !3552, !DIExpression(), !3602)
  call void @Vec3_ScaleAdd(ptr noundef nonnull %46, ptr noundef nonnull %3, ptr noundef %71, float noundef %15) #12, !dbg !3756
  call void @Vec3_ScaleAdd(ptr noundef nonnull %47, ptr noundef nonnull %3, ptr noundef %71, float noundef %38) #12, !dbg !3757
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %3) #12, !dbg !3758
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef nonnull %46) #12, !dbg !3759
  call void @Vec4_Copy(ptr noundef nonnull %45, ptr noundef nonnull %47) #12, !dbg !3760
  store float 1.000000e+00, ptr %48, align 4, !dbg !3761, !DIAssignID !3762
    #dbg_assign(float 1.000000e+00, !3574, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !3762, ptr %48, !DIExpression(), !3602)
  store float 1.000000e+00, ptr %49, align 4, !dbg !3763, !DIAssignID !3764
    #dbg_assign(float 1.000000e+00, !3574, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3764, ptr %49, !DIExpression(), !3602)
  store float 1.000000e+00, ptr %50, align 4, !dbg !3765, !DIAssignID !3766
    #dbg_assign(float 1.000000e+00, !3574, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3766, ptr %50, !DIExpression(), !3602)
  store float 1.000000e+00, ptr %51, align 4, !dbg !3767, !DIAssignID !3768
    #dbg_assign(float 1.000000e+00, !3574, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3768, ptr %51, !DIExpression(), !3602)
  %155 = call i32 @Vu0Cur_ProjectPoints(ptr noundef nonnull %10, ptr noundef nonnull %8, i32 noundef 4) #12, !dbg !3769
  %156 = load i32, ptr %52, align 8, !dbg !3770
  %157 = load i32, ptr %53, align 8, !dbg !3771
  %158 = add nsw i32 %157, %156, !dbg !3772
  %159 = load i32, ptr %54, align 8, !dbg !3773
  %160 = add nsw i32 %158, %159, !dbg !3774
  %161 = load i32, ptr %55, align 8, !dbg !3775
  %162 = add nsw i32 %160, %161, !dbg !3776
  %163 = ashr i32 %162, 10, !dbg !3777
    #dbg_value(i32 %163, !3590, !DIExpression(), !3602)
    #dbg_value(i32 0, !3588, !DIExpression(), !3602)
  %164 = select i1 %67, i32 2, i32 1
  %165 = select i1 %69, i32 0, i32 %164
  %166 = getelementptr inbounds nuw i64, ptr addrspace(271) %58, i32 %165
    #dbg_value(i64 0, !3588, !DIExpression(), !3602)
  call void @ClipVtx_Set(ptr noundef nonnull %2, ptr noundef nonnull %8, ptr noundef nonnull %11, ptr noundef nonnull %5) #12, !dbg !3778
  call void @ClipVtx_Set(ptr noundef nonnull %56, ptr noundef nonnull %37, ptr noundef nonnull %59, ptr noundef nonnull %5) #12, !dbg !3781
  call void @ClipVtx_Set(ptr noundef nonnull %57, ptr noundef nonnull %46, ptr noundef nonnull %60, ptr noundef nonnull %5) #12, !dbg !3782
  %167 = load i64, ptr addrspace(271) %166, align 8, !dbg !3783
  call void @EftGfx_DrawPolyAvgZ(ptr noundef nonnull %2, i32 noundef 1, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %167, i32 noundef %163) #12, !dbg !3784
    #dbg_value(i64 1, !3588, !DIExpression(), !3602)
  call void @ClipVtx_Set(ptr noundef nonnull %2, ptr noundef nonnull %37, ptr noundef nonnull %59, ptr noundef nonnull %5) #12, !dbg !3778
  call void @ClipVtx_Set(ptr noundef nonnull %56, ptr noundef nonnull %46, ptr noundef nonnull %60, ptr noundef nonnull %5) #12, !dbg !3781
  call void @ClipVtx_Set(ptr noundef nonnull %57, ptr noundef nonnull %47, ptr noundef nonnull %61, ptr noundef nonnull %5) #12, !dbg !3782
  %168 = load i64, ptr addrspace(271) %166, align 8, !dbg !3783
  call void @EftGfx_DrawPolyAvgZ(ptr noundef nonnull %2, i32 noundef 1, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %168, i32 noundef %163) #12, !dbg !3784
    #dbg_value(i64 2, !3588, !DIExpression(), !3602)
    #dbg_value(ptr addrspace(271) %70, !3587, !DIExpression(), !3602)
  %169 = add nuw nsw i32 %64, 1, !dbg !3785
    #dbg_value(i32 %169, !3551, !DIExpression(), !3602)
    #dbg_value(i32 poison, !3552, !DIExpression(), !3602)
  %170 = load i32, ptr addrspace(271) %30, align 8, !dbg !3644
  %171 = add nsw i32 %170, -1, !dbg !3786
  %172 = icmp slt i32 %169, %171, !dbg !3787
  br i1 %172, label %62, label %173, !dbg !3788, !llvm.loop !3789

173:                                              ; preds = %154, %23
  call void @Vu0Cur_Pop() #12, !dbg !3792
  br label %174, !dbg !3793

174:                                              ; preds = %1, %173
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #14, !dbg !3793
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #14, !dbg !3793
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #14, !dbg !3793
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #14, !dbg !3793
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #14, !dbg !3793
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #14, !dbg !3793
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #14, !dbg !3793
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #14, !dbg !3793
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !3793
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !3793
  ret void, !dbg !3794
}

; Function Attrs: noimplicitfloat
declare !dbg !3795 dso_local i32 @BtlScene_IsEffectHidden(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3796 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3797 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3798 dso_local void @Vec3_ScaleAdd(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3799 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #10

; Function Attrs: noimplicitfloat
declare !dbg !3802 dso_local float @Vec3_Dist(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTrail_DrawSprite(i8 noundef %0, i8 noundef %1, i8 noundef %2, i8 noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, float noundef %10, float noundef %11, float noundef %12, float noundef %13, float noundef %14, i32 noundef %15, i64 noundef %16) local_unnamed_addr #0 !dbg !3803 {
  %18 = alloca [4 x %struct.EftQScr], align 16, !DIAssignID !3836
    #dbg_assign(i1 poison, !3824, !DIExpression(), !3836, ptr %18, !DIExpression(), !3837)
  %19 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !3838
    #dbg_assign(i1 poison, !3825, !DIExpression(), !3838, ptr %19, !DIExpression(), !3837)
  %20 = alloca %struct.Vec4, align 4, !DIAssignID !3839
    #dbg_assign(i1 poison, !3826, !DIExpression(), !3839, ptr %20, !DIExpression(), !3837)
  %21 = alloca %struct.Vec4, align 4, !DIAssignID !3840
    #dbg_assign(i1 poison, !3827, !DIExpression(), !3840, ptr %21, !DIExpression(), !3837)
  %22 = alloca %struct.Mtx44, align 4, !DIAssignID !3841
    #dbg_assign(i1 poison, !3828, !DIExpression(), !3841, ptr %22, !DIExpression(), !3837)
    #dbg_value(i8 %0, !3807, !DIExpression(), !3837)
    #dbg_value(i8 %1, !3808, !DIExpression(), !3837)
    #dbg_value(i8 %2, !3809, !DIExpression(), !3837)
    #dbg_value(i8 %3, !3810, !DIExpression(), !3837)
    #dbg_value(float %4, !3811, !DIExpression(), !3837)
    #dbg_value(float %5, !3812, !DIExpression(), !3837)
    #dbg_value(float %6, !3813, !DIExpression(), !3837)
    #dbg_value(float %7, !3814, !DIExpression(), !3837)
    #dbg_value(float %8, !3815, !DIExpression(), !3837)
    #dbg_value(float %9, !3816, !DIExpression(), !3837)
    #dbg_value(float %10, !3817, !DIExpression(), !3837)
    #dbg_value(float %11, !3818, !DIExpression(), !3837)
    #dbg_value(float %12, !3819, !DIExpression(), !3837)
    #dbg_value(float %13, !3820, !DIExpression(), !3837)
    #dbg_value(float %14, !3821, !DIExpression(), !3837)
    #dbg_value(i32 %15, !3822, !DIExpression(), !3837)
    #dbg_value(i64 %16, !3823, !DIExpression(), !3837)
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #14, !dbg !3842
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #14, !dbg !3843
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #14, !dbg !3844
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #14, !dbg !3845
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #14, !dbg !3846
  %23 = fcmp ogt float %14, 0x400921FB40000000, !dbg !3847
  br i1 %23, label %24, label %26, !dbg !3849

24:                                               ; preds = %17
  %25 = fadd float %14, 0xC01921FB40000000, !dbg !3850
    #dbg_value(float %25, !3821, !DIExpression(), !3837)
  br label %30, !dbg !3852

26:                                               ; preds = %17
  %27 = fcmp olt float %14, 0xC00921FB40000000, !dbg !3853
  br i1 %27, label %28, label %30, !dbg !3855

28:                                               ; preds = %26
  %29 = fadd float %14, 0x401921FB40000000, !dbg !3856
    #dbg_value(float %29, !3821, !DIExpression(), !3837)
  br label %30, !dbg !3858

30:                                               ; preds = %26, %28, %24
  %31 = phi float [ %25, %24 ], [ %29, %28 ], [ %14, %26 ]
    #dbg_value(float %31, !3821, !DIExpression(), !3837)
  %32 = fmul float %7, %13, !dbg !3859
    #dbg_value(float %32, !3835, !DIExpression(), !3837)
  %33 = fmul float %8, %13, !dbg !3860
    #dbg_value(float %33, !3834, !DIExpression(), !3837)
  %34 = fmul float %32, 6.250000e-02, !dbg !3861
    #dbg_value(float %34, !3835, !DIExpression(), !3837)
  %35 = fmul float %33, 6.250000e-02, !dbg !3862
    #dbg_value(float %35, !3834, !DIExpression(), !3837)
  call void @Vec4_Set(ptr noundef nonnull %20, float noundef %4, float noundef %5, float noundef %6, float noundef 1.000000e+00) #12, !dbg !3863
  %36 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3864
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 544, !dbg !3865
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !3866
  call void @Vec4_Sub(ptr noundef nonnull %21, ptr noundef %38, ptr noundef nonnull %20) #12, !dbg !3867
  call void @Vec3_Normalize(ptr noundef nonnull %21, ptr noundef nonnull %21) #12, !dbg !3868
  call void @EftMath_MtxFromDir(ptr noundef nonnull %22, ptr noundef nonnull %21, float noundef %31) #12, !dbg !3869
  %39 = fneg float %34, !dbg !3870
  %40 = fneg float %35, !dbg !3871
  call void @Vec4_Set(ptr noundef nonnull %19, float noundef %39, float noundef %40, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !3872
  %41 = getelementptr inbounds nuw i8, ptr %19, i64 16, !dbg !3873
  call void @Vec4_Set(ptr noundef nonnull %41, float noundef %34, float noundef %40, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !3874
  %42 = getelementptr inbounds nuw i8, ptr %19, i64 32, !dbg !3875
  call void @Vec4_Set(ptr noundef nonnull %42, float noundef %39, float noundef %35, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !3876
  %43 = getelementptr inbounds nuw i8, ptr %19, i64 48, !dbg !3877
  call void @Vec4_Set(ptr noundef nonnull %43, float noundef %34, float noundef %35, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !3878
    #dbg_value(i32 0, !3831, !DIExpression(), !3837)
    #dbg_value(i64 0, !3831, !DIExpression(), !3837)
  call void @Mtx_MulVec4(ptr noundef nonnull %19, ptr noundef nonnull %22, ptr noundef nonnull %19) #12, !dbg !3879
  call void @Vec3_Add(ptr noundef nonnull %19, ptr noundef nonnull %19, ptr noundef nonnull %20) #12, !dbg !3882
  %44 = getelementptr inbounds nuw i8, ptr %19, i64 12, !dbg !3883
  store float 1.000000e+00, ptr %44, align 4, !dbg !3884
    #dbg_value(i64 1, !3831, !DIExpression(), !3837)
  call void @Mtx_MulVec4(ptr noundef nonnull %41, ptr noundef nonnull %22, ptr noundef nonnull %41) #12, !dbg !3879
  call void @Vec3_Add(ptr noundef nonnull %41, ptr noundef nonnull %41, ptr noundef nonnull %20) #12, !dbg !3882
  %45 = getelementptr inbounds nuw i8, ptr %19, i64 28, !dbg !3883
  store float 1.000000e+00, ptr %45, align 4, !dbg !3885
    #dbg_value(i64 2, !3831, !DIExpression(), !3837)
  call void @Mtx_MulVec4(ptr noundef nonnull %42, ptr noundef nonnull %22, ptr noundef nonnull %42) #12, !dbg !3879
  call void @Vec3_Add(ptr noundef nonnull %42, ptr noundef nonnull %42, ptr noundef nonnull %20) #12, !dbg !3882
  %46 = getelementptr inbounds nuw i8, ptr %19, i64 44, !dbg !3883
  store float 1.000000e+00, ptr %46, align 4, !dbg !3886
    #dbg_value(i64 3, !3831, !DIExpression(), !3837)
  call void @Mtx_MulVec4(ptr noundef nonnull %43, ptr noundef nonnull %22, ptr noundef nonnull %43) #12, !dbg !3879
  call void @Vec3_Add(ptr noundef nonnull %43, ptr noundef nonnull %43, ptr noundef nonnull %20) #12, !dbg !3882
  %47 = getelementptr inbounds nuw i8, ptr %19, i64 60, !dbg !3883
  store float 1.000000e+00, ptr %47, align 4, !dbg !3887
    #dbg_value(i64 4, !3831, !DIExpression(), !3837)
  %48 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3888
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 320, !dbg !3889
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !3890
  call void @Mtx_ProjectPoints(ptr noundef nonnull %18, ptr noundef %50, ptr noundef nonnull %19, i32 noundef 4) #12, !dbg !3891
  %51 = getelementptr inbounds nuw i8, ptr %18, i64 16, !dbg !3892
  %52 = getelementptr inbounds nuw i8, ptr %18, i64 32, !dbg !3894
  %53 = getelementptr inbounds nuw i8, ptr %18, i64 48, !dbg !3895
  %54 = call i32 @IVec4_InGsRange4(ptr noundef nonnull %18, ptr noundef nonnull %51, ptr noundef nonnull %52, ptr noundef nonnull %53) #12, !dbg !3896
  %55 = icmp eq i32 %54, 0, !dbg !3897
  br i1 %55, label %56, label %184, !dbg !3898

56:                                               ; preds = %30
  %57 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !3899
    #dbg_value(ptr addrspace(271) %57, !3829, !DIExpression(), !3837)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 128, !dbg !3900
  store ptr addrspace(271) %58, ptr @gOtCur, align 4, !dbg !3901
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 32, !dbg !3902
  store i64 84, ptr addrspace(271) %59, align 8, !dbg !3903
  store i32 536870919, ptr addrspace(271) %57, align 8, !dbg !3904
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 8, !dbg !3905
  store i32 268435456, ptr addrspace(271) %60, align 8, !dbg !3906
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 12, !dbg !3907
  store i32 1342177287, ptr addrspace(271) %61, align 4, !dbg !3908
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !3909
  store i64 -4323455642275643391, ptr addrspace(271) %62, align 8, !dbg !3910
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 24, !dbg !3911
  store i64 268436062347616, ptr addrspace(271) %63, align 8, !dbg !3912
    #dbg_value(i32 %15, !3832, !DIExpression(), !3837)
  %64 = icmp sgt i32 %15, 1, !dbg !3913
  %65 = add nsw i32 %15, -2
  %66 = select i1 %64, i32 %65, i32 %15, !dbg !3915
    #dbg_value(i32 %66, !3832, !DIExpression(), !3837)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 48, !dbg !3916
  store i8 %0, ptr addrspace(271) %67, align 8, !dbg !3917
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 49, !dbg !3918
  store i8 %1, ptr addrspace(271) %68, align 1, !dbg !3919
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 50, !dbg !3920
  store i8 %2, ptr addrspace(271) %69, align 2, !dbg !3921
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 51, !dbg !3922
  store i8 %3, ptr addrspace(271) %70, align 1, !dbg !3923
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 52, !dbg !3924
  store float 1.000000e+00, ptr addrspace(271) %71, align 4, !dbg !3925
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 40, !dbg !3926
  store i64 %16, ptr addrspace(271) %72, align 8, !dbg !3927
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !3928
  store ptr addrspace(271) null, ptr addrspace(271) %73, align 4, !dbg !3929
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 56, !dbg !3930
  store float %9, ptr addrspace(271) %74, align 8, !dbg !3931
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 60, !dbg !3932
  store float %10, ptr addrspace(271) %75, align 4, !dbg !3933
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 72, !dbg !3934
  store float %11, ptr addrspace(271) %76, align 8, !dbg !3935
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 76, !dbg !3936
  store float %10, ptr addrspace(271) %77, align 4, !dbg !3937
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 88, !dbg !3938
  store float %9, ptr addrspace(271) %78, align 8, !dbg !3939
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 92, !dbg !3940
  store float %12, ptr addrspace(271) %79, align 4, !dbg !3941
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 104, !dbg !3942
  store float %11, ptr addrspace(271) %80, align 8, !dbg !3943
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 108, !dbg !3944
  store float %12, ptr addrspace(271) %81, align 4, !dbg !3945
  %82 = load i32, ptr %18, align 16, !dbg !3946
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 64, !dbg !3947
  %84 = load i64, ptr addrspace(271) %83, align 8, !dbg !3948
  %85 = and i32 %82, 65535, !dbg !3948
  %86 = zext nneg i32 %85 to i64, !dbg !3948
  %87 = and i64 %84, -65536, !dbg !3948
  %88 = or disjoint i64 %87, %86, !dbg !3949
  store i64 %88, ptr addrspace(271) %83, align 8, !dbg !3950
  %89 = getelementptr inbounds nuw i8, ptr %18, i64 4, !dbg !3951
  %90 = load i32, ptr %89, align 4, !dbg !3951
  %91 = shl i32 %90, 16, !dbg !3952
  %92 = zext i32 %91 to i64, !dbg !3952
  %93 = and i64 %88, -4294901761, !dbg !3952
  %94 = or disjoint i64 %93, %92, !dbg !3953
  store i64 %94, ptr addrspace(271) %83, align 8, !dbg !3954
  %95 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !3955
  %96 = load i32, ptr %95, align 8, !dbg !3955
  %97 = and i32 %96, 16777215, !dbg !3956
  %98 = zext nneg i32 %97 to i64, !dbg !3956
  %99 = shl nuw nsw i64 %98, 32, !dbg !3956
  %100 = and i64 %94, 4294967295, !dbg !3956
  %101 = or disjoint i64 %99, %100, !dbg !3957
  %102 = or disjoint i64 %101, -72057594037927936, !dbg !3958
  store i64 %102, ptr addrspace(271) %83, align 8, !dbg !3959
  %103 = load i32, ptr %51, align 16, !dbg !3960
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 80, !dbg !3961
  %105 = load i64, ptr addrspace(271) %104, align 8, !dbg !3962
  %106 = and i32 %103, 65535, !dbg !3962
  %107 = zext nneg i32 %106 to i64, !dbg !3962
  %108 = and i64 %105, -65536, !dbg !3962
  %109 = or disjoint i64 %108, %107, !dbg !3963
  store i64 %109, ptr addrspace(271) %104, align 8, !dbg !3964
  %110 = getelementptr inbounds nuw i8, ptr %18, i64 20, !dbg !3965
  %111 = load i32, ptr %110, align 4, !dbg !3965
  %112 = shl i32 %111, 16, !dbg !3966
  %113 = zext i32 %112 to i64, !dbg !3966
  %114 = and i64 %109, -4294901761, !dbg !3966
  %115 = or disjoint i64 %114, %113, !dbg !3967
  store i64 %115, ptr addrspace(271) %104, align 8, !dbg !3968
  %116 = getelementptr inbounds nuw i8, ptr %18, i64 24, !dbg !3969
  %117 = load i32, ptr %116, align 8, !dbg !3969
  %118 = and i32 %117, 16777215, !dbg !3970
  %119 = zext nneg i32 %118 to i64, !dbg !3970
  %120 = shl nuw nsw i64 %119, 32, !dbg !3970
  %121 = and i64 %115, 4294967295, !dbg !3970
  %122 = or disjoint i64 %120, %121, !dbg !3971
  %123 = or disjoint i64 %122, -72057594037927936, !dbg !3972
  store i64 %123, ptr addrspace(271) %104, align 8, !dbg !3973
  %124 = load i32, ptr %52, align 16, !dbg !3974
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 96, !dbg !3975
  %126 = load i64, ptr addrspace(271) %125, align 8, !dbg !3976
  %127 = and i32 %124, 65535, !dbg !3976
  %128 = zext nneg i32 %127 to i64, !dbg !3976
  %129 = and i64 %126, -65536, !dbg !3976
  %130 = or disjoint i64 %129, %128, !dbg !3977
  store i64 %130, ptr addrspace(271) %125, align 8, !dbg !3978
  %131 = getelementptr inbounds nuw i8, ptr %18, i64 36, !dbg !3979
  %132 = load i32, ptr %131, align 4, !dbg !3979
  %133 = shl i32 %132, 16, !dbg !3980
  %134 = zext i32 %133 to i64, !dbg !3980
  %135 = and i64 %130, -4294901761, !dbg !3980
  %136 = or disjoint i64 %135, %134, !dbg !3981
  store i64 %136, ptr addrspace(271) %125, align 8, !dbg !3982
  %137 = getelementptr inbounds nuw i8, ptr %18, i64 40, !dbg !3983
  %138 = load i32, ptr %137, align 8, !dbg !3983
  %139 = and i32 %138, 16777215, !dbg !3984
  %140 = zext nneg i32 %139 to i64, !dbg !3984
  %141 = shl nuw nsw i64 %140, 32, !dbg !3984
  %142 = and i64 %136, 4294967295, !dbg !3984
  %143 = or disjoint i64 %141, %142, !dbg !3985
  %144 = or disjoint i64 %143, -72057594037927936, !dbg !3986
  store i64 %144, ptr addrspace(271) %125, align 8, !dbg !3987
  %145 = load i32, ptr %53, align 16, !dbg !3988
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 112, !dbg !3989
  %147 = load i64, ptr addrspace(271) %146, align 8, !dbg !3990
  %148 = and i32 %145, 65535, !dbg !3990
  %149 = zext nneg i32 %148 to i64, !dbg !3990
  %150 = and i64 %147, -65536, !dbg !3990
  %151 = or disjoint i64 %150, %149, !dbg !3991
  store i64 %151, ptr addrspace(271) %146, align 8, !dbg !3992
  %152 = getelementptr inbounds nuw i8, ptr %18, i64 52, !dbg !3993
  %153 = load i32, ptr %152, align 4, !dbg !3993
  %154 = shl i32 %153, 16, !dbg !3994
  %155 = zext i32 %154 to i64, !dbg !3994
  %156 = and i64 %151, -4294901761, !dbg !3994
  %157 = or disjoint i64 %156, %155, !dbg !3995
  store i64 %157, ptr addrspace(271) %146, align 8, !dbg !3996
  %158 = getelementptr inbounds nuw i8, ptr %18, i64 56, !dbg !3997
  %159 = load i32, ptr %158, align 8, !dbg !3997
  %160 = and i32 %159, 16777215, !dbg !3998
  %161 = zext nneg i32 %160 to i64, !dbg !3998
  %162 = shl nuw nsw i64 %161, 32, !dbg !3998
  %163 = and i64 %157, 4294967295, !dbg !3998
  %164 = or disjoint i64 %162, %163, !dbg !3999
  %165 = or disjoint i64 %164, -72057594037927936, !dbg !4000
  store i64 %165, ptr addrspace(271) %146, align 8, !dbg !4001
  %166 = load i32, ptr %95, align 8, !dbg !4002
  %167 = ashr i32 %166, 8, !dbg !4003
    #dbg_value(i32 %167, !3833, !DIExpression(), !3837)
  %168 = icmp slt i32 %167, 0, !dbg !4004
  br i1 %168, label %169, label %171, !dbg !4006

169:                                              ; preds = %56
  %170 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !4007
    #dbg_value(ptr addrspace(271) %180, !3830, !DIExpression(), !3837)
  br label %178, !dbg !4009

171:                                              ; preds = %56
  %172 = icmp samesign ugt i32 %167, 4095, !dbg !4010
  %173 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !4012
    #dbg_value(ptr addrspace(271) %180, !3830, !DIExpression(), !3837)
    #dbg_value(ptr addrspace(271) %180, !3830, !DIExpression(), !3837)
  br i1 %172, label %174, label %176, !dbg !4013

174:                                              ; preds = %171
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 65520, !dbg !4014
  br label %178, !dbg !4016

176:                                              ; preds = %171
  %177 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %173, i32 %167, !dbg !4017
  br label %178

178:                                              ; preds = %174, %176, %169
  %179 = phi ptr addrspace(271) [ %175, %174 ], [ %177, %176 ], [ %170, %169 ]
  %180 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %179, i32 %66, !dbg !4019
    #dbg_value(ptr addrspace(271) %180, !3830, !DIExpression(), !3837)
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 4, !dbg !4020
  %182 = load ptr addrspace(271), ptr addrspace(271) %181, align 4, !dbg !4020
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 4, !dbg !4021
  store ptr addrspace(271) %57, ptr addrspace(271) %183, align 4, !dbg !4022
  store ptr addrspace(271) %57, ptr addrspace(271) %181, align 4, !dbg !4023
  br label %184, !dbg !4024

184:                                              ; preds = %30, %178
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #14, !dbg !4024
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #14, !dbg !4024
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #14, !dbg !4024
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #14, !dbg !4024
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #14, !dbg !4024
  ret void, !dbg !4025
}

; Function Attrs: noimplicitfloat
declare !dbg !4026 dso_local i32 @Vu0Cur_ProjectPoints(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4030 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4034 dso_local void @EftGfx_DrawPolyAvgZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4037 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4040 dso_local void @EftMath_MtxFromDir(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4043 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4046 dso_local void @Mtx_ProjectPoints(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4049 dso_local i32 @IVec4_InGsRange4(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharaFx_Emit(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) local_unnamed_addr #0 !dbg !4052 {
    #dbg_value(i32 %0, !4056, !DIExpression(), !4100)
    #dbg_value(ptr %1, !4057, !DIExpression(), !4100)
    #dbg_value(ptr %2, !4058, !DIExpression(), !4100)
    #dbg_value(ptr %3, !4059, !DIExpression(), !4100)
    #dbg_value(ptr %4, !4060, !DIExpression(), !4100)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !4101
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !4102
    #dbg_value(ptr addrspace(271) %7, !4061, !DIExpression(), !4100)
    #dbg_value(i32 0, !4090, !DIExpression(), !4100)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2096
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2104
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1504
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2100
  br label %16, !dbg !4103

16:                                               ; preds = %5, %44
  %17 = phi i64 [ 0, %5 ], [ %45, %44 ]
    #dbg_value(i64 %17, !4090, !DIExpression(), !4100)
  %18 = load ptr addrspace(271), ptr %2, align 4, !dbg !4104
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !4105
  %20 = trunc nuw nsw i64 %17 to i32, !dbg !4106
  %21 = shl nuw nsw i32 1, %20, !dbg !4106
  %22 = and i32 %19, %21, !dbg !4107
  %23 = icmp eq i32 %22, 0, !dbg !4108
  br i1 %23, label %44, label %24, !dbg !4109

24:                                               ; preds = %16
  %25 = getelementptr inbounds nuw %struct.EftQEmitGroup, ptr %8, i64 %17, !dbg !4110
  %26 = load ptr addrspace(271), ptr %25, align 4, !dbg !4111
    #dbg_value(ptr addrspace(271) %26, !4092, !DIExpression(), !4112)
    #dbg_value(i32 0, !4091, !DIExpression(), !4100)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 1
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !4113
  %29 = icmp eq i8 %28, 0, !dbg !4114
  br i1 %29, label %44, label %30, !dbg !4115

30:                                               ; preds = %24, %39
  %31 = phi i32 [ %40, %39 ], [ 0, %24 ]
    #dbg_value(i32 %31, !4091, !DIExpression(), !4100)
  %32 = load i32, ptr addrspace(271) %9, align 4, !dbg !4116
  %33 = and i32 %32, 2, !dbg !4117
  %34 = load i32, ptr addrspace(271) %10, align 4, !dbg !4118
  %35 = tail call i32 @EftEmit_GetFlagsFromMask(ptr noundef nonnull %2, ptr noundef %3, i32 noundef %0, i32 noundef %20, i32 noundef %31, i32 noundef %33, i32 noundef 0, i32 noundef %34) #12, !dbg !4119
    #dbg_value(i32 %35, !4097, !DIExpression(), !4120)
  %36 = icmp eq i32 %35, 0, !dbg !4121
  br i1 %36, label %39, label %37, !dbg !4123

37:                                               ; preds = %30
  %38 = load float, ptr addrspace(271) %15, align 4, !dbg !4124
  tail call void @EftEmit_Spawn(ptr noundef nonnull %2, ptr noundef %3, ptr noundef %12, ptr noundef %4, ptr noundef %14, i32 noundef %0, i32 noundef 0, i32 noundef 6, i32 noundef %20, i32 noundef %31, i32 noundef %35, float noundef %38) #12, !dbg !4126
  br label %39, !dbg !4127

39:                                               ; preds = %37, %30
  %40 = add nuw nsw i32 %31, 1, !dbg !4128
    #dbg_value(i32 %40, !4091, !DIExpression(), !4100)
  %41 = load i8, ptr addrspace(271) %27, align 1, !dbg !4113
  %42 = zext i8 %41 to i32, !dbg !4129
  %43 = icmp samesign ult i32 %40, %42, !dbg !4130
  br i1 %43, label %30, label %44, !dbg !4131, !llvm.loop !4132

44:                                               ; preds = %39, %24, %16
  %45 = add nuw nsw i64 %17, 1, !dbg !4135
    #dbg_value(i64 %45, !4090, !DIExpression(), !4100)
  %46 = icmp eq i64 %45, 19, !dbg !4136
  br i1 %46, label %47, label %16, !dbg !4137, !llvm.loop !4138

47:                                               ; preds = %44
  ret void, !dbg !4141
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharaFx_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !4142 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !4155
    #dbg_assign(i1 poison, !4153, !DIExpression(), !4155, ptr %3, !DIExpression(), !4156)
    #dbg_value(ptr %0, !4147, !DIExpression(), !4156)
    #dbg_value(ptr %1, !4148, !DIExpression(), !4156)
  %4 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #12, !dbg !4157
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !4158
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4159
    #dbg_value(ptr addrspace(271) %6, !4149, !DIExpression(), !4156)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4160
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !4161
    #dbg_value(ptr addrspace(271) %8, !4150, !DIExpression(), !4156)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !4162
    #dbg_value(ptr addrspace(271) %9, !4151, !DIExpression(), !4156)
  %10 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4163
    #dbg_value(ptr addrspace(271) %10, !4152, !DIExpression(), !4156)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !4164
  %11 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4165
  %12 = tail call ptr @memset(ptr noundef %11, i32 noundef 0, i32 noundef 2144) #12, !dbg !4166
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !4167
  %14 = load i64, ptr %1, align 4, !dbg !4168
  store i64 %14, ptr addrspace(271) %13, align 4, !dbg !4168
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2096, !dbg !4169
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !4170
  %17 = or i32 %16, 1, !dbg !4171
  store i32 %17, ptr addrspace(271) %15, align 4, !dbg !4172
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4173
  %19 = load float, ptr %18, align 4, !dbg !4174
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2100, !dbg !4175
  store float %19, ptr addrspace(271) %20, align 4, !dbg !4176
  %21 = load i32, ptr %1, align 4, !dbg !4177
  %22 = tail call i32 @BtlCharApi_GetChara(i32 noundef %21) #12, !dbg !4178
    #dbg_value(i32 %22, !4154, !DIExpression(), !4156)
  switch i32 %22, label %23 [
    i32 55, label %26
    i32 152, label %33
    i32 153, label %37
  ], !dbg !4179

23:                                               ; preds = %2
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2116
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !4181
  br label %43, !dbg !4179

26:                                               ; preds = %2
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2120, !dbg !4182
  store i32 55, ptr addrspace(271) %27, align 4, !dbg !4184
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2128, !dbg !4185
  store float 1.500000e+00, ptr addrspace(271) %28, align 4, !dbg !4186
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2116, !dbg !4187
  store i32 56, ptr addrspace(271) %29, align 4, !dbg !4188
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2124, !dbg !4189
  store i32 56, ptr addrspace(271) %30, align 4, !dbg !4190
  %31 = load i32, ptr addrspace(271) %15, align 4, !dbg !4191
  %32 = or i32 %31, 64, !dbg !4192
  store i32 %32, ptr addrspace(271) %15, align 4, !dbg !4193
  br label %43, !dbg !4194

33:                                               ; preds = %2
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2116, !dbg !4195
  store i32 116, ptr addrspace(271) %34, align 4, !dbg !4198
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2120, !dbg !4199
  store i32 116, ptr addrspace(271) %35, align 4, !dbg !4200
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2124, !dbg !4201
  store i32 117, ptr addrspace(271) %36, align 4, !dbg !4202
  br label %43, !dbg !4203

37:                                               ; preds = %2
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2116, !dbg !4204
  store i32 61, ptr addrspace(271) %38, align 4, !dbg !4207
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2120, !dbg !4208
  store i32 61, ptr addrspace(271) %39, align 4, !dbg !4209
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2124, !dbg !4210
  store i32 62, ptr addrspace(271) %40, align 4, !dbg !4211
  %41 = load float, ptr addrspace(271) %20, align 4, !dbg !4212
  %42 = fadd float %41, %41, !dbg !4213
  store float %42, ptr addrspace(271) %20, align 4, !dbg !4214
  br label %43, !dbg !4215

43:                                               ; preds = %23, %33, %37, %26
  %44 = phi i32 [ %25, %23 ], [ 116, %33 ], [ 61, %37 ], [ 56, %26 ], !dbg !4181
  %45 = load i32, ptr %1, align 4, !dbg !4216
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2116, !dbg !4181
  tail call void @BtlCharApi_GetNodePos(i32 noundef %45, i32 noundef %44, ptr noundef %11) #12, !dbg !4217
  %47 = load i32, ptr %1, align 4, !dbg !4218
  %48 = load i32, ptr addrspace(271) %46, align 4, !dbg !4219
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !4220
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !4221
  tail call void @BtlCharApi_GetNodePos(i32 noundef %47, i32 noundef %48, ptr noundef %50) #12, !dbg !4222
  %51 = load i32, ptr %1, align 4, !dbg !4223
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2124, !dbg !4224
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !4224
  call void @BtlCharApi_GetNodePos(i32 noundef %51, i32 noundef %53, ptr noundef nonnull %3) #12, !dbg !4225
  %54 = load i32, ptr %1, align 4, !dbg !4226
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2120, !dbg !4227
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !4227
  %57 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4228
  call void @BtlCharApi_GetNodePos(i32 noundef %54, i32 noundef %56, ptr noundef %57) #12, !dbg !4229
  call void @Vec3_Sub(ptr noundef %57, ptr noundef nonnull %3, ptr noundef %57) #12, !dbg !4230
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 44, !dbg !4231
  store float 1.000000e+00, ptr addrspace(271) %58, align 4, !dbg !4232
  call void @Vec3_Normalize(ptr noundef %57, ptr noundef %57) #12, !dbg !4233
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !4234
  store ptr addrspace(271) %10, ptr addrspace(271) %59, align 4, !dbg !4235
  %60 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !4236
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 60, !dbg !4237
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !4238
  call void @EftEmit_InitState(ptr noundef %60, ptr noundef %62) #12, !dbg !4239
  %63 = load ptr addrspace(271), ptr addrspace(271) %59, align 4, !dbg !4240
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !4241
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 776, !dbg !4242
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !4243
  call void @EftEmit_InitState(ptr noundef %64, ptr noundef %66) #12, !dbg !4244
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2104, !dbg !4245
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !4246
  %69 = or i32 %68, 1, !dbg !4247
  store i32 %69, ptr addrspace(271) %67, align 4, !dbg !4248
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1504, !dbg !4249
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !4250
  %72 = load i32, ptr addrspace(271) %46, align 4, !dbg !4251
  call void @EftEmit_SetNode(ptr noundef %71, i32 noundef 0, i32 noundef %72, ptr noundef null) #12, !dbg !4252
  %73 = load i32, ptr addrspace(271) %15, align 4, !dbg !4253
  %74 = or i32 %73, 8, !dbg !4254
  store i32 %74, ptr addrspace(271) %15, align 4, !dbg !4255
  %75 = load ptr addrspace(271), ptr addrspace(271) %59, align 4, !dbg !4256
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !4257
  %77 = call i32 @EftEmit_GetEndFrames(ptr noundef %76) #12, !dbg !4258
  %78 = sitofp i32 %77 to float, !dbg !4259
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2112, !dbg !4260
  store float %78, ptr addrspace(271) %79, align 4, !dbg !4261
  %80 = load i32, ptr %1, align 4, !dbg !4262
  %81 = icmp eq i32 %80, 0, !dbg !4263
  br i1 %81, label %88, label %82, !dbg !4264

82:                                               ; preds = %43
  %83 = add i32 %80, -2, !dbg !4265
  %84 = icmp ult i32 %83, 14, !dbg !4266
  br i1 %84, label %85, label %88, !dbg !4267

85:                                               ; preds = %82
  %86 = shl nuw nsw i32 %80, 20, !dbg !4268
  %87 = add nsw i32 %86, -1048576, !dbg !4268
  br label %88, !dbg !4269

88:                                               ; preds = %85, %82, %43
  %89 = phi i32 [ 2048, %43 ], [ %87, %85 ], [ 4096, %82 ], !dbg !4270
  call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %89) #12, !dbg !4271
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !4272
  ret void, !dbg !4273
}

; Function Attrs: noimplicitfloat
declare !dbg !4274 dso_local i32 @BtlCharApi_GetChara(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharaFx_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4275 {
    #dbg_value(ptr %0, !4277, !DIExpression(), !4281)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4282
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4283
    #dbg_value(ptr addrspace(271) %3, !4278, !DIExpression(), !4281)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !4284
    #dbg_value(ptr addrspace(271) %4, !4279, !DIExpression(), !4281)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !4285
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4285
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !4286
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !4287
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4288
  tail call void @EftEmit_TermState(ptr noundef %7, ptr noundef %9) #12, !dbg !4289
  %10 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4290
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !4291
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 776, !dbg !4292
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4293
  tail call void @EftEmit_TermState(ptr noundef %11, ptr noundef %13) #12, !dbg !4294
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2096, !dbg !4295
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !4296
  %15 = load i32, ptr addrspace(271) %4, align 4, !dbg !4297
  tail call void @EftCharSlot_Clear3(i32 noundef %15) #12, !dbg !4298
  ret void, !dbg !4299
}

; Function Attrs: noimplicitfloat
declare !dbg !4300 dso_local void @EftCharSlot_Clear3(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharaFx_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !4301 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !4313
    #dbg_assign(i1 poison, !4306, !DIExpression(), !4313, ptr %2, !DIExpression(), !4314)
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !4315
    #dbg_assign(i1 poison, !4307, !DIExpression(), !4315, ptr %3, !DIExpression(), !4314)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !4316
    #dbg_assign(i1 poison, !4308, !DIExpression(), !4316, ptr %4, !DIExpression(), !4314)
    #dbg_value(ptr %0, !4303, !DIExpression(), !4314)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4317
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4318
    #dbg_value(ptr addrspace(271) %6, !4304, !DIExpression(), !4314)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !4319
    #dbg_value(ptr addrspace(271) %7, !4305, !DIExpression(), !4314)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !4320
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !4321
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #14, !dbg !4322
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !4323
  %9 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %8, i32 noundef 6) #12, !dbg !4324
  %10 = icmp eq i32 %9, 0, !dbg !4325
  br i1 %10, label %11, label %80, !dbg !4326

11:                                               ; preds = %1
  %12 = load i32, ptr addrspace(271) %7, align 4, !dbg !4327
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2116, !dbg !4328
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !4328
  %15 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !4329
  tail call void @BtlCharApi_GetNodePos(i32 noundef %12, i32 noundef %14, ptr noundef %15) #12, !dbg !4330
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !4331
    #dbg_value(ptr addrspace(271) %16, !4310, !DIExpression(), !4332)
  %17 = load i32, ptr addrspace(271) %7, align 4, !dbg !4333
  %18 = load i32, ptr addrspace(271) %13, align 4, !dbg !4334
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !4335
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !4336
  tail call void @BtlCharApi_GetNodePos(i32 noundef %17, i32 noundef %18, ptr noundef %20) #12, !dbg !4337
  %21 = load i32, ptr addrspace(271) %7, align 4, !dbg !4338
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2124, !dbg !4339
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !4339
  call void @BtlCharApi_GetNodePos(i32 noundef %21, i32 noundef %23, ptr noundef nonnull %2) #12, !dbg !4340
  %24 = load i32, ptr addrspace(271) %7, align 4, !dbg !4341
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2120, !dbg !4342
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !4342
  %27 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !4343
  call void @BtlCharApi_GetNodePos(i32 noundef %24, i32 noundef %26, ptr noundef %27) #12, !dbg !4344
  call void @Vec3_Sub(ptr noundef %27, ptr noundef nonnull %2, ptr noundef %27) #12, !dbg !4345
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 44, !dbg !4346
  store float 1.000000e+00, ptr addrspace(271) %28, align 4, !dbg !4347
  call void @Vec3_Normalize(ptr noundef %27, ptr noundef %27) #12, !dbg !4348
  %29 = load i32, ptr addrspace(271) %7, align 4, !dbg !4349
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1504, !dbg !4350
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !4351
  call void @EftEmit_RefreshFixedNodes(i32 noundef %29, ptr noundef %31) #12, !dbg !4352
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2096, !dbg !4353
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !4353
  %34 = and i32 %33, 64, !dbg !4355
  %35 = icmp eq i32 %34, 0, !dbg !4356
  br i1 %35, label %46, label %36, !dbg !4357

36:                                               ; preds = %11
  %37 = load i32, ptr addrspace(271) %7, align 4, !dbg !4358
  %38 = load i32, ptr addrspace(271) %13, align 4, !dbg !4360
  call void @BtlCharApi_GetNodeMtx(i32 noundef %37, i32 noundef %38, ptr noundef nonnull %3) #12, !dbg !4361
  %39 = load float, ptr %3, align 4, !dbg !4362
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4363
  %41 = load float, ptr %40, align 4, !dbg !4363
  %42 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !4364
  %43 = load float, ptr %42, align 4, !dbg !4364
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef %39, float noundef %41, float noundef %43, float noundef 1.000000e+00) #12, !dbg !4365
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #12, !dbg !4366
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2128, !dbg !4367
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !4367
  call void @Vec3_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %45) #12, !dbg !4368
    #dbg_value(i32 0, !4309, !DIExpression(), !4314)
  call void @Vec3_Add(ptr noundef %15, ptr noundef %15, ptr noundef nonnull %4) #12, !dbg !4369
    #dbg_value(i32 1, !4309, !DIExpression(), !4314)
  call void @Vec3_Sub(ptr noundef %20, ptr noundef %20, ptr noundef nonnull %4) #12, !dbg !4374
    #dbg_value(i32 2, !4309, !DIExpression(), !4314)
  br label %46

46:                                               ; preds = %36, %11
    #dbg_value(i32 0, !4309, !DIExpression(), !4314)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 60
  %49 = load i32, ptr addrspace(271) %7, align 4, !dbg !4376
  %50 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !4381
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !4382
  %52 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !4383
  call void @EftCharaFx_Emit(i32 noundef %49, ptr noundef nonnull %0, ptr noundef %51, ptr noundef %52, ptr noundef %15) #13, !dbg !4384
    #dbg_value(i32 1, !4309, !DIExpression(), !4314)
  %53 = load i32, ptr addrspace(271) %32, align 4, !dbg !4385
  %54 = and i32 %53, 64, !dbg !4386
  %55 = icmp eq i32 %54, 0, !dbg !4387
  br i1 %55, label %63, label %56, !dbg !4388

56:                                               ; preds = %46
  %57 = load i32, ptr addrspace(271) %7, align 4, !dbg !4376
  %58 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !4381
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !4382
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 776, !dbg !4389
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !4383
  call void @EftCharaFx_Emit(i32 noundef %57, ptr noundef nonnull %0, ptr noundef %59, ptr noundef %61, ptr noundef %20) #13, !dbg !4384
  %62 = load i32, ptr addrspace(271) %32, align 4, !dbg !4390
  br label %63, !dbg !4392

63:                                               ; preds = %56, %46
  %64 = phi i32 [ %62, %56 ], [ %53, %46 ], !dbg !4390
    #dbg_value(i32 2, !4309, !DIExpression(), !4314)
  %65 = and i32 %64, 2, !dbg !4393
  %66 = icmp eq i32 %65, 0, !dbg !4394
  br i1 %66, label %80, label %67, !dbg !4395

67:                                               ; preds = %63
  %68 = or i32 %64, 4, !dbg !4396
  store i32 %68, ptr addrspace(271) %32, align 4, !dbg !4398
  %69 = and i32 %64, 32, !dbg !4399
  %70 = icmp eq i32 %69, 0, !dbg !4401
  br i1 %70, label %71, label %80, !dbg !4402

71:                                               ; preds = %67
  %72 = or i32 %64, 36, !dbg !4403
  store i32 %72, ptr addrspace(271) %32, align 4, !dbg !4405
  %73 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !4406
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !4407
  %75 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !4408
  call void @EftEmit_KillAll(ptr noundef %74, ptr noundef %75) #12, !dbg !4409
  %76 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !4410
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !4411
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 776, !dbg !4412
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !4413
  call void @EftEmit_KillAll(ptr noundef %77, ptr noundef %79) #12, !dbg !4414
  br label %80, !dbg !4415

80:                                               ; preds = %63, %71, %67, %1
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2096, !dbg !4416
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !4416
  %83 = and i32 %82, 4, !dbg !4418
  %84 = icmp eq i32 %83, 0, !dbg !4419
  br i1 %84, label %86, label %85, !dbg !4420

85:                                               ; preds = %80
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !4421
  br label %86, !dbg !4423

86:                                               ; preds = %85, %80
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #14, !dbg !4424
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !4424
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !4424
  ret void, !dbg !4425
}

; Function Attrs: noimplicitfloat
declare !dbg !4426 dso_local void @BtlCharApi_GetNodeMtx(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharaFx_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !4429 {
    #dbg_value(ptr %0, !4431, !DIExpression(), !4433)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4434
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4435
    #dbg_value(ptr addrspace(271) %3, !4432, !DIExpression(), !4433)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2096, !dbg !4436
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !4436
  %6 = and i32 %5, 32, !dbg !4438
  %7 = icmp eq i32 %6, 0, !dbg !4439
  br i1 %7, label %8, label %19, !dbg !4440

8:                                                ; preds = %1
  %9 = or disjoint i32 %5, 32, !dbg !4441
  store i32 %9, ptr addrspace(271) %4, align 4, !dbg !4443
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !4444
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !4444
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4445
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !4446
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !4447
  tail call void @EftEmit_KillAll(ptr noundef %12, ptr noundef %14) #12, !dbg !4448
  %15 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !4449
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !4450
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 776, !dbg !4451
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !4452
  tail call void @EftEmit_KillAll(ptr noundef %16, ptr noundef %18) #12, !dbg !4453
  br label %19, !dbg !4454

19:                                               ; preds = %8, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !4455
  ret void, !dbg !4456
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharaFx_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4457 {
    #dbg_value(ptr %0, !4459, !DIExpression(), !4461)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4462
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4463
    #dbg_value(ptr addrspace(271) %3, !4460, !DIExpression(), !4461)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2096, !dbg !4464
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !4464
  %6 = and i32 %5, 16, !dbg !4466
  %7 = icmp eq i32 %6, 0, !dbg !4467
  br i1 %7, label %27, label %8, !dbg !4468

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !4469
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !4469
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !4472
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !4473
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4474
  %14 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %11, ptr noundef %13) #12, !dbg !4475
  %15 = icmp eq i32 %14, 0, !dbg !4476
  %16 = load i32, ptr addrspace(271) %4, align 4, !dbg !4477
  %17 = and i32 %16, -9, !dbg !4478
  %18 = select i1 %15, i32 0, i32 8, !dbg !4478
  %19 = or disjoint i32 %17, %18, !dbg !4478
  store i32 %19, ptr addrspace(271) %4, align 4, !dbg !4477
  %20 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !4479
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !4480
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 776, !dbg !4481
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !4482
  %24 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %21, ptr noundef %23) #12, !dbg !4483
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2104, !dbg !4484
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !4485
  %26 = load i32, ptr addrspace(271) %4, align 4, !dbg !4486
  br label %27, !dbg !4487

27:                                               ; preds = %8, %1
  %28 = phi i32 [ %26, %8 ], [ %5, %1 ], !dbg !4486
  %29 = or i32 %28, 16, !dbg !4488
  store i32 %29, ptr addrspace(271) %4, align 4, !dbg !4489
  ret void, !dbg !4490
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftCharaFx_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #8 !dbg !4491 {
    #dbg_value(ptr %0, !4493, !DIExpression(), !4494)
  ret void, !dbg !4495
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharaFxMgr_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !4496 {
    #dbg_value(ptr %0, !4498, !DIExpression(), !4507)
    #dbg_value(ptr %1, !4499, !DIExpression(), !4507)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4508
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !4509
    #dbg_value(ptr addrspace(271) %4, !4500, !DIExpression(), !4507)
    #dbg_value(i64 804, !4504, !DIExpression(), !4510)
  %5 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !4511
    #dbg_value(i32 %5, !4506, !DIExpression(), !4510)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 804) #12, !dbg !4512
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4513
  store ptr addrspace(271) %7, ptr addrspace(271) %4, align 4, !dbg !4514
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 804) #12, !dbg !4515
  %9 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4516
    #dbg_value(ptr addrspace(271) %9, !4501, !DIExpression(), !4507)
  %10 = load i32, ptr %1, align 4, !dbg !4517
  %11 = tail call ptr @BtlScene_GetCharPackEntry(i32 noundef %10, i32 noundef 9) #12, !dbg !4518
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !4519
    #dbg_value(ptr addrspace(271) %12, !4502, !DIExpression(), !4507)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 800, !dbg !4520
  store ptr addrspace(271) %12, ptr addrspace(271) %13, align 4, !dbg !4521
  %14 = icmp eq ptr addrspace(271) %12, null, !dbg !4522
  br i1 %14, label %17, label %15, !dbg !4524

15:                                               ; preds = %2
  %16 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4525
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %16, i32 noundef 0, ptr noundef %11, i32 noundef 2, i32 noundef 1) #12, !dbg !4527
  br label %17, !dbg !4528

17:                                               ; preds = %15, %2
  %18 = tail call ptr @BtlTask_CreateChildList(ptr noundef nonnull %0, i32 noundef 4, i32 noundef 2144) #12, !dbg !4529
    #dbg_value(ptr addrspace(271) poison, !4503, !DIExpression(), !4507)
  %19 = load i32, ptr %1, align 4, !dbg !4530
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4531
  %21 = load i32, ptr %20, align 4, !dbg !4531
    #dbg_value(i32 %19, !1627, !DIExpression(), !4532)
    #dbg_value(i32 %21, !1632, !DIExpression(), !4532)
    #dbg_value(ptr %18, !1633, !DIExpression(), !4532)
  %22 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !4534
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !4535
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !4535
  %25 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %24, i32 %19, !dbg !4536
    #dbg_value(ptr addrspace(271) %25, !1634, !DIExpression(), !4532)
  %26 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !4537
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !4538
  %28 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %27, i32 %21, !dbg !4539
  store ptr addrspace(271) %26, ptr addrspace(271) %28, align 4, !dbg !4540
  ret void, !dbg !4541
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharaFxMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4542 {
    #dbg_value(ptr %0, !4544, !DIExpression(), !4551)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4552
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4553
    #dbg_value(ptr addrspace(271) %3, !4545, !DIExpression(), !4551)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !4554
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !4556
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4556
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !4557
  br i1 %7, label %11, label %8, !dbg !4558

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4559
  tail call void @EftEmit_FreeSet(ptr noundef %9) #12, !dbg !4561
  %10 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !4562
  br label %11, !dbg !4563

11:                                               ; preds = %8, %1
  %12 = phi ptr addrspace(271) [ %10, %8 ], [ %4, %1 ], !dbg !4562
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !4564
  br i1 %13, label %17, label %14, !dbg !4565

14:                                               ; preds = %11
    #dbg_value(ptr addrspace(271) %12, !4546, !DIExpression(), !4566)
  %15 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !4567
    #dbg_value(i32 %15, !4550, !DIExpression(), !4566)
  %16 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4568
  tail call void @BtlPool_Free(i32 noundef %15, ptr noundef %16) #12, !dbg !4569
  br label %17, !dbg !4570

17:                                               ; preds = %14, %11
  ret void, !dbg !4571
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharaFxMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4572 {
    #dbg_value(ptr %0, !4574, !DIExpression(), !4576)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4577
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4578
    #dbg_value(ptr addrspace(271) %3, !4575, !DIExpression(), !4576)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !4579
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !4581
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4581
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !4582
  br i1 %7, label %10, label %8, !dbg !4583

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4584
  tail call void @EftEmit_BeginFrame(ptr noundef %9) #12, !dbg !4586
  br label %10, !dbg !4587

10:                                               ; preds = %8, %1
  ret void, !dbg !4588
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftCharaFx_Start(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4589 {
  %2 = alloca %struct.EftCharaFxArg, align 8, !DIAssignID !4597
    #dbg_assign(i1 poison, !4594, !DIExpression(), !4597, ptr %2, !DIExpression(), !4598)
    #dbg_value(ptr %0, !4593, !DIExpression(), !4598)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !4599
  %3 = load i64, ptr %0, align 4, !dbg !4600
  store i64 %3, ptr %2, align 8, !dbg !4600, !DIAssignID !4601
    #dbg_assign(i1 poison, !4594, !DIExpression(), !4601, ptr %2, !DIExpression(), !4598)
  %4 = trunc i64 %3 to i32, !dbg !4602
  %5 = tail call ptr @EftCharSlot_Get3(i32 noundef %4) #12, !dbg !4604
  %6 = icmp eq ptr %5, null, !dbg !4605
  br i1 %6, label %7, label %22, !dbg !4606

7:                                                ; preds = %1
    #dbg_value(i32 %4, !1735, !DIExpression(), !4607)
    #dbg_value(i32 7, !1738, !DIExpression(), !4607)
  %8 = load ptr addrspace(271), ptr @gEftChar, align 4, !dbg !4609
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !4610
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !4610
  %11 = getelementptr inbounds %struct.EftCharEntry, ptr addrspace(271) %10, i32 %4, !dbg !4611
    #dbg_value(ptr addrspace(271) %11, !1739, !DIExpression(), !4607)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !4612
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !4613
    #dbg_value(ptr addrspace(271) %13, !4595, !DIExpression(), !4598)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !4614
  br i1 %14, label %22, label %15, !dbg !4616

15:                                               ; preds = %7
  %16 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !4617
  %17 = call ptr @BtlTaskList_AddTail(ptr noundef %16, ptr noundef nonnull @gEftCharaFxClass, ptr noundef nonnull %2) #12, !dbg !4618
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !4619
    #dbg_value(ptr addrspace(271) %18, !4596, !DIExpression(), !4598)
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !4620
  br i1 %19, label %22, label %20, !dbg !4622

20:                                               ; preds = %15
  %21 = load i32, ptr %2, align 8, !dbg !4623
  call void @EftCharSlot_Set3(i32 noundef %21, ptr noundef %17) #12, !dbg !4624
  br label %22, !dbg !4625

22:                                               ; preds = %15, %7, %1, %20
  %23 = phi i32 [ 1, %20 ], [ 0, %1 ], [ 0, %7 ], [ 0, %15 ], !dbg !4598
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !4626
  ret i32 %23, !dbg !4627
}

; Function Attrs: noimplicitfloat
declare !dbg !4628 dso_local ptr @EftCharSlot_Get3(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4629 dso_local void @EftCharSlot_Set3(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #11

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #14 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!256, !257, !258, !259, !260, !261, !262}
!llvm.ident = !{!263}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_q.c", directory: "/src")
!2 = !{!3, !17, !21, !23, !54, !98, !22, !99, !100, !105, !137, !167, !168, !183, !32, !228}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGlowTexView", file: !5, line: 101, baseType: !6)
!5 = !DIFile(filename: "include/battle/eft_q.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGlowTexView", file: !5, line: 98, size: 5824, elements: !7)
!7 = !{!8, !15}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !6, file: !5, line: 99, baseType: !9, size: 5376)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 5376, elements: !13)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!12 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!13 = !{!14}
!14 = !DISubrange(count: 672)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !6, file: !5, line: 100, baseType: !16, size: 448, offset: 5376)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 448, elements: !19)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !11, line: 20, baseType: !18)
!18 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!19 = !{!20}
!20 = !DISubrange(count: 7)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !22)
!22 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGlowCfg", file: !5, line: 145, baseType: !25)
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGlowCfg", file: !5, line: 139, size: 20864, elements: !26)
!26 = !{!27, !31, !34, !38, !50}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !25, file: !5, line: 140, baseType: !28, size: 3424)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 3424, elements: !29)
!29 = !{!30}
!30 = !DISubrange(count: 428)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutTime", scope: !25, file: !5, line: 141, baseType: !32, size: 32, offset: 3424)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !11, line: 21, baseType: !33)
!33 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B0", scope: !25, file: !5, line: 142, baseType: !35, size: 9088, offset: 3456)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 9088, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 1136)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !25, file: !5, line: 143, baseType: !39, size: 5760, offset: 12544)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 5760, elements: !48)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !41, line: 13, baseType: !42)
!41 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !41, line: 8, size: 128, elements: !43)
!43 = !{!44, !45, !46, !47}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !42, file: !41, line: 9, baseType: !33, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !42, file: !41, line: 10, baseType: !33, size: 32, offset: 32)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !42, file: !41, line: 11, baseType: !33, size: 32, offset: 64)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !42, file: !41, line: 12, baseType: !33, size: 32, offset: 96)
!48 = !{!49}
!49 = !DISubrange(count: 45)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "colorTex", scope: !25, file: !5, line: 144, baseType: !51, size: 2560, offset: 18304)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 2560, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 20)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGlow", file: !5, line: 95, baseType: !56)
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGlow", file: !5, line: 69, size: 5888, elements: !57)
!57 = !{!58, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !80, !81, !82, !86, !87, !88, !92, !96}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !56, file: !5, line: 70, baseType: !59, size: 32)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !60)
!60 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !56, file: !5, line: 71, baseType: !59, size: 32, offset: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "paramFlags", scope: !56, file: !5, line: 72, baseType: !59, size: 32, offset: 64)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !56, file: !5, line: 73, baseType: !59, size: 32, offset: 96)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !56, file: !5, line: 74, baseType: !59, size: 32, offset: 128)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !56, file: !5, line: 75, baseType: !59, size: 32, offset: 160)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !56, file: !5, line: 76, baseType: !59, size: 32, offset: 192)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !56, file: !5, line: 77, baseType: !59, size: 32, offset: 224)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "type2", scope: !56, file: !5, line: 78, baseType: !59, size: 32, offset: 256)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "layers", scope: !56, file: !5, line: 79, baseType: !59, size: 32, offset: 288)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "texFirst", scope: !56, file: !5, line: 80, baseType: !59, size: 32, offset: 320)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !56, file: !5, line: 81, baseType: !59, size: 32, offset: 352)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !56, file: !5, line: 82, baseType: !59, size: 32, offset: 384)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !56, file: !5, line: 83, baseType: !59, size: 32, offset: 416)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !56, file: !5, line: 84, baseType: !32, size: 32, offset: 448)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "fadeFrom", scope: !56, file: !5, line: 85, baseType: !32, size: 32, offset: 480)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !56, file: !5, line: 86, baseType: !77, size: 64, offset: 512)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 64, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 8)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !56, file: !5, line: 87, baseType: !32, size: 32, offset: 576)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !56, file: !5, line: 88, baseType: !59, size: 32, offset: 608)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !56, file: !5, line: 89, baseType: !83, size: 2560, offset: 640)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 2560, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 320)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "colorA", scope: !56, file: !5, line: 90, baseType: !40, size: 128, offset: 3200)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "colorB", scope: !56, file: !5, line: 91, baseType: !40, size: 128, offset: 3328)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B0", scope: !56, file: !5, line: 92, baseType: !89, size: 1408, offset: 3456)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 1408, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 176)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !56, file: !5, line: 93, baseType: !93, size: 512, offset: 4864)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 512, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 4)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !56, file: !5, line: 94, baseType: !97, size: 512, offset: 5376)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 512, elements: !78)
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!100 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 32)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQTaskFlags", file: !5, line: 43, baseType: !102)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQTaskFlags", file: !5, line: 41, size: 8, elements: !103)
!103 = !{!104}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "dead", scope: !102, file: !5, line: 42, baseType: !10, size: 1, flags: DIFlagBitField, extraData: i64 0)
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 32)
!106 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftFlash", file: !5, line: 256, baseType: !107)
!107 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftFlash", file: !5, line: 247, size: 640, elements: !108)
!108 = !{!109, !130, !131, !132, !133, !134, !135, !136}
!109 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !107, file: !5, line: 248, baseType: !110, size: 384)
!110 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftFlashArg", file: !5, line: 244, baseType: !111)
!111 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftFlashArg", file: !5, line: 236, size: 384, elements: !112)
!112 = !{!113, !121, !122, !123, !124, !125, !126}
!113 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !111, file: !5, line: 237, baseType: !114, size: 128, align: 128)
!114 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQVec", file: !5, line: 52, baseType: !115)
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQVec", file: !5, line: 47, size: 128, align: 128, elements: !116)
!116 = !{!117, !118, !119, !120}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !115, file: !5, line: 48, baseType: !32, size: 32)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !115, file: !5, line: 49, baseType: !32, size: 32, offset: 32)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !115, file: !5, line: 50, baseType: !32, size: 32, offset: 64)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !115, file: !5, line: 51, baseType: !32, size: 32, offset: 96)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "in", scope: !111, file: !5, line: 238, baseType: !32, size: 32, offset: 128)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !111, file: !5, line: 239, baseType: !32, size: 32, offset: 160)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "out", scope: !111, file: !5, line: 240, baseType: !32, size: 32, offset: 192)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !111, file: !5, line: 241, baseType: !59, size: 32, offset: 224)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !111, file: !5, line: 242, baseType: !59, size: 32, offset: 256)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !111, file: !5, line: 243, baseType: !127, size: 96, offset: 288)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 96, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 12)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !107, file: !5, line: 249, baseType: !32, size: 32, offset: 384)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "inMax", scope: !107, file: !5, line: 250, baseType: !32, size: 32, offset: 416)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "outMax", scope: !107, file: !5, line: 251, baseType: !32, size: 32, offset: 448)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "pause", scope: !107, file: !5, line: 252, baseType: !59, size: 32, offset: 480)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !107, file: !5, line: 253, baseType: !59, size: 32, offset: 512)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !107, file: !5, line: 254, baseType: !59, size: 32, offset: 544)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !107, file: !5, line: 255, baseType: !77, size: 64, offset: 576)
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 32)
!138 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQSpritePkt", file: !5, line: 308, baseType: !139)
!139 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQSpritePkt", file: !5, line: 297, size: 512, elements: !140)
!140 = !{!141, !142, !144, !145, !146, !147, !148, !149, !158, !166}
!141 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !139, file: !5, line: 298, baseType: !21, size: 32)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !139, file: !5, line: 299, baseType: !143, size: 32, offset: 32)
!143 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !139, file: !5, line: 300, baseType: !21, size: 32, offset: 64)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !139, file: !5, line: 301, baseType: !21, size: 32, offset: 96)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !139, file: !5, line: 302, baseType: !17, size: 64, offset: 128)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !139, file: !5, line: 303, baseType: !17, size: 64, offset: 192)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !139, file: !5, line: 304, baseType: !17, size: 64, offset: 256)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !139, file: !5, line: 305, baseType: !150, size: 64, offset: 320)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQRgbaq", file: !5, line: 290, baseType: !151)
!151 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQRgbaq", file: !5, line: 287, size: 64, elements: !152)
!152 = !{!153, !154, !155, !156, !157}
!153 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !151, file: !5, line: 288, baseType: !10, size: 8)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !151, file: !5, line: 288, baseType: !10, size: 8, offset: 8)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !151, file: !5, line: 288, baseType: !10, size: 8, offset: 16)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !151, file: !5, line: 288, baseType: !10, size: 8, offset: 24)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !151, file: !5, line: 289, baseType: !32, size: 32, offset: 32)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "xyz0", scope: !139, file: !5, line: 306, baseType: !159, size: 64, offset: 384)
!159 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQXyzf", file: !5, line: 285, baseType: !160)
!160 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQXyzf", file: !5, line: 280, size: 64, elements: !161)
!161 = !{!162, !163, !164, !165}
!162 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !160, file: !5, line: 281, baseType: !17, size: 16, flags: DIFlagBitField, extraData: i64 0)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !160, file: !5, line: 282, baseType: !17, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !160, file: !5, line: 283, baseType: !17, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !160, file: !5, line: 284, baseType: !17, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "xyz1", scope: !139, file: !5, line: 307, baseType: !159, size: 64, offset: 448)
!167 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !169, size: 32)
!169 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !170, line: 24, baseType: !171)
!170 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/src")
!171 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !170, line: 19, size: 128, elements: !172)
!172 = !{!173, !176, !177, !179}
!173 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !171, file: !170, line: 20, baseType: !174, size: 16)
!174 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !11, line: 16, baseType: !175)
!175 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !171, file: !170, line: 21, baseType: !174, size: 16, offset: 16)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !171, file: !170, line: 22, baseType: !178, size: 32, offset: 32)
!178 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !171, size: 32)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !171, file: !170, line: 23, baseType: !180, size: 64, offset: 64)
!180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 64, elements: !181)
!181 = !{!182}
!182 = !DISubrange(count: 2)
!183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !184, size: 32)
!184 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTrail", file: !5, line: 376, baseType: !185)
!185 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTrail", file: !5, line: 351, size: 4352, elements: !186)
!186 = !{!187, !203, !204, !205, !206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !224, !226}
!187 = !DIDerivedType(tag: DW_TAG_member, name: "tbl", scope: !185, file: !5, line: 352, baseType: !188, size: 32)
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !189, size: 32)
!189 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTrailTexTbl", file: !5, line: 341, baseType: !190)
!190 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTrailTexTbl", file: !5, line: 337, size: 2112, elements: !191)
!191 = !{!192, !201, !202}
!192 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !190, file: !5, line: 338, baseType: !193, size: 2048)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !194, size: 2048, elements: !199)
!194 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQTex", file: !5, line: 58, baseType: !195)
!195 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQTex", file: !5, line: 55, size: 128, elements: !196)
!196 = !{!197, !198}
!197 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !195, file: !5, line: 56, baseType: !17, size: 64)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !195, file: !5, line: 57, baseType: !17, size: 64, offset: 64)
!199 = !{!200}
!200 = !DISubrange(count: 16)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !190, file: !5, line: 339, baseType: !59, size: 32, offset: 2048)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "loaded", scope: !190, file: !5, line: 340, baseType: !21, size: 32, offset: 2080)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !185, file: !5, line: 353, baseType: !59, size: 32, offset: 32)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !185, file: !5, line: 354, baseType: !10, size: 8, offset: 64)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !185, file: !5, line: 355, baseType: !32, size: 32, offset: 96)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !185, file: !5, line: 356, baseType: !32, size: 32, offset: 128)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "turn", scope: !185, file: !5, line: 357, baseType: !32, size: 32, offset: 160)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "turnAccel", scope: !185, file: !5, line: 358, baseType: !32, size: 32, offset: 192)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !185, file: !5, line: 359, baseType: !32, size: 32, offset: 224)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "width0", scope: !185, file: !5, line: 360, baseType: !32, size: 32, offset: 256)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !185, file: !5, line: 361, baseType: !59, size: 32, offset: 288)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !185, file: !5, line: 362, baseType: !59, size: 32, offset: 320)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "fadeFrames", scope: !185, file: !5, line: 363, baseType: !59, size: 32, offset: 352)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !185, file: !5, line: 364, baseType: !98, size: 32, offset: 384)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !185, file: !5, line: 365, baseType: !127, size: 96, offset: 416)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !185, file: !5, line: 366, baseType: !40, size: 128, offset: 512)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !185, file: !5, line: 367, baseType: !40, size: 128, offset: 640)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !185, file: !5, line: 368, baseType: !40, size: 128, offset: 768)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "pts", scope: !185, file: !5, line: 369, baseType: !51, size: 2560, offset: 896)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !185, file: !5, line: 370, baseType: !59, size: 32, offset: 3456)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "texFirst", scope: !185, file: !5, line: 371, baseType: !59, size: 32, offset: 3488)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !185, file: !5, line: 372, baseType: !59, size: 32, offset: 3520)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "unk1BC", scope: !185, file: !5, line: 373, baseType: !59, size: 32, offset: 3552)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !185, file: !5, line: 374, baseType: !225, size: 512, offset: 3584)
!225 = !DICompositeType(tag: DW_TAG_array_type, baseType: !194, size: 512, elements: !94)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !185, file: !5, line: 375, baseType: !227, size: 256, offset: 4096)
!227 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 256, elements: !94)
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !229, size: 32)
!229 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQQuadPkt", file: !5, line: 330, baseType: !230)
!230 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQQuadPkt", file: !5, line: 311, size: 1024, elements: !231)
!231 = !{!232, !233, !235, !236, !237, !238, !239, !240, !241, !242, !248, !249, !250, !251, !252, !253, !254, !255}
!232 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !230, file: !5, line: 312, baseType: !21, size: 32)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !230, file: !5, line: 313, baseType: !234, size: 32, offset: 32)
!234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !230, size: 32)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !230, file: !5, line: 314, baseType: !21, size: 32, offset: 64)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !230, file: !5, line: 315, baseType: !21, size: 32, offset: 96)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !230, file: !5, line: 316, baseType: !17, size: 64, offset: 128)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !230, file: !5, line: 317, baseType: !17, size: 64, offset: 192)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !230, file: !5, line: 318, baseType: !17, size: 64, offset: 256)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !230, file: !5, line: 319, baseType: !17, size: 64, offset: 320)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !230, file: !5, line: 320, baseType: !150, size: 64, offset: 384)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "st0", scope: !230, file: !5, line: 321, baseType: !243, size: 64, offset: 448)
!243 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQSt", file: !5, line: 294, baseType: !244)
!244 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQSt", file: !5, line: 292, size: 64, elements: !245)
!245 = !{!246, !247}
!246 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !244, file: !5, line: 293, baseType: !32, size: 32)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !244, file: !5, line: 293, baseType: !32, size: 32, offset: 32)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "xyz0", scope: !230, file: !5, line: 322, baseType: !159, size: 64, offset: 512)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "st1", scope: !230, file: !5, line: 323, baseType: !243, size: 64, offset: 576)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "xyz1", scope: !230, file: !5, line: 324, baseType: !159, size: 64, offset: 640)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "st2", scope: !230, file: !5, line: 325, baseType: !243, size: 64, offset: 704)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "xyz2", scope: !230, file: !5, line: 326, baseType: !159, size: 64, offset: 768)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "st3", scope: !230, file: !5, line: 327, baseType: !243, size: 64, offset: 832)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "xyz3", scope: !230, file: !5, line: 328, baseType: !159, size: 64, offset: 896)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !230, file: !5, line: 329, baseType: !17, size: 64, offset: 960)
!256 = !{i32 7, !"Dwarf Version", i32 4}
!257 = !{i32 2, !"Debug Info Version", i32 3}
!258 = !{i32 1, !"wchar_size", i32 2}
!259 = !{i32 8, !"PIC Level", i32 2}
!260 = !{i32 7, !"uwtable", i32 2}
!261 = !{i32 1, !"MaxTLSAlign", i32 65536}
!262 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!263 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!264 = distinct !DISubprogram(name: "EftGlow_UpdateTextures", scope: !265, file: !265, line: 138, type: !266, scopeLine: 138, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !269, keyInstructions: true)
!265 = !DIFile(filename: "src/battle/eft_q.c", directory: "/src")
!266 = !DISubroutineType(types: !267)
!267 = !{null, !268}
!268 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!269 = !{!270, !271, !326, !328, !330, !331, !334, !337}
!270 = !DILocalVariable(name: "w", arg: 1, scope: !264, file: !265, line: 138, type: !268)
!271 = !DILocalVariable(name: "mgr", scope: !264, file: !265, line: 139, type: !272)
!272 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !273, size: 32)
!273 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGlowMgr", file: !5, line: 132, baseType: !274)
!274 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGlowMgr", file: !5, line: 119, size: 14336, elements: !275)
!275 = !{!276, !277, !278, !279, !280, !281, !282, !283, !287, !308, !324, !325}
!276 = !DIDerivedType(tag: DW_TAG_member, name: "charCount", scope: !274, file: !5, line: 120, baseType: !59, size: 32)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "partMax", scope: !274, file: !5, line: 121, baseType: !59, size: 32, offset: 32)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !274, file: !5, line: 122, baseType: !99, size: 32, offset: 64)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !274, file: !5, line: 123, baseType: !59, size: 32, offset: 96)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !274, file: !5, line: 124, baseType: !59, size: 32, offset: 128)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !274, file: !5, line: 125, baseType: !59, size: 32, offset: 160)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "live", scope: !274, file: !5, line: 126, baseType: !59, size: 32, offset: 192)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !274, file: !5, line: 127, baseType: !284, size: 5152, offset: 224)
!284 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 5152, elements: !285)
!285 = !{!286}
!286 = !DISubrange(count: 644)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !274, file: !5, line: 128, baseType: !288, size: 8832, offset: 5376)
!288 = !DICompositeType(tag: DW_TAG_array_type, baseType: !289, size: 8832, elements: !181)
!289 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGlowRes", file: !5, line: 116, baseType: !290)
!290 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGlowRes", file: !5, line: 110, size: 4416, elements: !291)
!291 = !{!292, !293, !295, !297, !298}
!292 = !DIDerivedType(tag: DW_TAG_member, name: "ready", scope: !290, file: !5, line: 111, baseType: !59, size: 32)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !290, file: !5, line: 112, baseType: !294, size: 160, offset: 32)
!294 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 160, elements: !52)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !290, file: !5, line: 113, baseType: !296, size: 32, offset: 192)
!296 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 32)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !290, file: !5, line: 114, baseType: !59, size: 32, offset: 224)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !290, file: !5, line: 115, baseType: !299, size: 4160, offset: 256)
!299 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQTexSet", file: !5, line: 64, baseType: !300)
!300 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQTexSet", file: !5, line: 60, size: 4160, elements: !301)
!301 = !{!302, !306, !307}
!302 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !300, file: !5, line: 61, baseType: !303, size: 4096)
!303 = !DICompositeType(tag: DW_TAG_array_type, baseType: !194, size: 4096, elements: !304)
!304 = !{!305}
!305 = !DISubrange(count: 32)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !300, file: !5, line: 62, baseType: !59, size: 32, offset: 4096)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "unk204", scope: !300, file: !5, line: 63, baseType: !59, size: 32, offset: 4128)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "tasks", scope: !274, file: !5, line: 129, baseType: !309, size: 32, offset: 14208)
!309 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !310, size: 32)
!310 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !311, size: 32)
!311 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQTask", file: !5, line: 37, baseType: !312)
!312 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQTask", file: !5, line: 30, size: 480, elements: !313)
!313 = !{!314, !315, !316, !320, !322, !323}
!314 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !312, file: !5, line: 31, baseType: !10, size: 8)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !312, file: !5, line: 32, baseType: !10, size: 8, offset: 8)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !312, file: !5, line: 33, baseType: !317, size: 304, offset: 16)
!317 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 304, elements: !318)
!318 = !{!319}
!319 = !DISubrange(count: 38)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !312, file: !5, line: 34, baseType: !321, size: 32, offset: 320)
!321 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 32)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !312, file: !5, line: 35, baseType: !127, size: 96, offset: 352)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !312, file: !5, line: 36, baseType: !99, size: 32, offset: 448)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "cfg", scope: !274, file: !5, line: 130, baseType: !296, size: 32, offset: 14240)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "unk6F8", scope: !274, file: !5, line: 131, baseType: !77, size: 64, offset: 14272)
!326 = !DILocalVariable(name: "set", scope: !264, file: !265, line: 140, type: !327)
!327 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !299, size: 32)
!328 = !DILocalVariable(name: "res", scope: !264, file: !265, line: 141, type: !329)
!329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !289, size: 32)
!330 = !DILocalVariable(name: "i", scope: !264, file: !265, line: 142, type: !59)
!331 = !DILocalVariable(name: "tex0", scope: !332, file: !265, line: 145, type: !17)
!332 = distinct !DILexicalBlock(scope: !333, file: !265, line: 144, column: 26)
!333 = distinct !DILexicalBlock(scope: !264, file: !265, line: 144, column: 9)
!334 = !DILocalVariable(name: "v", scope: !335, file: !265, line: 148, type: !3)
!335 = distinct !DILexicalBlock(scope: !336, file: !265, line: 147, column: 67)
!336 = distinct !DILexicalBlock(scope: !332, file: !265, line: 147, column: 9)
!337 = !DILocalVariable(name: "set2", scope: !338, file: !265, line: 159, type: !327)
!338 = distinct !DILexicalBlock(scope: !339, file: !265, line: 158, column: 26)
!339 = distinct !DILexicalBlock(scope: !264, file: !265, line: 158, column: 9)
!340 = !DILocation(line: 0, scope: !264)
!341 = !DILocation(line: 139, column: 39, scope: !264, atomGroup: 1, atomRank: 2)
!342 = !DILocation(line: 140, column: 52, scope: !264, atomGroup: 2, atomRank: 2)
!343 = !DILocation(line: 144, column: 12, scope: !333)
!344 = !DILocation(line: 144, column: 18, scope: !333)
!345 = !DILocation(line: 144, column: 18, scope: !333, atomGroup: 3, atomRank: 2)
!346 = !DILocation(line: 144, column: 18, scope: !333, atomGroup: 3, atomRank: 1)
!347 = !DILocation(line: 145, column: 38, scope: !332)
!348 = !DILocation(line: 145, column: 37, scope: !332)
!349 = !DILocation(line: 145, column: 20, scope: !332, atomGroup: 4, atomRank: 2)
!350 = !DILocation(line: 0, scope: !332)
!351 = !DILocation(line: 147, column: 21, scope: !332)
!352 = !DILocation(line: 147, column: 52, scope: !336)
!353 = !DILocation(line: 147, column: 33, scope: !336, atomGroup: 68, atomRank: 1)
!354 = !DILocation(line: 147, column: 9, scope: !332, atomGroup: 69, atomRank: 1)
!355 = !DILocation(line: 147, column: 21, scope: !332, atomGroup: 5, atomRank: 2)
!356 = !DILocation(line: 0, scope: !335)
!357 = !DILocation(line: 150, column: 69, scope: !335)
!358 = !DILocation(line: 150, column: 68, scope: !335)
!359 = !DILocation(line: 150, column: 52, scope: !335)
!360 = !DILocation(line: 150, column: 84, scope: !335)
!361 = !DILocation(line: 150, column: 44, scope: !335, atomGroup: 9, atomRank: 2)
!362 = !DILocation(line: 150, column: 27, scope: !335)
!363 = !DILocation(line: 150, column: 22, scope: !335)
!364 = !DILocation(line: 150, column: 13, scope: !335)
!365 = !DILocation(line: 150, column: 37, scope: !335, atomGroup: 9, atomRank: 1)
!366 = !DILocation(line: 147, column: 63, scope: !336, atomGroup: 10, atomRank: 2)
!367 = !DILocation(line: 147, column: 38, scope: !336)
!368 = !DILocation(line: 147, column: 47, scope: !336)
!369 = !DILocation(line: 147, column: 33, scope: !336, atomGroup: 6, atomRank: 1)
!370 = !DILocation(line: 147, column: 9, scope: !332, atomGroup: 7, atomRank: 1)
!371 = distinct !{!371, !372, !373}
!372 = !DILocation(line: 147, column: 9, scope: !332)
!373 = !DILocation(line: 151, column: 9, scope: !332)
!374 = !DILocation(line: 153, column: 38, scope: !375)
!375 = distinct !DILexicalBlock(scope: !333, file: !265, line: 152, column: 12)
!376 = !DILocation(line: 153, column: 21, scope: !375, atomGroup: 12, atomRank: 2)
!377 = !DILocation(line: 153, column: 12, scope: !375)
!378 = !DILocation(line: 153, column: 19, scope: !375, atomGroup: 12, atomRank: 1)
!379 = !DILocation(line: 154, column: 58, scope: !375)
!380 = !DILocation(line: 154, column: 44, scope: !375)
!381 = !DILocation(line: 154, column: 43, scope: !375)
!382 = !DILocation(line: 154, column: 27, scope: !375)
!383 = !DILocation(line: 154, column: 65, scope: !375)
!384 = !DILocation(line: 154, column: 19, scope: !375)
!385 = !DILocation(line: 154, column: 19, scope: !375, atomGroup: 13, atomRank: 2)
!386 = !DILocation(line: 154, column: 19, scope: !375, atomGroup: 13, atomRank: 1)
!387 = !DILocation(line: 156, column: 11, scope: !264, atomGroup: 14, atomRank: 2)
!388 = !DILocation(line: 157, column: 12, scope: !264, atomGroup: 15, atomRank: 2)
!389 = !DILocation(line: 158, column: 14, scope: !339)
!390 = !DILocation(line: 158, column: 20, scope: !339, atomGroup: 16, atomRank: 2)
!391 = !DILocation(line: 158, column: 20, scope: !339, atomGroup: 16, atomRank: 1)
!392 = !DILocation(line: 159, column: 57, scope: !338, atomGroup: 17, atomRank: 2)
!393 = !DILocation(line: 0, scope: !338)
!394 = !DILocation(line: 161, column: 31, scope: !395)
!395 = distinct !DILexicalBlock(scope: !338, file: !265, line: 161, column: 9)
!396 = !DILocation(line: 161, column: 23, scope: !395, atomGroup: 70, atomRank: 1)
!397 = !DILocation(line: 161, column: 9, scope: !338, atomGroup: 71, atomRank: 1)
!398 = !DILocation(line: 162, column: 51, scope: !399)
!399 = distinct !DILexicalBlock(scope: !395, file: !265, line: 161, column: 43)
!400 = !DILocation(line: 162, column: 50, scope: !399)
!401 = !DILocation(line: 162, column: 35, scope: !399, atomGroup: 21, atomRank: 2)
!402 = !DILocation(line: 162, column: 33, scope: !399, atomGroup: 21, atomRank: 1)
!403 = !DILocation(line: 161, column: 39, scope: !395, atomGroup: 22, atomRank: 2)
!404 = !DILocation(line: 161, column: 23, scope: !395, atomGroup: 19, atomRank: 1)
!405 = !DILocation(line: 161, column: 9, scope: !338, atomGroup: 20, atomRank: 1)
!406 = distinct !{!406, !407, !408}
!407 = !DILocation(line: 161, column: 9, scope: !338)
!408 = !DILocation(line: 163, column: 9, scope: !338)
!409 = !DILocation(line: 164, column: 20, scope: !338, atomGroup: 24, atomRank: 1)
!410 = !DILocation(line: 165, column: 5, scope: !338)
!411 = !DILocation(line: 166, column: 1, scope: !264, atomGroup: 25, atomRank: 1)
!412 = !DISubprogram(name: "EftVram_AddImage", scope: !265, file: !265, line: 78, type: !413, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!413 = !DISubroutineType(types: !414)
!414 = !{!17, !415, !59, !59}
!415 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !194, size: 64)
!416 = !DISubprogram(name: "EftVram_AddClut", scope: !265, file: !265, line: 79, type: !417, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!417 = !DISubroutineType(types: !418)
!418 = !{!17, !415}
!419 = !DISubprogram(name: "EftVram_AddTex", scope: !265, file: !265, line: 77, type: !413, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!420 = distinct !DISubprogram(name: "EftGlow_SetType", scope: !265, file: !265, line: 170, type: !421, scopeLine: 170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !423, keyInstructions: true)
!421 = !DISubroutineType(types: !422)
!422 = !{null, !268, !59, !59, !59}
!423 = !{!424, !425, !426, !427, !428, !429, !430, !431}
!424 = !DILocalVariable(name: "w", arg: 1, scope: !420, file: !265, line: 170, type: !268)
!425 = !DILocalVariable(name: "objId", arg: 2, scope: !420, file: !265, line: 170, type: !59)
!426 = !DILocalVariable(name: "type", arg: 3, scope: !420, file: !265, line: 170, type: !59)
!427 = !DILocalVariable(name: "paramFlags", arg: 4, scope: !420, file: !265, line: 170, type: !59)
!428 = !DILocalVariable(name: "row", scope: !420, file: !265, line: 171, type: !59)
!429 = !DILocalVariable(name: "i", scope: !420, file: !265, line: 172, type: !59)
!430 = !DILocalVariable(name: "textured", scope: !420, file: !265, line: 173, type: !59)
!431 = !DILocalVariable(name: "j", scope: !432, file: !265, line: 211, type: !59)
!432 = distinct !DILexicalBlock(scope: !433, file: !265, line: 210, column: 16)
!433 = distinct !DILexicalBlock(scope: !434, file: !265, line: 208, column: 13)
!434 = distinct !DILexicalBlock(scope: !435, file: !265, line: 207, column: 29)
!435 = distinct !DILexicalBlock(scope: !420, file: !265, line: 207, column: 5)
!436 = !DILocation(line: 0, scope: !420)
!437 = !DILocation(line: 175, column: 8, scope: !420)
!438 = !DILocation(line: 175, column: 19, scope: !420, atomGroup: 2, atomRank: 1)
!439 = !DILocation(line: 176, column: 14, scope: !420)
!440 = !DILocation(line: 176, column: 14, scope: !420, atomGroup: 3, atomRank: 2)
!441 = !DILocation(line: 176, column: 14, scope: !420, atomGroup: 3, atomRank: 1)
!442 = !DILocation(line: 177, column: 25, scope: !443, atomGroup: 4, atomRank: 2)
!443 = distinct !DILexicalBlock(scope: !420, file: !265, line: 177, column: 9)
!444 = !DILocation(line: 177, column: 25, scope: !443, atomGroup: 4, atomRank: 1)
!445 = !DILocation(line: 178, column: 18, scope: !446, atomGroup: 5, atomRank: 2)
!446 = distinct !DILexicalBlock(scope: !443, file: !265, line: 177, column: 30)
!447 = !DILocation(line: 178, column: 18, scope: !446, atomGroup: 5, atomRank: 1)
!448 = !DILocation(line: 180, column: 12, scope: !446)
!449 = !DILocation(line: 185, column: 12, scope: !450)
!450 = distinct !DILexicalBlock(scope: !420, file: !265, line: 183, column: 19)
!451 = !DILocation(line: 185, column: 21, scope: !450, atomGroup: 10, atomRank: 1)
!452 = !DILocation(line: 186, column: 21, scope: !450, atomGroup: 11, atomRank: 1)
!453 = !DILocation(line: 199, column: 8, scope: !420)
!454 = !DILocation(line: 199, column: 13, scope: !420, atomGroup: 21, atomRank: 1)
!455 = !DILocation(line: 200, column: 8, scope: !420)
!456 = !DILocation(line: 200, column: 14, scope: !420, atomGroup: 22, atomRank: 1)
!457 = !DILocation(line: 201, column: 8, scope: !420)
!458 = !DILocation(line: 0, scope: !459)
!459 = distinct !DILexicalBlock(scope: !420, file: !265, line: 203, column: 9)
!460 = !DILocalVariable(name: "w", arg: 1, scope: !461, file: !265, line: 125, type: !268)
!461 = distinct !DISubprogram(name: "EftGlow_SetBaseColors", scope: !265, file: !265, line: 125, type: !462, scopeLine: 125, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !464, keyInstructions: true)
!462 = !DISubroutineType(types: !463)
!463 = !{null, !268, !10, !59}
!464 = !{!460, !465, !466}
!465 = !DILocalVariable(name: "textured", arg: 2, scope: !461, file: !265, line: 125, type: !10)
!466 = !DILocalVariable(name: "row", arg: 3, scope: !461, file: !265, line: 125, type: !59)
!467 = !DILocation(line: 0, scope: !461, inlinedAt: !468)
!468 = distinct !DILocation(line: 206, column: 5, scope: !420)
!469 = !DILocation(line: 0, scope: !470, inlinedAt: !468)
!470 = distinct !DILexicalBlock(scope: !461, file: !265, line: 126, column: 9)
!471 = !DILocation(line: 127, column: 46, scope: !472, inlinedAt: !468)
!472 = distinct !DILexicalBlock(scope: !470, file: !265, line: 126, column: 19)
!473 = !DILocation(line: 127, column: 32, scope: !472, inlinedAt: !468)
!474 = !DILocation(line: 127, column: 9, scope: !472, inlinedAt: !468)
!475 = !DILocation(line: 128, column: 33, scope: !472, inlinedAt: !468)
!476 = !DILocation(line: 128, column: 46, scope: !472, inlinedAt: !468)
!477 = !DILocation(line: 130, column: 5, scope: !472, inlinedAt: !468)
!478 = !DILocation(line: 199, column: 13, scope: !420, atomGroup: 89, atomRank: 1)
!479 = !DILocation(line: 200, column: 14, scope: !420, atomGroup: 90, atomRank: 1)
!480 = !DILocation(line: 131, column: 46, scope: !481, inlinedAt: !468)
!481 = distinct !DILexicalBlock(scope: !470, file: !265, line: 130, column: 12)
!482 = !DILocation(line: 131, column: 33, scope: !481, inlinedAt: !468)
!483 = !DILocation(line: 131, column: 32, scope: !481, inlinedAt: !468)
!484 = !DILocation(line: 131, column: 9, scope: !481, inlinedAt: !468)
!485 = !DILocation(line: 132, column: 33, scope: !481, inlinedAt: !468)
!486 = !DILocation(line: 132, column: 46, scope: !481, inlinedAt: !468)
!487 = !DILocation(line: 132, column: 55, scope: !481, inlinedAt: !468)
!488 = !DILocation(line: 208, column: 16, scope: !433)
!489 = !DILocation(line: 208, column: 22, scope: !433)
!490 = !DILocation(line: 208, column: 22, scope: !433, atomGroup: 30, atomRank: 2)
!491 = !DILocation(line: 208, column: 22, scope: !433, atomGroup: 30, atomRank: 1)
!492 = !DILocation(line: 209, column: 51, scope: !493)
!493 = distinct !DILexicalBlock(scope: !433, file: !265, line: 208, column: 30)
!494 = !DILocalVariable(name: "dst", arg: 1, scope: !495, file: !265, line: 118, type: !498)
!495 = distinct !DISubprogram(name: "EftGlow_ColorFromBytes", scope: !265, file: !265, line: 118, type: !496, scopeLine: 118, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !499, keyInstructions: true)
!496 = !DISubroutineType(types: !497)
!497 = !{null, !498, !498}
!498 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!499 = !{!494, !500}
!500 = !DILocalVariable(name: "src", arg: 2, scope: !495, file: !265, line: 118, type: !498)
!501 = !DILocation(line: 0, scope: !495, inlinedAt: !502)
!502 = distinct !DILocation(line: 209, column: 13, scope: !493)
!503 = !DILocation(line: 210, column: 9, scope: !493)
!504 = !DILocation(line: 213, column: 20, scope: !505)
!505 = distinct !DILexicalBlock(scope: !432, file: !265, line: 213, column: 17)
!506 = !DILocation(line: 0, scope: !432)
!507 = !DILocation(line: 218, column: 51, scope: !432)
!508 = !DILocation(line: 0, scope: !495, inlinedAt: !509)
!509 = distinct !DILocation(line: 218, column: 13, scope: !432)
!510 = !DILocation(line: 0, scope: !433)
!511 = !DILocation(line: 119, column: 5, scope: !495, inlinedAt: !510)
!512 = !DILocation(line: 208, column: 22, scope: !433, atomGroup: 74, atomRank: 2)
!513 = !DILocation(line: 208, column: 22, scope: !433, atomGroup: 74, atomRank: 1)
!514 = !DILocation(line: 213, column: 25, scope: !505, atomGroup: 75, atomRank: 2)
!515 = !DILocation(line: 208, column: 22, scope: !433, atomGroup: 79, atomRank: 2)
!516 = !DILocation(line: 208, column: 22, scope: !433, atomGroup: 79, atomRank: 1)
!517 = !DILocation(line: 213, column: 25, scope: !505, atomGroup: 80, atomRank: 2)
!518 = !DILocation(line: 208, column: 22, scope: !433, atomGroup: 84, atomRank: 2)
!519 = !DILocation(line: 208, column: 22, scope: !433, atomGroup: 84, atomRank: 1)
!520 = !DILocation(line: 213, column: 25, scope: !505, atomGroup: 85, atomRank: 2)
!521 = !DILocation(line: 221, column: 1, scope: !420, atomGroup: 36, atomRank: 1)
!522 = distinct !DISubprogram(name: "EftGlow_Setup", scope: !265, file: !265, line: 224, type: !523, scopeLine: 224, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !525, keyInstructions: true)
!523 = !DISubroutineType(types: !524)
!524 = !{null, !268, !59}
!525 = !{!526, !527, !528, !529}
!526 = !DILocalVariable(name: "w", arg: 1, scope: !522, file: !265, line: 224, type: !268)
!527 = !DILocalVariable(name: "objId", arg: 2, scope: !522, file: !265, line: 224, type: !59)
!528 = !DILocalVariable(name: "paramFlags", scope: !522, file: !265, line: 225, type: !59)
!529 = !DILocalVariable(name: "type", scope: !522, file: !265, line: 226, type: !59)
!530 = !DILocation(line: 0, scope: !522)
!531 = !DILocation(line: 225, column: 22, scope: !522, atomGroup: 1, atomRank: 2)
!532 = !DILocation(line: 226, column: 16, scope: !522, atomGroup: 2, atomRank: 2)
!533 = !DILocation(line: 228, column: 5, scope: !522)
!534 = !DILocation(line: 229, column: 16, scope: !522)
!535 = !DILocation(line: 229, column: 44, scope: !522, atomGroup: 3, atomRank: 2)
!536 = !DILocation(line: 229, column: 8, scope: !522)
!537 = !DILocation(line: 229, column: 14, scope: !522, atomGroup: 3, atomRank: 1)
!538 = !DILocation(line: 230, column: 1, scope: !522, atomGroup: 4, atomRank: 1)
!539 = !DISubprogram(name: "BtlCharApi_ObjGetParamFlags0", scope: !265, file: !265, line: 84, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!540 = !DISubroutineType(types: !541)
!541 = !{!59, !59}
!542 = !DISubprogram(name: "BtlCharApi_GetAuraType", scope: !265, file: !265, line: 85, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!543 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !265, file: !265, line: 83, type: !544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!544 = !DISubroutineType(types: !545)
!545 = !{!32, !59}
!546 = distinct !DISubprogram(name: "EftGlowTask_Init", scope: !265, file: !265, line: 233, type: !547, scopeLine: 233, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !551, keyInstructions: true)
!547 = !DISubroutineType(types: !548)
!548 = !{null, !549, !550}
!549 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !311, size: 64)
!550 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 64)
!551 = !{!552, !553, !554}
!552 = !DILocalVariable(name: "task", arg: 1, scope: !546, file: !265, line: 233, type: !549)
!553 = !DILocalVariable(name: "arg", arg: 2, scope: !546, file: !265, line: 233, type: !550)
!554 = !DILocalVariable(name: "w", scope: !546, file: !265, line: 234, type: !54)
!555 = !DILocation(line: 0, scope: !546)
!556 = !DILocation(line: 234, column: 40, scope: !546)
!557 = !DILocation(line: 234, column: 40, scope: !546, atomGroup: 1, atomRank: 2)
!558 = !DILocation(line: 236, column: 12, scope: !546)
!559 = !DILocation(line: 236, column: 5, scope: !546)
!560 = !DILocation(line: 237, column: 22, scope: !546)
!561 = !DILocation(line: 0, scope: !522, inlinedAt: !562)
!562 = distinct !DILocation(line: 237, column: 5, scope: !546)
!563 = !DILocation(line: 225, column: 22, scope: !522, inlinedAt: !562, atomGroup: 1, atomRank: 2)
!564 = !DILocation(line: 226, column: 16, scope: !522, inlinedAt: !562, atomGroup: 2, atomRank: 2)
!565 = !DILocation(line: 228, column: 5, scope: !522, inlinedAt: !562)
!566 = !DILocation(line: 229, column: 16, scope: !522, inlinedAt: !562)
!567 = !DILocation(line: 229, column: 44, scope: !522, inlinedAt: !562, atomGroup: 3, atomRank: 2)
!568 = !DILocation(line: 229, column: 8, scope: !522, inlinedAt: !562)
!569 = !DILocation(line: 229, column: 14, scope: !522, inlinedAt: !562, atomGroup: 3, atomRank: 1)
!570 = !DILocation(line: 238, column: 5, scope: !546)
!571 = !DILocation(line: 239, column: 5, scope: !546)
!572 = !DILocation(line: 239, column: 15, scope: !546)
!573 = !DILocation(line: 239, column: 19, scope: !546)
!574 = !DILocation(line: 239, column: 19, scope: !546, atomGroup: 2, atomRank: 2)
!575 = !DILocation(line: 239, column: 19, scope: !546, atomGroup: 2, atomRank: 1)
!576 = !DILocation(line: 240, column: 1, scope: !546, atomGroup: 3, atomRank: 1)
!577 = !DISubprogram(name: "memset", scope: !265, file: !265, line: 26, type: !578, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!578 = !DISubroutineType(types: !579)
!579 = !{!580, !580, !59, !21}
!580 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!581 = !DISubprogram(name: "EftGlow_Begin", scope: !265, file: !265, line: 109, type: !582, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!582 = !DISubroutineType(types: !583)
!583 = !{null, !268, !550}
!584 = distinct !DISubprogram(name: "EftGlowTask_Term", scope: !265, file: !265, line: 243, type: !585, scopeLine: 243, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !587, keyInstructions: true)
!585 = !DISubroutineType(types: !586)
!586 = !{null, !549}
!587 = !{!588, !589, !590}
!588 = !DILocalVariable(name: "task", arg: 1, scope: !584, file: !265, line: 243, type: !549)
!589 = !DILocalVariable(name: "w", scope: !584, file: !265, line: 244, type: !54)
!590 = !DILocalVariable(name: "objId", scope: !584, file: !265, line: 245, type: !296)
!591 = !DILocation(line: 0, scope: !584)
!592 = !DILocation(line: 244, column: 40, scope: !584)
!593 = !DILocation(line: 244, column: 40, scope: !584, atomGroup: 1, atomRank: 2)
!594 = !DILocation(line: 245, column: 38, scope: !584, atomGroup: 2, atomRank: 2)
!595 = !DILocation(line: 247, column: 23, scope: !584)
!596 = !DILocation(line: 247, column: 5, scope: !584)
!597 = !DILocation(line: 248, column: 14, scope: !584, atomGroup: 3, atomRank: 1)
!598 = !DILocation(line: 249, column: 5, scope: !584)
!599 = !DILocation(line: 249, column: 15, scope: !584)
!600 = !DILocation(line: 249, column: 19, scope: !584)
!601 = !DILocation(line: 249, column: 19, scope: !584, atomGroup: 4, atomRank: 2)
!602 = !DILocation(line: 249, column: 19, scope: !584, atomGroup: 4, atomRank: 1)
!603 = !DILocation(line: 250, column: 5, scope: !584)
!604 = !DILocation(line: 250, column: 15, scope: !584)
!605 = !DILocation(line: 250, column: 21, scope: !584)
!606 = !DILocation(line: 250, column: 29, scope: !584, atomGroup: 5, atomRank: 1)
!607 = !DILocation(line: 251, column: 1, scope: !584, atomGroup: 6, atomRank: 1)
!608 = !DISubprogram(name: "EftGlow_FreeParts", scope: !265, file: !265, line: 111, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!609 = !DISubroutineType(types: !610)
!610 = !{null, !59}
!611 = distinct !DISubprogram(name: "EftGlowTask_Update", scope: !265, file: !265, line: 254, type: !585, scopeLine: 254, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !612, keyInstructions: true)
!612 = !{!613, !614, !615}
!613 = !DILocalVariable(name: "task", arg: 1, scope: !611, file: !265, line: 254, type: !549)
!614 = !DILocalVariable(name: "w", scope: !611, file: !265, line: 255, type: !54)
!615 = !DILocalVariable(name: "objId", scope: !611, file: !265, line: 256, type: !296)
!616 = !DILocation(line: 0, scope: !611)
!617 = !DILocation(line: 255, column: 40, scope: !611)
!618 = !DILocation(line: 255, column: 40, scope: !611, atomGroup: 1, atomRank: 2)
!619 = !DILocation(line: 256, column: 38, scope: !611, atomGroup: 2, atomRank: 2)
!620 = !DILocation(line: 258, column: 31, scope: !621)
!621 = distinct !DILexicalBlock(scope: !611, file: !265, line: 258, column: 9)
!622 = !DILocation(line: 258, column: 9, scope: !621)
!623 = !DILocation(line: 258, column: 9, scope: !621, atomGroup: 3, atomRank: 2)
!624 = !DILocation(line: 258, column: 9, scope: !621, atomGroup: 3, atomRank: 1)
!625 = !DILocation(line: 259, column: 18, scope: !626)
!626 = distinct !DILexicalBlock(scope: !621, file: !265, line: 258, column: 40)
!627 = !DILocation(line: 259, column: 18, scope: !626, atomGroup: 4, atomRank: 2)
!628 = !DILocation(line: 259, column: 18, scope: !626, atomGroup: 4, atomRank: 1)
!629 = !DILocation(line: 260, column: 5, scope: !626)
!630 = !DILocation(line: 261, column: 19, scope: !611)
!631 = !DILocation(line: 261, column: 22, scope: !611)
!632 = !DILocation(line: 0, scope: !522, inlinedAt: !633)
!633 = distinct !DILocation(line: 261, column: 5, scope: !611)
!634 = !DILocation(line: 225, column: 22, scope: !522, inlinedAt: !633, atomGroup: 1, atomRank: 2)
!635 = !DILocation(line: 226, column: 16, scope: !522, inlinedAt: !633, atomGroup: 2, atomRank: 2)
!636 = !DILocation(line: 228, column: 5, scope: !522, inlinedAt: !633)
!637 = !DILocation(line: 229, column: 16, scope: !522, inlinedAt: !633)
!638 = !DILocation(line: 229, column: 44, scope: !522, inlinedAt: !633, atomGroup: 3, atomRank: 2)
!639 = !DILocation(line: 229, column: 8, scope: !522, inlinedAt: !633)
!640 = !DILocation(line: 229, column: 14, scope: !522, inlinedAt: !633, atomGroup: 3, atomRank: 1)
!641 = !DILocation(line: 262, column: 14, scope: !611)
!642 = !DILocation(line: 262, column: 14, scope: !611, atomGroup: 5, atomRank: 2)
!643 = !DILocation(line: 262, column: 14, scope: !611, atomGroup: 5, atomRank: 1)
!644 = !DILocation(line: 263, column: 11, scope: !645)
!645 = distinct !DILexicalBlock(scope: !611, file: !265, line: 263, column: 9)
!646 = !DILocation(line: 263, column: 29, scope: !645)
!647 = !DILocation(line: 263, column: 35, scope: !645)
!648 = !DILocation(line: 263, column: 35, scope: !645, atomGroup: 6, atomRank: 2)
!649 = !DILocation(line: 263, column: 9, scope: !645, atomGroup: 6, atomRank: 1)
!650 = !DILocation(line: 264, column: 25, scope: !651)
!651 = distinct !DILexicalBlock(scope: !645, file: !265, line: 263, column: 45)
!652 = !DILocation(line: 264, column: 9, scope: !651)
!653 = !DILocation(line: 265, column: 20, scope: !651)
!654 = !DILocation(line: 265, column: 20, scope: !651, atomGroup: 7, atomRank: 2)
!655 = !DILocation(line: 265, column: 9, scope: !651, atomGroup: 7, atomRank: 1)
!656 = !DILocation(line: 271, column: 13, scope: !657, atomGroup: 11, atomRank: 1)
!657 = distinct !DILexicalBlock(scope: !651, file: !265, line: 265, column: 26)
!658 = !DILocation(line: 0, scope: !657)
!659 = !DILocation(line: 275, column: 30, scope: !651)
!660 = !DILocation(line: 275, column: 9, scope: !651)
!661 = !DILocation(line: 276, column: 5, scope: !651)
!662 = !DILocation(line: 277, column: 12, scope: !663)
!663 = distinct !DILexicalBlock(scope: !611, file: !265, line: 277, column: 9)
!664 = !DILocation(line: 277, column: 18, scope: !663)
!665 = !DILocation(line: 277, column: 18, scope: !663, atomGroup: 12, atomRank: 2)
!666 = !DILocation(line: 277, column: 18, scope: !663, atomGroup: 12, atomRank: 1)
!667 = !DILocation(line: 278, column: 9, scope: !668)
!668 = distinct !DILexicalBlock(scope: !663, file: !265, line: 277, column: 26)
!669 = !DILocation(line: 279, column: 5, scope: !668)
!670 = !DILocation(line: 280, column: 9, scope: !671)
!671 = distinct !DILexicalBlock(scope: !663, file: !265, line: 279, column: 12)
!672 = !DILocation(line: 282, column: 1, scope: !611, atomGroup: 13, atomRank: 1)
!673 = !DISubprogram(name: "BtlCharApi_IsModelNew", scope: !265, file: !265, line: 91, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!674 = !DISubprogram(name: "Battle_GetWork", scope: !265, file: !265, line: 56, type: !675, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!675 = !DISubroutineType(types: !676)
!676 = !{!677}
!677 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !678, size: 64)
!678 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQBattleWork", file: !265, line: 14, baseType: !679)
!679 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQBattleWork", file: !265, line: 11, size: 53184, elements: !680)
!680 = !{!681, !685}
!681 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !679, file: !265, line: 12, baseType: !682, size: 53120)
!682 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 53120, elements: !683)
!683 = !{!684}
!684 = !DISubrange(count: 6640)
!685 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !679, file: !265, line: 13, baseType: !17, size: 64, offset: 53120)
!686 = !DISubprogram(name: "EftGlow_Step", scope: !265, file: !265, line: 110, type: !523, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!687 = !DISubprogram(name: "EftGlow_StepParts", scope: !265, file: !265, line: 112, type: !523, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!688 = !DISubprogram(name: "BtlTask_SetDead", scope: !265, file: !265, line: 74, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!689 = distinct !DISubprogram(name: "EftGlowTask_PostUpdate", scope: !265, file: !265, line: 285, type: !585, scopeLine: 285, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !690, keyInstructions: true)
!690 = !{!691}
!691 = !DILocalVariable(name: "task", arg: 1, scope: !689, file: !265, line: 285, type: !549)
!692 = !DILocation(line: 0, scope: !689)
!693 = !DILocation(line: 286, column: 9, scope: !694)
!694 = distinct !DILexicalBlock(scope: !689, file: !265, line: 286, column: 9)
!695 = !DILocation(line: 288, column: 1, scope: !689, atomGroup: 2, atomRank: 1)
!696 = distinct !DISubprogram(name: "EftGlowTask_Reset", scope: !265, file: !265, line: 291, type: !585, scopeLine: 291, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !697, keyInstructions: true)
!697 = !{!698}
!698 = !DILocalVariable(name: "task", arg: 1, scope: !696, file: !265, line: 291, type: !549)
!699 = !DILocation(line: 0, scope: !696)
!700 = !DILocation(line: 292, column: 5, scope: !696)
!701 = !DILocation(line: 293, column: 1, scope: !696, atomGroup: 1, atomRank: 1)
!702 = distinct !DISubprogram(name: "EftGlowTask_Draw", scope: !265, file: !265, line: 296, type: !585, scopeLine: 296, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !703, keyInstructions: true)
!703 = !{!704, !705, !706, !707}
!704 = !DILocalVariable(name: "task", arg: 1, scope: !702, file: !265, line: 296, type: !549)
!705 = !DILocalVariable(name: "alpha", scope: !702, file: !265, line: 297, type: !32)
!706 = !DILocalVariable(name: "w", scope: !702, file: !265, line: 298, type: !54)
!707 = !DILocalVariable(name: "objId", scope: !702, file: !265, line: 299, type: !296)
!708 = !DILocation(line: 0, scope: !702)
!709 = !DILocation(line: 298, column: 40, scope: !702)
!710 = !DILocation(line: 298, column: 40, scope: !702, atomGroup: 2, atomRank: 2)
!711 = !DILocation(line: 299, column: 38, scope: !702, atomGroup: 3, atomRank: 2)
!712 = !DILocation(line: 301, column: 29, scope: !713)
!713 = distinct !DILexicalBlock(scope: !702, file: !265, line: 301, column: 9)
!714 = !DILocation(line: 301, column: 9, scope: !713)
!715 = !DILocation(line: 301, column: 9, scope: !713, atomGroup: 4, atomRank: 2)
!716 = !DILocation(line: 301, column: 9, scope: !713, atomGroup: 4, atomRank: 1)
!717 = !DILocation(line: 304, column: 31, scope: !718)
!718 = distinct !DILexicalBlock(scope: !702, file: !265, line: 304, column: 9)
!719 = !DILocation(line: 304, column: 9, scope: !718)
!720 = !DILocation(line: 304, column: 9, scope: !718, atomGroup: 6, atomRank: 2)
!721 = !DILocation(line: 304, column: 39, scope: !718, atomGroup: 6, atomRank: 1)
!722 = !DILocation(line: 304, column: 70, scope: !718)
!723 = !DILocation(line: 304, column: 42, scope: !718)
!724 = !DILocation(line: 304, column: 42, scope: !718, atomGroup: 7, atomRank: 2)
!725 = !DILocation(line: 304, column: 39, scope: !718, atomGroup: 7, atomRank: 1)
!726 = !DILocation(line: 307, column: 5, scope: !702)
!727 = !DILocation(line: 308, column: 21, scope: !702)
!728 = !DILocation(line: 308, column: 34, scope: !702)
!729 = !DILocation(line: 308, column: 20, scope: !702)
!730 = !DILocation(line: 308, column: 5, scope: !702)
!731 = !DILocation(line: 309, column: 23, scope: !702)
!732 = !DILocation(line: 309, column: 26, scope: !702)
!733 = !DILocation(line: 309, column: 5, scope: !702)
!734 = !DILocation(line: 310, column: 5, scope: !702)
!735 = !DILocation(line: 311, column: 1, scope: !702)
!736 = !DILocation(line: 311, column: 1, scope: !702, atomGroup: 9, atomRank: 1)
!737 = !DISubprogram(name: "BtlCharApi_IsHidden", scope: !265, file: !265, line: 90, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!738 = !DISubprogram(name: "BtlScene_IsCharInView", scope: !265, file: !265, line: 67, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!739 = !DISubprogram(name: "BtlCharApi_ObjTestFlagBit21", scope: !265, file: !265, line: 92, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!740 = !DISubprogram(name: "Vu0Cur_Push", scope: !265, file: !265, line: 37, type: !741, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!741 = !DISubroutineType(types: !742)
!742 = !{null}
!743 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !265, file: !265, line: 38, type: !744, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!744 = !DISubroutineType(types: !745)
!745 = !{null, !746}
!746 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !747, size: 64)
!747 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !41, line: 27, baseType: !748)
!748 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !41, line: 25, size: 512, elements: !749)
!749 = !{!750}
!750 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !748, file: !41, line: 26, baseType: !751, size: 512)
!751 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 512, elements: !752)
!752 = !{!95, !95}
!753 = !DISubprogram(name: "EftGlow_DrawParts", scope: !265, file: !265, line: 113, type: !754, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!754 = !DISubroutineType(types: !755)
!755 = !{null, !268, !59, !32}
!756 = !DISubprogram(name: "Vu0Cur_Pop", scope: !265, file: !265, line: 39, type: !741, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!757 = distinct !DISubprogram(name: "EftGlowMgr_Init", scope: !265, file: !265, line: 314, type: !585, scopeLine: 314, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !758, keyInstructions: true)
!758 = !{!759, !760, !761, !763, !764, !766, !767, !769}
!759 = !DILocalVariable(name: "task", arg: 1, scope: !757, file: !265, line: 314, type: !549)
!760 = !DILocalVariable(name: "i", scope: !757, file: !265, line: 315, type: !59)
!761 = !DILocalVariable(name: "__r2l1", scope: !762, file: !265, line: 317, type: !18)
!762 = distinct !DILexicalBlock(scope: !757, file: !265, line: 317, column: 17)
!763 = !DILocalVariable(name: "__r2l2", scope: !762, file: !265, line: 317, type: !59)
!764 = !DILocalVariable(name: "__r2l3", scope: !765, file: !265, line: 324, type: !60)
!765 = distinct !DILexicalBlock(scope: !757, file: !265, line: 324, column: 24)
!766 = !DILocalVariable(name: "__r2l4", scope: !765, file: !265, line: 324, type: !59)
!767 = !DILocalVariable(name: "__r2l5", scope: !768, file: !265, line: 326, type: !60)
!768 = distinct !DILexicalBlock(scope: !757, file: !265, line: 326, column: 24)
!769 = !DILocalVariable(name: "__r2l6", scope: !768, file: !265, line: 326, type: !59)
!770 = !DILocation(line: 0, scope: !757)
!771 = !DILocation(line: 0, scope: !762)
!772 = !DILocation(line: 317, column: 84, scope: !762, atomGroup: 3, atomRank: 2)
!773 = !DILocation(line: 317, column: 107, scope: !762, atomGroup: 1, atomRank: 2)
!774 = !DILocation(line: 317, column: 16, scope: !757, atomGroup: 1, atomRank: 2)
!775 = !DILocation(line: 317, column: 14, scope: !757, atomGroup: 1, atomRank: 1)
!776 = !DILocation(line: 318, column: 5, scope: !757)
!777 = !DILocation(line: 319, column: 27, scope: !757, atomGroup: 4, atomRank: 2)
!778 = !DILocation(line: 319, column: 5, scope: !757)
!779 = !DILocation(line: 319, column: 25, scope: !757, atomGroup: 4, atomRank: 1)
!780 = !DILocation(line: 320, column: 25, scope: !757)
!781 = !DILocation(line: 320, column: 35, scope: !757)
!782 = !DILocation(line: 320, column: 45, scope: !757, atomGroup: 5, atomRank: 2)
!783 = !DILocation(line: 320, column: 15, scope: !757)
!784 = !DILocation(line: 320, column: 23, scope: !757, atomGroup: 5, atomRank: 1)
!785 = !DILocation(line: 321, column: 5, scope: !757)
!786 = !DILocation(line: 321, column: 15, scope: !757)
!787 = !DILocation(line: 321, column: 20, scope: !757, atomGroup: 6, atomRank: 1)
!788 = !DILocation(line: 322, column: 5, scope: !757)
!789 = !DILocation(line: 322, column: 15, scope: !757)
!790 = !DILocation(line: 322, column: 21, scope: !757, atomGroup: 7, atomRank: 1)
!791 = !DILocation(line: 323, column: 5, scope: !757)
!792 = !DILocation(line: 323, column: 15, scope: !757)
!793 = !DILocation(line: 323, column: 21, scope: !757, atomGroup: 8, atomRank: 1)
!794 = !DILocation(line: 324, column: 48, scope: !765)
!795 = !DILocation(line: 324, column: 58, scope: !765)
!796 = !DILocation(line: 324, column: 66, scope: !765, atomGroup: 10, atomRank: 2)
!797 = !DILocation(line: 0, scope: !765)
!798 = !DILocation(line: 324, column: 97, scope: !765, atomGroup: 11, atomRank: 2)
!799 = !DILocation(line: 324, column: 120, scope: !765, atomGroup: 9, atomRank: 2)
!800 = !DILocation(line: 324, column: 23, scope: !757, atomGroup: 9, atomRank: 2)
!801 = !DILocation(line: 324, column: 5, scope: !757)
!802 = !DILocation(line: 324, column: 15, scope: !757)
!803 = !DILocation(line: 324, column: 21, scope: !757, atomGroup: 9, atomRank: 1)
!804 = !DILocation(line: 325, column: 12, scope: !757)
!805 = !DILocation(line: 325, column: 22, scope: !757)
!806 = !DILocation(line: 325, column: 42, scope: !757)
!807 = !DILocation(line: 325, column: 50, scope: !757)
!808 = !DILocation(line: 325, column: 5, scope: !757)
!809 = !DILocation(line: 326, column: 48, scope: !768)
!810 = !DILocation(line: 326, column: 58, scope: !768)
!811 = !DILocation(line: 326, column: 68, scope: !768, atomGroup: 13, atomRank: 2)
!812 = !DILocation(line: 0, scope: !768)
!813 = !DILocation(line: 326, column: 96, scope: !768, atomGroup: 14, atomRank: 2)
!814 = !DILocation(line: 326, column: 119, scope: !768, atomGroup: 12, atomRank: 2)
!815 = !DILocation(line: 326, column: 23, scope: !757, atomGroup: 12, atomRank: 2)
!816 = !DILocation(line: 326, column: 5, scope: !757)
!817 = !DILocation(line: 326, column: 15, scope: !757)
!818 = !DILocation(line: 326, column: 21, scope: !757, atomGroup: 12, atomRank: 1)
!819 = !DILocation(line: 327, column: 12, scope: !757)
!820 = !DILocation(line: 327, column: 22, scope: !757)
!821 = !DILocation(line: 327, column: 42, scope: !757)
!822 = !DILocation(line: 327, column: 52, scope: !757)
!823 = !DILocation(line: 327, column: 5, scope: !757)
!824 = !DILocation(line: 328, column: 30, scope: !757, atomGroup: 15, atomRank: 3)
!825 = !DILocation(line: 328, column: 30, scope: !757, atomGroup: 15, atomRank: 2)
!826 = !DILocation(line: 328, column: 5, scope: !757)
!827 = !DILocation(line: 328, column: 22, scope: !757)
!828 = !DILocation(line: 328, column: 28, scope: !757, atomGroup: 15, atomRank: 1)
!829 = !DILocation(line: 329, column: 30, scope: !757, atomGroup: 16, atomRank: 3)
!830 = !DILocation(line: 329, column: 30, scope: !757, atomGroup: 16, atomRank: 2)
!831 = !DILocation(line: 329, column: 5, scope: !757)
!832 = !DILocation(line: 329, column: 22, scope: !757)
!833 = !DILocation(line: 329, column: 28, scope: !757, atomGroup: 16, atomRank: 1)
!834 = !DILocation(line: 331, column: 27, scope: !835)
!835 = distinct !DILexicalBlock(scope: !836, file: !265, line: 330, column: 29)
!836 = distinct !DILexicalBlock(scope: !757, file: !265, line: 330, column: 5)
!837 = !DILocation(line: 331, column: 44, scope: !835)
!838 = !DILocation(line: 331, column: 26, scope: !835)
!839 = !DILocation(line: 331, column: 66, scope: !835)
!840 = !DILocation(line: 331, column: 49, scope: !835)
!841 = !DILocation(line: 331, column: 9, scope: !835)
!842 = !DILocation(line: 333, column: 21, scope: !757, atomGroup: 22, atomRank: 3)
!843 = !DILocation(line: 333, column: 21, scope: !757, atomGroup: 22, atomRank: 2)
!844 = !DILocation(line: 333, column: 5, scope: !757)
!845 = !DILocation(line: 333, column: 15, scope: !757)
!846 = !DILocation(line: 333, column: 19, scope: !757, atomGroup: 22, atomRank: 1)
!847 = !DILocation(line: 334, column: 64, scope: !757)
!848 = !DILocation(line: 334, column: 74, scope: !757)
!849 = !DILocation(line: 334, column: 74, scope: !757, atomGroup: 23, atomRank: 2)
!850 = !DILocation(line: 334, column: 32, scope: !757, atomGroup: 24, atomRank: 1)
!851 = !DILocation(line: 334, column: 18, scope: !757, atomGroup: 23, atomRank: 1)
!852 = !DILocation(line: 335, column: 31, scope: !853)
!853 = distinct !DILexicalBlock(scope: !757, file: !265, line: 335, column: 5)
!854 = !DILocation(line: 335, column: 19, scope: !853, atomGroup: 93, atomRank: 1)
!855 = !DILocation(line: 335, column: 5, scope: !757, atomGroup: 94, atomRank: 1)
!856 = !DILocation(line: 336, column: 19, scope: !857)
!857 = distinct !DILexicalBlock(scope: !853, file: !265, line: 335, column: 47)
!858 = !DILocation(line: 336, column: 9, scope: !857)
!859 = !DILocation(line: 336, column: 28, scope: !857, atomGroup: 28, atomRank: 1)
!860 = !DILocation(line: 335, column: 43, scope: !853, atomGroup: 29, atomRank: 2)
!861 = !DILocation(line: 335, column: 21, scope: !853)
!862 = !DILocation(line: 335, column: 19, scope: !853, atomGroup: 26, atomRank: 1)
!863 = !DILocation(line: 335, column: 5, scope: !757, atomGroup: 27, atomRank: 1)
!864 = distinct !{!864, !865, !866}
!865 = !DILocation(line: 335, column: 5, scope: !757)
!866 = !DILocation(line: 337, column: 5, scope: !757)
!867 = !DILocation(line: 338, column: 5, scope: !757)
!868 = !DILocation(line: 339, column: 50, scope: !757)
!869 = !DILocation(line: 339, column: 60, scope: !757)
!870 = !DILocation(line: 339, column: 20, scope: !757, atomGroup: 31, atomRank: 3)
!871 = !DILocation(line: 339, column: 20, scope: !757, atomGroup: 31, atomRank: 2)
!872 = !DILocation(line: 339, column: 18, scope: !757, atomGroup: 31, atomRank: 1)
!873 = !DILocation(line: 340, column: 1, scope: !757, atomGroup: 32, atomRank: 1)
!874 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !265, file: !265, line: 58, type: !875, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!875 = !DISubroutineType(types: !876)
!876 = !{!59}
!877 = !DISubprogram(name: "BtlPool_Alloc", scope: !265, file: !265, line: 61, type: !878, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!878 = !DISubroutineType(types: !879)
!879 = !{!580, !59, !59}
!880 = !DISubprogram(name: "BtlScene_GetCharCount", scope: !265, file: !265, line: 63, type: !875, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!881 = !DISubprogram(name: "BtlScene_GetCommonEntry", scope: !265, file: !265, line: 64, type: !882, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!882 = !DISubroutineType(types: !883)
!883 = !{!550, !59}
!884 = !DISubprogram(name: "EftTexSet_Load32", scope: !265, file: !265, line: 80, type: !885, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!885 = !DISubroutineType(types: !886)
!886 = !{null, !887, !550}
!887 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !299, size: 64)
!888 = !DISubprogram(name: "EftGlow_BuildTables", scope: !265, file: !265, line: 108, type: !741, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!889 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !265, file: !265, line: 71, type: !890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!890 = !DISubroutineType(types: !891)
!891 = !{!580, !549, !59, !59}
!892 = distinct !DISubprogram(name: "EftGlowMgr_Term", scope: !265, file: !265, line: 343, type: !585, scopeLine: 343, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !893, keyInstructions: true)
!893 = !{!894, !895, !897, !898, !900, !901, !903}
!894 = !DILocalVariable(name: "task", arg: 1, scope: !892, file: !265, line: 343, type: !549)
!895 = !DILocalVariable(name: "__r2l7", scope: !896, file: !265, line: 344, type: !309)
!896 = distinct !DILexicalBlock(scope: !892, file: !265, line: 344, column: 6)
!897 = !DILocalVariable(name: "__r2l8", scope: !896, file: !265, line: 344, type: !59)
!898 = !DILocalVariable(name: "__r2l9", scope: !899, file: !265, line: 345, type: !99)
!899 = distinct !DILexicalBlock(scope: !892, file: !265, line: 345, column: 6)
!900 = !DILocalVariable(name: "__r2l10", scope: !899, file: !265, line: 345, type: !59)
!901 = !DILocalVariable(name: "__r2l11", scope: !902, file: !265, line: 346, type: !272)
!902 = distinct !DILexicalBlock(scope: !892, file: !265, line: 346, column: 6)
!903 = !DILocalVariable(name: "__r2l12", scope: !902, file: !265, line: 346, type: !59)
!904 = !DILocation(line: 0, scope: !892)
!905 = !DILocation(line: 344, column: 30, scope: !896)
!906 = !DILocation(line: 344, column: 40, scope: !896)
!907 = !DILocation(line: 344, column: 40, scope: !896, atomGroup: 1, atomRank: 2)
!908 = !DILocation(line: 0, scope: !896)
!909 = !DILocation(line: 344, column: 70, scope: !896, atomGroup: 2, atomRank: 2)
!910 = !DILocation(line: 344, column: 114, scope: !896)
!911 = !DILocation(line: 344, column: 93, scope: !896)
!912 = !DILocation(line: 345, column: 30, scope: !899)
!913 = !DILocation(line: 345, column: 40, scope: !899)
!914 = !DILocation(line: 345, column: 40, scope: !899, atomGroup: 3, atomRank: 2)
!915 = !DILocation(line: 0, scope: !899)
!916 = !DILocation(line: 345, column: 71, scope: !899, atomGroup: 4, atomRank: 2)
!917 = !DILocation(line: 345, column: 116, scope: !899)
!918 = !DILocation(line: 345, column: 94, scope: !899)
!919 = !DILocation(line: 346, column: 31, scope: !902, atomGroup: 5, atomRank: 2)
!920 = !DILocation(line: 0, scope: !902)
!921 = !DILocation(line: 346, column: 65, scope: !902, atomGroup: 6, atomRank: 2)
!922 = !DILocation(line: 346, column: 110, scope: !902)
!923 = !DILocation(line: 346, column: 88, scope: !902)
!924 = !DILocation(line: 347, column: 14, scope: !892, atomGroup: 7, atomRank: 1)
!925 = !DILocation(line: 348, column: 1, scope: !892, atomGroup: 8, atomRank: 1)
!926 = !DISubprogram(name: "BtlPool_Free", scope: !265, file: !265, line: 62, type: !927, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!927 = !DISubroutineType(types: !928)
!928 = !{null, !59, !580}
!929 = distinct !DISubprogram(name: "EftGlowMgr_Update", scope: !265, file: !265, line: 351, type: !585, scopeLine: 351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !930, keyInstructions: true)
!930 = !{!931, !932}
!931 = !DILocalVariable(name: "task", arg: 1, scope: !929, file: !265, line: 351, type: !549)
!932 = !DILocalVariable(name: "i", scope: !929, file: !265, line: 352, type: !59)
!933 = !DILocation(line: 0, scope: !929)
!934 = !DILocation(line: 355, column: 9, scope: !935)
!935 = distinct !DILexicalBlock(scope: !936, file: !265, line: 354, column: 29)
!936 = distinct !DILexicalBlock(scope: !929, file: !265, line: 354, column: 5)
!937 = !DILocation(line: 355, column: 19, scope: !935)
!938 = !DILocation(line: 355, column: 32, scope: !935, atomGroup: 4, atomRank: 1)
!939 = !DILocation(line: 355, column: 32, scope: !935, atomGroup: 100, atomRank: 1)
!940 = !DILocation(line: 357, column: 1, scope: !929, atomGroup: 7, atomRank: 1)
!941 = distinct !DISubprogram(name: "EftGlow_Start", scope: !265, file: !265, line: 360, type: !540, scopeLine: 360, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !942, keyInstructions: true)
!942 = !{!943, !944, !946, !947}
!943 = !DILocalVariable(name: "objId", arg: 1, scope: !941, file: !265, line: 360, type: !59)
!944 = !DILocalVariable(name: "arg", scope: !941, file: !265, line: 361, type: !945)
!945 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 128, elements: !94)
!946 = !DILocalVariable(name: "task", scope: !941, file: !265, line: 362, type: !310)
!947 = !DILocalVariable(name: "w", scope: !948, file: !265, line: 372, type: !54)
!948 = distinct !DILexicalBlock(scope: !949, file: !265, line: 371, column: 12)
!949 = distinct !DILexicalBlock(scope: !941, file: !265, line: 364, column: 9)
!950 = distinct !DIAssignID()
!951 = !DILocation(line: 0, scope: !941)
!952 = !DILocation(line: 361, column: 5, scope: !941)
!953 = !DILocation(line: 364, column: 9, scope: !949)
!954 = !DILocation(line: 364, column: 19, scope: !949)
!955 = !DILocation(line: 364, column: 32, scope: !949, atomGroup: 1, atomRank: 2)
!956 = !DILocation(line: 364, column: 32, scope: !949, atomGroup: 1, atomRank: 1)
!957 = !DILocation(line: 365, column: 16, scope: !958, atomGroup: 2, atomRank: 1)
!958 = distinct !DILexicalBlock(scope: !949, file: !265, line: 364, column: 38)
!959 = distinct !DIAssignID()
!960 = !DILocation(line: 366, column: 36, scope: !958)
!961 = !DILocation(line: 366, column: 16, scope: !958, atomGroup: 3, atomRank: 3)
!962 = !DILocation(line: 366, column: 16, scope: !958, atomGroup: 3, atomRank: 2)
!963 = !DILocation(line: 367, column: 18, scope: !964, atomGroup: 4, atomRank: 2)
!964 = distinct !DILexicalBlock(scope: !958, file: !265, line: 367, column: 13)
!965 = !DILocation(line: 367, column: 18, scope: !964, atomGroup: 4, atomRank: 1)
!966 = !DILocation(line: 370, column: 9, scope: !958)
!967 = !DILocation(line: 370, column: 19, scope: !958)
!968 = !DILocation(line: 370, column: 32, scope: !958, atomGroup: 6, atomRank: 1)
!969 = !DILocation(line: 371, column: 5, scope: !958)
!970 = !DILocation(line: 372, column: 62, scope: !948)
!971 = !DILocation(line: 372, column: 62, scope: !948, atomGroup: 7, atomRank: 2)
!972 = !DILocation(line: 0, scope: !948)
!973 = !DILocation(line: 374, column: 23, scope: !948)
!974 = !DILocation(line: 374, column: 30, scope: !948)
!975 = !DILocation(line: 374, column: 26, scope: !948)
!976 = !DILocation(line: 374, column: 9, scope: !948)
!977 = !DILocation(line: 377, column: 1, scope: !941)
!978 = !DILocation(line: 377, column: 1, scope: !941, atomGroup: 9, atomRank: 1)
!979 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !265, file: !265, line: 72, type: !980, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!980 = !DISubroutineType(types: !981)
!981 = !{!549, !580, !580, !580}
!982 = distinct !DISubprogram(name: "EftGlow_FadeOut", scope: !265, file: !265, line: 380, type: !540, scopeLine: 380, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !983, keyInstructions: true)
!983 = !{!984, !985, !986}
!984 = !DILocalVariable(name: "objId", arg: 1, scope: !982, file: !265, line: 380, type: !59)
!985 = !DILocalVariable(name: "task", scope: !982, file: !265, line: 381, type: !310)
!986 = !DILocalVariable(name: "w", scope: !987, file: !265, line: 384, type: !54)
!987 = distinct !DILexicalBlock(scope: !988, file: !265, line: 383, column: 20)
!988 = distinct !DILexicalBlock(scope: !982, file: !265, line: 383, column: 9)
!989 = !DILocation(line: 0, scope: !982)
!990 = !DILocation(line: 381, column: 38, scope: !982)
!991 = !DILocation(line: 381, column: 48, scope: !982)
!992 = !DILocation(line: 381, column: 38, scope: !982, atomGroup: 1, atomRank: 2)
!993 = !DILocation(line: 383, column: 14, scope: !988, atomGroup: 2, atomRank: 2)
!994 = !DILocation(line: 383, column: 14, scope: !988, atomGroup: 2, atomRank: 1)
!995 = !DILocation(line: 384, column: 44, scope: !987)
!996 = !DILocation(line: 384, column: 44, scope: !987, atomGroup: 3, atomRank: 2)
!997 = !DILocation(line: 0, scope: !987)
!998 = !DILocation(line: 386, column: 18, scope: !999)
!999 = distinct !DILexicalBlock(scope: !987, file: !265, line: 386, column: 13)
!1000 = !DILocation(line: 386, column: 13, scope: !999, atomGroup: 4, atomRank: 1)
!1001 = !DILocation(line: 392, column: 18, scope: !987, atomGroup: 8, atomRank: 2)
!1002 = !DILocation(line: 392, column: 18, scope: !987, atomGroup: 8, atomRank: 1)
!1003 = !DILocation(line: 393, column: 12, scope: !987)
!1004 = !DILocation(line: 393, column: 17, scope: !987, atomGroup: 9, atomRank: 1)
!1005 = !DILocation(line: 394, column: 23, scope: !987)
!1006 = !DILocation(line: 394, column: 36, scope: !987)
!1007 = !DILocation(line: 394, column: 36, scope: !987, atomGroup: 10, atomRank: 2)
!1008 = !DILocation(line: 394, column: 12, scope: !987)
!1009 = !DILocation(line: 394, column: 21, scope: !987, atomGroup: 10, atomRank: 1)
!1010 = !DILocation(line: 395, column: 12, scope: !987)
!1011 = !DILocation(line: 395, column: 21, scope: !987, atomGroup: 11, atomRank: 1)
!1012 = !DILocation(line: 396, column: 12, scope: !987)
!1013 = !DILocation(line: 396, column: 18, scope: !987, atomGroup: 12, atomRank: 1)
!1014 = !DILocation(line: 399, column: 1, scope: !982, atomGroup: 14, atomRank: 1)
!1015 = distinct !DISubprogram(name: "EftGlow_Kill", scope: !265, file: !265, line: 402, type: !540, scopeLine: 402, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1016, keyInstructions: true)
!1016 = !{!1017, !1018, !1019}
!1017 = !DILocalVariable(name: "objId", arg: 1, scope: !1015, file: !265, line: 402, type: !59)
!1018 = !DILocalVariable(name: "task", scope: !1015, file: !265, line: 403, type: !310)
!1019 = !DILocalVariable(name: "w", scope: !1020, file: !265, line: 406, type: !54)
!1020 = distinct !DILexicalBlock(scope: !1021, file: !265, line: 405, column: 20)
!1021 = distinct !DILexicalBlock(scope: !1015, file: !265, line: 405, column: 9)
!1022 = !DILocation(line: 0, scope: !1015)
!1023 = !DILocation(line: 403, column: 38, scope: !1015)
!1024 = !DILocation(line: 403, column: 48, scope: !1015)
!1025 = !DILocation(line: 403, column: 38, scope: !1015, atomGroup: 1, atomRank: 2)
!1026 = !DILocation(line: 405, column: 14, scope: !1021, atomGroup: 2, atomRank: 2)
!1027 = !DILocation(line: 405, column: 14, scope: !1021, atomGroup: 2, atomRank: 1)
!1028 = !DILocation(line: 406, column: 44, scope: !1020)
!1029 = !DILocation(line: 406, column: 44, scope: !1020, atomGroup: 3, atomRank: 2)
!1030 = !DILocation(line: 0, scope: !1020)
!1031 = !DILocation(line: 408, column: 18, scope: !1032)
!1032 = distinct !DILexicalBlock(scope: !1020, file: !265, line: 408, column: 13)
!1033 = !DILocation(line: 408, column: 24, scope: !1032)
!1034 = !DILocation(line: 408, column: 24, scope: !1032, atomGroup: 4, atomRank: 2)
!1035 = !DILocation(line: 408, column: 13, scope: !1032, atomGroup: 4, atomRank: 1)
!1036 = !DILocation(line: 411, column: 18, scope: !1020, atomGroup: 6, atomRank: 2)
!1037 = !DILocation(line: 411, column: 18, scope: !1020, atomGroup: 6, atomRank: 1)
!1038 = !DILocation(line: 414, column: 1, scope: !1015, atomGroup: 8, atomRank: 1)
!1039 = distinct !DISubprogram(name: "EftGlow_Request", scope: !265, file: !265, line: 417, type: !1040, scopeLine: 417, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1042, keyInstructions: true)
!1040 = !DISubroutineType(types: !1041)
!1041 = !{!59, !59, !59}
!1042 = !{!1043, !1044}
!1043 = !DILocalVariable(name: "objId", arg: 1, scope: !1039, file: !265, line: 417, type: !59)
!1044 = !DILocalVariable(name: "cmd", arg: 2, scope: !1039, file: !265, line: 417, type: !59)
!1045 = distinct !DIAssignID()
!1046 = !DILocation(line: 0, scope: !1039)
!1047 = !DILocation(line: 418, column: 9, scope: !1048)
!1048 = distinct !DILexicalBlock(scope: !1039, file: !265, line: 418, column: 9)
!1049 = !DILocation(line: 418, column: 18, scope: !1048, atomGroup: 1, atomRank: 2)
!1050 = !DILocation(line: 418, column: 18, scope: !1048, atomGroup: 1, atomRank: 1)
!1051 = !DILocation(line: 421, column: 5, scope: !1039, atomGroup: 3, atomRank: 1)
!1052 = !DILocation(line: 0, scope: !941, inlinedAt: !1053)
!1053 = distinct !DILocation(line: 423, column: 9, scope: !1054)
!1054 = distinct !DILexicalBlock(scope: !1039, file: !265, line: 421, column: 18)
!1055 = !DILocation(line: 361, column: 5, scope: !941, inlinedAt: !1053)
!1056 = !DILocation(line: 364, column: 19, scope: !949, inlinedAt: !1053)
!1057 = !DILocation(line: 364, column: 9, scope: !949, inlinedAt: !1053)
!1058 = !DILocation(line: 364, column: 32, scope: !949, inlinedAt: !1053, atomGroup: 1, atomRank: 2)
!1059 = !DILocation(line: 364, column: 32, scope: !949, inlinedAt: !1053, atomGroup: 1, atomRank: 1)
!1060 = !DILocation(line: 365, column: 16, scope: !958, inlinedAt: !1053, atomGroup: 2, atomRank: 1)
!1061 = distinct !DIAssignID()
!1062 = !DILocation(line: 366, column: 36, scope: !958, inlinedAt: !1053)
!1063 = !DILocation(line: 366, column: 16, scope: !958, inlinedAt: !1053, atomGroup: 3, atomRank: 3)
!1064 = !DILocation(line: 366, column: 16, scope: !958, inlinedAt: !1053, atomGroup: 3, atomRank: 2)
!1065 = !DILocation(line: 367, column: 18, scope: !964, inlinedAt: !1053, atomGroup: 4, atomRank: 2)
!1066 = !DILocation(line: 367, column: 18, scope: !964, inlinedAt: !1053, atomGroup: 4, atomRank: 1)
!1067 = !DILocation(line: 370, column: 9, scope: !958, inlinedAt: !1053)
!1068 = !DILocation(line: 370, column: 19, scope: !958, inlinedAt: !1053)
!1069 = !DILocation(line: 370, column: 32, scope: !958, inlinedAt: !1053, atomGroup: 6, atomRank: 1)
!1070 = !DILocation(line: 371, column: 5, scope: !958, inlinedAt: !1053)
!1071 = !DILocation(line: 372, column: 62, scope: !948, inlinedAt: !1053)
!1072 = !DILocation(line: 372, column: 62, scope: !948, inlinedAt: !1053, atomGroup: 7, atomRank: 2)
!1073 = !DILocation(line: 0, scope: !948, inlinedAt: !1053)
!1074 = !DILocation(line: 374, column: 23, scope: !948, inlinedAt: !1053)
!1075 = !DILocation(line: 374, column: 30, scope: !948, inlinedAt: !1053)
!1076 = !DILocation(line: 374, column: 26, scope: !948, inlinedAt: !1053)
!1077 = !DILocation(line: 374, column: 9, scope: !948, inlinedAt: !1053)
!1078 = !DILocation(line: 377, column: 1, scope: !941, inlinedAt: !1053)
!1079 = !DILocation(line: 424, column: 9, scope: !1054, atomGroup: 4, atomRank: 1)
!1080 = !DILocation(line: 0, scope: !982, inlinedAt: !1081)
!1081 = distinct !DILocation(line: 426, column: 9, scope: !1054)
!1082 = !DILocation(line: 381, column: 48, scope: !982, inlinedAt: !1081)
!1083 = !DILocation(line: 381, column: 38, scope: !982, inlinedAt: !1081)
!1084 = !DILocation(line: 381, column: 38, scope: !982, inlinedAt: !1081, atomGroup: 1, atomRank: 2)
!1085 = !DILocation(line: 383, column: 14, scope: !988, inlinedAt: !1081, atomGroup: 2, atomRank: 2)
!1086 = !DILocation(line: 383, column: 14, scope: !988, inlinedAt: !1081, atomGroup: 2, atomRank: 1)
!1087 = !DILocation(line: 384, column: 44, scope: !987, inlinedAt: !1081)
!1088 = !DILocation(line: 384, column: 44, scope: !987, inlinedAt: !1081, atomGroup: 3, atomRank: 2)
!1089 = !DILocation(line: 0, scope: !987, inlinedAt: !1081)
!1090 = !DILocation(line: 386, column: 18, scope: !999, inlinedAt: !1081)
!1091 = !DILocation(line: 386, column: 13, scope: !999, inlinedAt: !1081, atomGroup: 4, atomRank: 1)
!1092 = !DILocation(line: 392, column: 18, scope: !987, inlinedAt: !1081, atomGroup: 8, atomRank: 2)
!1093 = !DILocation(line: 392, column: 18, scope: !987, inlinedAt: !1081, atomGroup: 8, atomRank: 1)
!1094 = !DILocation(line: 393, column: 12, scope: !987, inlinedAt: !1081)
!1095 = !DILocation(line: 393, column: 17, scope: !987, inlinedAt: !1081, atomGroup: 9, atomRank: 1)
!1096 = !DILocation(line: 394, column: 23, scope: !987, inlinedAt: !1081)
!1097 = !DILocation(line: 394, column: 36, scope: !987, inlinedAt: !1081)
!1098 = !DILocation(line: 394, column: 36, scope: !987, inlinedAt: !1081, atomGroup: 10, atomRank: 2)
!1099 = !DILocation(line: 394, column: 12, scope: !987, inlinedAt: !1081)
!1100 = !DILocation(line: 394, column: 21, scope: !987, inlinedAt: !1081, atomGroup: 10, atomRank: 1)
!1101 = !DILocation(line: 395, column: 12, scope: !987, inlinedAt: !1081)
!1102 = !DILocation(line: 395, column: 21, scope: !987, inlinedAt: !1081, atomGroup: 11, atomRank: 1)
!1103 = !DILocation(line: 396, column: 12, scope: !987, inlinedAt: !1081)
!1104 = !DILocation(line: 396, column: 18, scope: !987, inlinedAt: !1081, atomGroup: 12, atomRank: 1)
!1105 = !DILocation(line: 0, scope: !1015, inlinedAt: !1106)
!1106 = distinct !DILocation(line: 429, column: 9, scope: !1054)
!1107 = !DILocation(line: 403, column: 48, scope: !1015, inlinedAt: !1106)
!1108 = !DILocation(line: 403, column: 38, scope: !1015, inlinedAt: !1106)
!1109 = !DILocation(line: 403, column: 38, scope: !1015, inlinedAt: !1106, atomGroup: 1, atomRank: 2)
!1110 = !DILocation(line: 405, column: 14, scope: !1021, inlinedAt: !1106, atomGroup: 2, atomRank: 2)
!1111 = !DILocation(line: 405, column: 14, scope: !1021, inlinedAt: !1106, atomGroup: 2, atomRank: 1)
!1112 = !DILocation(line: 406, column: 44, scope: !1020, inlinedAt: !1106)
!1113 = !DILocation(line: 406, column: 44, scope: !1020, inlinedAt: !1106, atomGroup: 3, atomRank: 2)
!1114 = !DILocation(line: 0, scope: !1020, inlinedAt: !1106)
!1115 = !DILocation(line: 408, column: 18, scope: !1032, inlinedAt: !1106)
!1116 = !DILocation(line: 408, column: 24, scope: !1032, inlinedAt: !1106)
!1117 = !DILocation(line: 408, column: 24, scope: !1032, inlinedAt: !1106, atomGroup: 4, atomRank: 2)
!1118 = !DILocation(line: 408, column: 13, scope: !1032, inlinedAt: !1106, atomGroup: 4, atomRank: 1)
!1119 = !DILocation(line: 411, column: 18, scope: !1020, inlinedAt: !1106, atomGroup: 6, atomRank: 2)
!1120 = !DILocation(line: 411, column: 18, scope: !1020, inlinedAt: !1106, atomGroup: 6, atomRank: 1)
!1121 = !DILocation(line: 433, column: 1, scope: !1039, atomGroup: 8, atomRank: 1)
!1122 = distinct !DISubprogram(name: "EftGlow_IsActive", scope: !265, file: !265, line: 436, type: !540, scopeLine: 436, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1123, keyInstructions: true)
!1123 = !{!1124, !1125, !1126}
!1124 = !DILocalVariable(name: "objId", arg: 1, scope: !1122, file: !265, line: 436, type: !59)
!1125 = !DILocalVariable(name: "ret", scope: !1122, file: !265, line: 437, type: !59)
!1126 = !DILocalVariable(name: "task", scope: !1122, file: !265, line: 438, type: !310)
!1127 = !DILocation(line: 0, scope: !1122)
!1128 = !DILocation(line: 440, column: 9, scope: !1129)
!1129 = distinct !DILexicalBlock(scope: !1122, file: !265, line: 440, column: 9)
!1130 = !DILocation(line: 440, column: 18, scope: !1129, atomGroup: 2, atomRank: 2)
!1131 = !DILocation(line: 440, column: 18, scope: !1129, atomGroup: 2, atomRank: 1)
!1132 = !DILocation(line: 443, column: 22, scope: !1122)
!1133 = !DILocation(line: 443, column: 12, scope: !1122)
!1134 = !DILocation(line: 443, column: 12, scope: !1122, atomGroup: 4, atomRank: 2)
!1135 = !DILocation(line: 444, column: 14, scope: !1136, atomGroup: 5, atomRank: 2)
!1136 = distinct !DILexicalBlock(scope: !1122, file: !265, line: 444, column: 9)
!1137 = !DILocation(line: 444, column: 14, scope: !1136, atomGroup: 5, atomRank: 1)
!1138 = !DILocation(line: 445, column: 49, scope: !1139)
!1139 = distinct !DILexicalBlock(scope: !1140, file: !265, line: 445, column: 13)
!1140 = distinct !DILexicalBlock(scope: !1136, file: !265, line: 444, column: 20)
!1141 = !DILocation(line: 445, column: 56, scope: !1139)
!1142 = !DILocation(line: 445, column: 62, scope: !1139)
!1143 = !DILocation(line: 451, column: 5, scope: !1122, atomGroup: 9, atomRank: 1)
!1144 = !DILocation(line: 452, column: 1, scope: !1122, atomGroup: 10, atomRank: 1)
!1145 = distinct !DISubprogram(name: "EftGlow_ChangeType", scope: !265, file: !265, line: 455, type: !1146, scopeLine: 455, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1148, keyInstructions: true)
!1146 = !DISubroutineType(types: !1147)
!1147 = !{null, !59, !59, !59}
!1148 = !{!1149, !1150, !1151}
!1149 = !DILocalVariable(name: "objId", arg: 1, scope: !1145, file: !265, line: 455, type: !59)
!1150 = !DILocalVariable(name: "type", arg: 2, scope: !1145, file: !265, line: 455, type: !59)
!1151 = !DILocalVariable(name: "paramFlags", arg: 3, scope: !1145, file: !265, line: 455, type: !59)
!1152 = !DILocation(line: 0, scope: !1145)
!1153 = !DILocation(line: 456, column: 15, scope: !1154, atomGroup: 1, atomRank: 2)
!1154 = distinct !DILexicalBlock(scope: !1145, file: !265, line: 456, column: 9)
!1155 = !DILocation(line: 456, column: 15, scope: !1154, atomGroup: 1, atomRank: 1)
!1156 = !DILocation(line: 463, column: 23, scope: !1157)
!1157 = distinct !DILexicalBlock(scope: !1158, file: !265, line: 463, column: 13)
!1158 = distinct !DILexicalBlock(scope: !1154, file: !265, line: 456, column: 20)
!1159 = !DILocation(line: 463, column: 13, scope: !1157)
!1160 = !DILocation(line: 463, column: 36, scope: !1157, atomGroup: 6, atomRank: 2)
!1161 = !DILocation(line: 463, column: 36, scope: !1157, atomGroup: 6, atomRank: 1)
!1162 = !DILocation(line: 466, column: 49, scope: !1158)
!1163 = !DILocation(line: 466, column: 25, scope: !1158)
!1164 = !DILocation(line: 466, column: 9, scope: !1158)
!1165 = !DILocation(line: 467, column: 5, scope: !1158)
!1166 = !DILocation(line: 468, column: 1, scope: !1145, atomGroup: 8, atomRank: 1)
!1167 = distinct !DISubprogram(name: "EftGlow_GetColors", scope: !265, file: !265, line: 471, type: !1168, scopeLine: 471, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1170, keyInstructions: true)
!1168 = !DISubroutineType(types: !1169)
!1169 = !{!498, !59, !59}
!1170 = !{!1171, !1172}
!1171 = !DILocalVariable(name: "type", arg: 1, scope: !1167, file: !265, line: 471, type: !59)
!1172 = !DILocalVariable(name: "paramFlags", arg: 2, scope: !1167, file: !265, line: 471, type: !59)
!1173 = !DILocation(line: 0, scope: !1167)
!1174 = !DILocation(line: 472, column: 9, scope: !1175)
!1175 = distinct !DILexicalBlock(scope: !1167, file: !265, line: 472, column: 9)
!1176 = !DILocation(line: 472, column: 18, scope: !1175, atomGroup: 1, atomRank: 2)
!1177 = !DILocation(line: 472, column: 18, scope: !1175, atomGroup: 1, atomRank: 1)
!1178 = !DILocation(line: 478, column: 22, scope: !1179)
!1179 = distinct !DILexicalBlock(scope: !1167, file: !265, line: 478, column: 9)
!1180 = !DILocation(line: 478, column: 22, scope: !1179, atomGroup: 5, atomRank: 2)
!1181 = !DILocation(line: 478, column: 9, scope: !1179, atomGroup: 5, atomRank: 1)
!1182 = !DILocation(line: 479, column: 18, scope: !1183, atomGroup: 6, atomRank: 2)
!1183 = distinct !DILexicalBlock(scope: !1184, file: !265, line: 479, column: 13)
!1184 = distinct !DILexicalBlock(scope: !1179, file: !265, line: 478, column: 31)
!1185 = !DILocation(line: 479, column: 18, scope: !1183, atomGroup: 6, atomRank: 1)
!1186 = !DILocation(line: 482, column: 17, scope: !1184)
!1187 = !DILocation(line: 482, column: 30, scope: !1184)
!1188 = !DILocation(line: 482, column: 17, scope: !1184, atomGroup: 8, atomRank: 3)
!1189 = !DILocation(line: 482, column: 16, scope: !1184, atomGroup: 8, atomRank: 2)
!1190 = !DILocation(line: 482, column: 9, scope: !1184, atomGroup: 8, atomRank: 1)
!1191 = !DILocation(line: 484, column: 14, scope: !1192, atomGroup: 9, atomRank: 2)
!1192 = distinct !DILexicalBlock(scope: !1167, file: !265, line: 484, column: 9)
!1193 = !DILocation(line: 484, column: 14, scope: !1192, atomGroup: 9, atomRank: 1)
!1194 = !DILocation(line: 487, column: 13, scope: !1167)
!1195 = !DILocation(line: 487, column: 26, scope: !1167)
!1196 = !DILocation(line: 487, column: 13, scope: !1167, atomGroup: 11, atomRank: 3)
!1197 = !DILocation(line: 487, column: 12, scope: !1167, atomGroup: 11, atomRank: 2)
!1198 = !DILocation(line: 487, column: 5, scope: !1167, atomGroup: 11, atomRank: 1)
!1199 = !DILocation(line: 488, column: 1, scope: !1167, atomGroup: 12, atomRank: 1)
!1200 = distinct !DISubprogram(name: "EftRushBurst_Emit", scope: !265, file: !265, line: 517, type: !1201, scopeLine: 517, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1230, keyInstructions: true)
!1201 = !DISubroutineType(types: !1202)
!1202 = !{null, !59, !549, !1203}
!1203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1204, size: 64)
!1204 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQEmitSet", file: !5, line: 172, baseType: !1205)
!1205 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQEmitSet", file: !5, line: 165, size: 6432, elements: !1206)
!1206 = !{!1207, !1208, !1209, !1224, !1228, !1229}
!1207 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !1205, file: !5, line: 166, baseType: !167, size: 32)
!1208 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1205, file: !5, line: 167, baseType: !77, size: 64, offset: 32)
!1209 = !DIDerivedType(tag: DW_TAG_member, name: "group", scope: !1205, file: !5, line: 168, baseType: !1210, size: 2432, offset: 96)
!1210 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1211, size: 2432, elements: !1222)
!1211 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQEmitGroup", file: !5, line: 162, baseType: !1212)
!1212 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQEmitGroup", file: !5, line: 159, size: 128, elements: !1213)
!1213 = !{!1214, !1221}
!1214 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !1212, file: !5, line: 160, baseType: !1215, size: 32)
!1215 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1216, size: 32)
!1216 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQEmitGroupDef", file: !5, line: 157, baseType: !1217)
!1217 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQEmitGroupDef", file: !5, line: 154, size: 16, elements: !1218)
!1218 = !{!1219, !1220}
!1219 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1217, file: !5, line: 155, baseType: !10, size: 8)
!1220 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1217, file: !5, line: 156, baseType: !10, size: 8, offset: 8)
!1221 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1212, file: !5, line: 161, baseType: !127, size: 96, offset: 32)
!1222 = !{!1223}
!1223 = !DISubrange(count: 19)
!1224 = !DIDerivedType(tag: DW_TAG_member, name: "unk13C", scope: !1205, file: !5, line: 169, baseType: !1225, size: 3840, offset: 2528)
!1225 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 3840, elements: !1226)
!1226 = !{!1227}
!1227 = !DISubrange(count: 480)
!1228 = !DIDerivedType(tag: DW_TAG_member, name: "unk31C", scope: !1205, file: !5, line: 170, baseType: !59, size: 32, offset: 6368)
!1229 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !1205, file: !5, line: 171, baseType: !296, size: 32, offset: 6400)
!1230 = !{!1231, !1232, !1233, !1234, !1270, !1271, !1272, !1277}
!1231 = !DILocalVariable(name: "objId", arg: 1, scope: !1200, file: !265, line: 517, type: !59)
!1232 = !DILocalVariable(name: "task", arg: 2, scope: !1200, file: !265, line: 517, type: !549)
!1233 = !DILocalVariable(name: "set", arg: 3, scope: !1200, file: !265, line: 517, type: !1203)
!1234 = !DILocalVariable(name: "w", scope: !1200, file: !265, line: 518, type: !1235)
!1235 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1236, size: 32)
!1236 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRushBurst", file: !5, line: 213, baseType: !1237)
!1237 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRushBurst", file: !5, line: 200, size: 11264, elements: !1238)
!1238 = !{!1239, !1240, !1241, !1250, !1252, !1260, !1264, !1265, !1266, !1267, !1268, !1269}
!1239 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1237, file: !5, line: 201, baseType: !40, size: 128)
!1240 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !1237, file: !5, line: 202, baseType: !40, size: 128, offset: 128)
!1241 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !1237, file: !5, line: 203, baseType: !1242, size: 256, offset: 256)
!1242 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRushBurstArg", file: !5, line: 188, baseType: !1243)
!1243 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRushBurstArg", file: !5, line: 182, size: 256, elements: !1244)
!1244 = !{!1245, !1246, !1247, !1248, !1249}
!1245 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !1243, file: !5, line: 183, baseType: !114, size: 128, align: 128)
!1246 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1243, file: !5, line: 184, baseType: !59, size: 32, offset: 128)
!1247 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !1243, file: !5, line: 185, baseType: !59, size: 32, offset: 160)
!1248 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !1243, file: !5, line: 186, baseType: !32, size: 32, offset: 192)
!1249 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1243, file: !5, line: 187, baseType: !59, size: 32, offset: 224)
!1250 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1237, file: !5, line: 204, baseType: !1251, size: 32, offset: 512)
!1251 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1204, size: 32)
!1252 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !1237, file: !5, line: 205, baseType: !1253, size: 5728, offset: 544)
!1253 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQEmitState", file: !5, line: 152, baseType: !1254)
!1254 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQEmitState", file: !5, line: 150, size: 5728, elements: !1255)
!1255 = !{!1256}
!1256 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1254, file: !5, line: 151, baseType: !1257, size: 5728)
!1257 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 5728, elements: !1258)
!1258 = !{!1259}
!1259 = !DISubrange(count: 716)
!1260 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !1237, file: !5, line: 206, baseType: !1261, size: 4736, offset: 6272)
!1261 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 4736, elements: !1262)
!1262 = !{!1263}
!1263 = !DISubrange(count: 592)
!1264 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1237, file: !5, line: 207, baseType: !21, size: 32, offset: 11008)
!1265 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !1237, file: !5, line: 208, baseType: !32, size: 32, offset: 11040)
!1266 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !1237, file: !5, line: 209, baseType: !21, size: 32, offset: 11072)
!1267 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !1237, file: !5, line: 210, baseType: !32, size: 32, offset: 11104)
!1268 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !1237, file: !5, line: 211, baseType: !32, size: 32, offset: 11136)
!1269 = !DIDerivedType(tag: DW_TAG_member, name: "unk574", scope: !1237, file: !5, line: 212, baseType: !127, size: 96, offset: 11168)
!1270 = !DILocalVariable(name: "group", scope: !1200, file: !265, line: 519, type: !59)
!1271 = !DILocalVariable(name: "sub", scope: !1200, file: !265, line: 520, type: !59)
!1272 = !DILocalVariable(name: "def", scope: !1273, file: !265, line: 524, type: !1215)
!1273 = distinct !DILexicalBlock(scope: !1274, file: !265, line: 523, column: 40)
!1274 = distinct !DILexicalBlock(scope: !1275, file: !265, line: 523, column: 13)
!1275 = distinct !DILexicalBlock(scope: !1276, file: !265, line: 522, column: 44)
!1276 = distinct !DILexicalBlock(scope: !1200, file: !265, line: 522, column: 5)
!1277 = !DILocalVariable(name: "spawn", scope: !1278, file: !265, line: 527, type: !59)
!1278 = distinct !DILexicalBlock(scope: !1279, file: !265, line: 526, column: 52)
!1279 = distinct !DILexicalBlock(scope: !1273, file: !265, line: 526, column: 13)
!1280 = !DILocation(line: 0, scope: !1200)
!1281 = !DILocation(line: 518, column: 45, scope: !1200)
!1282 = !DILocation(line: 518, column: 45, scope: !1200, atomGroup: 1, atomRank: 2)
!1283 = !DILocation(line: 522, column: 5, scope: !1200, atomGroup: 107, atomRank: 1)
!1284 = !DILocation(line: 523, column: 19, scope: !1274)
!1285 = !DILocation(line: 523, column: 13, scope: !1274)
!1286 = !DILocation(line: 523, column: 29, scope: !1274)
!1287 = !DILocation(line: 523, column: 24, scope: !1274)
!1288 = !DILocation(line: 523, column: 24, scope: !1274, atomGroup: 5, atomRank: 2)
!1289 = !DILocation(line: 523, column: 24, scope: !1274, atomGroup: 5, atomRank: 1)
!1290 = !DILocation(line: 524, column: 53, scope: !1273)
!1291 = !DILocation(line: 524, column: 71, scope: !1273, atomGroup: 6, atomRank: 2)
!1292 = !DILocation(line: 0, scope: !1273)
!1293 = !DILocation(line: 526, column: 38, scope: !1279)
!1294 = !DILocation(line: 526, column: 31, scope: !1279, atomGroup: 104, atomRank: 1)
!1295 = !DILocation(line: 526, column: 13, scope: !1273, atomGroup: 105, atomRank: 1)
!1296 = !DILocation(line: 527, column: 92, scope: !1278)
!1297 = !DILocation(line: 527, column: 98, scope: !1278)
!1298 = !DILocation(line: 528, column: 57, scope: !1278)
!1299 = !DILocation(line: 527, column: 29, scope: !1278, atomGroup: 10, atomRank: 2)
!1300 = !DILocation(line: 0, scope: !1278)
!1301 = !DILocation(line: 530, column: 27, scope: !1302, atomGroup: 11, atomRank: 2)
!1302 = distinct !DILexicalBlock(scope: !1278, file: !265, line: 530, column: 21)
!1303 = !DILocation(line: 530, column: 27, scope: !1302, atomGroup: 11, atomRank: 1)
!1304 = !DILocation(line: 531, column: 114, scope: !1305)
!1305 = distinct !DILexicalBlock(scope: !1302, file: !265, line: 530, column: 33)
!1306 = !DILocation(line: 531, column: 21, scope: !1305)
!1307 = !DILocation(line: 532, column: 17, scope: !1305)
!1308 = !DILocation(line: 526, column: 48, scope: !1279, atomGroup: 12, atomRank: 2)
!1309 = !DILocation(line: 526, column: 33, scope: !1279)
!1310 = !DILocation(line: 526, column: 31, scope: !1279, atomGroup: 8, atomRank: 1)
!1311 = !DILocation(line: 526, column: 13, scope: !1273, atomGroup: 9, atomRank: 1)
!1312 = distinct !{!1312, !1313, !1314}
!1313 = !DILocation(line: 526, column: 13, scope: !1273)
!1314 = !DILocation(line: 533, column: 13, scope: !1273)
!1315 = !DILocation(line: 522, column: 40, scope: !1276, atomGroup: 14, atomRank: 2)
!1316 = !DILocation(line: 522, column: 27, scope: !1276, atomGroup: 3, atomRank: 1)
!1317 = !DILocation(line: 522, column: 5, scope: !1200, atomGroup: 4, atomRank: 1)
!1318 = distinct !{!1318, !1319, !1320}
!1319 = !DILocation(line: 522, column: 5, scope: !1200)
!1320 = !DILocation(line: 535, column: 5, scope: !1200)
!1321 = !DILocation(line: 536, column: 1, scope: !1200, atomGroup: 16, atomRank: 1)
!1322 = !DISubprogram(name: "EftEmit_GetFlagsFromMask", scope: !265, file: !265, line: 498, type: !1323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1323 = !DISubroutineType(types: !1324)
!1324 = !{!59, !1203, !1325, !59, !59, !59, !59, !59, !59}
!1325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1253, size: 64)
!1326 = !DISubprogram(name: "EftEmit_Spawn", scope: !265, file: !265, line: 500, type: !1327, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1327 = !DISubroutineType(types: !1328)
!1328 = !{null, !1203, !1325, !580, !498, !498, !59, !59, !59, !59, !59, !59, !32}
!1329 = distinct !DISubprogram(name: "EftRushBurst_Init", scope: !265, file: !265, line: 539, type: !1330, scopeLine: 539, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1333, keyInstructions: true)
!1330 = !DISubroutineType(types: !1331)
!1331 = !{null, !549, !1332}
!1332 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1242, size: 64)
!1333 = !{!1334, !1335, !1336, !1342, !1343, !1344}
!1334 = !DILocalVariable(name: "task", arg: 1, scope: !1329, file: !265, line: 539, type: !549)
!1335 = !DILocalVariable(name: "arg", arg: 2, scope: !1329, file: !265, line: 539, type: !1332)
!1336 = !DILocalVariable(name: "mgr", scope: !1329, file: !265, line: 540, type: !1337)
!1337 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1338, size: 32)
!1338 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQSetMgr", file: !5, line: 177, baseType: !1339)
!1339 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQSetMgr", file: !5, line: 175, size: 32, elements: !1340)
!1340 = !{!1341}
!1341 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1339, file: !5, line: 176, baseType: !1251, size: 32)
!1342 = !DILocalVariable(name: "w", scope: !1329, file: !265, line: 541, type: !1235)
!1343 = !DILocalVariable(name: "dir", scope: !1329, file: !265, line: 542, type: !98)
!1344 = !DILocalVariable(name: "set", scope: !1329, file: !265, line: 543, type: !1251)
!1345 = !DILocation(line: 0, scope: !1329)
!1346 = !DILocation(line: 540, column: 39, scope: !1329)
!1347 = !DILocation(line: 540, column: 64, scope: !1329)
!1348 = !DILocation(line: 540, column: 64, scope: !1329, atomGroup: 1, atomRank: 2)
!1349 = !DILocation(line: 541, column: 45, scope: !1329)
!1350 = !DILocation(line: 541, column: 45, scope: !1329, atomGroup: 2, atomRank: 2)
!1351 = !DILocation(line: 542, column: 37, scope: !1329, atomGroup: 3, atomRank: 2)
!1352 = !DILocation(line: 543, column: 45, scope: !1329, atomGroup: 4, atomRank: 2)
!1353 = !DILocation(line: 545, column: 12, scope: !1329)
!1354 = !DILocation(line: 545, column: 5, scope: !1329)
!1355 = !DILocation(line: 546, column: 8, scope: !1329)
!1356 = !DILocation(line: 546, column: 14, scope: !1329, atomGroup: 5, atomRank: 1)
!1357 = !DILocation(line: 547, column: 8, scope: !1329)
!1358 = !DILocation(line: 547, column: 14, scope: !1329)
!1359 = !DILocation(line: 547, column: 14, scope: !1329, atomGroup: 6, atomRank: 2)
!1360 = !DILocation(line: 547, column: 14, scope: !1329, atomGroup: 6, atomRank: 1)
!1361 = !DILocation(line: 548, column: 21, scope: !1329)
!1362 = !DILocation(line: 548, column: 21, scope: !1329, atomGroup: 7, atomRank: 2)
!1363 = !DILocation(line: 548, column: 8, scope: !1329)
!1364 = !DILocation(line: 548, column: 14, scope: !1329, atomGroup: 7, atomRank: 1)
!1365 = !DILocation(line: 549, column: 32, scope: !1329)
!1366 = !DILocation(line: 549, column: 44, scope: !1329)
!1367 = !DILocation(line: 549, column: 5, scope: !1329)
!1368 = !DILocation(line: 550, column: 15, scope: !1329)
!1369 = !DILocation(line: 550, column: 5, scope: !1329)
!1370 = !DILocation(line: 551, column: 12, scope: !1329)
!1371 = !DILocation(line: 551, column: 14, scope: !1329, atomGroup: 8, atomRank: 1)
!1372 = !DILocation(line: 552, column: 5, scope: !1329)
!1373 = !DILocation(line: 553, column: 8, scope: !1329)
!1374 = !DILocation(line: 553, column: 12, scope: !1329, atomGroup: 9, atomRank: 1)
!1375 = !DILocation(line: 554, column: 23, scope: !1329)
!1376 = !DILocation(line: 554, column: 32, scope: !1329)
!1377 = !DILocation(line: 554, column: 28, scope: !1329)
!1378 = !DILocation(line: 554, column: 5, scope: !1329)
!1379 = !DILocation(line: 555, column: 8, scope: !1329)
!1380 = !DILocation(line: 555, column: 14, scope: !1329)
!1381 = !DILocation(line: 555, column: 14, scope: !1329, atomGroup: 10, atomRank: 2)
!1382 = !DILocation(line: 555, column: 14, scope: !1329, atomGroup: 10, atomRank: 1)
!1383 = !DILocation(line: 556, column: 24, scope: !1329)
!1384 = !DILocation(line: 556, column: 21, scope: !1329)
!1385 = !DILocation(line: 556, column: 39, scope: !1329)
!1386 = !DILocation(line: 556, column: 5, scope: !1329)
!1387 = !DILocation(line: 557, column: 14, scope: !1329)
!1388 = !DILocation(line: 557, column: 14, scope: !1329, atomGroup: 11, atomRank: 2)
!1389 = !DILocation(line: 557, column: 14, scope: !1329, atomGroup: 11, atomRank: 1)
!1390 = !DILocation(line: 558, column: 39, scope: !1329)
!1391 = !DILocation(line: 558, column: 36, scope: !1329)
!1392 = !DILocation(line: 558, column: 15, scope: !1329, atomGroup: 12, atomRank: 3)
!1393 = !DILocation(line: 558, column: 15, scope: !1329, atomGroup: 12, atomRank: 2)
!1394 = !DILocation(line: 558, column: 8, scope: !1329)
!1395 = !DILocation(line: 558, column: 13, scope: !1329, atomGroup: 12, atomRank: 1)
!1396 = !DILocation(line: 559, column: 38, scope: !1329)
!1397 = !DILocation(line: 559, column: 44, scope: !1329, atomGroup: 13, atomRank: 2)
!1398 = !DILocation(line: 559, column: 32, scope: !1329, atomGroup: 13, atomRank: 1)
!1399 = !DILocation(line: 559, column: 82, scope: !1329)
!1400 = !DILocation(line: 559, column: 84, scope: !1329, atomGroup: 14, atomRank: 2)
!1401 = !DILocation(line: 559, column: 59, scope: !1329, atomGroup: 14, atomRank: 1)
!1402 = !DILocation(line: 559, column: 118, scope: !1329)
!1403 = !DILocation(line: 559, column: 59, scope: !1329)
!1404 = !DILocation(line: 559, column: 32, scope: !1329)
!1405 = !DILocation(line: 559, column: 5, scope: !1329)
!1406 = !DILocation(line: 560, column: 1, scope: !1329, atomGroup: 15, atomRank: 1)
!1407 = !DISubprogram(name: "BtlTask_GetParent", scope: !265, file: !265, line: 76, type: !1408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1408 = !DISubroutineType(types: !1409)
!1409 = !{!549, !549}
!1410 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !265, file: !265, line: 88, type: !1411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1411 = !DISubroutineType(types: !1412)
!1412 = !{null, !59, !59, !498}
!1413 = !DISubprogram(name: "Vec4_Copy", scope: !265, file: !265, line: 28, type: !496, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1414 = !DISubprogram(name: "Vec3_Normalize", scope: !265, file: !265, line: 36, type: !496, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1415 = !DISubprogram(name: "EftEmit_InitState", scope: !265, file: !265, line: 496, type: !1416, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1416 = !DISubroutineType(types: !1417)
!1417 = !{null, !1203, !1325}
!1418 = !DISubprogram(name: "EftEmit_SetNode", scope: !265, file: !265, line: 504, type: !1419, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1419 = !DISubroutineType(types: !1420)
!1420 = !{null, !580, !59, !59, !498}
!1421 = !DISubprogram(name: "EftEmit_GetEndFrames", scope: !265, file: !265, line: 495, type: !1422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1422 = !DISubroutineType(types: !1423)
!1423 = !{!59, !1203}
!1424 = !DISubprogram(name: "BtlTask_SetOwnerTag", scope: !265, file: !265, line: 75, type: !1425, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1425 = !DISubroutineType(types: !1426)
!1426 = !{null, !549, !59}
!1427 = distinct !DISubprogram(name: "EftRushBurst_Term", scope: !265, file: !265, line: 563, type: !585, scopeLine: 563, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1428, keyInstructions: true)
!1428 = !{!1429, !1430, !1431}
!1429 = !DILocalVariable(name: "task", arg: 1, scope: !1427, file: !265, line: 563, type: !549)
!1430 = !DILocalVariable(name: "w", scope: !1427, file: !265, line: 564, type: !1235)
!1431 = !DILocalVariable(name: "arg", scope: !1427, file: !265, line: 565, type: !1432)
!1432 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1242, size: 32)
!1433 = !DILocation(line: 0, scope: !1427)
!1434 = !DILocation(line: 564, column: 45, scope: !1427)
!1435 = !DILocation(line: 564, column: 45, scope: !1427, atomGroup: 1, atomRank: 2)
!1436 = !DILocation(line: 567, column: 26, scope: !1427)
!1437 = !DILocation(line: 567, column: 23, scope: !1427)
!1438 = !DILocation(line: 567, column: 35, scope: !1427)
!1439 = !DILocation(line: 567, column: 31, scope: !1427)
!1440 = !DILocation(line: 567, column: 5, scope: !1427)
!1441 = !DILocation(line: 568, column: 8, scope: !1427)
!1442 = !DILocation(line: 568, column: 14, scope: !1427, atomGroup: 3, atomRank: 1)
!1443 = !DILocation(line: 569, column: 29, scope: !1427)
!1444 = !DILocation(line: 569, column: 5, scope: !1427)
!1445 = !DILocation(line: 570, column: 1, scope: !1427, atomGroup: 4, atomRank: 1)
!1446 = !DISubprogram(name: "EftEmit_TermState", scope: !265, file: !265, line: 497, type: !1416, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1447 = !DISubprogram(name: "EftCharSlot_Clear2", scope: !265, file: !265, line: 508, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1448 = distinct !DISubprogram(name: "EftRushBurst_Update", scope: !265, file: !265, line: 573, type: !585, scopeLine: 573, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1449, keyInstructions: true)
!1449 = !{!1450, !1451, !1452, !1453}
!1450 = !DILocalVariable(name: "task", arg: 1, scope: !1448, file: !265, line: 573, type: !549)
!1451 = !DILocalVariable(name: "w", scope: !1448, file: !265, line: 574, type: !1235)
!1452 = !DILocalVariable(name: "arg", scope: !1448, file: !265, line: 575, type: !1432)
!1453 = !DILocalVariable(name: "nodes", scope: !1448, file: !265, line: 576, type: !99)
!1454 = !DILocation(line: 0, scope: !1448)
!1455 = !DILocation(line: 574, column: 45, scope: !1448)
!1456 = !DILocation(line: 574, column: 45, scope: !1448, atomGroup: 1, atomRank: 2)
!1457 = !DILocation(line: 578, column: 40, scope: !1458)
!1458 = distinct !DILexicalBlock(scope: !1448, file: !265, line: 578, column: 9)
!1459 = !DILocation(line: 578, column: 10, scope: !1458)
!1460 = !DILocation(line: 578, column: 10, scope: !1458, atomGroup: 3, atomRank: 2)
!1461 = !DILocation(line: 578, column: 9, scope: !1458, atomGroup: 3, atomRank: 1)
!1462 = !DILocation(line: 579, column: 22, scope: !1463)
!1463 = distinct !DILexicalBlock(scope: !1464, file: !265, line: 579, column: 13)
!1464 = distinct !DILexicalBlock(scope: !1458, file: !265, line: 578, column: 51)
!1465 = !DILocation(line: 579, column: 22, scope: !1463, atomGroup: 4, atomRank: 2)
!1466 = !DILocation(line: 579, column: 22, scope: !1463, atomGroup: 4, atomRank: 1)
!1467 = !DILocation(line: 580, column: 28, scope: !1468)
!1468 = distinct !DILexicalBlock(scope: !1469, file: !265, line: 580, column: 17)
!1469 = distinct !DILexicalBlock(scope: !1463, file: !265, line: 579, column: 30)
!1470 = !DILocation(line: 580, column: 28, scope: !1468, atomGroup: 5, atomRank: 2)
!1471 = !DILocation(line: 580, column: 17, scope: !1468, atomGroup: 5, atomRank: 1)
!1472 = !DILocation(line: 581, column: 20, scope: !1473)
!1473 = distinct !DILexicalBlock(scope: !1468, file: !265, line: 580, column: 37)
!1474 = !DILocation(line: 581, column: 26, scope: !1473)
!1475 = !DILocation(line: 581, column: 26, scope: !1473, atomGroup: 6, atomRank: 2)
!1476 = !DILocation(line: 581, column: 26, scope: !1473, atomGroup: 6, atomRank: 1)
!1477 = !DILocation(line: 582, column: 28, scope: !1473)
!1478 = !DILocation(line: 583, column: 33, scope: !1473)
!1479 = !DILocation(line: 583, column: 48, scope: !1473)
!1480 = !DILocation(line: 583, column: 17, scope: !1473)
!1481 = !DILocation(line: 584, column: 26, scope: !1473)
!1482 = !DILocation(line: 584, column: 26, scope: !1473, atomGroup: 8, atomRank: 2)
!1483 = !DILocation(line: 584, column: 26, scope: !1473, atomGroup: 8, atomRank: 1)
!1484 = !DILocation(line: 585, column: 13, scope: !1473)
!1485 = !DILocation(line: 586, column: 28, scope: !1486)
!1486 = distinct !DILexicalBlock(scope: !1468, file: !265, line: 585, column: 20)
!1487 = !DILocation(line: 589, column: 24, scope: !1488)
!1488 = distinct !DILexicalBlock(scope: !1463, file: !265, line: 588, column: 16)
!1489 = !DILocation(line: 0, scope: !1463)
!1490 = !DILocation(line: 591, column: 36, scope: !1464)
!1491 = !DILocation(line: 591, column: 48, scope: !1464)
!1492 = !DILocation(line: 591, column: 54, scope: !1464)
!1493 = !DILocation(line: 591, column: 9, scope: !1464)
!1494 = !DILocation(line: 592, column: 40, scope: !1464)
!1495 = !DILocation(line: 592, column: 47, scope: !1464)
!1496 = !DILocation(line: 592, column: 9, scope: !1464)
!1497 = !DILocation(line: 593, column: 32, scope: !1464)
!1498 = !DILocation(line: 593, column: 48, scope: !1464)
!1499 = !DILocation(line: 593, column: 45, scope: !1464)
!1500 = !DILocation(line: 593, column: 9, scope: !1464)
!1501 = !DILocation(line: 594, column: 16, scope: !1502)
!1502 = distinct !DILexicalBlock(scope: !1464, file: !265, line: 594, column: 13)
!1503 = !DILocation(line: 594, column: 22, scope: !1502)
!1504 = !DILocation(line: 594, column: 22, scope: !1502, atomGroup: 11, atomRank: 2)
!1505 = !DILocation(line: 594, column: 22, scope: !1502, atomGroup: 11, atomRank: 1)
!1506 = !DILocation(line: 595, column: 16, scope: !1507)
!1507 = distinct !DILexicalBlock(scope: !1502, file: !265, line: 594, column: 30)
!1508 = !DILocation(line: 595, column: 22, scope: !1507)
!1509 = !DILocation(line: 595, column: 22, scope: !1507, atomGroup: 12, atomRank: 2)
!1510 = !DILocation(line: 595, column: 22, scope: !1507, atomGroup: 12, atomRank: 1)
!1511 = !DILocation(line: 596, column: 32, scope: !1512)
!1512 = distinct !DILexicalBlock(scope: !1507, file: !265, line: 596, column: 17)
!1513 = !DILocation(line: 596, column: 26, scope: !1512, atomGroup: 13, atomRank: 2)
!1514 = !DILocation(line: 596, column: 26, scope: !1512, atomGroup: 13, atomRank: 1)
!1515 = !DILocation(line: 597, column: 26, scope: !1516, atomGroup: 14, atomRank: 2)
!1516 = distinct !DILexicalBlock(scope: !1512, file: !265, line: 596, column: 38)
!1517 = !DILocation(line: 597, column: 26, scope: !1516, atomGroup: 14, atomRank: 1)
!1518 = !DILocation(line: 598, column: 13, scope: !1516)
!1519 = !DILocation(line: 601, column: 12, scope: !1520)
!1520 = distinct !DILexicalBlock(scope: !1448, file: !265, line: 601, column: 9)
!1521 = !DILocation(line: 601, column: 18, scope: !1520)
!1522 = !DILocation(line: 601, column: 18, scope: !1520, atomGroup: 15, atomRank: 2)
!1523 = !DILocation(line: 601, column: 18, scope: !1520, atomGroup: 15, atomRank: 1)
!1524 = !DILocation(line: 602, column: 9, scope: !1525)
!1525 = distinct !DILexicalBlock(scope: !1520, file: !265, line: 601, column: 26)
!1526 = !DILocation(line: 603, column: 5, scope: !1525)
!1527 = !DILocation(line: 604, column: 1, scope: !1448, atomGroup: 16, atomRank: 1)
!1528 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !265, file: !265, line: 68, type: !1040, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1529 = !DISubprogram(name: "EftEmit_RefreshFixedNodes", scope: !265, file: !265, line: 505, type: !927, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1530 = distinct !DISubprogram(name: "EftRushBurst_Reset", scope: !265, file: !265, line: 607, type: !585, scopeLine: 607, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1531, keyInstructions: true)
!1531 = !{!1532, !1533}
!1532 = !DILocalVariable(name: "task", arg: 1, scope: !1530, file: !265, line: 607, type: !549)
!1533 = !DILocalVariable(name: "w", scope: !1530, file: !265, line: 608, type: !1235)
!1534 = !DILocation(line: 0, scope: !1530)
!1535 = !DILocation(line: 608, column: 45, scope: !1530)
!1536 = !DILocation(line: 608, column: 45, scope: !1530, atomGroup: 1, atomRank: 2)
!1537 = !DILocation(line: 610, column: 14, scope: !1538)
!1538 = distinct !DILexicalBlock(scope: !1530, file: !265, line: 610, column: 9)
!1539 = !DILocation(line: 610, column: 20, scope: !1538)
!1540 = !DILocation(line: 610, column: 20, scope: !1538, atomGroup: 2, atomRank: 2)
!1541 = !DILocation(line: 610, column: 9, scope: !1538, atomGroup: 2, atomRank: 1)
!1542 = !DILocation(line: 611, column: 18, scope: !1543, atomGroup: 3, atomRank: 2)
!1543 = distinct !DILexicalBlock(scope: !1538, file: !265, line: 610, column: 29)
!1544 = !DILocation(line: 611, column: 18, scope: !1543, atomGroup: 3, atomRank: 1)
!1545 = !DILocation(line: 612, column: 28, scope: !1543)
!1546 = !DILocation(line: 612, column: 25, scope: !1543)
!1547 = !DILocation(line: 612, column: 37, scope: !1543)
!1548 = !DILocation(line: 612, column: 33, scope: !1543)
!1549 = !DILocation(line: 612, column: 9, scope: !1543)
!1550 = !DILocation(line: 613, column: 5, scope: !1543)
!1551 = !DILocation(line: 614, column: 5, scope: !1530)
!1552 = !DILocation(line: 615, column: 1, scope: !1530, atomGroup: 4, atomRank: 1)
!1553 = !DISubprogram(name: "EftEmit_KillAll", scope: !265, file: !265, line: 502, type: !1416, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1554 = distinct !DISubprogram(name: "EftRushBurst_PostUpdate", scope: !265, file: !265, line: 618, type: !585, scopeLine: 618, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1555, keyInstructions: true)
!1555 = !{!1556, !1557}
!1556 = !DILocalVariable(name: "task", arg: 1, scope: !1554, file: !265, line: 618, type: !549)
!1557 = !DILocalVariable(name: "w", scope: !1554, file: !265, line: 619, type: !1235)
!1558 = !DILocation(line: 0, scope: !1554)
!1559 = !DILocation(line: 619, column: 45, scope: !1554)
!1560 = !DILocation(line: 619, column: 45, scope: !1554, atomGroup: 1, atomRank: 2)
!1561 = !DILocation(line: 621, column: 12, scope: !1562)
!1562 = distinct !DILexicalBlock(scope: !1554, file: !265, line: 621, column: 9)
!1563 = !DILocation(line: 621, column: 18, scope: !1562)
!1564 = !DILocation(line: 621, column: 18, scope: !1562, atomGroup: 2, atomRank: 2)
!1565 = !DILocation(line: 621, column: 18, scope: !1562, atomGroup: 2, atomRank: 1)
!1566 = !DILocation(line: 622, column: 37, scope: !1567)
!1567 = distinct !DILexicalBlock(scope: !1568, file: !265, line: 622, column: 13)
!1568 = distinct !DILexicalBlock(scope: !1562, file: !265, line: 621, column: 26)
!1569 = !DILocation(line: 622, column: 34, scope: !1567)
!1570 = !DILocation(line: 622, column: 46, scope: !1567)
!1571 = !DILocation(line: 622, column: 42, scope: !1567)
!1572 = !DILocation(line: 622, column: 14, scope: !1567)
!1573 = !DILocation(line: 622, column: 14, scope: !1567, atomGroup: 3, atomRank: 2)
!1574 = !DILocation(line: 0, scope: !1567)
!1575 = !DILocation(line: 622, column: 13, scope: !1567, atomGroup: 3, atomRank: 1)
!1576 = !DILocation(line: 627, column: 12, scope: !1568)
!1577 = !DILocation(line: 627, column: 18, scope: !1568, atomGroup: 6, atomRank: 1)
!1578 = !DILocation(line: 628, column: 5, scope: !1568)
!1579 = !DILocation(line: 629, column: 14, scope: !1554)
!1580 = !DILocation(line: 629, column: 14, scope: !1554, atomGroup: 7, atomRank: 2)
!1581 = !DILocation(line: 629, column: 14, scope: !1554, atomGroup: 7, atomRank: 1)
!1582 = !DILocation(line: 630, column: 1, scope: !1554, atomGroup: 8, atomRank: 1)
!1583 = !DISubprogram(name: "EftEmit_UpdateAlive", scope: !265, file: !265, line: 503, type: !1584, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1584 = !DISubroutineType(types: !1585)
!1585 = !{!59, !1203, !1325}
!1586 = distinct !DISubprogram(name: "EftRushBurst_Draw", scope: !265, file: !265, line: 633, type: !585, scopeLine: 633, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1587, keyInstructions: true)
!1587 = !{!1588}
!1588 = !DILocalVariable(name: "task", arg: 1, scope: !1586, file: !265, line: 633, type: !549)
!1589 = !DILocation(line: 0, scope: !1586)
!1590 = !DILocation(line: 634, column: 1, scope: !1586, atomGroup: 1, atomRank: 1)
!1591 = distinct !DISubprogram(name: "EftRushBurstMgr_Init", scope: !265, file: !265, line: 638, type: !547, scopeLine: 638, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1592, keyInstructions: true)
!1592 = !{!1593, !1594, !1595, !1596, !1597, !1598, !1599, !1601}
!1593 = !DILocalVariable(name: "task", arg: 1, scope: !1591, file: !265, line: 638, type: !549)
!1594 = !DILocalVariable(name: "arg", arg: 2, scope: !1591, file: !265, line: 638, type: !550)
!1595 = !DILocalVariable(name: "mgr", scope: !1591, file: !265, line: 639, type: !1337)
!1596 = !DILocalVariable(name: "set", scope: !1591, file: !265, line: 640, type: !1251)
!1597 = !DILocalVariable(name: "pack", scope: !1591, file: !265, line: 641, type: !296)
!1598 = !DILocalVariable(name: "list", scope: !1591, file: !265, line: 642, type: !99)
!1599 = !DILocalVariable(name: "__r2l13", scope: !1600, file: !265, line: 644, type: !18)
!1600 = distinct !DILexicalBlock(scope: !1591, file: !265, line: 644, column: 17)
!1601 = !DILocalVariable(name: "__r2l14", scope: !1600, file: !265, line: 644, type: !59)
!1602 = !DILocation(line: 0, scope: !1591)
!1603 = !DILocation(line: 639, column: 45, scope: !1591)
!1604 = !DILocation(line: 639, column: 45, scope: !1591, atomGroup: 1, atomRank: 2)
!1605 = !DILocation(line: 0, scope: !1600)
!1606 = !DILocation(line: 644, column: 87, scope: !1600, atomGroup: 4, atomRank: 2)
!1607 = !DILocation(line: 644, column: 110, scope: !1600, atomGroup: 2, atomRank: 2)
!1608 = !DILocation(line: 644, column: 16, scope: !1591, atomGroup: 2, atomRank: 2)
!1609 = !DILocation(line: 644, column: 14, scope: !1591, atomGroup: 2, atomRank: 1)
!1610 = !DILocation(line: 645, column: 5, scope: !1591)
!1611 = !DILocation(line: 646, column: 16, scope: !1591, atomGroup: 5, atomRank: 2)
!1612 = !DILocation(line: 647, column: 38, scope: !1591)
!1613 = !DILocation(line: 647, column: 12, scope: !1591, atomGroup: 6, atomRank: 3)
!1614 = !DILocation(line: 647, column: 12, scope: !1591, atomGroup: 6, atomRank: 2)
!1615 = !DILocation(line: 648, column: 10, scope: !1591)
!1616 = !DILocation(line: 648, column: 15, scope: !1591, atomGroup: 7, atomRank: 1)
!1617 = !DILocation(line: 649, column: 14, scope: !1618, atomGroup: 8, atomRank: 2)
!1618 = distinct !DILexicalBlock(scope: !1591, file: !265, line: 649, column: 9)
!1619 = !DILocation(line: 649, column: 14, scope: !1618, atomGroup: 8, atomRank: 1)
!1620 = !DILocation(line: 650, column: 28, scope: !1621)
!1621 = distinct !DILexicalBlock(scope: !1618, file: !265, line: 649, column: 20)
!1622 = !DILocation(line: 650, column: 9, scope: !1621)
!1623 = !DILocation(line: 651, column: 5, scope: !1621)
!1624 = !DILocation(line: 652, column: 12, scope: !1591, atomGroup: 9, atomRank: 3)
!1625 = !DILocation(line: 653, column: 21, scope: !1591)
!1626 = !DILocation(line: 653, column: 29, scope: !1591)
!1627 = !DILocalVariable(name: "chr", arg: 1, scope: !1628, file: !265, line: 903, type: !59)
!1628 = distinct !DISubprogram(name: "EftChar_SetList", scope: !265, file: !265, line: 903, type: !1629, scopeLine: 903, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1631, keyInstructions: true)
!1629 = !DISubroutineType(types: !1630)
!1630 = !{null, !59, !59, !580}
!1631 = !{!1627, !1632, !1633, !1634}
!1632 = !DILocalVariable(name: "kind", arg: 2, scope: !1628, file: !265, line: 903, type: !59)
!1633 = !DILocalVariable(name: "list", arg: 3, scope: !1628, file: !265, line: 903, type: !580)
!1634 = !DILocalVariable(name: "c", scope: !1628, file: !265, line: 904, type: !1635)
!1635 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1636, size: 32)
!1636 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftCharEntry", file: !5, line: 224, baseType: !1637)
!1637 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftCharEntry", file: !5, line: 220, size: 384, elements: !1638)
!1638 = !{!1639, !1640, !1641}
!1639 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !1637, file: !5, line: 221, baseType: !310, size: 32)
!1640 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !1637, file: !5, line: 222, baseType: !99, size: 32, offset: 32)
!1641 = !DIDerivedType(tag: DW_TAG_member, name: "lists", scope: !1637, file: !5, line: 223, baseType: !1642, size: 320, offset: 64)
!1642 = !DICompositeType(tag: DW_TAG_array_type, baseType: !99, size: 320, elements: !1643)
!1643 = !{!1644}
!1644 = !DISubrange(count: 10)
!1645 = !DILocation(line: 0, scope: !1628, inlinedAt: !1646)
!1646 = distinct !DILocation(line: 653, column: 5, scope: !1591)
!1647 = !DILocation(line: 904, column: 40, scope: !1628, inlinedAt: !1646)
!1648 = !DILocation(line: 904, column: 50, scope: !1628, inlinedAt: !1646)
!1649 = !DILocation(line: 904, column: 40, scope: !1628, inlinedAt: !1646, atomGroup: 1, atomRank: 2)
!1650 = !DILocation(line: 906, column: 22, scope: !1628, inlinedAt: !1646, atomGroup: 2, atomRank: 2)
!1651 = !DILocation(line: 906, column: 8, scope: !1628, inlinedAt: !1646)
!1652 = !DILocation(line: 906, column: 5, scope: !1628, inlinedAt: !1646)
!1653 = !DILocation(line: 906, column: 20, scope: !1628, inlinedAt: !1646, atomGroup: 2, atomRank: 1)
!1654 = !DILocation(line: 654, column: 1, scope: !1591, atomGroup: 10, atomRank: 1)
!1655 = !DISubprogram(name: "BtlScene_GetCharPackEntry", scope: !265, file: !265, line: 65, type: !1656, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1656 = !DISubroutineType(types: !1657)
!1657 = !{!550, !59, !59}
!1658 = !DISubprogram(name: "EftEmit_LoadSet", scope: !265, file: !265, line: 492, type: !1659, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1659 = !DISubroutineType(types: !1660)
!1660 = !{null, !580, !1203, !59, !550, !59, !59}
!1661 = !DILocation(line: 0, scope: !1628)
!1662 = !DILocation(line: 904, column: 40, scope: !1628)
!1663 = !DILocation(line: 904, column: 50, scope: !1628)
!1664 = !DILocation(line: 904, column: 40, scope: !1628, atomGroup: 1, atomRank: 2)
!1665 = !DILocation(line: 906, column: 22, scope: !1628, atomGroup: 2, atomRank: 2)
!1666 = !DILocation(line: 906, column: 8, scope: !1628)
!1667 = !DILocation(line: 906, column: 5, scope: !1628)
!1668 = !DILocation(line: 906, column: 20, scope: !1628, atomGroup: 2, atomRank: 1)
!1669 = !DILocation(line: 907, column: 1, scope: !1628, atomGroup: 3, atomRank: 1)
!1670 = distinct !DISubprogram(name: "EftRushBurstMgr_Term", scope: !265, file: !265, line: 657, type: !585, scopeLine: 657, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1671, keyInstructions: true)
!1671 = !{!1672, !1673, !1674, !1678}
!1672 = !DILocalVariable(name: "task", arg: 1, scope: !1670, file: !265, line: 657, type: !549)
!1673 = !DILocalVariable(name: "mgr", scope: !1670, file: !265, line: 658, type: !1337)
!1674 = !DILocalVariable(name: "__r2l15", scope: !1675, file: !265, line: 664, type: !1251)
!1675 = distinct !DILexicalBlock(scope: !1676, file: !265, line: 664, column: 10)
!1676 = distinct !DILexicalBlock(scope: !1677, file: !265, line: 663, column: 24)
!1677 = distinct !DILexicalBlock(scope: !1670, file: !265, line: 663, column: 9)
!1678 = !DILocalVariable(name: "__r2l16", scope: !1675, file: !265, line: 664, type: !59)
!1679 = !DILocation(line: 0, scope: !1670)
!1680 = !DILocation(line: 658, column: 45, scope: !1670)
!1681 = !DILocation(line: 658, column: 45, scope: !1670, atomGroup: 1, atomRank: 2)
!1682 = !DILocation(line: 660, column: 14, scope: !1683)
!1683 = distinct !DILexicalBlock(scope: !1670, file: !265, line: 660, column: 9)
!1684 = !DILocation(line: 660, column: 19, scope: !1683)
!1685 = !DILocation(line: 660, column: 24, scope: !1683, atomGroup: 2, atomRank: 2)
!1686 = !DILocation(line: 660, column: 24, scope: !1683, atomGroup: 2, atomRank: 1)
!1687 = !DILocation(line: 661, column: 25, scope: !1688)
!1688 = distinct !DILexicalBlock(scope: !1683, file: !265, line: 660, column: 30)
!1689 = !DILocation(line: 661, column: 9, scope: !1688)
!1690 = !DILocation(line: 663, column: 14, scope: !1677)
!1691 = !DILocation(line: 662, column: 5, scope: !1688)
!1692 = !DILocation(line: 663, column: 18, scope: !1677, atomGroup: 3, atomRank: 2)
!1693 = !DILocation(line: 663, column: 18, scope: !1677, atomGroup: 3, atomRank: 1)
!1694 = !DILocation(line: 0, scope: !1675)
!1695 = !DILocation(line: 664, column: 69, scope: !1675, atomGroup: 5, atomRank: 2)
!1696 = !DILocation(line: 664, column: 114, scope: !1675)
!1697 = !DILocation(line: 664, column: 92, scope: !1675)
!1698 = !DILocation(line: 665, column: 5, scope: !1676)
!1699 = !DILocation(line: 666, column: 1, scope: !1670, atomGroup: 6, atomRank: 1)
!1700 = !DISubprogram(name: "EftEmit_FreeSet", scope: !265, file: !265, line: 493, type: !1701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1701 = !DISubroutineType(types: !1702)
!1702 = !{null, !1203}
!1703 = distinct !DISubprogram(name: "EftRushBurstMgr_Update", scope: !265, file: !265, line: 669, type: !585, scopeLine: 669, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1704, keyInstructions: true)
!1704 = !{!1705, !1706}
!1705 = !DILocalVariable(name: "task", arg: 1, scope: !1703, file: !265, line: 669, type: !549)
!1706 = !DILocalVariable(name: "mgr", scope: !1703, file: !265, line: 670, type: !1337)
!1707 = !DILocation(line: 0, scope: !1703)
!1708 = !DILocation(line: 670, column: 45, scope: !1703)
!1709 = !DILocation(line: 670, column: 45, scope: !1703, atomGroup: 1, atomRank: 2)
!1710 = !DILocation(line: 672, column: 14, scope: !1711)
!1711 = distinct !DILexicalBlock(scope: !1703, file: !265, line: 672, column: 9)
!1712 = !DILocation(line: 672, column: 19, scope: !1711)
!1713 = !DILocation(line: 672, column: 24, scope: !1711, atomGroup: 2, atomRank: 2)
!1714 = !DILocation(line: 672, column: 24, scope: !1711, atomGroup: 2, atomRank: 1)
!1715 = !DILocation(line: 673, column: 28, scope: !1716)
!1716 = distinct !DILexicalBlock(scope: !1711, file: !265, line: 672, column: 30)
!1717 = !DILocation(line: 673, column: 9, scope: !1716)
!1718 = !DILocation(line: 674, column: 5, scope: !1716)
!1719 = !DILocation(line: 675, column: 1, scope: !1703, atomGroup: 3, atomRank: 1)
!1720 = !DISubprogram(name: "EftEmit_BeginFrame", scope: !265, file: !265, line: 494, type: !1701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1721 = distinct !DISubprogram(name: "EftRushBurst_Start", scope: !265, file: !265, line: 678, type: !1722, scopeLine: 678, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1724, keyInstructions: true)
!1722 = !DISubroutineType(types: !1723)
!1723 = !{null, !1332}
!1724 = !{!1725, !1726, !1727, !1728}
!1725 = !DILocalVariable(name: "arg", arg: 1, scope: !1721, file: !265, line: 678, type: !1332)
!1726 = !DILocalVariable(name: "init", scope: !1721, file: !265, line: 679, type: !1242)
!1727 = !DILocalVariable(name: "list", scope: !1721, file: !265, line: 680, type: !99)
!1728 = !DILocalVariable(name: "task", scope: !1721, file: !265, line: 681, type: !310)
!1729 = distinct !DIAssignID()
!1730 = !DILocation(line: 0, scope: !1721)
!1731 = !DILocation(line: 679, column: 5, scope: !1721)
!1732 = !DILocation(line: 683, column: 12, scope: !1721, atomGroup: 1, atomRank: 1)
!1733 = distinct !DIAssignID()
!1734 = !DILocation(line: 684, column: 33, scope: !1721)
!1735 = !DILocalVariable(name: "chr", arg: 1, scope: !1736, file: !265, line: 910, type: !59)
!1736 = distinct !DISubprogram(name: "EftChar_GetList", scope: !265, file: !265, line: 910, type: !878, scopeLine: 910, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1737, keyInstructions: true)
!1737 = !{!1735, !1738, !1739}
!1738 = !DILocalVariable(name: "kind", arg: 2, scope: !1736, file: !265, line: 910, type: !59)
!1739 = !DILocalVariable(name: "c", scope: !1736, file: !265, line: 911, type: !1635)
!1740 = !DILocation(line: 0, scope: !1736, inlinedAt: !1741)
!1741 = distinct !DILocation(line: 684, column: 12, scope: !1721)
!1742 = !DILocation(line: 911, column: 40, scope: !1736, inlinedAt: !1741)
!1743 = !DILocation(line: 911, column: 50, scope: !1736, inlinedAt: !1741)
!1744 = !DILocation(line: 911, column: 40, scope: !1736, inlinedAt: !1741, atomGroup: 1, atomRank: 2)
!1745 = !DILocation(line: 913, column: 12, scope: !1736, inlinedAt: !1741)
!1746 = !DILocation(line: 913, column: 12, scope: !1736, inlinedAt: !1741, atomGroup: 3, atomRank: 3)
!1747 = !DILocation(line: 685, column: 14, scope: !1748, atomGroup: 3, atomRank: 2)
!1748 = distinct !DILexicalBlock(scope: !1721, file: !265, line: 685, column: 9)
!1749 = !DILocation(line: 685, column: 14, scope: !1748, atomGroup: 3, atomRank: 1)
!1750 = !DILocation(line: 913, column: 12, scope: !1736, inlinedAt: !1741, atomGroup: 3, atomRank: 2)
!1751 = !DILocation(line: 686, column: 16, scope: !1752, atomGroup: 4, atomRank: 3)
!1752 = distinct !DILexicalBlock(scope: !1748, file: !265, line: 685, column: 20)
!1753 = !DILocation(line: 686, column: 16, scope: !1752, atomGroup: 4, atomRank: 2)
!1754 = !DILocation(line: 687, column: 18, scope: !1755, atomGroup: 5, atomRank: 2)
!1755 = distinct !DILexicalBlock(scope: !1752, file: !265, line: 687, column: 13)
!1756 = !DILocation(line: 687, column: 18, scope: !1755, atomGroup: 5, atomRank: 1)
!1757 = !DILocation(line: 688, column: 35, scope: !1758)
!1758 = distinct !DILexicalBlock(scope: !1755, file: !265, line: 687, column: 24)
!1759 = !DILocation(line: 688, column: 13, scope: !1758)
!1760 = !DILocation(line: 689, column: 9, scope: !1758)
!1761 = !DILocation(line: 691, column: 1, scope: !1721)
!1762 = !DILocation(line: 691, column: 1, scope: !1721, atomGroup: 6, atomRank: 1)
!1763 = !DILocation(line: 0, scope: !1736)
!1764 = !DILocation(line: 911, column: 40, scope: !1736)
!1765 = !DILocation(line: 911, column: 50, scope: !1736)
!1766 = !DILocation(line: 911, column: 40, scope: !1736, atomGroup: 1, atomRank: 2)
!1767 = !DILocation(line: 913, column: 15, scope: !1736)
!1768 = !DILocation(line: 913, column: 12, scope: !1736)
!1769 = !DILocation(line: 913, column: 12, scope: !1736, atomGroup: 3, atomRank: 3)
!1770 = !DILocation(line: 913, column: 12, scope: !1736, atomGroup: 3, atomRank: 2)
!1771 = !DILocation(line: 913, column: 5, scope: !1736, atomGroup: 3, atomRank: 1)
!1772 = !DISubprogram(name: "EftCharSlot_Set2", scope: !265, file: !265, line: 507, type: !1773, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1773 = !DISubroutineType(types: !1774)
!1774 = !{null, !59, !549}
!1775 = distinct !DISubprogram(name: "EftRushBurst_Stage2", scope: !265, file: !265, line: 694, type: !540, scopeLine: 694, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1776, keyInstructions: true)
!1776 = !{!1777, !1778, !1779}
!1777 = !DILocalVariable(name: "objId", arg: 1, scope: !1775, file: !265, line: 694, type: !59)
!1778 = !DILocalVariable(name: "task", scope: !1775, file: !265, line: 695, type: !310)
!1779 = !DILocalVariable(name: "w", scope: !1775, file: !265, line: 696, type: !1235)
!1780 = !DILocation(line: 0, scope: !1775)
!1781 = !DILocation(line: 695, column: 38, scope: !1775, atomGroup: 1, atomRank: 3)
!1782 = !DILocation(line: 695, column: 38, scope: !1775, atomGroup: 1, atomRank: 2)
!1783 = !DILocation(line: 698, column: 14, scope: !1784, atomGroup: 2, atomRank: 2)
!1784 = distinct !DILexicalBlock(scope: !1775, file: !265, line: 698, column: 9)
!1785 = !DILocation(line: 698, column: 14, scope: !1784, atomGroup: 2, atomRank: 1)
!1786 = !DILocation(line: 701, column: 15, scope: !1775)
!1787 = !DILocation(line: 701, column: 15, scope: !1775, atomGroup: 4, atomRank: 2)
!1788 = !DILocation(line: 702, column: 14, scope: !1789)
!1789 = distinct !DILexicalBlock(scope: !1775, file: !265, line: 702, column: 9)
!1790 = !DILocation(line: 702, column: 20, scope: !1789)
!1791 = !DILocation(line: 702, column: 20, scope: !1789, atomGroup: 5, atomRank: 2)
!1792 = !DILocation(line: 702, column: 9, scope: !1789, atomGroup: 5, atomRank: 1)
!1793 = !DILocation(line: 705, column: 14, scope: !1775, atomGroup: 7, atomRank: 2)
!1794 = !DILocation(line: 705, column: 14, scope: !1775, atomGroup: 7, atomRank: 1)
!1795 = !DILocation(line: 706, column: 5, scope: !1775, atomGroup: 8, atomRank: 1)
!1796 = !DILocation(line: 707, column: 1, scope: !1775, atomGroup: 9, atomRank: 1)
!1797 = !DISubprogram(name: "EftCharSlot_Get2", scope: !265, file: !265, line: 509, type: !1798, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1798 = !DISubroutineType(types: !1799)
!1799 = !{!549, !59}
!1800 = distinct !DISubprogram(name: "EftRushBurst_Stop", scope: !265, file: !265, line: 710, type: !540, scopeLine: 710, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1801, keyInstructions: true)
!1801 = !{!1802, !1803, !1804}
!1802 = !DILocalVariable(name: "objId", arg: 1, scope: !1800, file: !265, line: 710, type: !59)
!1803 = !DILocalVariable(name: "task", scope: !1800, file: !265, line: 711, type: !310)
!1804 = !DILocalVariable(name: "w", scope: !1800, file: !265, line: 712, type: !1235)
!1805 = !DILocation(line: 0, scope: !1800)
!1806 = !DILocation(line: 711, column: 38, scope: !1800, atomGroup: 1, atomRank: 3)
!1807 = !DILocation(line: 711, column: 38, scope: !1800, atomGroup: 1, atomRank: 2)
!1808 = !DILocation(line: 714, column: 14, scope: !1809, atomGroup: 2, atomRank: 2)
!1809 = distinct !DILexicalBlock(scope: !1800, file: !265, line: 714, column: 9)
!1810 = !DILocation(line: 714, column: 14, scope: !1809, atomGroup: 2, atomRank: 1)
!1811 = !DILocation(line: 717, column: 15, scope: !1800)
!1812 = !DILocation(line: 717, column: 15, scope: !1800, atomGroup: 4, atomRank: 2)
!1813 = !DILocation(line: 718, column: 14, scope: !1814)
!1814 = distinct !DILexicalBlock(scope: !1800, file: !265, line: 718, column: 9)
!1815 = !DILocation(line: 718, column: 20, scope: !1814)
!1816 = !DILocation(line: 718, column: 20, scope: !1814, atomGroup: 5, atomRank: 2)
!1817 = !DILocation(line: 718, column: 9, scope: !1814, atomGroup: 5, atomRank: 1)
!1818 = !DILocation(line: 721, column: 14, scope: !1800, atomGroup: 7, atomRank: 2)
!1819 = !DILocation(line: 721, column: 14, scope: !1800, atomGroup: 7, atomRank: 1)
!1820 = !DILocation(line: 722, column: 5, scope: !1800, atomGroup: 8, atomRank: 1)
!1821 = !DILocation(line: 723, column: 1, scope: !1800, atomGroup: 9, atomRank: 1)
!1822 = distinct !DISubprogram(name: "EftRushBurst_Nop", scope: !265, file: !265, line: 726, type: !741, scopeLine: 726, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1823 = !DILocation(line: 727, column: 1, scope: !1822, atomGroup: 1, atomRank: 1)
!1824 = distinct !DISubprogram(name: "EftCharRoot_Init", scope: !265, file: !265, line: 748, type: !585, scopeLine: 748, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1825, keyInstructions: true)
!1825 = !{!1826, !1827, !1828, !1829, !1831, !1832, !1834, !1835}
!1826 = !DILocalVariable(name: "task", arg: 1, scope: !1824, file: !265, line: 748, type: !549)
!1827 = !DILocalVariable(name: "i", scope: !1824, file: !265, line: 749, type: !59)
!1828 = !DILocalVariable(name: "size", scope: !1824, file: !265, line: 750, type: !59)
!1829 = !DILocalVariable(name: "__r2l17", scope: !1830, file: !265, line: 753, type: !18)
!1830 = distinct !DILexicalBlock(scope: !1824, file: !265, line: 753, column: 17)
!1831 = !DILocalVariable(name: "__r2l18", scope: !1830, file: !265, line: 753, type: !59)
!1832 = !DILocalVariable(name: "__r2l19", scope: !1833, file: !265, line: 757, type: !59)
!1833 = distinct !DILexicalBlock(scope: !1824, file: !265, line: 757, column: 24)
!1834 = !DILocalVariable(name: "__r2l20", scope: !1833, file: !265, line: 757, type: !59)
!1835 = !DILocalVariable(name: "c", scope: !1836, file: !265, line: 761, type: !1635)
!1836 = distinct !DILexicalBlock(scope: !1837, file: !265, line: 760, column: 43)
!1837 = distinct !DILexicalBlock(scope: !1824, file: !265, line: 760, column: 5)
!1838 = !DILocation(line: 0, scope: !1824)
!1839 = !DILocation(line: 752, column: 5, scope: !1824)
!1840 = !DILocation(line: 0, scope: !1830)
!1841 = !DILocation(line: 753, column: 87, scope: !1830, atomGroup: 3, atomRank: 2)
!1842 = !DILocation(line: 753, column: 110, scope: !1830, atomGroup: 1, atomRank: 2)
!1843 = !DILocation(line: 753, column: 16, scope: !1824, atomGroup: 1, atomRank: 2)
!1844 = !DILocation(line: 753, column: 14, scope: !1824, atomGroup: 1, atomRank: 1)
!1845 = !DILocation(line: 754, column: 5, scope: !1824)
!1846 = !DILocation(line: 755, column: 23, scope: !1824, atomGroup: 4, atomRank: 2)
!1847 = !DILocation(line: 755, column: 5, scope: !1824)
!1848 = !DILocation(line: 755, column: 15, scope: !1824)
!1849 = !DILocation(line: 755, column: 21, scope: !1824, atomGroup: 4, atomRank: 1)
!1850 = !DILocation(line: 756, column: 12, scope: !1824)
!1851 = !DILocation(line: 756, column: 22, scope: !1824)
!1852 = !DILocation(line: 756, column: 28, scope: !1824, atomGroup: 5, atomRank: 3)
!1853 = !DILocation(line: 0, scope: !1833)
!1854 = !DILocation(line: 757, column: 79, scope: !1833, atomGroup: 8, atomRank: 2)
!1855 = !DILocation(line: 757, column: 102, scope: !1833, atomGroup: 6, atomRank: 2)
!1856 = !DILocation(line: 757, column: 23, scope: !1824, atomGroup: 6, atomRank: 2)
!1857 = !DILocation(line: 757, column: 5, scope: !1824)
!1858 = !DILocation(line: 757, column: 15, scope: !1824)
!1859 = !DILocation(line: 757, column: 21, scope: !1824, atomGroup: 6, atomRank: 1)
!1860 = !DILocation(line: 758, column: 12, scope: !1824)
!1861 = !DILocation(line: 758, column: 22, scope: !1824)
!1862 = !DILocation(line: 758, column: 5, scope: !1824)
!1863 = !DILocation(line: 759, column: 52, scope: !1824)
!1864 = !DILocation(line: 759, column: 62, scope: !1824)
!1865 = !DILocation(line: 759, column: 22, scope: !1824, atomGroup: 9, atomRank: 3)
!1866 = !DILocation(line: 759, column: 22, scope: !1824, atomGroup: 9, atomRank: 2)
!1867 = !DILocation(line: 759, column: 5, scope: !1824)
!1868 = !DILocation(line: 759, column: 20, scope: !1824, atomGroup: 9, atomRank: 1)
!1869 = !DILocation(line: 760, column: 21, scope: !1837)
!1870 = !DILocation(line: 760, column: 31, scope: !1837)
!1871 = !DILocation(line: 760, column: 19, scope: !1837, atomGroup: 108, atomRank: 1)
!1872 = !DILocation(line: 760, column: 5, scope: !1824, atomGroup: 109, atomRank: 1)
!1873 = !DILocation(line: 761, column: 54, scope: !1836)
!1874 = !DILocation(line: 761, column: 44, scope: !1836, atomGroup: 13, atomRank: 2)
!1875 = !DILocation(line: 0, scope: !1836)
!1876 = !DILocation(line: 763, column: 49, scope: !1836)
!1877 = !DILocation(line: 763, column: 39, scope: !1836)
!1878 = !DILocation(line: 763, column: 70, scope: !1836)
!1879 = !DILocation(line: 763, column: 19, scope: !1836, atomGroup: 14, atomRank: 3)
!1880 = !DILocation(line: 763, column: 19, scope: !1836, atomGroup: 14, atomRank: 2)
!1881 = !DILocation(line: 763, column: 17, scope: !1836, atomGroup: 14, atomRank: 1)
!1882 = !DILocation(line: 760, column: 39, scope: !1837, atomGroup: 15, atomRank: 2)
!1883 = !DILocation(line: 760, column: 19, scope: !1837, atomGroup: 11, atomRank: 1)
!1884 = !DILocation(line: 760, column: 5, scope: !1824, atomGroup: 12, atomRank: 1)
!1885 = distinct !{!1885, !1886, !1887}
!1886 = !DILocation(line: 760, column: 5, scope: !1824)
!1887 = !DILocation(line: 764, column: 5, scope: !1824)
!1888 = !DILocation(line: 765, column: 1, scope: !1824, atomGroup: 17, atomRank: 1)
!1889 = !DISubprogram(name: "BtlPool_SetCurrent", scope: !265, file: !265, line: 59, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1890 = distinct !DISubprogram(name: "EftCharRoot_Term", scope: !265, file: !265, line: 768, type: !585, scopeLine: 768, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1891, keyInstructions: true)
!1891 = !{!1892, !1893, !1895, !1896, !1905, !1906}
!1892 = !DILocalVariable(name: "task", arg: 1, scope: !1890, file: !265, line: 768, type: !549)
!1893 = !DILocalVariable(name: "__r2l21", scope: !1894, file: !265, line: 770, type: !1635)
!1894 = distinct !DILexicalBlock(scope: !1890, file: !265, line: 770, column: 6)
!1895 = !DILocalVariable(name: "__r2l22", scope: !1894, file: !265, line: 770, type: !59)
!1896 = !DILocalVariable(name: "__r2l23", scope: !1897, file: !265, line: 771, type: !1898)
!1897 = distinct !DILexicalBlock(scope: !1890, file: !265, line: 771, column: 6)
!1898 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1899, size: 32)
!1899 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftCharRoot", file: !5, line: 231, baseType: !1900)
!1900 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftCharRoot", file: !5, line: 227, size: 96, elements: !1901)
!1901 = !{!1902, !1903, !1904}
!1902 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !1900, file: !5, line: 228, baseType: !99, size: 32)
!1903 = !DIDerivedType(tag: DW_TAG_member, name: "chars", scope: !1900, file: !5, line: 229, baseType: !1635, size: 32, offset: 32)
!1904 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1900, file: !5, line: 230, baseType: !59, size: 32, offset: 64)
!1905 = !DILocalVariable(name: "__r2l24", scope: !1897, file: !265, line: 771, type: !59)
!1906 = !DILocalVariable(name: "k", scope: !1907, file: !265, line: 778, type: !59)
!1907 = distinct !DILexicalBlock(scope: !1890, file: !265, line: 777, column: 5)
!1908 = !DILocation(line: 0, scope: !1890)
!1909 = !DILocation(line: 769, column: 5, scope: !1890)
!1910 = !DILocation(line: 770, column: 31, scope: !1894)
!1911 = !DILocation(line: 770, column: 41, scope: !1894)
!1912 = !DILocation(line: 770, column: 41, scope: !1894, atomGroup: 1, atomRank: 2)
!1913 = !DILocation(line: 0, scope: !1894)
!1914 = !DILocation(line: 770, column: 72, scope: !1894, atomGroup: 2, atomRank: 2)
!1915 = !DILocation(line: 770, column: 117, scope: !1894)
!1916 = !DILocation(line: 770, column: 95, scope: !1894)
!1917 = !DILocation(line: 771, column: 31, scope: !1897, atomGroup: 3, atomRank: 2)
!1918 = !DILocation(line: 0, scope: !1897)
!1919 = !DILocation(line: 771, column: 65, scope: !1897, atomGroup: 4, atomRank: 2)
!1920 = !DILocation(line: 771, column: 110, scope: !1897)
!1921 = !DILocation(line: 771, column: 88, scope: !1897)
!1922 = !DILocation(line: 772, column: 14, scope: !1890, atomGroup: 5, atomRank: 1)
!1923 = !DILocation(line: 773, column: 5, scope: !1890)
!1924 = !DILocation(line: 774, column: 5, scope: !1890)
!1925 = !DILocation(line: 775, column: 5, scope: !1890)
!1926 = !DILocation(line: 0, scope: !1907)
!1927 = !DILocation(line: 781, column: 13, scope: !1928)
!1928 = distinct !DILexicalBlock(scope: !1929, file: !265, line: 780, column: 34)
!1929 = distinct !DILexicalBlock(scope: !1907, file: !265, line: 780, column: 9)
!1930 = !DILocation(line: 785, column: 1, scope: !1890, atomGroup: 11, atomRank: 1)
!1931 = !DISubprogram(name: "BtlPool_Reset", scope: !265, file: !265, line: 60, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1932 = distinct !DISubprogram(name: "EftCharRoot_Update", scope: !265, file: !265, line: 788, type: !585, scopeLine: 788, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1933, keyInstructions: true)
!1933 = !{!1934}
!1934 = !DILocalVariable(name: "task", arg: 1, scope: !1932, file: !265, line: 788, type: !549)
!1935 = !DILocation(line: 0, scope: !1932)
!1936 = !DILocation(line: 789, column: 1, scope: !1932, atomGroup: 1, atomRank: 1)
!1937 = distinct !DISubprogram(name: "EftChar_Init", scope: !265, file: !265, line: 793, type: !1425, scopeLine: 793, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1938, keyInstructions: true)
!1938 = !{!1939, !1940, !1941, !1942, !1943, !1944}
!1939 = !DILocalVariable(name: "task", arg: 1, scope: !1937, file: !265, line: 793, type: !549)
!1940 = !DILocalVariable(name: "chr", arg: 2, scope: !1937, file: !265, line: 793, type: !59)
!1941 = !DILocalVariable(name: "c", scope: !1937, file: !265, line: 794, type: !1635)
!1942 = !DILocalVariable(name: "kind", scope: !1937, file: !265, line: 795, type: !59)
!1943 = !DILocalVariable(name: "on", scope: !1937, file: !265, line: 796, type: !59)
!1944 = !DILocalVariable(name: "mode", scope: !1937, file: !265, line: 797, type: !59)
!1945 = distinct !DIAssignID()
!1946 = !DILocation(line: 0, scope: !1937)
!1947 = !DILocalVariable(name: "chr", arg: 1, scope: !1948, file: !265, line: 849, type: !59)
!1948 = distinct !DISubprogram(name: "EftChar_SetPool", scope: !265, file: !265, line: 849, type: !609, scopeLine: 849, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1949, keyInstructions: true)
!1949 = !{!1947}
!1950 = !DILocation(line: 0, scope: !1948, inlinedAt: !1951)
!1951 = distinct !DILocation(line: 799, column: 5, scope: !1937)
!1952 = !DILocation(line: 850, column: 31, scope: !1948, inlinedAt: !1951, atomGroup: 1, atomRank: 2)
!1953 = !DILocation(line: 850, column: 25, scope: !1948, inlinedAt: !1951, atomGroup: 1, atomRank: 1)
!1954 = !DILocation(line: 850, column: 5, scope: !1948, inlinedAt: !1951)
!1955 = !DILocation(line: 800, column: 18, scope: !1937, atomGroup: 1, atomRank: 2)
!1956 = !DILocation(line: 800, column: 11, scope: !1937)
!1957 = !DILocation(line: 800, column: 16, scope: !1937, atomGroup: 1, atomRank: 1)
!1958 = !DILocation(line: 801, column: 10, scope: !1937)
!1959 = !DILocation(line: 801, column: 20, scope: !1937)
!1960 = !DILocation(line: 801, column: 10, scope: !1937, atomGroup: 2, atomRank: 2)
!1961 = !DILocation(line: 802, column: 15, scope: !1937, atomGroup: 3, atomRank: 3)
!1962 = !DILocation(line: 802, column: 15, scope: !1937, atomGroup: 3, atomRank: 2)
!1963 = !DILocation(line: 802, column: 8, scope: !1937)
!1964 = !DILocation(line: 802, column: 13, scope: !1937, atomGroup: 3, atomRank: 1)
!1965 = !DILocation(line: 803, column: 5, scope: !1937, atomGroup: 152, atomRank: 1)
!1966 = !DILocation(line: 805, column: 18, scope: !1967, atomGroup: 8, atomRank: 2)
!1967 = distinct !DILexicalBlock(scope: !1968, file: !265, line: 805, column: 13)
!1968 = distinct !DILexicalBlock(scope: !1969, file: !265, line: 803, column: 39)
!1969 = distinct !DILexicalBlock(scope: !1937, file: !265, line: 803, column: 5)
!1970 = !DILocation(line: 805, column: 18, scope: !1967, atomGroup: 8, atomRank: 1)
!1971 = !DILocation(line: 807, column: 25, scope: !1972, atomGroup: 10, atomRank: 2)
!1972 = distinct !DILexicalBlock(scope: !1967, file: !265, line: 807, column: 20)
!1973 = !DILocation(line: 807, column: 25, scope: !1972, atomGroup: 10, atomRank: 1)
!1974 = !DILocation(line: 810, column: 18, scope: !1975, atomGroup: 12, atomRank: 2)
!1975 = distinct !DILexicalBlock(scope: !1972, file: !265, line: 809, column: 16)
!1976 = !DILocation(line: 0, scope: !1967)
!1977 = !DILocation(line: 823, column: 13, scope: !1978, atomGroup: 24, atomRank: 2)
!1978 = distinct !DILexicalBlock(scope: !1968, file: !265, line: 823, column: 13)
!1979 = !DILocation(line: 812, column: 13, scope: !1980)
!1980 = distinct !DILexicalBlock(scope: !1968, file: !265, line: 812, column: 13)
!1981 = !DILocation(line: 812, column: 13, scope: !1980, atomGroup: 13, atomRank: 2)
!1982 = !DILocation(line: 812, column: 45, scope: !1980, atomGroup: 13, atomRank: 1)
!1983 = !DILocation(line: 816, column: 13, scope: !1984)
!1984 = distinct !DILexicalBlock(scope: !1968, file: !265, line: 816, column: 13)
!1985 = !DILocation(line: 816, column: 13, scope: !1984, atomGroup: 17, atomRank: 2)
!1986 = !DILocation(line: 816, column: 45, scope: !1984, atomGroup: 17, atomRank: 1)
!1987 = !DILocation(line: 820, column: 13, scope: !1988)
!1988 = distinct !DILexicalBlock(scope: !1968, file: !265, line: 820, column: 13)
!1989 = !DILocation(line: 820, column: 13, scope: !1988, atomGroup: 21, atomRank: 2)
!1990 = !DILocation(line: 820, column: 45, scope: !1988, atomGroup: 21, atomRank: 1)
!1991 = !DILocation(line: 823, column: 13, scope: !1978, atomGroup: 24, atomRank: 1)
!1992 = !DILocalVariable(name: "arg", scope: !1993, file: !265, line: 860, type: !2000)
!1993 = distinct !DISubprogram(name: "EftChar_CreateKind", scope: !265, file: !265, line: 859, type: !1146, scopeLine: 859, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1994, keyInstructions: true)
!1994 = !{!1995, !1996, !1997, !1992, !1998, !1999}
!1995 = !DILocalVariable(name: "chr", arg: 1, scope: !1993, file: !265, line: 859, type: !59)
!1996 = !DILocalVariable(name: "kind", arg: 2, scope: !1993, file: !265, line: 859, type: !59)
!1997 = !DILocalVariable(name: "mode", arg: 3, scope: !1993, file: !265, line: 859, type: !59)
!1998 = !DILocalVariable(name: "c", scope: !1993, file: !265, line: 861, type: !1635)
!1999 = !DILocalVariable(name: "cls", scope: !1993, file: !265, line: 862, type: !99)
!2000 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 64, elements: !181)
!2001 = !DILocation(line: 0, scope: !1993, inlinedAt: !2002)
!2002 = distinct !DILocation(line: 824, column: 13, scope: !2003)
!2003 = distinct !DILexicalBlock(scope: !1978, file: !265, line: 823, column: 17)
!2004 = !DILocation(line: 860, column: 5, scope: !1993, inlinedAt: !2002)
!2005 = !DILocation(line: 861, column: 40, scope: !1993, inlinedAt: !2002)
!2006 = !DILocation(line: 861, column: 50, scope: !1993, inlinedAt: !2002)
!2007 = !DILocation(line: 864, column: 14, scope: !2008, inlinedAt: !2002, atomGroup: 3, atomRank: 1)
!2008 = distinct !DILexicalBlock(scope: !1993, file: !265, line: 864, column: 9)
!2009 = !DILocation(line: 865, column: 18, scope: !2010, inlinedAt: !2002, atomGroup: 4, atomRank: 2)
!2010 = distinct !DILexicalBlock(scope: !2011, file: !265, line: 865, column: 13)
!2011 = distinct !DILexicalBlock(scope: !2008, file: !265, line: 864, column: 20)
!2012 = !DILocation(line: 865, column: 18, scope: !2010, inlinedAt: !2002, atomGroup: 4, atomRank: 1)
!2013 = !DILocation(line: 868, column: 18, scope: !2014, inlinedAt: !2002, atomGroup: 6, atomRank: 1)
!2014 = distinct !DILexicalBlock(scope: !2011, file: !265, line: 868, column: 13)
!2015 = !DILocation(line: 872, column: 15, scope: !2016, inlinedAt: !2002)
!2016 = distinct !DILexicalBlock(scope: !2008, file: !265, line: 871, column: 12)
!2017 = !DILocation(line: 872, column: 15, scope: !2016, inlinedAt: !2002, atomGroup: 8, atomRank: 2)
!2018 = !DILocation(line: 0, scope: !2008, inlinedAt: !2002)
!2019 = !DILocation(line: 861, column: 40, scope: !1993, inlinedAt: !2002, atomGroup: 1, atomRank: 2)
!2020 = !DILocation(line: 874, column: 8, scope: !1993, inlinedAt: !2002)
!2021 = !DILocation(line: 874, column: 5, scope: !1993, inlinedAt: !2002)
!2022 = !DILocation(line: 874, column: 20, scope: !1993, inlinedAt: !2002, atomGroup: 9, atomRank: 1)
!2023 = !DILocation(line: 875, column: 12, scope: !1993, inlinedAt: !2002, atomGroup: 10, atomRank: 1)
!2024 = distinct !DIAssignID()
!2025 = !DILocation(line: 876, column: 12, scope: !1993, inlinedAt: !2002, atomGroup: 11, atomRank: 1)
!2026 = distinct !DIAssignID()
!2027 = !DILocation(line: 877, column: 28, scope: !1993, inlinedAt: !2002)
!2028 = !DILocation(line: 877, column: 25, scope: !1993, inlinedAt: !2002)
!2029 = !DILocation(line: 877, column: 34, scope: !1993, inlinedAt: !2002)
!2030 = !DILocation(line: 877, column: 5, scope: !1993, inlinedAt: !2002)
!2031 = !DILocation(line: 878, column: 1, scope: !1993, inlinedAt: !2002)
!2032 = !DILocation(line: 825, column: 9, scope: !2003)
!2033 = !DILocation(line: 803, column: 35, scope: !1969, atomGroup: 25, atomRank: 2)
!2034 = !DILocation(line: 803, column: 25, scope: !1969, atomGroup: 5, atomRank: 1)
!2035 = !DILocation(line: 803, column: 5, scope: !1937, atomGroup: 6, atomRank: 1)
!2036 = distinct !{!2036, !2037, !2038}
!2037 = !DILocation(line: 803, column: 5, scope: !1937)
!2038 = !DILocation(line: 826, column: 5, scope: !1937)
!2039 = !DILocation(line: 827, column: 1, scope: !1937, atomGroup: 27, atomRank: 1)
!2040 = !DILocation(line: 0, scope: !1948)
!2041 = !DILocation(line: 850, column: 31, scope: !1948, atomGroup: 1, atomRank: 2)
!2042 = !DILocation(line: 850, column: 25, scope: !1948, atomGroup: 1, atomRank: 1)
!2043 = !DILocation(line: 850, column: 5, scope: !1948)
!2044 = !DILocation(line: 851, column: 1, scope: !1948, atomGroup: 3, atomRank: 1)
!2045 = !DISubprogram(name: "BtlScene_TestCharPackBit", scope: !265, file: !265, line: 66, type: !1040, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2046 = !DISubprogram(name: "BtlCharApi_HasKiBlastType2", scope: !265, file: !265, line: 86, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2047 = !DISubprogram(name: "BtlCharApi_HasKiBlastType3", scope: !265, file: !265, line: 87, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2048 = distinct !DIAssignID()
!2049 = !DILocation(line: 0, scope: !1993)
!2050 = !DILocation(line: 860, column: 5, scope: !1993)
!2051 = !DILocation(line: 861, column: 40, scope: !1993)
!2052 = !DILocation(line: 861, column: 50, scope: !1993)
!2053 = !DILocation(line: 864, column: 14, scope: !2008, atomGroup: 3, atomRank: 2)
!2054 = !DILocation(line: 864, column: 14, scope: !2008, atomGroup: 3, atomRank: 1)
!2055 = !DILocation(line: 865, column: 18, scope: !2010)
!2056 = !DILocation(line: 865, column: 18, scope: !2010, atomGroup: 4, atomRank: 2)
!2057 = !DILocation(line: 865, column: 18, scope: !2010, atomGroup: 4, atomRank: 1)
!2058 = !DILocation(line: 868, column: 18, scope: !2014)
!2059 = !DILocation(line: 868, column: 18, scope: !2014, atomGroup: 6, atomRank: 2)
!2060 = !DILocation(line: 868, column: 18, scope: !2014, atomGroup: 6, atomRank: 1)
!2061 = !DILocation(line: 872, column: 15, scope: !2016)
!2062 = !DILocation(line: 872, column: 15, scope: !2016, atomGroup: 8, atomRank: 2)
!2063 = !DILocation(line: 0, scope: !2008)
!2064 = !DILocation(line: 861, column: 40, scope: !1993, atomGroup: 1, atomRank: 2)
!2065 = !DILocation(line: 874, column: 8, scope: !1993)
!2066 = !DILocation(line: 874, column: 5, scope: !1993)
!2067 = !DILocation(line: 874, column: 20, scope: !1993, atomGroup: 9, atomRank: 1)
!2068 = !DILocation(line: 875, column: 12, scope: !1993, atomGroup: 10, atomRank: 1)
!2069 = distinct !DIAssignID()
!2070 = !DILocation(line: 876, column: 5, scope: !1993)
!2071 = !DILocation(line: 876, column: 12, scope: !1993, atomGroup: 11, atomRank: 1)
!2072 = distinct !DIAssignID()
!2073 = !DILocation(line: 877, column: 28, scope: !1993)
!2074 = !DILocation(line: 877, column: 25, scope: !1993)
!2075 = !DILocation(line: 877, column: 34, scope: !1993)
!2076 = !DILocation(line: 877, column: 5, scope: !1993)
!2077 = !DILocation(line: 878, column: 1, scope: !1993)
!2078 = !DILocation(line: 878, column: 1, scope: !1993, atomGroup: 12, atomRank: 1)
!2079 = distinct !DISubprogram(name: "EftChar_Term", scope: !265, file: !265, line: 830, type: !585, scopeLine: 830, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2080, keyInstructions: true)
!2080 = !{!2081, !2082, !2083, !2084}
!2081 = !DILocalVariable(name: "task", arg: 1, scope: !2079, file: !265, line: 830, type: !549)
!2082 = !DILocalVariable(name: "chr", scope: !2079, file: !265, line: 831, type: !59)
!2083 = !DILocalVariable(name: "i", scope: !2079, file: !265, line: 832, type: !59)
!2084 = !DILocalVariable(name: "c", scope: !2085, file: !265, line: 835, type: !1635)
!2085 = distinct !DILexicalBlock(scope: !2086, file: !265, line: 834, column: 24)
!2086 = distinct !DILexicalBlock(scope: !2079, file: !265, line: 834, column: 9)
!2087 = !DILocation(line: 0, scope: !2079)
!2088 = !DILocation(line: 831, column: 21, scope: !2079)
!2089 = !DILocation(line: 831, column: 21, scope: !2079, atomGroup: 1, atomRank: 3)
!2090 = !DILocation(line: 834, column: 9, scope: !2086)
!2091 = !DILocation(line: 834, column: 18, scope: !2086, atomGroup: 2, atomRank: 2)
!2092 = !DILocation(line: 834, column: 18, scope: !2086, atomGroup: 2, atomRank: 1)
!2093 = !DILocation(line: 831, column: 15, scope: !2079, atomGroup: 1, atomRank: 2)
!2094 = !DILocation(line: 835, column: 54, scope: !2085)
!2095 = !DILocation(line: 835, column: 44, scope: !2085, atomGroup: 3, atomRank: 2)
!2096 = !DILocation(line: 0, scope: !2085)
!2097 = !DILocation(line: 838, column: 13, scope: !2098)
!2098 = distinct !DILexicalBlock(scope: !2099, file: !265, line: 837, column: 39)
!2099 = distinct !DILexicalBlock(scope: !2085, file: !265, line: 837, column: 9)
!2100 = !DILocation(line: 838, column: 25, scope: !2098, atomGroup: 7, atomRank: 1)
!2101 = !DILocation(line: 838, column: 25, scope: !2098, atomGroup: 155, atomRank: 1)
!2102 = !DILocation(line: 838, column: 25, scope: !2098, atomGroup: 159, atomRank: 1)
!2103 = !DILocation(line: 838, column: 25, scope: !2098, atomGroup: 163, atomRank: 1)
!2104 = !DILocation(line: 838, column: 25, scope: !2098, atomGroup: 167, atomRank: 1)
!2105 = !DILocation(line: 838, column: 25, scope: !2098, atomGroup: 171, atomRank: 1)
!2106 = !DILocation(line: 838, column: 25, scope: !2098, atomGroup: 175, atomRank: 1)
!2107 = !DILocation(line: 838, column: 25, scope: !2098, atomGroup: 179, atomRank: 1)
!2108 = !DILocation(line: 838, column: 25, scope: !2098, atomGroup: 183, atomRank: 1)
!2109 = !DILocation(line: 838, column: 25, scope: !2098, atomGroup: 187, atomRank: 1)
!2110 = !DILocalVariable(name: "chr", arg: 1, scope: !2111, file: !265, line: 854, type: !59)
!2111 = distinct !DISubprogram(name: "EftChar_ResetPool", scope: !265, file: !265, line: 854, type: !609, scopeLine: 854, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2112, keyInstructions: true)
!2112 = !{!2110}
!2113 = !DILocation(line: 0, scope: !2111, inlinedAt: !2114)
!2114 = distinct !DILocation(line: 841, column: 5, scope: !2079)
!2115 = !DILocation(line: 855, column: 26, scope: !2111, inlinedAt: !2114, atomGroup: 1, atomRank: 2)
!2116 = !DILocation(line: 855, column: 20, scope: !2111, inlinedAt: !2114, atomGroup: 1, atomRank: 1)
!2117 = !DILocation(line: 855, column: 5, scope: !2111, inlinedAt: !2114)
!2118 = !DILocation(line: 842, column: 1, scope: !2079, atomGroup: 10, atomRank: 1)
!2119 = !DILocation(line: 0, scope: !2111)
!2120 = !DILocation(line: 855, column: 26, scope: !2111, atomGroup: 1, atomRank: 2)
!2121 = !DILocation(line: 855, column: 20, scope: !2111, atomGroup: 1, atomRank: 1)
!2122 = !DILocation(line: 855, column: 5, scope: !2111)
!2123 = !DILocation(line: 856, column: 1, scope: !2111, atomGroup: 3, atomRank: 1)
!2124 = distinct !DISubprogram(name: "EftChar_Update", scope: !265, file: !265, line: 845, type: !585, scopeLine: 845, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2125, keyInstructions: true)
!2125 = !{!2126}
!2126 = !DILocalVariable(name: "task", arg: 1, scope: !2124, file: !265, line: 845, type: !549)
!2127 = !DILocation(line: 0, scope: !2124)
!2128 = !DILocation(line: 846, column: 1, scope: !2124, atomGroup: 1, atomRank: 1)
!2129 = distinct !DISubprogram(name: "EftChar_Kill", scope: !265, file: !265, line: 882, type: !609, scopeLine: 882, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2130, keyInstructions: true)
!2130 = !{!2131, !2132}
!2131 = !DILocalVariable(name: "chr", arg: 1, scope: !2129, file: !265, line: 882, type: !59)
!2132 = !DILocalVariable(name: "c", scope: !2129, file: !265, line: 883, type: !1635)
!2133 = !DILocation(line: 0, scope: !2129)
!2134 = !DILocation(line: 883, column: 40, scope: !2129)
!2135 = !DILocation(line: 883, column: 50, scope: !2129)
!2136 = !DILocation(line: 883, column: 40, scope: !2129, atomGroup: 1, atomRank: 2)
!2137 = !DILocation(line: 885, column: 12, scope: !2138)
!2138 = distinct !DILexicalBlock(scope: !2129, file: !265, line: 885, column: 9)
!2139 = !DILocation(line: 885, column: 17, scope: !2138, atomGroup: 2, atomRank: 2)
!2140 = !DILocation(line: 885, column: 17, scope: !2138, atomGroup: 2, atomRank: 1)
!2141 = !DILocation(line: 886, column: 30, scope: !2142, atomGroup: 3, atomRank: 2)
!2142 = distinct !DILexicalBlock(scope: !2138, file: !265, line: 885, column: 23)
!2143 = !DILocation(line: 886, column: 25, scope: !2142, atomGroup: 3, atomRank: 1)
!2144 = !DILocation(line: 886, column: 9, scope: !2142)
!2145 = !DILocation(line: 0, scope: !1948, inlinedAt: !2146)
!2146 = distinct !DILocation(line: 887, column: 9, scope: !2142)
!2147 = !DILocation(line: 850, column: 25, scope: !1948, inlinedAt: !2146, atomGroup: 1, atomRank: 1)
!2148 = !DILocation(line: 850, column: 5, scope: !1948, inlinedAt: !2146)
!2149 = !DILocation(line: 888, column: 25, scope: !2142)
!2150 = !DILocation(line: 888, column: 22, scope: !2142)
!2151 = !DILocation(line: 888, column: 9, scope: !2142)
!2152 = !DILocation(line: 889, column: 17, scope: !2142, atomGroup: 5, atomRank: 1)
!2153 = !DILocation(line: 890, column: 5, scope: !2142)
!2154 = !DILocation(line: 891, column: 1, scope: !2129, atomGroup: 6, atomRank: 1)
!2155 = !DISubprogram(name: "BtlScene_Reset", scope: !265, file: !265, line: 70, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2156 = !DISubprogram(name: "BtlTask_Kill", scope: !265, file: !265, line: 73, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2157 = distinct !DISubprogram(name: "EftChar_Create", scope: !265, file: !265, line: 894, type: !609, scopeLine: 894, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2158, keyInstructions: true)
!2158 = !{!2159, !2160}
!2159 = !DILocalVariable(name: "chr", arg: 1, scope: !2157, file: !265, line: 894, type: !59)
!2160 = !DILocalVariable(name: "c", scope: !2157, file: !265, line: 895, type: !1635)
!2161 = !DILocation(line: 0, scope: !2157)
!2162 = !DILocation(line: 895, column: 40, scope: !2157)
!2163 = !DILocation(line: 895, column: 50, scope: !2157)
!2164 = !DILocation(line: 895, column: 40, scope: !2157, atomGroup: 1, atomRank: 2)
!2165 = !DILocation(line: 897, column: 12, scope: !2166)
!2166 = distinct !DILexicalBlock(scope: !2157, file: !265, line: 897, column: 9)
!2167 = !DILocation(line: 897, column: 17, scope: !2166, atomGroup: 2, atomRank: 2)
!2168 = !DILocation(line: 897, column: 17, scope: !2166, atomGroup: 2, atomRank: 1)
!2169 = !DILocation(line: 898, column: 49, scope: !2170)
!2170 = distinct !DILexicalBlock(scope: !2166, file: !265, line: 897, column: 23)
!2171 = !DILocation(line: 898, column: 39, scope: !2170)
!2172 = !DILocation(line: 898, column: 70, scope: !2170)
!2173 = !DILocation(line: 898, column: 19, scope: !2170, atomGroup: 3, atomRank: 3)
!2174 = !DILocation(line: 898, column: 19, scope: !2170, atomGroup: 3, atomRank: 2)
!2175 = !DILocation(line: 898, column: 17, scope: !2170, atomGroup: 3, atomRank: 1)
!2176 = !DILocation(line: 899, column: 5, scope: !2170)
!2177 = !DILocation(line: 900, column: 1, scope: !2157, atomGroup: 4, atomRank: 1)
!2178 = distinct !DISubprogram(name: "EftCharNull_Start", scope: !265, file: !265, line: 921, type: !1798, scopeLine: 921, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2179, keyInstructions: true)
!2179 = !{!2180, !2181}
!2180 = !DILocalVariable(name: "chr", arg: 1, scope: !2178, file: !265, line: 921, type: !59)
!2181 = !DILocalVariable(name: "list", scope: !2178, file: !265, line: 922, type: !99)
!2182 = !DILocation(line: 0, scope: !2178)
!2183 = !DILocation(line: 0, scope: !1736, inlinedAt: !2184)
!2184 = distinct !DILocation(line: 922, column: 34, scope: !2178)
!2185 = !DILocation(line: 911, column: 40, scope: !1736, inlinedAt: !2184)
!2186 = !DILocation(line: 911, column: 50, scope: !1736, inlinedAt: !2184)
!2187 = !DILocation(line: 911, column: 40, scope: !1736, inlinedAt: !2184, atomGroup: 1, atomRank: 2)
!2188 = !DILocation(line: 913, column: 15, scope: !1736, inlinedAt: !2184)
!2189 = !DILocation(line: 913, column: 12, scope: !1736, inlinedAt: !2184, atomGroup: 3, atomRank: 3)
!2190 = !DILocation(line: 924, column: 14, scope: !2191, atomGroup: 2, atomRank: 2)
!2191 = distinct !DILexicalBlock(scope: !2178, file: !265, line: 924, column: 9)
!2192 = !DILocation(line: 924, column: 14, scope: !2191, atomGroup: 2, atomRank: 1)
!2193 = !DILocation(line: 913, column: 12, scope: !1736, inlinedAt: !2184, atomGroup: 3, atomRank: 2)
!2194 = !DILocation(line: 925, column: 61, scope: !2195)
!2195 = distinct !DILexicalBlock(scope: !2191, file: !265, line: 924, column: 20)
!2196 = !DILocation(line: 925, column: 16, scope: !2195, atomGroup: 3, atomRank: 2)
!2197 = !DILocation(line: 925, column: 9, scope: !2195, atomGroup: 3, atomRank: 1)
!2198 = !DILocation(line: 927, column: 1, scope: !2178, atomGroup: 4, atomRank: 1)
!2199 = distinct !DISubprogram(name: "EftCharNullMgr_Init", scope: !265, file: !265, line: 930, type: !547, scopeLine: 930, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2200, keyInstructions: true)
!2200 = !{!2201, !2202, !2203, !2204, !2205}
!2201 = !DILocalVariable(name: "task", arg: 1, scope: !2199, file: !265, line: 930, type: !549)
!2202 = !DILocalVariable(name: "arg", arg: 2, scope: !2199, file: !265, line: 930, type: !550)
!2203 = !DILocalVariable(name: "mgr", scope: !2199, file: !265, line: 931, type: !321)
!2204 = !DILocalVariable(name: "list", scope: !2199, file: !265, line: 932, type: !99)
!2205 = !DILocalVariable(name: "__r2l25", scope: !2206, file: !265, line: 935, type: !59)
!2206 = distinct !DILexicalBlock(scope: !2199, file: !265, line: 935, column: 13)
!2207 = !DILocation(line: 0, scope: !2199)
!2208 = !DILocation(line: 931, column: 56, scope: !2199)
!2209 = !DILocation(line: 931, column: 56, scope: !2199, atomGroup: 1, atomRank: 2)
!2210 = !DILocation(line: 934, column: 10, scope: !2199, atomGroup: 2, atomRank: 1)
!2211 = !DILocation(line: 935, column: 38, scope: !2206, atomGroup: 4, atomRank: 2)
!2212 = !DILocation(line: 0, scope: !2206)
!2213 = !DILocation(line: 935, column: 61, scope: !2206, atomGroup: 3, atomRank: 2)
!2214 = !DILocation(line: 935, column: 12, scope: !2199, atomGroup: 3, atomRank: 2)
!2215 = !DILocation(line: 935, column: 10, scope: !2199, atomGroup: 3, atomRank: 1)
!2216 = !DILocation(line: 936, column: 5, scope: !2199)
!2217 = !DILocation(line: 937, column: 12, scope: !2199, atomGroup: 5, atomRank: 3)
!2218 = !DILocation(line: 938, column: 21, scope: !2199)
!2219 = !DILocation(line: 938, column: 29, scope: !2199)
!2220 = !DILocation(line: 0, scope: !1628, inlinedAt: !2221)
!2221 = distinct !DILocation(line: 938, column: 5, scope: !2199)
!2222 = !DILocation(line: 904, column: 40, scope: !1628, inlinedAt: !2221)
!2223 = !DILocation(line: 904, column: 50, scope: !1628, inlinedAt: !2221)
!2224 = !DILocation(line: 904, column: 40, scope: !1628, inlinedAt: !2221, atomGroup: 1, atomRank: 2)
!2225 = !DILocation(line: 906, column: 22, scope: !1628, inlinedAt: !2221, atomGroup: 2, atomRank: 2)
!2226 = !DILocation(line: 906, column: 8, scope: !1628, inlinedAt: !2221)
!2227 = !DILocation(line: 906, column: 5, scope: !1628, inlinedAt: !2221)
!2228 = !DILocation(line: 906, column: 20, scope: !1628, inlinedAt: !2221, atomGroup: 2, atomRank: 1)
!2229 = !DILocation(line: 939, column: 1, scope: !2199, atomGroup: 6, atomRank: 1)
!2230 = distinct !DISubprogram(name: "EftCharNullMgr_Term", scope: !265, file: !265, line: 942, type: !585, scopeLine: 942, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2231, keyInstructions: true)
!2231 = !{!2232, !2233, !2234, !2238}
!2232 = !DILocalVariable(name: "task", arg: 1, scope: !2230, file: !265, line: 942, type: !549)
!2233 = !DILocalVariable(name: "mgr", scope: !2230, file: !265, line: 943, type: !321)
!2234 = !DILocalVariable(name: "__r2l26", scope: !2235, file: !265, line: 946, type: !99)
!2235 = distinct !DILexicalBlock(scope: !2236, file: !265, line: 946, column: 10)
!2236 = distinct !DILexicalBlock(scope: !2237, file: !265, line: 945, column: 20)
!2237 = distinct !DILexicalBlock(scope: !2230, file: !265, line: 945, column: 9)
!2238 = !DILocalVariable(name: "__r2l27", scope: !2235, file: !265, line: 946, type: !59)
!2239 = !DILocation(line: 0, scope: !2230)
!2240 = !DILocation(line: 943, column: 56, scope: !2230)
!2241 = !DILocation(line: 943, column: 56, scope: !2230, atomGroup: 1, atomRank: 2)
!2242 = !DILocation(line: 945, column: 9, scope: !2237)
!2243 = !DILocation(line: 945, column: 14, scope: !2237, atomGroup: 2, atomRank: 2)
!2244 = !DILocation(line: 945, column: 14, scope: !2237, atomGroup: 2, atomRank: 1)
!2245 = !DILocation(line: 0, scope: !2235)
!2246 = !DILocation(line: 946, column: 65, scope: !2235, atomGroup: 4, atomRank: 2)
!2247 = !DILocation(line: 946, column: 110, scope: !2235)
!2248 = !DILocation(line: 946, column: 88, scope: !2235)
!2249 = !DILocation(line: 947, column: 14, scope: !2236, atomGroup: 5, atomRank: 1)
!2250 = !DILocation(line: 948, column: 5, scope: !2236)
!2251 = !DILocation(line: 949, column: 1, scope: !2230, atomGroup: 6, atomRank: 1)
!2252 = distinct !DISubprogram(name: "EftCharNullMgr_Update", scope: !265, file: !265, line: 952, type: !585, scopeLine: 952, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2253, keyInstructions: true)
!2253 = !{!2254}
!2254 = !DILocalVariable(name: "task", arg: 1, scope: !2252, file: !265, line: 952, type: !549)
!2255 = !DILocation(line: 0, scope: !2252)
!2256 = !DILocation(line: 953, column: 1, scope: !2252, atomGroup: 1, atomRank: 1)
!2257 = distinct !DISubprogram(name: "EftCharNull_Init", scope: !265, file: !265, line: 956, type: !1425, scopeLine: 956, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2258, keyInstructions: true)
!2258 = !{!2259, !2260, !2261}
!2259 = !DILocalVariable(name: "task", arg: 1, scope: !2257, file: !265, line: 956, type: !549)
!2260 = !DILocalVariable(name: "chr", arg: 2, scope: !2257, file: !265, line: 956, type: !59)
!2261 = !DILocalVariable(name: "w", scope: !2257, file: !265, line: 957, type: !296)
!2262 = !DILocation(line: 0, scope: !2257)
!2263 = !DILocation(line: 957, column: 36, scope: !2257)
!2264 = !DILocation(line: 957, column: 36, scope: !2257, atomGroup: 1, atomRank: 2)
!2265 = !DILocation(line: 959, column: 8, scope: !2257, atomGroup: 2, atomRank: 1)
!2266 = !DILocation(line: 960, column: 37, scope: !2257, atomGroup: 3, atomRank: 2)
!2267 = !DILocation(line: 960, column: 32, scope: !2257, atomGroup: 3, atomRank: 1)
!2268 = !DILocation(line: 960, column: 68, scope: !2257)
!2269 = !DILocation(line: 960, column: 70, scope: !2257, atomGroup: 4, atomRank: 2)
!2270 = !DILocation(line: 960, column: 52, scope: !2257, atomGroup: 4, atomRank: 1)
!2271 = !DILocation(line: 960, column: 32, scope: !2257)
!2272 = !DILocation(line: 960, column: 5, scope: !2257)
!2273 = !DILocation(line: 961, column: 1, scope: !2257, atomGroup: 5, atomRank: 1)
!2274 = distinct !DISubprogram(name: "EftCharNull_Term", scope: !265, file: !265, line: 964, type: !585, scopeLine: 964, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2275, keyInstructions: true)
!2275 = !{!2276}
!2276 = !DILocalVariable(name: "task", arg: 1, scope: !2274, file: !265, line: 964, type: !549)
!2277 = !DILocation(line: 0, scope: !2274)
!2278 = !DILocation(line: 965, column: 1, scope: !2274, atomGroup: 1, atomRank: 1)
!2279 = distinct !DISubprogram(name: "EftCharNull_Reset", scope: !265, file: !265, line: 968, type: !585, scopeLine: 968, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2280, keyInstructions: true)
!2280 = !{!2281}
!2281 = !DILocalVariable(name: "task", arg: 1, scope: !2279, file: !265, line: 968, type: !549)
!2282 = !DILocation(line: 0, scope: !2279)
!2283 = !DILocation(line: 969, column: 5, scope: !2279)
!2284 = !DILocation(line: 970, column: 1, scope: !2279, atomGroup: 1, atomRank: 1)
!2285 = distinct !DISubprogram(name: "EftCharNull_Update", scope: !265, file: !265, line: 973, type: !585, scopeLine: 973, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2286, keyInstructions: true)
!2286 = !{!2287}
!2287 = !DILocalVariable(name: "task", arg: 1, scope: !2285, file: !265, line: 973, type: !549)
!2288 = !DILocation(line: 0, scope: !2285)
!2289 = !DILocation(line: 974, column: 5, scope: !2285)
!2290 = !DILocation(line: 975, column: 1, scope: !2285, atomGroup: 1, atomRank: 1)
!2291 = distinct !DISubprogram(name: "EftCharNull_PostUpdate", scope: !265, file: !265, line: 978, type: !585, scopeLine: 978, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2292, keyInstructions: true)
!2292 = !{!2293}
!2293 = !DILocalVariable(name: "task", arg: 1, scope: !2291, file: !265, line: 978, type: !549)
!2294 = !DILocation(line: 0, scope: !2291)
!2295 = !DILocation(line: 979, column: 1, scope: !2291, atomGroup: 1, atomRank: 1)
!2296 = distinct !DISubprogram(name: "EftCharNull_Draw", scope: !265, file: !265, line: 982, type: !585, scopeLine: 982, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2297, keyInstructions: true)
!2297 = !{!2298}
!2298 = !DILocalVariable(name: "task", arg: 1, scope: !2296, file: !265, line: 982, type: !549)
!2299 = !DILocation(line: 0, scope: !2296)
!2300 = !DILocation(line: 983, column: 1, scope: !2296, atomGroup: 1, atomRank: 1)
!2301 = distinct !DISubprogram(name: "EftFlash_Start", scope: !265, file: !265, line: 994, type: !2302, scopeLine: 994, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2305, keyInstructions: true)
!2302 = !DISubroutineType(types: !2303)
!2303 = !{!549, !2304}
!2304 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 64)
!2305 = !{!2306}
!2306 = !DILocalVariable(name: "arg", arg: 1, scope: !2301, file: !265, line: 994, type: !2304)
!2307 = !DILocation(line: 0, scope: !2301)
!2308 = !DILocation(line: 995, column: 10, scope: !2301)
!2309 = !DILocation(line: 995, column: 16, scope: !2301, atomGroup: 1, atomRank: 1)
!2310 = !DILocation(line: 996, column: 32, scope: !2301)
!2311 = !DILocation(line: 996, column: 43, scope: !2301)
!2312 = !DILocation(line: 996, column: 12, scope: !2301, atomGroup: 2, atomRank: 2)
!2313 = !DILocation(line: 996, column: 5, scope: !2301, atomGroup: 2, atomRank: 1)
!2314 = distinct !DISubprogram(name: "EftFlash_StartOwned", scope: !265, file: !265, line: 1000, type: !2302, scopeLine: 1000, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2315, keyInstructions: true)
!2315 = !{!2316}
!2316 = !DILocalVariable(name: "arg", arg: 1, scope: !2314, file: !265, line: 1000, type: !2304)
!2317 = !DILocation(line: 0, scope: !2314)
!2318 = !DILocation(line: 1001, column: 32, scope: !2314)
!2319 = !DILocation(line: 1001, column: 43, scope: !2314)
!2320 = !DILocation(line: 1001, column: 12, scope: !2314, atomGroup: 1, atomRank: 2)
!2321 = !DILocation(line: 1001, column: 5, scope: !2314, atomGroup: 1, atomRank: 1)
!2322 = distinct !DISubprogram(name: "EftFlash_GetPhase", scope: !265, file: !265, line: 1005, type: !2323, scopeLine: 1005, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2325, keyInstructions: true)
!2323 = !DISubroutineType(types: !2324)
!2324 = !{!59, !549}
!2325 = !{!2326}
!2326 = !DILocalVariable(name: "task", arg: 1, scope: !2322, file: !265, line: 1005, type: !549)
!2327 = !DILocation(line: 0, scope: !2322)
!2328 = !DILocation(line: 1006, column: 14, scope: !2329, atomGroup: 1, atomRank: 2)
!2329 = distinct !DILexicalBlock(scope: !2322, file: !265, line: 1006, column: 9)
!2330 = !DILocation(line: 1006, column: 14, scope: !2329, atomGroup: 1, atomRank: 1)
!2331 = !DILocation(line: 1009, column: 15, scope: !2332)
!2332 = distinct !DILexicalBlock(scope: !2322, file: !265, line: 1009, column: 9)
!2333 = !DILocation(line: 1009, column: 9, scope: !2332)
!2334 = !DILocation(line: 1009, column: 22, scope: !2332, atomGroup: 3, atomRank: 2)
!2335 = !DILocation(line: 1009, column: 22, scope: !2332, atomGroup: 3, atomRank: 1)
!2336 = !DILocation(line: 1012, column: 60, scope: !2337)
!2337 = distinct !DILexicalBlock(scope: !2322, file: !265, line: 1012, column: 9)
!2338 = !DILocation(line: 1012, column: 9, scope: !2337, atomGroup: 5, atomRank: 2)
!2339 = !DILocation(line: 1012, column: 9, scope: !2337, atomGroup: 5, atomRank: 1)
!2340 = !DILocation(line: 1015, column: 47, scope: !2322)
!2341 = !DILocation(line: 1015, column: 54, scope: !2322)
!2342 = !DILocation(line: 1015, column: 54, scope: !2322, atomGroup: 7, atomRank: 2)
!2343 = !DILocation(line: 1015, column: 5, scope: !2322, atomGroup: 7, atomRank: 1)
!2344 = !DILocation(line: 1016, column: 1, scope: !2322, atomGroup: 8, atomRank: 1)
!2345 = distinct !DISubprogram(name: "EftFlash_Update", scope: !265, file: !265, line: 1118, type: !585, scopeLine: 1118, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2346, keyInstructions: true)
!2346 = !{!2347, !2348, !2349}
!2347 = !DILocalVariable(name: "task", arg: 1, scope: !2345, file: !265, line: 1118, type: !549)
!2348 = !DILocalVariable(name: "w", scope: !2345, file: !265, line: 1119, type: !105)
!2349 = !DILocalVariable(name: "owner", scope: !2350, file: !265, line: 1149, type: !60)
!2350 = distinct !DILexicalBlock(scope: !2351, file: !265, line: 1149, column: 13)
!2351 = distinct !DILexicalBlock(scope: !2352, file: !265, line: 1147, column: 16)
!2352 = distinct !DILexicalBlock(scope: !2353, file: !265, line: 1142, column: 13)
!2353 = distinct !DILexicalBlock(scope: !2345, file: !265, line: 1127, column: 25)
!2354 = !DILocation(line: 0, scope: !2345)
!2355 = !DILocation(line: 1119, column: 41, scope: !2345)
!2356 = !DILocation(line: 1119, column: 41, scope: !2345, atomGroup: 1, atomRank: 2)
!2357 = !DILocation(line: 1121, column: 9, scope: !2358)
!2358 = distinct !DILexicalBlock(scope: !2345, file: !265, line: 1121, column: 9)
!2359 = !DILocation(line: 1121, column: 27, scope: !2358)
!2360 = !DILocation(line: 1121, column: 33, scope: !2358)
!2361 = !DILocation(line: 1121, column: 33, scope: !2358, atomGroup: 2, atomRank: 2)
!2362 = !DILocation(line: 1121, column: 33, scope: !2358, atomGroup: 2, atomRank: 1)
!2363 = !DILocation(line: 1124, column: 12, scope: !2364)
!2364 = distinct !DILexicalBlock(scope: !2345, file: !265, line: 1124, column: 9)
!2365 = !DILocation(line: 1124, column: 18, scope: !2364, atomGroup: 4, atomRank: 2)
!2366 = !DILocation(line: 1124, column: 18, scope: !2364, atomGroup: 4, atomRank: 1)
!2367 = !DILocation(line: 1127, column: 19, scope: !2345)
!2368 = !DILocation(line: 1127, column: 19, scope: !2345, atomGroup: 6, atomRank: 3)
!2369 = !DILocation(line: 1127, column: 5, scope: !2345, atomGroup: 6, atomRank: 1)
!2370 = !DILocation(line: 1129, column: 16, scope: !2353)
!2371 = !DILocation(line: 1129, column: 19, scope: !2353)
!2372 = !DILocation(line: 1129, column: 19, scope: !2353, atomGroup: 7, atomRank: 2)
!2373 = !DILocation(line: 1129, column: 19, scope: !2353, atomGroup: 7, atomRank: 1)
!2374 = !DILocation(line: 1130, column: 12, scope: !2353)
!2375 = !DILocation(line: 1130, column: 18, scope: !2353, atomGroup: 8, atomRank: 1)
!2376 = !DILocation(line: 1131, column: 34, scope: !2353)
!2377 = !DILocation(line: 1131, column: 29, scope: !2353, atomGroup: 9, atomRank: 2)
!2378 = !DILocation(line: 1131, column: 12, scope: !2353)
!2379 = !DILocation(line: 1131, column: 17, scope: !2353, atomGroup: 9, atomRank: 1)
!2380 = !DILocation(line: 1132, column: 23, scope: !2381, atomGroup: 10, atomRank: 2)
!2381 = distinct !DILexicalBlock(scope: !2353, file: !265, line: 1132, column: 13)
!2382 = !DILocation(line: 1132, column: 23, scope: !2381, atomGroup: 10, atomRank: 1)
!2383 = !DILocation(line: 1133, column: 23, scope: !2384, atomGroup: 11, atomRank: 1)
!2384 = distinct !DILexicalBlock(scope: !2381, file: !265, line: 1132, column: 34)
!2385 = !DILocation(line: 1134, column: 24, scope: !2384, atomGroup: 12, atomRank: 1)
!2386 = !DILocation(line: 1135, column: 9, scope: !2384)
!2387 = !DILocation(line: 1138, column: 12, scope: !2353)
!2388 = !DILocation(line: 1138, column: 18, scope: !2353)
!2389 = !DILocation(line: 1138, column: 18, scope: !2353, atomGroup: 14, atomRank: 2)
!2390 = !DILocation(line: 1138, column: 18, scope: !2353, atomGroup: 14, atomRank: 1)
!2391 = !DILocation(line: 1139, column: 23, scope: !2392, atomGroup: 15, atomRank: 2)
!2392 = distinct !DILexicalBlock(scope: !2353, file: !265, line: 1139, column: 13)
!2393 = !DILocation(line: 1139, column: 23, scope: !2392, atomGroup: 15, atomRank: 1)
!2394 = !DILocation(line: 1140, column: 24, scope: !2395, atomGroup: 16, atomRank: 1)
!2395 = distinct !DILexicalBlock(scope: !2392, file: !265, line: 1139, column: 31)
!2396 = !DILocation(line: 1141, column: 9, scope: !2395)
!2397 = !DILocation(line: 1142, column: 20, scope: !2352)
!2398 = !DILocation(line: 1142, column: 25, scope: !2352, atomGroup: 17, atomRank: 2)
!2399 = !DILocation(line: 0, scope: !2352)
!2400 = !DILocation(line: 1142, column: 25, scope: !2352, atomGroup: 17, atomRank: 1)
!2401 = !DILocation(line: 1143, column: 28, scope: !2402)
!2402 = distinct !DILexicalBlock(scope: !2403, file: !265, line: 1143, column: 17)
!2403 = distinct !DILexicalBlock(scope: !2352, file: !265, line: 1142, column: 31)
!2404 = !DILocation(line: 1143, column: 38, scope: !2402, atomGroup: 18, atomRank: 2)
!2405 = !DILocation(line: 1143, column: 38, scope: !2402, atomGroup: 18, atomRank: 1)
!2406 = !DILocation(line: 1144, column: 28, scope: !2407, atomGroup: 19, atomRank: 1)
!2407 = distinct !DILexicalBlock(scope: !2402, file: !265, line: 1143, column: 44)
!2408 = !DILocation(line: 1145, column: 17, scope: !2407, atomGroup: 20, atomRank: 1)
!2409 = !DILocation(line: 1149, column: 36, scope: !2350)
!2410 = !DILocation(line: 1149, column: 41, scope: !2350)
!2411 = !DILocation(line: 1149, column: 45, scope: !2350, atomGroup: 21, atomRank: 2)
!2412 = !DILocation(line: 0, scope: !2350)
!2413 = !DILocation(line: 1150, column: 22, scope: !2414, atomGroup: 22, atomRank: 2)
!2414 = distinct !DILexicalBlock(scope: !2350, file: !265, line: 1150, column: 17)
!2415 = !DILocation(line: 1150, column: 22, scope: !2414, atomGroup: 22, atomRank: 1)
!2416 = !DILocation(line: 1152, column: 25, scope: !2417)
!2417 = distinct !DILexicalBlock(scope: !2418, file: !265, line: 1152, column: 18)
!2418 = distinct !DILexicalBlock(scope: !2414, file: !265, line: 1150, column: 26)
!2419 = !DILocation(line: 1152, column: 23, scope: !2417, atomGroup: 23, atomRank: 2)
!2420 = !DILocation(line: 1152, column: 48, scope: !2417, atomGroup: 23, atomRank: 1)
!2421 = !DILocation(line: 1152, column: 51, scope: !2417)
!2422 = !DILocation(line: 1152, column: 51, scope: !2417, atomGroup: 24, atomRank: 2)
!2423 = !DILocation(line: 1152, column: 48, scope: !2417, atomGroup: 24, atomRank: 1)
!2424 = !DILocation(line: 1161, column: 17, scope: !2425)
!2425 = distinct !DILexicalBlock(scope: !2351, file: !265, line: 1161, column: 17)
!2426 = !DILocation(line: 1161, column: 28, scope: !2425)
!2427 = !DILocation(line: 1155, column: 28, scope: !2428)
!2428 = distinct !DILexicalBlock(scope: !2414, file: !265, line: 1155, column: 17)
!2429 = !DILocation(line: 1155, column: 43, scope: !2428, atomGroup: 26, atomRank: 1)
!2430 = !DILocation(line: 1161, column: 34, scope: !2425)
!2431 = !DILocation(line: 1161, column: 34, scope: !2425, atomGroup: 29, atomRank: 2)
!2432 = !DILocation(line: 1161, column: 34, scope: !2425, atomGroup: 29, atomRank: 1)
!2433 = !DILocation(line: 1162, column: 22, scope: !2434)
!2434 = distinct !DILexicalBlock(scope: !2435, file: !265, line: 1162, column: 21)
!2435 = distinct !DILexicalBlock(scope: !2425, file: !265, line: 1161, column: 39)
!2436 = !DILocation(line: 1162, column: 22, scope: !2434, atomGroup: 30, atomRank: 2)
!2437 = !DILocation(line: 1162, column: 21, scope: !2434, atomGroup: 30, atomRank: 1)
!2438 = !DILocation(line: 1166, column: 17, scope: !2439)
!2439 = distinct !DILexicalBlock(scope: !2351, file: !265, line: 1166, column: 17)
!2440 = !DILocation(line: 1166, column: 28, scope: !2439)
!2441 = !DILocation(line: 1166, column: 34, scope: !2439)
!2442 = !DILocation(line: 1166, column: 34, scope: !2439, atomGroup: 32, atomRank: 2)
!2443 = !DILocation(line: 1166, column: 34, scope: !2439, atomGroup: 32, atomRank: 1)
!2444 = !DILocation(line: 1167, column: 22, scope: !2445)
!2445 = distinct !DILexicalBlock(scope: !2446, file: !265, line: 1167, column: 21)
!2446 = distinct !DILexicalBlock(scope: !2439, file: !265, line: 1166, column: 39)
!2447 = !DILocation(line: 1167, column: 22, scope: !2445, atomGroup: 33, atomRank: 2)
!2448 = !DILocation(line: 1167, column: 21, scope: !2445, atomGroup: 33, atomRank: 1)
!2449 = !DILocation(line: 1172, column: 16, scope: !2353)
!2450 = !DILocation(line: 1172, column: 21, scope: !2353)
!2451 = !DILocation(line: 1172, column: 21, scope: !2353, atomGroup: 35, atomRank: 2)
!2452 = !DILocation(line: 1172, column: 21, scope: !2353, atomGroup: 35, atomRank: 1)
!2453 = !DILocation(line: 1173, column: 12, scope: !2353)
!2454 = !DILocation(line: 1173, column: 18, scope: !2353, atomGroup: 36, atomRank: 1)
!2455 = !DILocation(line: 1174, column: 25, scope: !2456, atomGroup: 37, atomRank: 2)
!2456 = distinct !DILexicalBlock(scope: !2353, file: !265, line: 1174, column: 13)
!2457 = !DILocation(line: 1174, column: 25, scope: !2456, atomGroup: 37, atomRank: 1)
!2458 = !DILocation(line: 1175, column: 25, scope: !2459, atomGroup: 38, atomRank: 1)
!2459 = distinct !DILexicalBlock(scope: !2456, file: !265, line: 1174, column: 36)
!2460 = !DILocation(line: 1176, column: 24, scope: !2459, atomGroup: 39, atomRank: 1)
!2461 = !DILocation(line: 1177, column: 9, scope: !2459)
!2462 = !DILocation(line: 1180, column: 16, scope: !2353)
!2463 = !DILocation(line: 1180, column: 20, scope: !2353)
!2464 = !DILocation(line: 1180, column: 20, scope: !2353, atomGroup: 41, atomRank: 2)
!2465 = !DILocation(line: 1180, column: 20, scope: !2353, atomGroup: 41, atomRank: 1)
!2466 = !DILocation(line: 1181, column: 12, scope: !2353)
!2467 = !DILocation(line: 1181, column: 18, scope: !2353, atomGroup: 42, atomRank: 1)
!2468 = !DILocation(line: 1182, column: 51, scope: !2353)
!2469 = !DILocation(line: 1182, column: 46, scope: !2353)
!2470 = !DILocation(line: 1182, column: 33, scope: !2353, atomGroup: 43, atomRank: 2)
!2471 = !DILocation(line: 1182, column: 12, scope: !2353)
!2472 = !DILocation(line: 1182, column: 17, scope: !2353, atomGroup: 43, atomRank: 1)
!2473 = !DILocation(line: 1183, column: 24, scope: !2474, atomGroup: 44, atomRank: 2)
!2474 = distinct !DILexicalBlock(scope: !2353, file: !265, line: 1183, column: 13)
!2475 = !DILocation(line: 1183, column: 24, scope: !2474, atomGroup: 44, atomRank: 1)
!2476 = !DILocation(line: 1184, column: 24, scope: !2477, atomGroup: 45, atomRank: 1)
!2477 = distinct !DILexicalBlock(scope: !2474, file: !265, line: 1183, column: 35)
!2478 = !DILocation(line: 1185, column: 13, scope: !2477)
!2479 = !DILocation(line: 1186, column: 9, scope: !2477)
!2480 = !DILocation(line: 1189, column: 1, scope: !2345, atomGroup: 47, atomRank: 1)
!2481 = distinct !DISubprogram(name: "EftFlash_SetPause", scope: !265, file: !265, line: 1019, type: !1425, scopeLine: 1019, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2482, keyInstructions: true)
!2482 = !{!2483, !2484}
!2483 = !DILocalVariable(name: "task", arg: 1, scope: !2481, file: !265, line: 1019, type: !549)
!2484 = !DILocalVariable(name: "pause", arg: 2, scope: !2481, file: !265, line: 1019, type: !59)
!2485 = !DILocation(line: 0, scope: !2481)
!2486 = !DILocation(line: 1020, column: 14, scope: !2487, atomGroup: 1, atomRank: 2)
!2487 = distinct !DILexicalBlock(scope: !2481, file: !265, line: 1020, column: 9)
!2488 = !DILocation(line: 1020, column: 14, scope: !2487, atomGroup: 1, atomRank: 1)
!2489 = !DILocation(line: 1023, column: 15, scope: !2490)
!2490 = distinct !DILexicalBlock(scope: !2481, file: !265, line: 1023, column: 9)
!2491 = !DILocation(line: 1023, column: 9, scope: !2490)
!2492 = !DILocation(line: 1023, column: 22, scope: !2490, atomGroup: 3, atomRank: 2)
!2493 = !DILocation(line: 1023, column: 22, scope: !2490, atomGroup: 3, atomRank: 1)
!2494 = !DILocation(line: 1026, column: 60, scope: !2495)
!2495 = distinct !DILexicalBlock(scope: !2481, file: !265, line: 1026, column: 9)
!2496 = !DILocation(line: 1026, column: 9, scope: !2495, atomGroup: 5, atomRank: 2)
!2497 = !DILocation(line: 1026, column: 9, scope: !2495, atomGroup: 5, atomRank: 1)
!2498 = !DILocation(line: 1029, column: 40, scope: !2481)
!2499 = !DILocation(line: 1029, column: 47, scope: !2481)
!2500 = !DILocation(line: 1029, column: 53, scope: !2481, atomGroup: 7, atomRank: 1)
!2501 = !DILocation(line: 1030, column: 1, scope: !2481)
!2502 = !DILocation(line: 1030, column: 1, scope: !2481, atomGroup: 8, atomRank: 1)
!2503 = distinct !DISubprogram(name: "EftFlashMgr_Init", scope: !265, file: !265, line: 1033, type: !585, scopeLine: 1033, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2504, keyInstructions: true)
!2504 = !{!2505, !2506, !2508}
!2505 = !DILocalVariable(name: "task", arg: 1, scope: !2503, file: !265, line: 1033, type: !549)
!2506 = !DILocalVariable(name: "__r2l28", scope: !2507, file: !265, line: 1034, type: !18)
!2507 = distinct !DILexicalBlock(scope: !2503, file: !265, line: 1034, column: 18)
!2508 = !DILocalVariable(name: "__r2l29", scope: !2507, file: !265, line: 1034, type: !59)
!2509 = !DILocation(line: 0, scope: !2503)
!2510 = !DILocation(line: 0, scope: !2507)
!2511 = !DILocation(line: 1034, column: 88, scope: !2507, atomGroup: 3, atomRank: 2)
!2512 = !DILocation(line: 1034, column: 111, scope: !2507, atomGroup: 1, atomRank: 2)
!2513 = !DILocation(line: 1034, column: 17, scope: !2503, atomGroup: 1, atomRank: 2)
!2514 = !DILocation(line: 1034, column: 15, scope: !2503, atomGroup: 1, atomRank: 1)
!2515 = !DILocation(line: 1035, column: 5, scope: !2503)
!2516 = !DILocation(line: 1036, column: 23, scope: !2503, atomGroup: 4, atomRank: 3)
!2517 = !DILocation(line: 1036, column: 23, scope: !2503, atomGroup: 4, atomRank: 2)
!2518 = !DILocation(line: 1036, column: 5, scope: !2503)
!2519 = !DILocation(line: 1036, column: 21, scope: !2503, atomGroup: 4, atomRank: 1)
!2520 = !DILocation(line: 1037, column: 1, scope: !2503, atomGroup: 5, atomRank: 1)
!2521 = distinct !DISubprogram(name: "EftFlashMgr_Term", scope: !265, file: !265, line: 1040, type: !585, scopeLine: 1040, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2522, keyInstructions: true)
!2522 = !{!2523, !2524, !2534}
!2523 = !DILocalVariable(name: "task", arg: 1, scope: !2521, file: !265, line: 1040, type: !549)
!2524 = !DILocalVariable(name: "__r2l30", scope: !2525, file: !265, line: 1041, type: !2526)
!2525 = distinct !DILexicalBlock(scope: !2521, file: !265, line: 1041, column: 6)
!2526 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2527, size: 32)
!2527 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftFlashMgr", file: !5, line: 264, baseType: !2528)
!2528 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftFlashMgr", file: !5, line: 259, size: 128, elements: !2529)
!2529 = !{!2530, !2531, !2532, !2533}
!2530 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2528, file: !5, line: 260, baseType: !99, size: 32)
!2531 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2528, file: !5, line: 261, baseType: !59, size: 32, offset: 32)
!2532 = !DIDerivedType(tag: DW_TAG_member, name: "rushState", scope: !2528, file: !5, line: 262, baseType: !59, size: 32, offset: 64)
!2533 = !DIDerivedType(tag: DW_TAG_member, name: "rushBits", scope: !2528, file: !5, line: 263, baseType: !59, size: 32, offset: 96)
!2534 = !DILocalVariable(name: "__r2l31", scope: !2525, file: !265, line: 1041, type: !59)
!2535 = !DILocation(line: 0, scope: !2521)
!2536 = !DILocation(line: 1041, column: 31, scope: !2525, atomGroup: 1, atomRank: 2)
!2537 = !DILocation(line: 0, scope: !2525)
!2538 = !DILocation(line: 1041, column: 66, scope: !2525, atomGroup: 2, atomRank: 2)
!2539 = !DILocation(line: 1041, column: 111, scope: !2525)
!2540 = !DILocation(line: 1041, column: 89, scope: !2525)
!2541 = !DILocation(line: 1042, column: 15, scope: !2521, atomGroup: 3, atomRank: 1)
!2542 = !DILocation(line: 1043, column: 1, scope: !2521, atomGroup: 4, atomRank: 1)
!2543 = distinct !DISubprogram(name: "EftFlashMgr_Update", scope: !265, file: !265, line: 1047, type: !585, scopeLine: 1047, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2544, keyInstructions: true)
!2544 = !{!2545, !2546, !2547, !2548}
!2545 = !DILocalVariable(name: "task", arg: 1, scope: !2543, file: !265, line: 1047, type: !549)
!2546 = !DILocalVariable(name: "count", scope: !2543, file: !265, line: 1048, type: !59)
!2547 = !DILocalVariable(name: "i", scope: !2543, file: !265, line: 1049, type: !59)
!2548 = !DILocalVariable(name: "arg", scope: !2549, file: !265, line: 1056, type: !110)
!2549 = distinct !DILexicalBlock(scope: !2550, file: !265, line: 1055, column: 45)
!2550 = distinct !DILexicalBlock(scope: !2551, file: !265, line: 1055, column: 13)
!2551 = distinct !DILexicalBlock(scope: !2552, file: !265, line: 1054, column: 33)
!2552 = distinct !DILexicalBlock(scope: !2543, file: !265, line: 1054, column: 5)
!2553 = distinct !DIAssignID()
!2554 = !DILocation(line: 0, scope: !2549)
!2555 = !DILocation(line: 0, scope: !2543)
!2556 = !DILocation(line: 1048, column: 17, scope: !2543, atomGroup: 1, atomRank: 2)
!2557 = !DILocation(line: 1051, column: 9, scope: !2558)
!2558 = distinct !DILexicalBlock(scope: !2543, file: !265, line: 1051, column: 9)
!2559 = !DILocation(line: 1051, column: 19, scope: !2558, atomGroup: 2, atomRank: 2)
!2560 = !DILocation(line: 1051, column: 19, scope: !2558, atomGroup: 2, atomRank: 1)
!2561 = !DILocation(line: 1054, column: 19, scope: !2552, atomGroup: 207, atomRank: 1)
!2562 = !DILocation(line: 1054, column: 5, scope: !2543, atomGroup: 208, atomRank: 1)
!2563 = !DILocation(line: 1055, column: 13, scope: !2550)
!2564 = !DILocation(line: 1055, column: 13, scope: !2550, atomGroup: 7, atomRank: 2)
!2565 = !DILocation(line: 1055, column: 13, scope: !2550, atomGroup: 7, atomRank: 1)
!2566 = !DILocation(line: 1056, column: 13, scope: !2549)
!2567 = !DILocation(line: 1056, column: 25, scope: !2549, atomGroup: 8, atomRank: 1)
!2568 = distinct !DIAssignID()
!2569 = !DILocation(line: 1058, column: 19, scope: !2570)
!2570 = distinct !DILexicalBlock(scope: !2549, file: !265, line: 1058, column: 17)
!2571 = !DILocation(line: 1058, column: 30, scope: !2570)
!2572 = !DILocation(line: 1058, column: 36, scope: !2570)
!2573 = !DILocation(line: 1058, column: 36, scope: !2570, atomGroup: 9, atomRank: 2)
!2574 = !DILocation(line: 1058, column: 17, scope: !2570, atomGroup: 9, atomRank: 1)
!2575 = !DILocation(line: 1061, column: 27, scope: !2576, atomGroup: 10, atomRank: 1)
!2576 = distinct !DILexicalBlock(scope: !2570, file: !265, line: 1058, column: 42)
!2577 = distinct !DIAssignID()
!2578 = !DILocation(line: 0, scope: !2314, inlinedAt: !2579)
!2579 = distinct !DILocation(line: 1062, column: 17, scope: !2576)
!2580 = !DILocation(line: 1001, column: 43, scope: !2314, inlinedAt: !2579)
!2581 = !DILocation(line: 1001, column: 32, scope: !2314, inlinedAt: !2579)
!2582 = !DILocation(line: 1001, column: 12, scope: !2314, inlinedAt: !2579, atomGroup: 1, atomRank: 2)
!2583 = !DILocation(line: 1063, column: 42, scope: !2576)
!2584 = !DILocation(line: 1063, column: 17, scope: !2576)
!2585 = !DILocation(line: 1063, column: 28, scope: !2576)
!2586 = !DILocation(line: 1063, column: 34, scope: !2576)
!2587 = !DILocation(line: 1063, column: 34, scope: !2576, atomGroup: 11, atomRank: 2)
!2588 = !DILocation(line: 1063, column: 34, scope: !2576, atomGroup: 11, atomRank: 1)
!2589 = !DILocation(line: 1067, column: 23, scope: !2590, atomGroup: 12, atomRank: 1)
!2590 = distinct !DILexicalBlock(scope: !2576, file: !265, line: 1067, column: 21)
!2591 = !DILocation(line: 1071, column: 17, scope: !2592)
!2592 = distinct !DILexicalBlock(scope: !2593, file: !265, line: 1069, column: 36)
!2593 = distinct !DILexicalBlock(scope: !2590, file: !265, line: 1069, column: 28)
!2594 = !DILocation(line: 0, scope: !2590)
!2595 = !DILocation(line: 1073, column: 9, scope: !2550)
!2596 = !DILocation(line: 1073, column: 9, scope: !2549)
!2597 = !DILocation(line: 1054, column: 29, scope: !2552, atomGroup: 16, atomRank: 2)
!2598 = !DILocation(line: 1054, column: 19, scope: !2552, atomGroup: 5, atomRank: 1)
!2599 = !DILocation(line: 1054, column: 5, scope: !2543, atomGroup: 6, atomRank: 1)
!2600 = distinct !{!2600, !2601, !2602}
!2601 = !DILocation(line: 1054, column: 5, scope: !2543)
!2602 = !DILocation(line: 1074, column: 5, scope: !2543)
!2603 = !DILocation(line: 1075, column: 9, scope: !2604)
!2604 = distinct !DILexicalBlock(scope: !2543, file: !265, line: 1075, column: 9)
!2605 = !DILocation(line: 1075, column: 20, scope: !2604)
!2606 = !DILocation(line: 1075, column: 26, scope: !2604)
!2607 = !DILocation(line: 1075, column: 26, scope: !2604, atomGroup: 18, atomRank: 2)
!2608 = !DILocation(line: 1075, column: 26, scope: !2604, atomGroup: 18, atomRank: 1)
!2609 = !DILocation(line: 1076, column: 32, scope: !2610, atomGroup: 19, atomRank: 2)
!2610 = distinct !DILexicalBlock(scope: !2604, file: !265, line: 1075, column: 31)
!2611 = !DILocation(line: 1076, column: 9, scope: !2610)
!2612 = !DILocation(line: 1076, column: 20, scope: !2610)
!2613 = !DILocation(line: 1076, column: 30, scope: !2610, atomGroup: 19, atomRank: 1)
!2614 = !DILocation(line: 1077, column: 5, scope: !2610)
!2615 = !DILocation(line: 1078, column: 1, scope: !2543, atomGroup: 20, atomRank: 1)
!2616 = !DISubprogram(name: "BtlCharApi_IsFlag8Action104", scope: !265, file: !265, line: 93, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2617 = distinct !DISubprogram(name: "EftFlash_GetRushState", scope: !265, file: !265, line: 1235, type: !875, scopeLine: 1235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2618, keyInstructions: true)
!2618 = !{!2619, !2620, !2621, !2622, !2627, !2628, !2629}
!2619 = !DILocalVariable(name: "i", scope: !2617, file: !265, line: 1236, type: !59)
!2620 = !DILocalVariable(name: "ret", scope: !2617, file: !265, line: 1237, type: !59)
!2621 = !DILocalVariable(name: "count", scope: !2617, file: !265, line: 1238, type: !59)
!2622 = !DILocalVariable(name: "phase", scope: !2623, file: !265, line: 1242, type: !59)
!2623 = distinct !DILexicalBlock(scope: !2624, file: !265, line: 1241, column: 45)
!2624 = distinct !DILexicalBlock(scope: !2625, file: !265, line: 1241, column: 13)
!2625 = distinct !DILexicalBlock(scope: !2626, file: !265, line: 1240, column: 28)
!2626 = distinct !DILexicalBlock(scope: !2617, file: !265, line: 1240, column: 5)
!2627 = !DILabel(scope: !2623, name: "phase1", file: !265, line: 1259, column: 9)
!2628 = !DILabel(scope: !2623, name: "phase2", file: !265, line: 1266, column: 9)
!2629 = !DILabel(scope: !2623, name: "phaseNone", file: !265, line: 1273, column: 9)
!2630 = !DILocation(line: 0, scope: !2617)
!2631 = !DILocation(line: 1238, column: 17, scope: !2617, atomGroup: 3, atomRank: 2)
!2632 = !DILocation(line: 1240, column: 14, scope: !2626, atomGroup: 191, atomRank: 1)
!2633 = !DILocation(line: 1240, column: 5, scope: !2617, atomGroup: 192, atomRank: 1)
!2634 = !DILocation(line: 1241, column: 13, scope: !2624)
!2635 = !DILocation(line: 1241, column: 13, scope: !2624, atomGroup: 193, atomRank: 2)
!2636 = !DILocation(line: 1241, column: 13, scope: !2624, atomGroup: 193, atomRank: 1)
!2637 = !DILocation(line: 1242, column: 25, scope: !2623, atomGroup: 194, atomRank: 2)
!2638 = !DILocation(line: 0, scope: !2623)
!2639 = !DILocation(line: 1246, column: 23, scope: !2640, atomGroup: 195, atomRank: 1)
!2640 = distinct !DILexicalBlock(scope: !2623, file: !265, line: 1246, column: 17)
!2641 = !DILocation(line: 1266, column: 9, scope: !2623)
!2642 = !DILocation(line: 1268, column: 17, scope: !2643)
!2643 = distinct !DILexicalBlock(scope: !2644, file: !265, line: 1267, column: 25)
!2644 = distinct !DILexicalBlock(scope: !2623, file: !265, line: 1267, column: 17)
!2645 = !DILocation(line: 1268, column: 28, scope: !2643)
!2646 = !DILocation(line: 1268, column: 37, scope: !2643)
!2647 = !DILocation(line: 1268, column: 37, scope: !2643, atomGroup: 198, atomRank: 2)
!2648 = !DILocation(line: 1268, column: 37, scope: !2643, atomGroup: 198, atomRank: 1)
!2649 = !DILocation(line: 1269, column: 13, scope: !2643)
!2650 = !DILocation(line: 1273, column: 9, scope: !2623)
!2651 = !DILocation(line: 1274, column: 13, scope: !2623)
!2652 = !DILocation(line: 1274, column: 24, scope: !2623)
!2653 = !DILocation(line: 1274, column: 33, scope: !2623, atomGroup: 199, atomRank: 1)
!2654 = !DILocation(line: 1275, column: 9, scope: !2624)
!2655 = !DILocation(line: 1259, column: 9, scope: !2623)
!2656 = !DILocation(line: 1261, column: 17, scope: !2657)
!2657 = distinct !DILexicalBlock(scope: !2658, file: !265, line: 1260, column: 25)
!2658 = distinct !DILexicalBlock(scope: !2623, file: !265, line: 1260, column: 17)
!2659 = !DILocation(line: 1261, column: 28, scope: !2657)
!2660 = !DILocation(line: 1261, column: 37, scope: !2657)
!2661 = !DILocation(line: 1261, column: 37, scope: !2657, atomGroup: 202, atomRank: 2)
!2662 = !DILocation(line: 1261, column: 37, scope: !2657, atomGroup: 202, atomRank: 1)
!2663 = !DILocation(line: 1262, column: 13, scope: !2657)
!2664 = !DILocation(line: 1276, column: 13, scope: !2665)
!2665 = distinct !DILexicalBlock(scope: !2624, file: !265, line: 1275, column: 16)
!2666 = !DILocation(line: 1276, column: 24, scope: !2665)
!2667 = !DILocation(line: 1276, column: 33, scope: !2665, atomGroup: 203, atomRank: 1)
!2668 = !DILocation(line: 1240, column: 14, scope: !2626, atomGroup: 205, atomRank: 1)
!2669 = !DILocation(line: 1240, column: 5, scope: !2617, atomGroup: 206, atomRank: 1)
!2670 = !DILocation(line: 1241, column: 13, scope: !2624, atomGroup: 6, atomRank: 2)
!2671 = !DILocation(line: 1241, column: 13, scope: !2624, atomGroup: 6, atomRank: 1)
!2672 = !DILocation(line: 1242, column: 25, scope: !2623, atomGroup: 7, atomRank: 2)
!2673 = !DILocation(line: 1246, column: 23, scope: !2640, atomGroup: 8, atomRank: 1)
!2674 = !DILocation(line: 1263, column: 17, scope: !2675)
!2675 = distinct !DILexicalBlock(scope: !2658, file: !265, line: 1262, column: 20)
!2676 = !DILocation(line: 1263, column: 28, scope: !2675)
!2677 = !DILocation(line: 1263, column: 37, scope: !2675)
!2678 = !DILocation(line: 1263, column: 37, scope: !2675, atomGroup: 19, atomRank: 2)
!2679 = !DILocation(line: 1263, column: 37, scope: !2675, atomGroup: 19, atomRank: 1)
!2680 = !DILocation(line: 1270, column: 17, scope: !2681)
!2681 = distinct !DILexicalBlock(scope: !2644, file: !265, line: 1269, column: 20)
!2682 = !DILocation(line: 1270, column: 28, scope: !2681)
!2683 = !DILocation(line: 1270, column: 37, scope: !2681)
!2684 = !DILocation(line: 1270, column: 37, scope: !2681, atomGroup: 23, atomRank: 2)
!2685 = !DILocation(line: 1270, column: 37, scope: !2681, atomGroup: 23, atomRank: 1)
!2686 = !DILocation(line: 1274, column: 33, scope: !2623, atomGroup: 25, atomRank: 1)
!2687 = !DILocation(line: 1276, column: 33, scope: !2665, atomGroup: 26, atomRank: 1)
!2688 = !DILocation(line: 1240, column: 24, scope: !2626, atomGroup: 27, atomRank: 2)
!2689 = !DILocation(line: 1240, column: 14, scope: !2626, atomGroup: 4, atomRank: 1)
!2690 = !DILocation(line: 1240, column: 5, scope: !2617, atomGroup: 5, atomRank: 1)
!2691 = distinct !{!2691, !2692, !2693, !2694}
!2692 = !DILocation(line: 1240, column: 5, scope: !2617)
!2693 = !DILocation(line: 1278, column: 5, scope: !2617)
!2694 = !{!"llvm.loop.peeled.count", i32 1}
!2695 = !DILocation(line: 1279, column: 9, scope: !2696)
!2696 = distinct !DILexicalBlock(scope: !2617, file: !265, line: 1279, column: 9)
!2697 = !DILocation(line: 1279, column: 20, scope: !2696)
!2698 = !DILocation(line: 1279, column: 29, scope: !2696, atomGroup: 29, atomRank: 2)
!2699 = !DILocation(line: 1279, column: 29, scope: !2696, atomGroup: 29, atomRank: 1)
!2700 = !DILocation(line: 1281, column: 37, scope: !2701)
!2701 = distinct !DILexicalBlock(scope: !2696, file: !265, line: 1281, column: 16)
!2702 = !DILocation(line: 1281, column: 42, scope: !2701, atomGroup: 31, atomRank: 1)
!2703 = !DILocation(line: 1283, column: 13, scope: !2704)
!2704 = distinct !DILexicalBlock(scope: !2705, file: !265, line: 1283, column: 13)
!2705 = distinct !DILexicalBlock(scope: !2701, file: !265, line: 1281, column: 48)
!2706 = !DILocation(line: 1283, column: 13, scope: !2704, atomGroup: 33, atomRank: 2)
!2707 = !DILocation(line: 1283, column: 13, scope: !2704, atomGroup: 33, atomRank: 1)
!2708 = !DILocation(line: 1288, column: 13, scope: !2709)
!2709 = distinct !DILexicalBlock(scope: !2710, file: !265, line: 1288, column: 13)
!2710 = distinct !DILexicalBlock(scope: !2711, file: !265, line: 1286, column: 48)
!2711 = distinct !DILexicalBlock(scope: !2701, file: !265, line: 1286, column: 16)
!2712 = !DILocation(line: 1288, column: 13, scope: !2709, atomGroup: 37, atomRank: 2)
!2713 = !DILocation(line: 1288, column: 13, scope: !2709, atomGroup: 37, atomRank: 1)
!2714 = !DILocation(line: 1293, column: 13, scope: !2715)
!2715 = distinct !DILexicalBlock(scope: !2716, file: !265, line: 1293, column: 13)
!2716 = distinct !DILexicalBlock(scope: !2717, file: !265, line: 1291, column: 48)
!2717 = distinct !DILexicalBlock(scope: !2711, file: !265, line: 1291, column: 16)
!2718 = !DILocation(line: 1293, column: 13, scope: !2715, atomGroup: 41, atomRank: 2)
!2719 = !DILocation(line: 1293, column: 13, scope: !2715, atomGroup: 41, atomRank: 1)
!2720 = !DILocation(line: 1294, column: 13, scope: !2721)
!2721 = distinct !DILexicalBlock(scope: !2715, file: !265, line: 1293, column: 39)
!2722 = !DILocation(line: 1294, column: 24, scope: !2721)
!2723 = !DILocation(line: 1294, column: 33, scope: !2721)
!2724 = !DILocation(line: 1294, column: 33, scope: !2721, atomGroup: 42, atomRank: 2)
!2725 = !DILocation(line: 1294, column: 33, scope: !2721, atomGroup: 42, atomRank: 1)
!2726 = !DILocation(line: 1295, column: 9, scope: !2721)
!2727 = !DILocation(line: 1296, column: 13, scope: !2728)
!2728 = distinct !DILexicalBlock(scope: !2716, file: !265, line: 1296, column: 13)
!2729 = !DILocation(line: 1296, column: 13, scope: !2728, atomGroup: 43, atomRank: 2)
!2730 = !DILocation(line: 1296, column: 13, scope: !2728, atomGroup: 43, atomRank: 1)
!2731 = !DILocation(line: 1297, column: 13, scope: !2732)
!2732 = distinct !DILexicalBlock(scope: !2728, file: !265, line: 1296, column: 39)
!2733 = !DILocation(line: 1297, column: 24, scope: !2732)
!2734 = !DILocation(line: 1297, column: 33, scope: !2732)
!2735 = !DILocation(line: 1297, column: 33, scope: !2732, atomGroup: 44, atomRank: 2)
!2736 = !DILocation(line: 1297, column: 33, scope: !2732, atomGroup: 44, atomRank: 1)
!2737 = !DILocation(line: 1298, column: 9, scope: !2732)
!2738 = !DILocation(line: 1299, column: 14, scope: !2739)
!2739 = distinct !DILexicalBlock(scope: !2716, file: !265, line: 1299, column: 13)
!2740 = !DILocation(line: 1299, column: 25, scope: !2739)
!2741 = !DILocation(line: 1299, column: 34, scope: !2739)
!2742 = !DILocation(line: 1299, column: 41, scope: !2739, atomGroup: 45, atomRank: 2)
!2743 = !DILocation(line: 1299, column: 41, scope: !2739, atomGroup: 45, atomRank: 1)
!2744 = !DILocation(line: 1303, column: 5, scope: !2617, atomGroup: 48, atomRank: 1)
!2745 = distinct !DISubprogram(name: "EftFlashMgr_Reset", scope: !265, file: !265, line: 1081, type: !585, scopeLine: 1081, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2746, keyInstructions: true)
!2746 = !{!2747}
!2747 = !DILocalVariable(name: "task", arg: 1, scope: !2745, file: !265, line: 1081, type: !549)
!2748 = !DILocation(line: 0, scope: !2745)
!2749 = !DILocation(line: 1082, column: 9, scope: !2750)
!2750 = distinct !DILexicalBlock(scope: !2745, file: !265, line: 1082, column: 9)
!2751 = !DILocation(line: 1082, column: 19, scope: !2750, atomGroup: 1, atomRank: 2)
!2752 = !DILocation(line: 1082, column: 19, scope: !2750, atomGroup: 1, atomRank: 1)
!2753 = !DILocation(line: 1083, column: 20, scope: !2754)
!2754 = distinct !DILexicalBlock(scope: !2750, file: !265, line: 1082, column: 25)
!2755 = !DILocation(line: 1083, column: 26, scope: !2754, atomGroup: 2, atomRank: 1)
!2756 = !DILocation(line: 1084, column: 5, scope: !2754)
!2757 = !DILocation(line: 1085, column: 1, scope: !2745, atomGroup: 3, atomRank: 1)
!2758 = distinct !DISubprogram(name: "EftFlash_Init", scope: !265, file: !265, line: 1088, type: !2759, scopeLine: 1088, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2761, keyInstructions: true)
!2759 = !DISubroutineType(types: !2760)
!2760 = !{null, !549, !2304}
!2761 = !{!2762, !2763, !2764}
!2762 = !DILocalVariable(name: "task", arg: 1, scope: !2758, file: !265, line: 1088, type: !549)
!2763 = !DILocalVariable(name: "arg", arg: 2, scope: !2758, file: !265, line: 1088, type: !2304)
!2764 = !DILocalVariable(name: "w", scope: !2758, file: !265, line: 1089, type: !105)
!2765 = !DILocation(line: 0, scope: !2758)
!2766 = !DILocation(line: 1089, column: 41, scope: !2758)
!2767 = !DILocation(line: 1089, column: 41, scope: !2758, atomGroup: 1, atomRank: 2)
!2768 = !DILocation(line: 1091, column: 12, scope: !2758)
!2769 = !DILocation(line: 1091, column: 5, scope: !2758)
!2770 = !DILocation(line: 1092, column: 14, scope: !2758, atomGroup: 2, atomRank: 1)
!2771 = !DILocation(line: 1093, column: 12, scope: !2758)
!2772 = !DILocation(line: 1093, column: 15, scope: !2758)
!2773 = !DILocation(line: 1093, column: 15, scope: !2758, atomGroup: 3, atomRank: 2)
!2774 = !DILocation(line: 1093, column: 15, scope: !2758, atomGroup: 3, atomRank: 1)
!2775 = !DILocation(line: 1094, column: 12, scope: !2758)
!2776 = !DILocation(line: 1094, column: 17, scope: !2758)
!2777 = !DILocation(line: 1094, column: 17, scope: !2758, atomGroup: 4, atomRank: 2)
!2778 = !DILocation(line: 1094, column: 17, scope: !2758, atomGroup: 4, atomRank: 1)
!2779 = !DILocation(line: 1095, column: 12, scope: !2758)
!2780 = !DILocation(line: 1095, column: 16, scope: !2758)
!2781 = !DILocation(line: 1095, column: 16, scope: !2758, atomGroup: 5, atomRank: 2)
!2782 = !DILocation(line: 1095, column: 16, scope: !2758, atomGroup: 5, atomRank: 1)
!2783 = !DILocation(line: 1096, column: 8, scope: !2758)
!2784 = !DILocation(line: 1096, column: 14, scope: !2758, atomGroup: 6, atomRank: 1)
!2785 = !DILocation(line: 1097, column: 8, scope: !2758)
!2786 = !DILocation(line: 1097, column: 15, scope: !2758, atomGroup: 7, atomRank: 1)
!2787 = !DILocation(line: 1098, column: 8, scope: !2758)
!2788 = !DILocation(line: 1098, column: 13, scope: !2758, atomGroup: 8, atomRank: 1)
!2789 = !DILocation(line: 1099, column: 8, scope: !2758)
!2790 = !DILocation(line: 1099, column: 14, scope: !2758, atomGroup: 9, atomRank: 1)
!2791 = !DILocation(line: 1100, column: 5, scope: !2758)
!2792 = !DILocation(line: 1100, column: 16, scope: !2758)
!2793 = !DILocation(line: 1100, column: 22, scope: !2758, atomGroup: 10, atomRank: 1)
!2794 = !DILocation(line: 1101, column: 5, scope: !2758)
!2795 = !DILocation(line: 1101, column: 16, scope: !2758)
!2796 = !DILocation(line: 1101, column: 25, scope: !2758, atomGroup: 11, atomRank: 1)
!2797 = !DILocation(line: 1102, column: 5, scope: !2758)
!2798 = !DILocation(line: 1102, column: 16, scope: !2758)
!2799 = !DILocation(line: 1102, column: 26, scope: !2758, atomGroup: 12, atomRank: 1)
!2800 = !DILocation(line: 1103, column: 1, scope: !2758, atomGroup: 13, atomRank: 1)
!2801 = distinct !DISubprogram(name: "EftFlash_Term", scope: !265, file: !265, line: 1106, type: !585, scopeLine: 1106, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2802, keyInstructions: true)
!2802 = !{!2803}
!2803 = !DILocalVariable(name: "task", arg: 1, scope: !2801, file: !265, line: 1106, type: !549)
!2804 = !DILocation(line: 0, scope: !2801)
!2805 = !DILocation(line: 1107, column: 5, scope: !2801)
!2806 = !DILocation(line: 1107, column: 16, scope: !2801)
!2807 = !DILocation(line: 1107, column: 22, scope: !2801, atomGroup: 1, atomRank: 1)
!2808 = !DILocation(line: 1108, column: 1, scope: !2801, atomGroup: 2, atomRank: 1)
!2809 = distinct !DISubprogram(name: "EftFlash_Reset", scope: !265, file: !265, line: 1111, type: !585, scopeLine: 1111, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2810, keyInstructions: true)
!2810 = !{!2811}
!2811 = !DILocalVariable(name: "task", arg: 1, scope: !2809, file: !265, line: 1111, type: !549)
!2812 = !DILocation(line: 0, scope: !2809)
!2813 = !DILocation(line: 1112, column: 5, scope: !2809)
!2814 = !DILocation(line: 1113, column: 1, scope: !2809, atomGroup: 1, atomRank: 1)
!2815 = !DISubprogram(name: "BtlCharApi_GetMemberUnk60", scope: !265, file: !265, line: 94, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2816 = distinct !DISubprogram(name: "EftFlash_Draw", scope: !265, file: !265, line: 1193, type: !585, scopeLine: 1193, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2817, keyInstructions: true)
!2817 = !{!2818, !2819, !2820, !2821, !2822, !2823}
!2818 = !DILocalVariable(name: "task", arg: 1, scope: !2816, file: !265, line: 1193, type: !549)
!2819 = !DILocalVariable(name: "w", scope: !2816, file: !265, line: 1194, type: !105)
!2820 = !DILocalVariable(name: "col", scope: !2816, file: !265, line: 1195, type: !114)
!2821 = !DILocalVariable(name: "clear", scope: !2816, file: !265, line: 1196, type: !114)
!2822 = !DILocalVariable(name: "p", scope: !2816, file: !265, line: 1197, type: !137)
!2823 = !DILocalVariable(name: "e", scope: !2816, file: !265, line: 1198, type: !2824)
!2824 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2825, size: 32)
!2825 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !170, line: 30, baseType: !2826)
!2826 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !170, line: 27, size: 64, elements: !2827)
!2827 = !{!2828, !2829}
!2828 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !2826, file: !170, line: 28, baseType: !168, size: 32)
!2829 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !2826, file: !170, line: 29, baseType: !168, size: 32, offset: 32)
!2830 = distinct !DIAssignID()
!2831 = !DILocation(line: 0, scope: !2816)
!2832 = distinct !DIAssignID()
!2833 = !DILocation(line: 1194, column: 41, scope: !2816)
!2834 = !DILocation(line: 1194, column: 41, scope: !2816, atomGroup: 1, atomRank: 2)
!2835 = !DILocation(line: 1195, column: 5, scope: !2816)
!2836 = !DILocation(line: 1196, column: 5, scope: !2816)
!2837 = !DILocation(line: 1196, column: 13, scope: !2816, atomGroup: 2, atomRank: 1)
!2838 = distinct !DIAssignID()
!2839 = !DILocation(line: 1203, column: 50, scope: !2840)
!2840 = distinct !DILexicalBlock(scope: !2841, file: !265, line: 1203, column: 43)
!2841 = distinct !DILexicalBlock(scope: !2816, file: !265, line: 1203, column: 5)
!2842 = !DILocation(line: 1203, column: 55, scope: !2840, atomGroup: 3, atomRank: 2)
!2843 = !DILocation(line: 1203, column: 58, scope: !2840, atomGroup: 3, atomRank: 1)
!2844 = !DILocation(line: 1203, column: 60, scope: !2840)
!2845 = !DILocation(line: 1203, column: 60, scope: !2840, atomGroup: 4, atomRank: 2)
!2846 = !DILocation(line: 1203, column: 58, scope: !2840, atomGroup: 4, atomRank: 1)
!2847 = !DILocation(line: 1205, column: 77, scope: !2816)
!2848 = !DILocation(line: 1205, column: 119, scope: !2816)
!2849 = !DILocation(line: 1205, column: 5, scope: !2816)
!2850 = !DILocation(line: 1206, column: 42, scope: !2816, atomGroup: 6, atomRank: 2)
!2851 = !DILocation(line: 1207, column: 40, scope: !2816, atomGroup: 7, atomRank: 2)
!2852 = !DILocation(line: 1207, column: 12, scope: !2816, atomGroup: 7, atomRank: 1)
!2853 = !DILocation(line: 1208, column: 15, scope: !2816, atomGroup: 8, atomRank: 1)
!2854 = !DILocation(line: 1209, column: 8, scope: !2816)
!2855 = !DILocation(line: 1209, column: 13, scope: !2816, atomGroup: 9, atomRank: 1)
!2856 = !DILocation(line: 1210, column: 8, scope: !2816)
!2857 = !DILocation(line: 1210, column: 13, scope: !2816, atomGroup: 10, atomRank: 1)
!2858 = !DILocation(line: 1211, column: 8, scope: !2816)
!2859 = !DILocation(line: 1211, column: 13, scope: !2816, atomGroup: 11, atomRank: 1)
!2860 = !DILocation(line: 1212, column: 8, scope: !2816)
!2861 = !DILocation(line: 1212, column: 15, scope: !2816, atomGroup: 12, atomRank: 1)
!2862 = !DILocation(line: 1213, column: 8, scope: !2816)
!2863 = !DILocation(line: 1213, column: 13, scope: !2816, atomGroup: 13, atomRank: 1)
!2864 = !DILocation(line: 1214, column: 8, scope: !2816)
!2865 = !DILocation(line: 1214, column: 13, scope: !2816, atomGroup: 14, atomRank: 1)
!2866 = !DILocation(line: 1215, column: 22, scope: !2816, atomGroup: 15, atomRank: 3)
!2867 = !DILocation(line: 1215, column: 18, scope: !2816, atomGroup: 15, atomRank: 2)
!2868 = !DILocation(line: 1215, column: 8, scope: !2816)
!2869 = !DILocation(line: 1215, column: 16, scope: !2816, atomGroup: 15, atomRank: 1)
!2870 = !DILocation(line: 1216, column: 22, scope: !2816)
!2871 = !DILocation(line: 1216, column: 22, scope: !2816, atomGroup: 16, atomRank: 3)
!2872 = !DILocation(line: 1216, column: 18, scope: !2816, atomGroup: 16, atomRank: 2)
!2873 = !DILocation(line: 1216, column: 14, scope: !2816)
!2874 = !DILocation(line: 1216, column: 16, scope: !2816, atomGroup: 16, atomRank: 1)
!2875 = !DILocation(line: 1217, column: 22, scope: !2816)
!2876 = !DILocation(line: 1217, column: 22, scope: !2816, atomGroup: 17, atomRank: 3)
!2877 = !DILocation(line: 1217, column: 18, scope: !2816, atomGroup: 17, atomRank: 2)
!2878 = !DILocation(line: 1217, column: 14, scope: !2816)
!2879 = !DILocation(line: 1217, column: 16, scope: !2816, atomGroup: 17, atomRank: 1)
!2880 = !DILocation(line: 1218, column: 22, scope: !2816)
!2881 = !DILocation(line: 1218, column: 22, scope: !2816, atomGroup: 18, atomRank: 3)
!2882 = !DILocation(line: 1218, column: 18, scope: !2816, atomGroup: 18, atomRank: 2)
!2883 = !DILocation(line: 1218, column: 14, scope: !2816)
!2884 = !DILocation(line: 1218, column: 16, scope: !2816, atomGroup: 18, atomRank: 1)
!2885 = !DILocation(line: 1219, column: 8, scope: !2816)
!2886 = !DILocation(line: 1221, column: 8, scope: !2816)
!2887 = !DILocation(line: 1225, column: 14, scope: !2816)
!2888 = !DILocation(line: 1225, column: 16, scope: !2816, atomGroup: 25, atomRank: 1)
!2889 = !DILocation(line: 1226, column: 15, scope: !2816, atomGroup: 26, atomRank: 1)
!2890 = !DILocation(line: 1227, column: 15, scope: !2816, atomGroup: 27, atomRank: 1)
!2891 = !DILocation(line: 1228, column: 10, scope: !2816)
!2892 = !DILocation(line: 1229, column: 8, scope: !2816)
!2893 = !DILocation(line: 1229, column: 14, scope: !2816)
!2894 = !DILocation(line: 1229, column: 19, scope: !2816, atomGroup: 29, atomRank: 1)
!2895 = !DILocation(line: 1230, column: 13, scope: !2816, atomGroup: 30, atomRank: 1)
!2896 = !DILocation(line: 1231, column: 1, scope: !2816)
!2897 = !DILocation(line: 1231, column: 1, scope: !2816, atomGroup: 31, atomRank: 1)
!2898 = !DISubprogram(name: "Port_StoryActive", scope: !265, file: !265, line: 1203, type: !2899, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2899 = !DISubroutineType(types: !2900)
!2900 = !{!60}
!2901 = !DISubprogram(name: "Vec4_Lerp", scope: !265, file: !265, line: 40, type: !2902, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2902 = !DISubroutineType(types: !2903)
!2903 = !{null, !498, !498, !498, !32}
!2904 = !DISubprogram(name: "BtlCharApi_IsInRushSequence", scope: !265, file: !265, line: 96, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2905 = !DISubprogram(name: "BtlCharApi_GetRushFinishPhase", scope: !265, file: !265, line: 97, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2906 = !DISubprogram(name: "BtlCharApi_TestFlag2B", scope: !265, file: !265, line: 95, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2907 = distinct !DISubprogram(name: "EftTrail_Start", scope: !265, file: !265, line: 1319, type: !2908, scopeLine: 1319, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2910, keyInstructions: true)
!2908 = !DISubroutineType(types: !2909)
!2909 = !{null, !498, !498, !59, !498, !32, !32, !32, !32}
!2910 = !{!2911, !2912, !2913, !2914, !2915, !2916, !2917, !2918, !2919, !2920}
!2911 = !DILocalVariable(name: "pos", arg: 1, scope: !2907, file: !265, line: 1319, type: !498)
!2912 = !DILocalVariable(name: "dir", arg: 2, scope: !2907, file: !265, line: 1319, type: !498)
!2913 = !DILocalVariable(name: "life", arg: 3, scope: !2907, file: !265, line: 1319, type: !59)
!2914 = !DILocalVariable(name: "target", arg: 4, scope: !2907, file: !265, line: 1319, type: !498)
!2915 = !DILocalVariable(name: "speed", arg: 5, scope: !2907, file: !265, line: 1319, type: !32)
!2916 = !DILocalVariable(name: "accel", arg: 6, scope: !2907, file: !265, line: 1319, type: !32)
!2917 = !DILocalVariable(name: "turn", arg: 7, scope: !2907, file: !265, line: 1319, type: !32)
!2918 = !DILocalVariable(name: "turnAccel", arg: 8, scope: !2907, file: !265, line: 1319, type: !32)
!2919 = !DILocalVariable(name: "init", scope: !2907, file: !265, line: 1320, type: !184)
!2920 = !DILocalVariable(name: "i", scope: !2907, file: !265, line: 1321, type: !59)
!2921 = distinct !DIAssignID()
!2922 = !DILocation(line: 0, scope: !2907)
!2923 = !DILocation(line: 1320, column: 5, scope: !2907)
!2924 = !DILocation(line: 1323, column: 5, scope: !2907)
!2925 = !DILocation(line: 1324, column: 10, scope: !2907)
!2926 = !DILocation(line: 1324, column: 16, scope: !2907, atomGroup: 1, atomRank: 1)
!2927 = distinct !DIAssignID()
!2928 = !DILocation(line: 1325, column: 9, scope: !2929)
!2929 = distinct !DILexicalBlock(scope: !2907, file: !265, line: 1325, column: 9)
!2930 = !DILocation(line: 1325, column: 9, scope: !2929, atomGroup: 2, atomRank: 2)
!2931 = !DILocation(line: 1325, column: 9, scope: !2929, atomGroup: 2, atomRank: 1)
!2932 = !DILocation(line: 1326, column: 20, scope: !2933, atomGroup: 3, atomRank: 1)
!2933 = distinct !DILexicalBlock(scope: !2929, file: !265, line: 1325, column: 33)
!2934 = distinct !DIAssignID()
!2935 = !DILocation(line: 1327, column: 5, scope: !2933)
!2936 = !DILocation(line: 1328, column: 21, scope: !2907)
!2937 = !DILocation(line: 1328, column: 5, scope: !2907)
!2938 = !DILocation(line: 1329, column: 26, scope: !2939)
!2939 = distinct !DILexicalBlock(scope: !2907, file: !265, line: 1329, column: 5)
!2940 = !DILocation(line: 1329, column: 19, scope: !2939, atomGroup: 209, atomRank: 1)
!2941 = !DILocation(line: 1329, column: 5, scope: !2907, atomGroup: 210, atomRank: 1)
!2942 = !DILocation(line: 1330, column: 20, scope: !2943)
!2943 = distinct !DILexicalBlock(scope: !2939, file: !265, line: 1329, column: 38)
!2944 = !DILocation(line: 1330, column: 9, scope: !2943)
!2945 = !DILocation(line: 1329, column: 34, scope: !2939, atomGroup: 7, atomRank: 2)
!2946 = !DILocation(line: 1329, column: 19, scope: !2939, atomGroup: 5, atomRank: 1)
!2947 = !DILocation(line: 1329, column: 5, scope: !2907, atomGroup: 6, atomRank: 1)
!2948 = distinct !{!2948, !2949, !2950}
!2949 = !DILocation(line: 1329, column: 5, scope: !2907)
!2950 = !DILocation(line: 1331, column: 5, scope: !2907)
!2951 = !DILocation(line: 1332, column: 21, scope: !2907)
!2952 = !DILocation(line: 1332, column: 5, scope: !2907)
!2953 = !DILocation(line: 1333, column: 5, scope: !2907)
!2954 = !DILocation(line: 1334, column: 10, scope: !2907)
!2955 = !DILocation(line: 1334, column: 16, scope: !2907, atomGroup: 9, atomRank: 1)
!2956 = distinct !DIAssignID()
!2957 = !DILocation(line: 1335, column: 10, scope: !2907)
!2958 = !DILocation(line: 1335, column: 16, scope: !2907, atomGroup: 10, atomRank: 1)
!2959 = distinct !DIAssignID()
!2960 = !DILocation(line: 1336, column: 10, scope: !2907)
!2961 = !DILocation(line: 1336, column: 15, scope: !2907, atomGroup: 11, atomRank: 1)
!2962 = distinct !DIAssignID()
!2963 = !DILocation(line: 1337, column: 10, scope: !2907)
!2964 = !DILocation(line: 1337, column: 20, scope: !2907, atomGroup: 12, atomRank: 1)
!2965 = distinct !DIAssignID()
!2966 = !DILocation(line: 1338, column: 10, scope: !2907)
!2967 = !DILocation(line: 1338, column: 15, scope: !2907, atomGroup: 13, atomRank: 1)
!2968 = distinct !DIAssignID()
!2969 = !DILocation(line: 1339, column: 19, scope: !2907, atomGroup: 14, atomRank: 2)
!2970 = !DILocation(line: 1339, column: 10, scope: !2907)
!2971 = !DILocation(line: 1339, column: 17, scope: !2907, atomGroup: 14, atomRank: 1)
!2972 = distinct !DIAssignID()
!2973 = !DILocation(line: 1340, column: 10, scope: !2907)
!2974 = !DILocation(line: 1340, column: 19, scope: !2907, atomGroup: 15, atomRank: 1)
!2975 = distinct !DIAssignID()
!2976 = !DILocation(line: 1341, column: 17, scope: !2907)
!2977 = !DILocation(line: 1341, column: 28, scope: !2907, atomGroup: 16, atomRank: 2)
!2978 = !DILocation(line: 1341, column: 14, scope: !2907, atomGroup: 16, atomRank: 1)
!2979 = distinct !DIAssignID()
!2980 = !DILocation(line: 1342, column: 10, scope: !2907)
!2981 = !DILocation(line: 1342, column: 19, scope: !2907, atomGroup: 17, atomRank: 1)
!2982 = distinct !DIAssignID()
!2983 = !DILocation(line: 1343, column: 36, scope: !2907)
!2984 = !DILocation(line: 1343, column: 25, scope: !2907)
!2985 = !DILocation(line: 1343, column: 5, scope: !2907)
!2986 = !DILocation(line: 1344, column: 1, scope: !2907)
!2987 = !DILocation(line: 1344, column: 1, scope: !2907, atomGroup: 18, atomRank: 1)
!2988 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !265, file: !265, line: 57, type: !875, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2989 = distinct !DISubprogram(name: "EftTrail_StartOwned", scope: !265, file: !265, line: 1347, type: !2990, scopeLine: 1347, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2993, keyInstructions: true)
!2990 = !DISubroutineType(types: !2991)
!2991 = !{null, !10, !59, !498, !498, !2992, !32}
!2992 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !189, size: 64)
!2993 = !{!2994, !2995, !2996, !2997, !2998, !2999, !3000, !3001, !3002}
!2994 = !DILocalVariable(name: "kind", arg: 1, scope: !2989, file: !265, line: 1347, type: !10)
!2995 = !DILocalVariable(name: "objId", arg: 2, scope: !2989, file: !265, line: 1347, type: !59)
!2996 = !DILocalVariable(name: "pos", arg: 3, scope: !2989, file: !265, line: 1347, type: !498)
!2997 = !DILocalVariable(name: "color", arg: 4, scope: !2989, file: !265, line: 1347, type: !498)
!2998 = !DILocalVariable(name: "tbl", arg: 5, scope: !2989, file: !265, line: 1347, type: !2992)
!2999 = !DILocalVariable(name: "width", arg: 6, scope: !2989, file: !265, line: 1347, type: !32)
!3000 = !DILocalVariable(name: "init", scope: !2989, file: !265, line: 1348, type: !184)
!3001 = !DILocalVariable(name: "dir", scope: !2989, file: !265, line: 1349, type: !40)
!3002 = !DILocalVariable(name: "i", scope: !2989, file: !265, line: 1350, type: !59)
!3003 = distinct !DIAssignID()
!3004 = !DILocation(line: 0, scope: !2989)
!3005 = distinct !DIAssignID()
!3006 = !DILocation(line: 1348, column: 5, scope: !2989)
!3007 = !DILocation(line: 1349, column: 5, scope: !2989)
!3008 = !DILocation(line: 1352, column: 5, scope: !2989)
!3009 = !DILocation(line: 1353, column: 9, scope: !2989)
!3010 = !DILocation(line: 1353, column: 11, scope: !2989, atomGroup: 1, atomRank: 1)
!3011 = distinct !DIAssignID()
!3012 = !DILocation(line: 1354, column: 5, scope: !2989)
!3013 = !DILocation(line: 1355, column: 10, scope: !2989)
!3014 = !DILocation(line: 1355, column: 16, scope: !2989, atomGroup: 2, atomRank: 1)
!3015 = distinct !DIAssignID()
!3016 = !DILocation(line: 1356, column: 10, scope: !2989)
!3017 = !DILocation(line: 1356, column: 15, scope: !2989, atomGroup: 3, atomRank: 1)
!3018 = distinct !DIAssignID()
!3019 = !DILocation(line: 1357, column: 10, scope: !2989)
!3020 = !DILocation(line: 1357, column: 16, scope: !2989, atomGroup: 4, atomRank: 1)
!3021 = distinct !DIAssignID()
!3022 = !DILocation(line: 1358, column: 9, scope: !3023)
!3023 = distinct !DILexicalBlock(scope: !2989, file: !265, line: 1358, column: 9)
!3024 = !DILocation(line: 1358, column: 9, scope: !3023, atomGroup: 5, atomRank: 2)
!3025 = !DILocation(line: 1358, column: 9, scope: !3023, atomGroup: 5, atomRank: 1)
!3026 = !DILocation(line: 1359, column: 20, scope: !3027, atomGroup: 6, atomRank: 1)
!3027 = distinct !DILexicalBlock(scope: !3023, file: !265, line: 1358, column: 33)
!3028 = distinct !DIAssignID()
!3029 = !DILocation(line: 1360, column: 5, scope: !3027)
!3030 = !DILocation(line: 1361, column: 21, scope: !2989)
!3031 = !DILocation(line: 1361, column: 5, scope: !2989)
!3032 = !DILocation(line: 1362, column: 26, scope: !3033)
!3033 = distinct !DILexicalBlock(scope: !2989, file: !265, line: 1362, column: 5)
!3034 = !DILocation(line: 1362, column: 19, scope: !3033, atomGroup: 225, atomRank: 1)
!3035 = !DILocation(line: 1362, column: 5, scope: !2989, atomGroup: 226, atomRank: 1)
!3036 = !DILocation(line: 1363, column: 20, scope: !3037)
!3037 = distinct !DILexicalBlock(scope: !3033, file: !265, line: 1362, column: 38)
!3038 = !DILocation(line: 1363, column: 9, scope: !3037)
!3039 = !DILocation(line: 1362, column: 34, scope: !3033, atomGroup: 10, atomRank: 2)
!3040 = !DILocation(line: 1362, column: 19, scope: !3033, atomGroup: 8, atomRank: 1)
!3041 = !DILocation(line: 1362, column: 5, scope: !2989, atomGroup: 9, atomRank: 1)
!3042 = distinct !{!3042, !3043, !3044}
!3043 = !DILocation(line: 1362, column: 5, scope: !2989)
!3044 = !DILocation(line: 1364, column: 5, scope: !2989)
!3045 = !DILocation(line: 1365, column: 21, scope: !2989)
!3046 = !DILocation(line: 1365, column: 5, scope: !2989)
!3047 = !DILocation(line: 1366, column: 5, scope: !2989)
!3048 = !DILocation(line: 1367, column: 21, scope: !2989)
!3049 = !DILocation(line: 1367, column: 5, scope: !2989)
!3050 = !DILocation(line: 1368, column: 10, scope: !2989)
!3051 = !DILocation(line: 1368, column: 16, scope: !2989, atomGroup: 12, atomRank: 1)
!3052 = distinct !DIAssignID()
!3053 = !DILocation(line: 1369, column: 10, scope: !2989)
!3054 = !DILocation(line: 1369, column: 16, scope: !2989, atomGroup: 13, atomRank: 1)
!3055 = distinct !DIAssignID()
!3056 = !DILocation(line: 1370, column: 10, scope: !2989)
!3057 = !DILocation(line: 1370, column: 15, scope: !2989, atomGroup: 14, atomRank: 1)
!3058 = distinct !DIAssignID()
!3059 = !DILocation(line: 1371, column: 10, scope: !2989)
!3060 = !DILocation(line: 1371, column: 20, scope: !2989, atomGroup: 15, atomRank: 1)
!3061 = distinct !DIAssignID()
!3062 = !DILocation(line: 1372, column: 10, scope: !2989)
!3063 = !DILocation(line: 1372, column: 16, scope: !2989, atomGroup: 16, atomRank: 1)
!3064 = distinct !DIAssignID()
!3065 = !DILocation(line: 1373, column: 10, scope: !2989)
!3066 = !DILocation(line: 1373, column: 17, scope: !2989, atomGroup: 17, atomRank: 1)
!3067 = distinct !DIAssignID()
!3068 = !DILocation(line: 1374, column: 10, scope: !2989)
!3069 = !DILocation(line: 1374, column: 15, scope: !2989, atomGroup: 18, atomRank: 1)
!3070 = distinct !DIAssignID()
!3071 = !DILocation(line: 1375, column: 16, scope: !2989, atomGroup: 19, atomRank: 2)
!3072 = !DILocation(line: 1375, column: 14, scope: !2989, atomGroup: 19, atomRank: 1)
!3073 = distinct !DIAssignID()
!3074 = !DILocation(line: 1376, column: 10, scope: !2989)
!3075 = !DILocation(line: 1376, column: 19, scope: !2989, atomGroup: 20, atomRank: 1)
!3076 = distinct !DIAssignID()
!3077 = !DILocation(line: 1377, column: 10, scope: !2989)
!3078 = !DILocation(line: 1377, column: 19, scope: !2989, atomGroup: 21, atomRank: 1)
!3079 = distinct !DIAssignID()
!3080 = !DILocation(line: 1378, column: 10, scope: !2989)
!3081 = !DILocation(line: 1378, column: 17, scope: !2989, atomGroup: 22, atomRank: 1)
!3082 = distinct !DIAssignID()
!3083 = !DILocalVariable(name: "w", arg: 1, scope: !3084, file: !265, line: 1658, type: !3087)
!3084 = distinct !DISubprogram(name: "EftTrail_SetTextures", scope: !265, file: !265, line: 1658, type: !3085, scopeLine: 1658, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3088, keyInstructions: true)
!3085 = !DISubroutineType(types: !3086)
!3086 = !{null, !3087, !415}
!3087 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !184, size: 64)
!3088 = !{!3083, !3089, !3090}
!3089 = !DILocalVariable(name: "src", arg: 2, scope: !3084, file: !265, line: 1658, type: !415)
!3090 = !DILocalVariable(name: "i", scope: !3084, file: !265, line: 1659, type: !59)
!3091 = !DILocation(line: 0, scope: !3084, inlinedAt: !3092)
!3092 = distinct !DILocation(line: 1379, column: 5, scope: !2989)
!3093 = !DILocation(line: 1662, column: 21, scope: !3094, inlinedAt: !3092, atomGroup: 4, atomRank: 1)
!3094 = distinct !DILexicalBlock(scope: !3095, file: !265, line: 1661, column: 29)
!3095 = distinct !DILexicalBlock(scope: !3084, file: !265, line: 1661, column: 5)
!3096 = distinct !DIAssignID()
!3097 = !DILocation(line: 1662, column: 9, scope: !3094, inlinedAt: !3092)
!3098 = !DILocation(line: 1662, column: 21, scope: !3094, inlinedAt: !3092)
!3099 = !DILocation(line: 1662, column: 21, scope: !3094, inlinedAt: !3092, atomGroup: 213, atomRank: 1)
!3100 = distinct !DIAssignID()
!3101 = !DILocation(line: 1662, column: 21, scope: !3094, inlinedAt: !3092, atomGroup: 217, atomRank: 1)
!3102 = distinct !DIAssignID()
!3103 = !DILocation(line: 1662, column: 21, scope: !3094, inlinedAt: !3092, atomGroup: 221, atomRank: 1)
!3104 = distinct !DIAssignID()
!3105 = !DILocation(line: 1380, column: 25, scope: !2989)
!3106 = !DILocation(line: 1380, column: 36, scope: !2989)
!3107 = !DILocation(line: 1380, column: 5, scope: !2989)
!3108 = !DILocation(line: 1381, column: 1, scope: !2989)
!3109 = !DILocation(line: 1381, column: 1, scope: !2989, atomGroup: 23, atomRank: 1)
!3110 = !DILocation(line: 0, scope: !3084)
!3111 = !DILocation(line: 1662, column: 21, scope: !3094, atomGroup: 4, atomRank: 1)
!3112 = !DILocation(line: 1662, column: 9, scope: !3094)
!3113 = !DILocation(line: 1662, column: 21, scope: !3094)
!3114 = !DILocation(line: 1662, column: 21, scope: !3094, atomGroup: 213, atomRank: 1)
!3115 = !DILocation(line: 1662, column: 21, scope: !3094, atomGroup: 217, atomRank: 1)
!3116 = !DILocation(line: 1662, column: 21, scope: !3094, atomGroup: 221, atomRank: 1)
!3117 = !DILocation(line: 1664, column: 1, scope: !3084, atomGroup: 7, atomRank: 1)
!3118 = distinct !DISubprogram(name: "EftTrail_End", scope: !265, file: !265, line: 1384, type: !1425, scopeLine: 1384, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3119, keyInstructions: true)
!3119 = !{!3120, !3121, !3122}
!3120 = !DILocalVariable(name: "task", arg: 1, scope: !3118, file: !265, line: 1384, type: !549)
!3121 = !DILocalVariable(name: "frames", arg: 2, scope: !3118, file: !265, line: 1384, type: !59)
!3122 = !DILocalVariable(name: "w", scope: !3118, file: !265, line: 1385, type: !183)
!3123 = !DILocation(line: 0, scope: !3118)
!3124 = !DILocation(line: 1387, column: 14, scope: !3125, atomGroup: 1, atomRank: 2)
!3125 = distinct !DILexicalBlock(scope: !3118, file: !265, line: 1387, column: 9)
!3126 = !DILocation(line: 1387, column: 14, scope: !3125, atomGroup: 1, atomRank: 1)
!3127 = !DILocation(line: 1390, column: 15, scope: !3128)
!3128 = distinct !DILexicalBlock(scope: !3118, file: !265, line: 1390, column: 9)
!3129 = !DILocation(line: 1390, column: 9, scope: !3128)
!3130 = !DILocation(line: 1390, column: 22, scope: !3128, atomGroup: 3, atomRank: 2)
!3131 = !DILocation(line: 1390, column: 22, scope: !3128, atomGroup: 3, atomRank: 1)
!3132 = !DILocation(line: 1393, column: 15, scope: !3118)
!3133 = !DILocation(line: 1393, column: 15, scope: !3118, atomGroup: 5, atomRank: 2)
!3134 = !DILocation(line: 1394, column: 8, scope: !3118)
!3135 = !DILocation(line: 1394, column: 19, scope: !3118, atomGroup: 6, atomRank: 1)
!3136 = !DILocation(line: 1395, column: 8, scope: !3118)
!3137 = !DILocation(line: 1395, column: 14, scope: !3118)
!3138 = !DILocation(line: 1395, column: 14, scope: !3118, atomGroup: 7, atomRank: 2)
!3139 = !DILocation(line: 1395, column: 14, scope: !3118, atomGroup: 7, atomRank: 1)
!3140 = !DILocation(line: 1396, column: 1, scope: !3118)
!3141 = !DILocation(line: 1396, column: 1, scope: !3118, atomGroup: 8, atomRank: 1)
!3142 = distinct !DISubprogram(name: "EftTrail_Update", scope: !265, file: !265, line: 1482, type: !585, scopeLine: 1482, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3143, keyInstructions: true)
!3143 = !{!3144, !3145, !3146, !3147, !3148, !3153}
!3144 = !DILocalVariable(name: "task", arg: 1, scope: !3142, file: !265, line: 1482, type: !549)
!3145 = !DILocalVariable(name: "w", scope: !3142, file: !265, line: 1483, type: !183)
!3146 = !DILocalVariable(name: "v", scope: !3142, file: !265, line: 1484, type: !40)
!3147 = !DILocalVariable(name: "i", scope: !3142, file: !265, line: 1485, type: !59)
!3148 = !DILocalVariable(name: "pos", scope: !3149, file: !265, line: 1489, type: !98)
!3149 = distinct !DILexicalBlock(scope: !3150, file: !265, line: 1488, column: 30)
!3150 = distinct !DILexicalBlock(scope: !3151, file: !265, line: 1488, column: 13)
!3151 = distinct !DILexicalBlock(scope: !3152, file: !265, line: 1487, column: 55)
!3152 = distinct !DILexicalBlock(scope: !3142, file: !265, line: 1487, column: 9)
!3153 = !DILocalVariable(name: "dir", scope: !3149, file: !265, line: 1490, type: !98)
!3154 = distinct !DIAssignID()
!3155 = !DILocation(line: 0, scope: !3142)
!3156 = !DILocation(line: 1483, column: 41, scope: !3142)
!3157 = !DILocation(line: 1483, column: 41, scope: !3142, atomGroup: 1, atomRank: 2)
!3158 = !DILocation(line: 1484, column: 5, scope: !3142)
!3159 = !DILocation(line: 1487, column: 38, scope: !3152)
!3160 = !DILocation(line: 1487, column: 48, scope: !3152)
!3161 = !DILocation(line: 1487, column: 45, scope: !3152)
!3162 = !DILocation(line: 1487, column: 10, scope: !3152)
!3163 = !DILocation(line: 1487, column: 10, scope: !3152, atomGroup: 2, atomRank: 2)
!3164 = !DILocation(line: 1487, column: 9, scope: !3152, atomGroup: 2, atomRank: 1)
!3165 = !DILocation(line: 1488, column: 18, scope: !3150)
!3166 = !DILocation(line: 1488, column: 24, scope: !3150)
!3167 = !DILocation(line: 1488, column: 24, scope: !3150, atomGroup: 3, atomRank: 2)
!3168 = !DILocation(line: 1488, column: 13, scope: !3150, atomGroup: 3, atomRank: 1)
!3169 = !DILocation(line: 1492, column: 25, scope: !3149)
!3170 = !DILocation(line: 1492, column: 38, scope: !3171, atomGroup: 231, atomRank: 1)
!3171 = distinct !DILexicalBlock(scope: !3149, file: !265, line: 1492, column: 13)
!3172 = !DILocation(line: 1492, column: 13, scope: !3149, atomGroup: 232, atomRank: 1)
!3173 = !DILocation(line: 1492, scope: !3149, atomGroup: 4, atomRank: 2)
!3174 = !DILocation(line: 1493, column: 28, scope: !3175)
!3175 = distinct !DILexicalBlock(scope: !3171, file: !265, line: 1492, column: 48)
!3176 = !DILocation(line: 1493, column: 27, scope: !3175)
!3177 = !DILocation(line: 1493, column: 40, scope: !3175)
!3178 = !DILocation(line: 1493, column: 39, scope: !3175)
!3179 = !DILocation(line: 1493, column: 17, scope: !3175)
!3180 = !DILocation(line: 1492, column: 38, scope: !3171, atomGroup: 5, atomRank: 1)
!3181 = !DILocation(line: 1492, column: 13, scope: !3149, atomGroup: 6, atomRank: 1)
!3182 = distinct !{!3182, !3183, !3184}
!3183 = !DILocation(line: 1492, column: 13, scope: !3149)
!3184 = !DILocation(line: 1494, column: 13, scope: !3149)
!3185 = !DILocation(line: 1495, column: 23, scope: !3149, atomGroup: 9, atomRank: 2)
!3186 = !DILocation(line: 0, scope: !3149)
!3187 = !DILocation(line: 1496, column: 29, scope: !3149)
!3188 = !DILocation(line: 1496, column: 26, scope: !3149)
!3189 = !DILocation(line: 1496, column: 37, scope: !3149)
!3190 = !DILocation(line: 1496, column: 13, scope: !3149)
!3191 = !DILocation(line: 1497, column: 23, scope: !3149, atomGroup: 10, atomRank: 2)
!3192 = !DILocation(line: 1498, column: 13, scope: !3149)
!3193 = !DILocation(line: 1499, column: 35, scope: !3149)
!3194 = !DILocation(line: 1499, column: 13, scope: !3149)
!3195 = !DILocation(line: 1500, column: 22, scope: !3149)
!3196 = !DILocation(line: 1500, column: 13, scope: !3149)
!3197 = !DILocation(line: 1501, column: 13, scope: !3149)
!3198 = !DILocation(line: 1502, column: 36, scope: !3149)
!3199 = !DILocation(line: 1502, column: 13, scope: !3149)
!3200 = !DILocation(line: 1503, column: 27, scope: !3149)
!3201 = !DILocation(line: 1503, column: 23, scope: !3149)
!3202 = !DILocation(line: 1503, column: 13, scope: !3149)
!3203 = !DILocation(line: 1510, column: 16, scope: !3204)
!3204 = distinct !DILexicalBlock(scope: !3151, file: !265, line: 1510, column: 13)
!3205 = !DILocation(line: 1510, column: 22, scope: !3204)
!3206 = !DILocation(line: 1510, column: 22, scope: !3204, atomGroup: 15, atomRank: 2)
!3207 = !DILocation(line: 1504, column: 9, scope: !3149)
!3208 = !DILocation(line: 1505, column: 24, scope: !3151)
!3209 = !DILocation(line: 1505, column: 12, scope: !3151)
!3210 = !DILocation(line: 1505, column: 18, scope: !3151)
!3211 = !DILocation(line: 1505, column: 18, scope: !3151, atomGroup: 11, atomRank: 2)
!3212 = !DILocation(line: 1506, column: 22, scope: !3213, atomGroup: 12, atomRank: 2)
!3213 = distinct !DILexicalBlock(scope: !3151, file: !265, line: 1506, column: 13)
!3214 = !DILocation(line: 1506, column: 22, scope: !3213, atomGroup: 12, atomRank: 1)
!3215 = !DILocation(line: 0, scope: !3151)
!3216 = !DILocation(line: 1509, column: 23, scope: !3151)
!3217 = !DILocation(line: 1509, column: 12, scope: !3151)
!3218 = !DILocation(line: 1509, column: 17, scope: !3151)
!3219 = !DILocation(line: 1509, column: 17, scope: !3151, atomGroup: 14, atomRank: 2)
!3220 = !DILocation(line: 1509, column: 17, scope: !3151, atomGroup: 14, atomRank: 1)
!3221 = !DILocation(line: 1510, column: 22, scope: !3204, atomGroup: 15, atomRank: 1)
!3222 = !DILocation(line: 1511, column: 28, scope: !3223)
!3223 = distinct !DILexicalBlock(scope: !3204, file: !265, line: 1510, column: 27)
!3224 = !DILocation(line: 1511, column: 45, scope: !3223)
!3225 = !DILocation(line: 1511, column: 37, scope: !3223)
!3226 = !DILocation(line: 1511, column: 35, scope: !3223)
!3227 = !DILocation(line: 1511, column: 16, scope: !3223)
!3228 = !DILocation(line: 1511, column: 22, scope: !3223)
!3229 = !DILocation(line: 1511, column: 22, scope: !3223, atomGroup: 16, atomRank: 2)
!3230 = !DILocation(line: 1511, column: 22, scope: !3223, atomGroup: 16, atomRank: 1)
!3231 = !DILocation(line: 1512, column: 26, scope: !3232, atomGroup: 17, atomRank: 2)
!3232 = distinct !DILexicalBlock(scope: !3223, file: !265, line: 1512, column: 17)
!3233 = !DILocation(line: 1512, column: 26, scope: !3232, atomGroup: 17, atomRank: 1)
!3234 = !DILocation(line: 1513, column: 17, scope: !3235)
!3235 = distinct !DILexicalBlock(scope: !3232, file: !265, line: 1512, column: 44)
!3236 = !DILocation(line: 1514, column: 13, scope: !3235)
!3237 = !DILocation(line: 1516, column: 16, scope: !3238)
!3238 = distinct !DILexicalBlock(scope: !3151, file: !265, line: 1516, column: 13)
!3239 = !DILocation(line: 1516, column: 21, scope: !3238, atomGroup: 18, atomRank: 2)
!3240 = !DILocation(line: 1516, column: 21, scope: !3238, atomGroup: 18, atomRank: 1)
!3241 = !DILocation(line: 1517, column: 17, scope: !3242, atomGroup: 19, atomRank: 2)
!3242 = distinct !DILexicalBlock(scope: !3243, file: !265, line: 1517, column: 17)
!3243 = distinct !DILexicalBlock(scope: !3238, file: !265, line: 1516, column: 27)
!3244 = !DILocation(line: 1517, column: 17, scope: !3242, atomGroup: 19, atomRank: 1)
!3245 = !DILocation(line: 1517, column: 27, scope: !3242, atomGroup: 20, atomRank: 2)
!3246 = !DILocation(line: 1517, column: 27, scope: !3242, atomGroup: 20, atomRank: 1)
!3247 = !DILocation(line: 1518, column: 17, scope: !3248)
!3248 = distinct !DILexicalBlock(scope: !3242, file: !265, line: 1517, column: 33)
!3249 = !DILocation(line: 1519, column: 13, scope: !3248)
!3250 = !DILocation(line: 1522, column: 29, scope: !3142)
!3251 = !DILocalVariable(name: "w", arg: 1, scope: !3252, file: !265, line: 1641, type: !3087)
!3252 = distinct !DISubprogram(name: "EftTrail_UpdateTextures", scope: !265, file: !265, line: 1641, type: !3253, scopeLine: 1641, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3255, keyInstructions: true)
!3253 = !DISubroutineType(types: !3254)
!3254 = !{null, !3087}
!3255 = !{!3251, !3256}
!3256 = !DILocalVariable(name: "i", scope: !3252, file: !265, line: 1642, type: !59)
!3257 = !DILocation(line: 0, scope: !3252, inlinedAt: !3258)
!3258 = distinct !DILocation(line: 1522, column: 5, scope: !3142)
!3259 = !DILocation(line: 1644, column: 14, scope: !3260, inlinedAt: !3258)
!3260 = distinct !DILexicalBlock(scope: !3252, file: !265, line: 1644, column: 9)
!3261 = !DILocation(line: 1644, column: 19, scope: !3260, inlinedAt: !3258)
!3262 = !DILocation(line: 1644, column: 37, scope: !3260, inlinedAt: !3258)
!3263 = !DILocation(line: 1644, column: 31, scope: !3260, inlinedAt: !3258)
!3264 = !DILocation(line: 1644, column: 26, scope: !3260, inlinedAt: !3258)
!3265 = !DILocation(line: 1644, column: 26, scope: !3260, inlinedAt: !3258, atomGroup: 1, atomRank: 2)
!3266 = !DILocation(line: 0, scope: !3260, inlinedAt: !3258)
!3267 = !DILocation(line: 1644, column: 9, scope: !3260, inlinedAt: !3258, atomGroup: 1, atomRank: 1)
!3268 = !DILocation(line: 1651, column: 9, scope: !3269, inlinedAt: !3258, atomGroup: 228, atomRank: 1)
!3269 = distinct !DILexicalBlock(scope: !3260, file: !265, line: 1650, column: 12)
!3270 = !DILocation(line: 1651, column: 23, scope: !3271, inlinedAt: !3258, atomGroup: 11, atomRank: 1)
!3271 = distinct !DILexicalBlock(scope: !3269, file: !265, line: 1651, column: 9)
!3272 = !DILocation(line: 1651, column: 9, scope: !3269, inlinedAt: !3258)
!3273 = !DILocation(line: 1645, column: 9, scope: !3274, inlinedAt: !3258, atomGroup: 230, atomRank: 1)
!3274 = distinct !DILexicalBlock(scope: !3260, file: !265, line: 1644, column: 49)
!3275 = !DILocation(line: 1646, column: 42, scope: !3276, inlinedAt: !3258)
!3276 = distinct !DILexicalBlock(scope: !3277, file: !265, line: 1645, column: 43)
!3277 = distinct !DILexicalBlock(scope: !3274, file: !265, line: 1645, column: 9)
!3278 = !DILocation(line: 1646, column: 26, scope: !3276, inlinedAt: !3258, atomGroup: 5, atomRank: 2)
!3279 = !DILocation(line: 1646, column: 13, scope: !3276, inlinedAt: !3258)
!3280 = !DILocation(line: 1646, column: 24, scope: !3276, inlinedAt: !3258, atomGroup: 5, atomRank: 1)
!3281 = !DILocation(line: 1647, column: 16, scope: !3276, inlinedAt: !3258)
!3282 = !DILocation(line: 1647, column: 28, scope: !3276, inlinedAt: !3258)
!3283 = !DILocation(line: 1647, column: 13, scope: !3276, inlinedAt: !3258)
!3284 = !DILocation(line: 1647, column: 47, scope: !3276, inlinedAt: !3258, atomGroup: 6, atomRank: 1)
!3285 = !DILocation(line: 1645, column: 39, scope: !3277, inlinedAt: !3258, atomGroup: 7, atomRank: 2)
!3286 = !DILocation(line: 1645, column: 28, scope: !3277, inlinedAt: !3258)
!3287 = !DILocation(line: 1645, column: 23, scope: !3277, inlinedAt: !3258, atomGroup: 3, atomRank: 1)
!3288 = !DILocation(line: 1645, column: 9, scope: !3274, inlinedAt: !3258, atomGroup: 4, atomRank: 1)
!3289 = distinct !{!3289, !3290, !3291}
!3290 = !DILocation(line: 1645, column: 9, scope: !3274, inlinedAt: !3258)
!3291 = !DILocation(line: 1648, column: 9, scope: !3274, inlinedAt: !3258)
!3292 = !DILocation(line: 1649, column: 35, scope: !3274, inlinedAt: !3258)
!3293 = !DILocation(line: 1649, column: 12, scope: !3274, inlinedAt: !3258)
!3294 = !DILocation(line: 1649, column: 24, scope: !3274, inlinedAt: !3258)
!3295 = !DILocation(line: 1649, column: 29, scope: !3274, inlinedAt: !3258)
!3296 = !DILocation(line: 1649, column: 17, scope: !3274, inlinedAt: !3258)
!3297 = !DILocation(line: 1649, column: 24, scope: !3274, inlinedAt: !3258, atomGroup: 9, atomRank: 2)
!3298 = !DILocation(line: 1649, column: 24, scope: !3274, inlinedAt: !3258, atomGroup: 9, atomRank: 1)
!3299 = !DILocation(line: 1650, column: 5, scope: !3274, inlinedAt: !3258)
!3300 = !DILocation(line: 1652, column: 26, scope: !3301, inlinedAt: !3258)
!3301 = distinct !DILexicalBlock(scope: !3271, file: !265, line: 1651, column: 43)
!3302 = !DILocation(line: 1652, column: 55, scope: !3301, inlinedAt: !3258, atomGroup: 13, atomRank: 2)
!3303 = !DILocation(line: 1652, column: 13, scope: !3301, inlinedAt: !3258)
!3304 = !DILocation(line: 1652, column: 24, scope: !3301, inlinedAt: !3258, atomGroup: 13, atomRank: 1)
!3305 = !DILocation(line: 1651, column: 39, scope: !3271, inlinedAt: !3258, atomGroup: 14, atomRank: 2)
!3306 = !DILocation(line: 1652, column: 55, scope: !3301, inlinedAt: !3258, atomGroup: 273, atomRank: 2)
!3307 = !DILocation(line: 1652, column: 24, scope: !3301, inlinedAt: !3258, atomGroup: 273, atomRank: 1)
!3308 = !DILocation(line: 1651, column: 39, scope: !3271, inlinedAt: !3258, atomGroup: 274, atomRank: 2)
!3309 = !DILocation(line: 1652, column: 55, scope: !3301, inlinedAt: !3258, atomGroup: 277, atomRank: 2)
!3310 = !DILocation(line: 1652, column: 24, scope: !3301, inlinedAt: !3258, atomGroup: 277, atomRank: 1)
!3311 = !DILocation(line: 1651, column: 39, scope: !3271, inlinedAt: !3258, atomGroup: 278, atomRank: 2)
!3312 = !DILocation(line: 1652, column: 55, scope: !3301, inlinedAt: !3258, atomGroup: 281, atomRank: 2)
!3313 = !DILocation(line: 1652, column: 24, scope: !3301, inlinedAt: !3258, atomGroup: 281, atomRank: 1)
!3314 = !DILocation(line: 1651, column: 39, scope: !3271, inlinedAt: !3258, atomGroup: 282, atomRank: 2)
!3315 = !DILocation(line: 1651, column: 9, scope: !3269, inlinedAt: !3258, atomGroup: 284, atomRank: 1)
!3316 = distinct !{!3316, !3272, !3317}
!3317 = !DILocation(line: 1653, column: 9, scope: !3269, inlinedAt: !3258)
!3318 = !DILocation(line: 1651, column: 9, scope: !3269, inlinedAt: !3258, atomGroup: 12, atomRank: 1)
!3319 = !DILocation(line: 1652, column: 55, scope: !3301, inlinedAt: !3258, atomGroup: 269, atomRank: 2)
!3320 = !DILocation(line: 1652, column: 24, scope: !3301, inlinedAt: !3258, atomGroup: 269, atomRank: 1)
!3321 = !DILocation(line: 1651, column: 39, scope: !3271, inlinedAt: !3258, atomGroup: 270, atomRank: 2)
!3322 = !DILocation(line: 1651, column: 9, scope: !3269, inlinedAt: !3258, atomGroup: 272, atomRank: 1)
!3323 = distinct !{!3323, !3324}
!3324 = !{!"llvm.loop.unroll.disable"}
!3325 = !DILocation(line: 1523, column: 1, scope: !3142)
!3326 = !DILocation(line: 1523, column: 1, scope: !3142, atomGroup: 21, atomRank: 1)
!3327 = distinct !DISubprogram(name: "EftTrail_SetColor", scope: !265, file: !265, line: 1399, type: !3328, scopeLine: 1399, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3330, keyInstructions: true)
!3328 = !DISubroutineType(types: !3329)
!3329 = !{null, !549, !498}
!3330 = !{!3331, !3332}
!3331 = !DILocalVariable(name: "task", arg: 1, scope: !3327, file: !265, line: 1399, type: !549)
!3332 = !DILocalVariable(name: "color", arg: 2, scope: !3327, file: !265, line: 1399, type: !498)
!3333 = !DILocation(line: 0, scope: !3327)
!3334 = !DILocation(line: 1400, column: 14, scope: !3335, atomGroup: 1, atomRank: 2)
!3335 = distinct !DILexicalBlock(scope: !3327, file: !265, line: 1400, column: 9)
!3336 = !DILocation(line: 1400, column: 14, scope: !3335, atomGroup: 1, atomRank: 1)
!3337 = !DILocation(line: 1403, column: 15, scope: !3338)
!3338 = distinct !DILexicalBlock(scope: !3327, file: !265, line: 1403, column: 9)
!3339 = !DILocation(line: 1403, column: 9, scope: !3338)
!3340 = !DILocation(line: 1403, column: 22, scope: !3338, atomGroup: 3, atomRank: 2)
!3341 = !DILocation(line: 1403, column: 22, scope: !3338, atomGroup: 3, atomRank: 1)
!3342 = !DILocation(line: 1406, column: 51, scope: !3327)
!3343 = !DILocation(line: 1406, column: 58, scope: !3327)
!3344 = !DILocation(line: 1406, column: 15, scope: !3327)
!3345 = !DILocation(line: 1406, column: 5, scope: !3327)
!3346 = !DILocation(line: 1407, column: 1, scope: !3327)
!3347 = !DILocation(line: 1407, column: 1, scope: !3327, atomGroup: 5, atomRank: 1)
!3348 = distinct !DISubprogram(name: "EftTrail_GetPos", scope: !265, file: !265, line: 1410, type: !3328, scopeLine: 1410, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3349, keyInstructions: true)
!3349 = !{!3350, !3351}
!3350 = !DILocalVariable(name: "task", arg: 1, scope: !3348, file: !265, line: 1410, type: !549)
!3351 = !DILocalVariable(name: "out", arg: 2, scope: !3348, file: !265, line: 1410, type: !498)
!3352 = !DILocation(line: 0, scope: !3348)
!3353 = !DILocation(line: 1411, column: 14, scope: !3354, atomGroup: 1, atomRank: 2)
!3354 = distinct !DILexicalBlock(scope: !3348, file: !265, line: 1411, column: 9)
!3355 = !DILocation(line: 1411, column: 14, scope: !3354, atomGroup: 1, atomRank: 1)
!3356 = !DILocation(line: 1414, column: 15, scope: !3357)
!3357 = distinct !DILexicalBlock(scope: !3348, file: !265, line: 1414, column: 9)
!3358 = !DILocation(line: 1414, column: 9, scope: !3357)
!3359 = !DILocation(line: 1414, column: 22, scope: !3357, atomGroup: 3, atomRank: 2)
!3360 = !DILocation(line: 1414, column: 22, scope: !3357, atomGroup: 3, atomRank: 1)
!3361 = !DILocation(line: 1417, column: 56, scope: !3348)
!3362 = !DILocation(line: 1417, column: 63, scope: !3348)
!3363 = !DILocation(line: 1417, column: 20, scope: !3348)
!3364 = !DILocation(line: 1417, column: 5, scope: !3348)
!3365 = !DILocation(line: 1418, column: 1, scope: !3348)
!3366 = !DILocation(line: 1418, column: 1, scope: !3348, atomGroup: 5, atomRank: 1)
!3367 = distinct !DISubprogram(name: "EftTrail_SetPos", scope: !265, file: !265, line: 1421, type: !3328, scopeLine: 1421, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3368, keyInstructions: true)
!3368 = !{!3369, !3370}
!3369 = !DILocalVariable(name: "task", arg: 1, scope: !3367, file: !265, line: 1421, type: !549)
!3370 = !DILocalVariable(name: "pos", arg: 2, scope: !3367, file: !265, line: 1421, type: !498)
!3371 = !DILocation(line: 0, scope: !3367)
!3372 = !DILocation(line: 1422, column: 14, scope: !3373, atomGroup: 1, atomRank: 2)
!3373 = distinct !DILexicalBlock(scope: !3367, file: !265, line: 1422, column: 9)
!3374 = !DILocation(line: 1422, column: 14, scope: !3373, atomGroup: 1, atomRank: 1)
!3375 = !DILocation(line: 1425, column: 15, scope: !3376)
!3376 = distinct !DILexicalBlock(scope: !3367, file: !265, line: 1425, column: 9)
!3377 = !DILocation(line: 1425, column: 9, scope: !3376)
!3378 = !DILocation(line: 1425, column: 22, scope: !3376, atomGroup: 3, atomRank: 2)
!3379 = !DILocation(line: 1425, column: 22, scope: !3376, atomGroup: 3, atomRank: 1)
!3380 = !DILocation(line: 1428, column: 51, scope: !3367)
!3381 = !DILocation(line: 1428, column: 58, scope: !3367)
!3382 = !DILocation(line: 1428, column: 15, scope: !3367)
!3383 = !DILocation(line: 1428, column: 5, scope: !3367)
!3384 = !DILocation(line: 1429, column: 1, scope: !3367)
!3385 = !DILocation(line: 1429, column: 1, scope: !3367, atomGroup: 5, atomRank: 1)
!3386 = distinct !DISubprogram(name: "EftTrail_SetWidth", scope: !265, file: !265, line: 1432, type: !3387, scopeLine: 1432, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3389, keyInstructions: true)
!3387 = !DISubroutineType(types: !3388)
!3388 = !{null, !549, !32}
!3389 = !{!3390, !3391, !3392}
!3390 = !DILocalVariable(name: "task", arg: 1, scope: !3386, file: !265, line: 1432, type: !549)
!3391 = !DILocalVariable(name: "width", arg: 2, scope: !3386, file: !265, line: 1432, type: !32)
!3392 = !DILocalVariable(name: "w", scope: !3386, file: !265, line: 1433, type: !183)
!3393 = !DILocation(line: 0, scope: !3386)
!3394 = !DILocation(line: 1435, column: 14, scope: !3395, atomGroup: 1, atomRank: 2)
!3395 = distinct !DILexicalBlock(scope: !3386, file: !265, line: 1435, column: 9)
!3396 = !DILocation(line: 1435, column: 14, scope: !3395, atomGroup: 1, atomRank: 1)
!3397 = !DILocation(line: 1438, column: 15, scope: !3398)
!3398 = distinct !DILexicalBlock(scope: !3386, file: !265, line: 1438, column: 9)
!3399 = !DILocation(line: 1438, column: 9, scope: !3398)
!3400 = !DILocation(line: 1438, column: 22, scope: !3398, atomGroup: 3, atomRank: 2)
!3401 = !DILocation(line: 1438, column: 22, scope: !3398, atomGroup: 3, atomRank: 1)
!3402 = !DILocation(line: 1441, column: 15, scope: !3386)
!3403 = !DILocation(line: 1441, column: 15, scope: !3386, atomGroup: 5, atomRank: 2)
!3404 = !DILocation(line: 1442, column: 8, scope: !3386)
!3405 = !DILocation(line: 1442, column: 14, scope: !3386, atomGroup: 6, atomRank: 1)
!3406 = !DILocation(line: 1443, column: 8, scope: !3386)
!3407 = !DILocation(line: 1443, column: 15, scope: !3386, atomGroup: 7, atomRank: 1)
!3408 = !DILocation(line: 1444, column: 1, scope: !3386)
!3409 = !DILocation(line: 1444, column: 1, scope: !3386, atomGroup: 8, atomRank: 1)
!3410 = distinct !DISubprogram(name: "EftTrailMgr_Init", scope: !265, file: !265, line: 1447, type: !585, scopeLine: 1447, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3411, keyInstructions: true)
!3411 = !{!3412, !3413, !3415}
!3412 = !DILocalVariable(name: "task", arg: 1, scope: !3410, file: !265, line: 1447, type: !549)
!3413 = !DILocalVariable(name: "__r2l32", scope: !3414, file: !265, line: 1448, type: !18)
!3414 = distinct !DILexicalBlock(scope: !3410, file: !265, line: 1448, column: 18)
!3415 = !DILocalVariable(name: "__r2l33", scope: !3414, file: !265, line: 1448, type: !59)
!3416 = !DILocation(line: 0, scope: !3410)
!3417 = !DILocation(line: 0, scope: !3414)
!3418 = !DILocation(line: 1448, column: 88, scope: !3414, atomGroup: 3, atomRank: 2)
!3419 = !DILocation(line: 1448, column: 111, scope: !3414, atomGroup: 1, atomRank: 2)
!3420 = !DILocation(line: 1448, column: 17, scope: !3410, atomGroup: 1, atomRank: 2)
!3421 = !DILocation(line: 1448, column: 15, scope: !3410, atomGroup: 1, atomRank: 1)
!3422 = !DILocation(line: 1449, column: 5, scope: !3410)
!3423 = !DILocation(line: 1450, column: 23, scope: !3410, atomGroup: 4, atomRank: 3)
!3424 = !DILocation(line: 1450, column: 23, scope: !3410, atomGroup: 4, atomRank: 2)
!3425 = !DILocation(line: 1450, column: 5, scope: !3410)
!3426 = !DILocation(line: 1450, column: 21, scope: !3410, atomGroup: 4, atomRank: 1)
!3427 = !DILocation(line: 1451, column: 1, scope: !3410, atomGroup: 5, atomRank: 1)
!3428 = distinct !DISubprogram(name: "EftTrailMgr_Term", scope: !265, file: !265, line: 1454, type: !585, scopeLine: 1454, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3429, keyInstructions: true)
!3429 = !{!3430, !3431, !3440}
!3430 = !DILocalVariable(name: "task", arg: 1, scope: !3428, file: !265, line: 1454, type: !549)
!3431 = !DILocalVariable(name: "__r2l34", scope: !3432, file: !265, line: 1455, type: !3433)
!3432 = distinct !DILexicalBlock(scope: !3428, file: !265, line: 1455, column: 6)
!3433 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3434, size: 32)
!3434 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTrailMgr", file: !5, line: 348, baseType: !3435)
!3435 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTrailMgr", file: !5, line: 344, size: 2176, elements: !3436)
!3436 = !{!3437, !3438, !3439}
!3437 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !3435, file: !5, line: 345, baseType: !99, size: 32)
!3438 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !3435, file: !5, line: 346, baseType: !59, size: 32, offset: 32)
!3439 = !DIDerivedType(tag: DW_TAG_member, name: "tbl", scope: !3435, file: !5, line: 347, baseType: !189, size: 2112, offset: 64)
!3440 = !DILocalVariable(name: "__r2l35", scope: !3432, file: !265, line: 1455, type: !59)
!3441 = !DILocation(line: 0, scope: !3428)
!3442 = !DILocation(line: 1455, column: 31, scope: !3432, atomGroup: 1, atomRank: 2)
!3443 = !DILocation(line: 0, scope: !3432)
!3444 = !DILocation(line: 1455, column: 66, scope: !3432, atomGroup: 2, atomRank: 2)
!3445 = !DILocation(line: 1455, column: 111, scope: !3432)
!3446 = !DILocation(line: 1455, column: 89, scope: !3432)
!3447 = !DILocation(line: 1456, column: 15, scope: !3428, atomGroup: 3, atomRank: 1)
!3448 = !DILocation(line: 1457, column: 1, scope: !3428, atomGroup: 4, atomRank: 1)
!3449 = distinct !DISubprogram(name: "EftTrailMgr_Update", scope: !265, file: !265, line: 1460, type: !585, scopeLine: 1460, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3450, keyInstructions: true)
!3450 = !{!3451}
!3451 = !DILocalVariable(name: "task", arg: 1, scope: !3449, file: !265, line: 1460, type: !549)
!3452 = !DILocation(line: 0, scope: !3449)
!3453 = !DILocation(line: 1461, column: 5, scope: !3449)
!3454 = !DILocation(line: 1461, column: 20, scope: !3449)
!3455 = !DILocation(line: 1461, column: 27, scope: !3449, atomGroup: 1, atomRank: 1)
!3456 = !DILocation(line: 1462, column: 1, scope: !3449, atomGroup: 2, atomRank: 1)
!3457 = distinct !DISubprogram(name: "EftTrail_Init", scope: !265, file: !265, line: 1465, type: !3458, scopeLine: 1465, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3460, keyInstructions: true)
!3458 = !DISubroutineType(types: !3459)
!3459 = !{null, !549, !3087}
!3460 = !{!3461, !3462, !3463}
!3461 = !DILocalVariable(name: "task", arg: 1, scope: !3457, file: !265, line: 1465, type: !549)
!3462 = !DILocalVariable(name: "arg", arg: 2, scope: !3457, file: !265, line: 1465, type: !3087)
!3463 = !DILocalVariable(name: "w", scope: !3457, file: !265, line: 1466, type: !183)
!3464 = !DILocation(line: 0, scope: !3457)
!3465 = !DILocation(line: 1466, column: 41, scope: !3457)
!3466 = !DILocation(line: 1466, column: 41, scope: !3457, atomGroup: 1, atomRank: 2)
!3467 = !DILocation(line: 1468, column: 10, scope: !3457, atomGroup: 2, atomRank: 1)
!3468 = !DILocation(line: 1469, column: 1, scope: !3457, atomGroup: 3, atomRank: 1)
!3469 = distinct !DISubprogram(name: "EftTrail_Term", scope: !265, file: !265, line: 1472, type: !585, scopeLine: 1472, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3470, keyInstructions: true)
!3470 = !{!3471}
!3471 = !DILocalVariable(name: "task", arg: 1, scope: !3469, file: !265, line: 1472, type: !549)
!3472 = !DILocation(line: 0, scope: !3469)
!3473 = !DILocation(line: 1473, column: 1, scope: !3469, atomGroup: 1, atomRank: 1)
!3474 = distinct !DISubprogram(name: "EftTrail_Reset", scope: !265, file: !265, line: 1476, type: !585, scopeLine: 1476, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3475, keyInstructions: true)
!3475 = !{!3476}
!3476 = !DILocalVariable(name: "task", arg: 1, scope: !3474, file: !265, line: 1476, type: !549)
!3477 = !DILocation(line: 0, scope: !3474)
!3478 = !DILocation(line: 1477, column: 5, scope: !3474)
!3479 = !DILocation(line: 1478, column: 1, scope: !3474, atomGroup: 1, atomRank: 1)
!3480 = !DISubprogram(name: "Vec3_Sub", scope: !265, file: !265, line: 31, type: !3481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3481 = !DISubroutineType(types: !3482)
!3482 = !{null, !498, !498, !498}
!3483 = !DISubprogram(name: "Vec3_Scale", scope: !265, file: !265, line: 33, type: !3484, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3484 = !DISubroutineType(types: !3485)
!3485 = !{null, !498, !498, !32}
!3486 = !DISubprogram(name: "Vec3_Add", scope: !265, file: !265, line: 30, type: !3481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3487 = !DISubprogram(name: "Vec4_Scale", scope: !265, file: !265, line: 32, type: !3484, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3488 = !DILocation(line: 0, scope: !3252)
!3489 = !DILocation(line: 1644, column: 14, scope: !3260)
!3490 = !DILocation(line: 1644, column: 19, scope: !3260)
!3491 = !DILocation(line: 1644, column: 37, scope: !3260)
!3492 = !DILocation(line: 1644, column: 31, scope: !3260)
!3493 = !DILocation(line: 1644, column: 26, scope: !3260)
!3494 = !DILocation(line: 1644, column: 26, scope: !3260, atomGroup: 1, atomRank: 2)
!3495 = !DILocation(line: 0, scope: !3260)
!3496 = !DILocation(line: 1644, column: 9, scope: !3260, atomGroup: 1, atomRank: 1)
!3497 = !DILocation(line: 1651, column: 9, scope: !3269, atomGroup: 228, atomRank: 1)
!3498 = !DILocation(line: 1651, column: 23, scope: !3271, atomGroup: 11, atomRank: 1)
!3499 = !DILocation(line: 1651, column: 9, scope: !3269)
!3500 = !DILocation(line: 1645, column: 9, scope: !3274, atomGroup: 230, atomRank: 1)
!3501 = !DILocation(line: 1646, column: 42, scope: !3276)
!3502 = !DILocation(line: 1646, column: 26, scope: !3276, atomGroup: 5, atomRank: 2)
!3503 = !DILocation(line: 1646, column: 13, scope: !3276)
!3504 = !DILocation(line: 1646, column: 24, scope: !3276, atomGroup: 5, atomRank: 1)
!3505 = !DILocation(line: 1647, column: 16, scope: !3276)
!3506 = !DILocation(line: 1647, column: 28, scope: !3276)
!3507 = !DILocation(line: 1647, column: 13, scope: !3276)
!3508 = !DILocation(line: 1647, column: 47, scope: !3276, atomGroup: 6, atomRank: 1)
!3509 = !DILocation(line: 1645, column: 39, scope: !3277, atomGroup: 7, atomRank: 2)
!3510 = !DILocation(line: 1645, column: 28, scope: !3277)
!3511 = !DILocation(line: 1645, column: 23, scope: !3277, atomGroup: 3, atomRank: 1)
!3512 = !DILocation(line: 1645, column: 9, scope: !3274, atomGroup: 4, atomRank: 1)
!3513 = distinct !{!3513, !3514, !3515}
!3514 = !DILocation(line: 1645, column: 9, scope: !3274)
!3515 = !DILocation(line: 1648, column: 9, scope: !3274)
!3516 = !DILocation(line: 1649, column: 35, scope: !3274)
!3517 = !DILocation(line: 1649, column: 12, scope: !3274)
!3518 = !DILocation(line: 1649, column: 24, scope: !3274)
!3519 = !DILocation(line: 1649, column: 29, scope: !3274)
!3520 = !DILocation(line: 1649, column: 17, scope: !3274)
!3521 = !DILocation(line: 1649, column: 24, scope: !3274, atomGroup: 9, atomRank: 2)
!3522 = !DILocation(line: 1649, column: 24, scope: !3274, atomGroup: 9, atomRank: 1)
!3523 = !DILocation(line: 1650, column: 5, scope: !3274)
!3524 = !DILocation(line: 1652, column: 26, scope: !3301)
!3525 = !DILocation(line: 1652, column: 55, scope: !3301, atomGroup: 13, atomRank: 2)
!3526 = !DILocation(line: 1652, column: 13, scope: !3301)
!3527 = !DILocation(line: 1652, column: 24, scope: !3301, atomGroup: 13, atomRank: 1)
!3528 = !DILocation(line: 1651, column: 39, scope: !3271, atomGroup: 14, atomRank: 2)
!3529 = !DILocation(line: 1652, column: 55, scope: !3301, atomGroup: 289, atomRank: 2)
!3530 = !DILocation(line: 1652, column: 24, scope: !3301, atomGroup: 289, atomRank: 1)
!3531 = !DILocation(line: 1651, column: 39, scope: !3271, atomGroup: 290, atomRank: 2)
!3532 = !DILocation(line: 1652, column: 55, scope: !3301, atomGroup: 293, atomRank: 2)
!3533 = !DILocation(line: 1652, column: 24, scope: !3301, atomGroup: 293, atomRank: 1)
!3534 = !DILocation(line: 1651, column: 39, scope: !3271, atomGroup: 294, atomRank: 2)
!3535 = !DILocation(line: 1652, column: 55, scope: !3301, atomGroup: 297, atomRank: 2)
!3536 = !DILocation(line: 1652, column: 24, scope: !3301, atomGroup: 297, atomRank: 1)
!3537 = !DILocation(line: 1651, column: 39, scope: !3271, atomGroup: 298, atomRank: 2)
!3538 = !DILocation(line: 1651, column: 9, scope: !3269, atomGroup: 300, atomRank: 1)
!3539 = distinct !{!3539, !3499, !3540}
!3540 = !DILocation(line: 1653, column: 9, scope: !3269)
!3541 = !DILocation(line: 1651, column: 9, scope: !3269, atomGroup: 12, atomRank: 1)
!3542 = !DILocation(line: 1652, column: 55, scope: !3301, atomGroup: 285, atomRank: 2)
!3543 = !DILocation(line: 1652, column: 24, scope: !3301, atomGroup: 285, atomRank: 1)
!3544 = !DILocation(line: 1651, column: 39, scope: !3271, atomGroup: 286, atomRank: 2)
!3545 = !DILocation(line: 1651, column: 9, scope: !3269, atomGroup: 288, atomRank: 1)
!3546 = distinct !{!3546, !3324}
!3547 = !DILocation(line: 1655, column: 1, scope: !3252, atomGroup: 16, atomRank: 1)
!3548 = distinct !DISubprogram(name: "EftTrail_Draw", scope: !265, file: !265, line: 1541, type: !585, scopeLine: 1541, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3549, keyInstructions: true)
!3549 = !{!3550, !3551, !3552, !3553, !3554, !3555, !3556, !3557, !3568, !3569, !3570, !3571, !3572, !3573, !3574, !3575, !3576, !3585, !3587, !3588, !3589, !3590, !3591, !3600}
!3550 = !DILocalVariable(name: "task", arg: 1, scope: !3548, file: !265, line: 1541, type: !549)
!3551 = !DILocalVariable(name: "i", scope: !3548, file: !265, line: 1542, type: !59)
!3552 = !DILocalVariable(name: "first", scope: !3548, file: !265, line: 1543, type: !59)
!3553 = !DILocalVariable(name: "limit", scope: !3548, file: !265, line: 1544, type: !32)
!3554 = !DILocalVariable(name: "ibias", scope: !3548, file: !265, line: 1545, type: !59)
!3555 = !DILocalVariable(name: "w", scope: !3548, file: !265, line: 1546, type: !183)
!3556 = !DILocalVariable(name: "width", scope: !3548, file: !265, line: 1547, type: !32)
!3557 = !DILocalVariable(name: "v", scope: !3548, file: !265, line: 1548, type: !3558)
!3558 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3559, size: 3456, elements: !3566)
!3559 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQVert", file: !5, line: 277, baseType: !3560)
!3560 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQVert", file: !5, line: 275, size: 384, elements: !3561)
!3561 = !{!3562}
!3562 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3560, file: !5, line: 276, baseType: !3563, size: 384)
!3563 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 384, elements: !3564)
!3564 = !{!3565}
!3565 = !DISubrange(count: 48)
!3566 = !{!3567}
!3567 = !DISubrange(count: 9)
!3568 = !DILocalVariable(name: "side", scope: !3548, file: !265, line: 1549, type: !40)
!3569 = !DILocalVariable(name: "prevSide", scope: !3548, file: !265, line: 1550, type: !40)
!3570 = !DILocalVariable(name: "mid", scope: !3548, file: !265, line: 1551, type: !40)
!3571 = !DILocalVariable(name: "color", scope: !3548, file: !265, line: 1552, type: !40)
!3572 = !DILocalVariable(name: "camPos", scope: !3548, file: !265, line: 1553, type: !40)
!3573 = !DILocalVariable(name: "toCam", scope: !3548, file: !265, line: 1554, type: !40)
!3574 = !DILocalVariable(name: "quad", scope: !3548, file: !265, line: 1555, type: !93)
!3575 = !DILocalVariable(name: "prev", scope: !3548, file: !265, line: 1556, type: !93)
!3576 = !DILocalVariable(name: "scr", scope: !3548, file: !265, line: 1557, type: !3577)
!3577 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3578, size: 512, elements: !94)
!3578 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQScr", file: !5, line: 272, baseType: !3579)
!3579 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQScr", file: !5, line: 267, size: 128, elements: !3580)
!3580 = !{!3581, !3582, !3583, !3584}
!3581 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !3579, file: !5, line: 268, baseType: !59, size: 32)
!3582 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !3579, file: !5, line: 269, baseType: !59, size: 32, offset: 32)
!3583 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !3579, file: !5, line: 270, baseType: !59, size: 32, offset: 64)
!3584 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !3579, file: !5, line: 271, baseType: !59, size: 32, offset: 96)
!3585 = !DILocalVariable(name: "uv", scope: !3548, file: !265, line: 1558, type: !3586)
!3586 = !DICompositeType(tag: DW_TAG_array_type, baseType: !114, size: 512, align: 128, elements: !94)
!3587 = !DILocalVariable(name: "p", scope: !3548, file: !265, line: 1560, type: !98)
!3588 = !DILocalVariable(name: "j", scope: !3548, file: !265, line: 1561, type: !59)
!3589 = !DILocalVariable(name: "seg", scope: !3548, file: !265, line: 1562, type: !59)
!3590 = !DILocalVariable(name: "z", scope: !3548, file: !265, line: 1563, type: !59)
!3591 = !DILocalVariable(name: "bias", scope: !3592, file: !265, line: 1600, type: !32)
!3592 = distinct !DILexicalBlock(scope: !3593, file: !265, line: 1599, column: 58)
!3593 = distinct !DILexicalBlock(scope: !3594, file: !265, line: 1599, column: 21)
!3594 = distinct !DILexicalBlock(scope: !3595, file: !265, line: 1594, column: 70)
!3595 = distinct !DILexicalBlock(scope: !3596, file: !265, line: 1594, column: 17)
!3596 = distinct !DILexicalBlock(scope: !3597, file: !265, line: 1590, column: 16)
!3597 = distinct !DILexicalBlock(scope: !3598, file: !265, line: 1586, column: 13)
!3598 = distinct !DILexicalBlock(scope: !3599, file: !265, line: 1573, column: 35)
!3599 = distinct !DILexicalBlock(scope: !3548, file: !265, line: 1573, column: 5)
!3600 = !DILocalVariable(name: "sz", scope: !3592, file: !265, line: 1601, type: !32)
!3601 = distinct !DIAssignID()
!3602 = !DILocation(line: 0, scope: !3548)
!3603 = distinct !DIAssignID()
!3604 = distinct !DIAssignID()
!3605 = distinct !DIAssignID()
!3606 = distinct !DIAssignID()
!3607 = distinct !DIAssignID()
!3608 = distinct !DIAssignID()
!3609 = distinct !DIAssignID()
!3610 = distinct !DIAssignID()
!3611 = distinct !DIAssignID()
!3612 = !DILocation(line: 1546, column: 41, scope: !3548)
!3613 = !DILocation(line: 1546, column: 41, scope: !3548, atomGroup: 4, atomRank: 2)
!3614 = !DILocation(line: 1547, column: 20, scope: !3548)
!3615 = !DILocation(line: 1547, column: 20, scope: !3548, atomGroup: 5, atomRank: 2)
!3616 = !DILocation(line: 1548, column: 5, scope: !3548)
!3617 = !DILocation(line: 1549, column: 5, scope: !3548)
!3618 = !DILocation(line: 1550, column: 5, scope: !3548)
!3619 = !DILocation(line: 1552, column: 5, scope: !3548)
!3620 = !DILocation(line: 1553, column: 5, scope: !3548)
!3621 = !DILocation(line: 1554, column: 5, scope: !3548)
!3622 = !DILocation(line: 1555, column: 5, scope: !3548)
!3623 = !DILocation(line: 1556, column: 5, scope: !3548)
!3624 = !DILocation(line: 1557, column: 5, scope: !3548)
!3625 = !DILocation(line: 1558, column: 5, scope: !3548)
!3626 = !DILocation(line: 1558, column: 13, scope: !3548, atomGroup: 6, atomRank: 1)
!3627 = distinct !DIAssignID()
!3628 = !DILocation(line: 1565, column: 36, scope: !3629)
!3629 = distinct !DILexicalBlock(scope: !3548, file: !265, line: 1565, column: 9)
!3630 = !DILocation(line: 1565, column: 46, scope: !3629)
!3631 = !DILocation(line: 1565, column: 43, scope: !3629)
!3632 = !DILocation(line: 1565, column: 9, scope: !3629)
!3633 = !DILocation(line: 1565, column: 9, scope: !3629, atomGroup: 7, atomRank: 2)
!3634 = !DILocation(line: 1565, column: 9, scope: !3629, atomGroup: 7, atomRank: 1)
!3635 = !DILocation(line: 1568, column: 5, scope: !3548)
!3636 = !DILocation(line: 1571, column: 21, scope: !3548)
!3637 = !DILocation(line: 1571, column: 34, scope: !3548)
!3638 = !DILocation(line: 1571, column: 20, scope: !3548)
!3639 = !DILocation(line: 1571, column: 5, scope: !3548)
!3640 = !DILocation(line: 1572, column: 25, scope: !3548)
!3641 = !DILocation(line: 1572, column: 38, scope: !3548)
!3642 = !DILocation(line: 1572, column: 24, scope: !3548)
!3643 = !DILocation(line: 1572, column: 5, scope: !3548)
!3644 = !DILocation(line: 1573, column: 19, scope: !3599)
!3645 = !DILocation(line: 1573, column: 14, scope: !3599, atomGroup: 249, atomRank: 1)
!3646 = !DILocation(line: 1573, column: 5, scope: !3548, atomGroup: 250, atomRank: 1)
!3647 = !DILocation(line: 1569, column: 13, scope: !3548)
!3648 = !DILocation(line: 1575, column: 15, scope: !3649, atomGroup: 14, atomRank: 2)
!3649 = distinct !DILexicalBlock(scope: !3598, file: !265, line: 1575, column: 13)
!3650 = !DILocation(line: 1578, column: 27, scope: !3651)
!3651 = distinct !DILexicalBlock(scope: !3598, file: !265, line: 1578, column: 13)
!3652 = !DILocation(line: 1578, column: 15, scope: !3651, atomGroup: 16, atomRank: 2)
!3653 = !DILocation(line: 1581, column: 9, scope: !3598)
!3654 = !DILocation(line: 1582, column: 27, scope: !3598)
!3655 = !DILocation(line: 1582, column: 25, scope: !3598)
!3656 = !DILocation(line: 1582, column: 32, scope: !3598)
!3657 = !DILocation(line: 1582, column: 9, scope: !3598)
!3658 = !DILocation(line: 1583, column: 9, scope: !3598)
!3659 = !DILocation(line: 1584, column: 9, scope: !3598)
!3660 = !DILocation(line: 1585, column: 9, scope: !3598)
!3661 = !DILocation(line: 1586, column: 13, scope: !3597, atomGroup: 18, atomRank: 1)
!3662 = !DILocation(line: 1587, column: 13, scope: !3663)
!3663 = distinct !DILexicalBlock(scope: !3597, file: !265, line: 1586, column: 20)
!3664 = !DILocation(line: 1588, column: 13, scope: !3663)
!3665 = !DILocation(line: 1590, column: 9, scope: !3663)
!3666 = !DILocation(line: 1591, column: 17, scope: !3667)
!3667 = distinct !DILexicalBlock(scope: !3596, file: !265, line: 1591, column: 17)
!3668 = !DILocation(line: 1591, column: 44, scope: !3667, atomGroup: 20, atomRank: 2)
!3669 = !DILocation(line: 1591, column: 44, scope: !3667, atomGroup: 20, atomRank: 1)
!3670 = !DILocation(line: 1592, column: 17, scope: !3671)
!3671 = distinct !DILexicalBlock(scope: !3667, file: !265, line: 1591, column: 54)
!3672 = !DILocation(line: 1593, column: 13, scope: !3671)
!3673 = !DILocation(line: 1594, column: 33, scope: !3595)
!3674 = !DILocation(line: 1594, column: 17, scope: !3595)
!3675 = !DILocation(line: 1594, column: 61, scope: !3595, atomGroup: 21, atomRank: 2)
!3676 = !DILocation(line: 1594, column: 61, scope: !3595, atomGroup: 21, atomRank: 1)
!3677 = !DILocation(line: 1595, column: 25, scope: !3594, atomGroup: 22, atomRank: 1)
!3678 = distinct !DIAssignID()
!3679 = !DILocation(line: 1596, column: 24, scope: !3680)
!3680 = distinct !DILexicalBlock(scope: !3594, file: !265, line: 1596, column: 21)
!3681 = !DILocation(line: 1596, column: 30, scope: !3680)
!3682 = !DILocation(line: 1596, column: 30, scope: !3680, atomGroup: 23, atomRank: 2)
!3683 = !DILocation(line: 1596, column: 30, scope: !3680, atomGroup: 23, atomRank: 1)
!3684 = !DILocation(line: 1597, column: 40, scope: !3685, atomGroup: 24, atomRank: 2)
!3685 = distinct !DILexicalBlock(scope: !3680, file: !265, line: 1596, column: 35)
!3686 = !DILocation(line: 1597, column: 29, scope: !3685, atomGroup: 24, atomRank: 1)
!3687 = distinct !DIAssignID()
!3688 = !DILocation(line: 1598, column: 17, scope: !3685)
!3689 = !DILocation(line: 1599, column: 21, scope: !3593)
!3690 = !DILocation(line: 1599, column: 41, scope: !3593, atomGroup: 25, atomRank: 2)
!3691 = !DILocation(line: 1599, column: 41, scope: !3593, atomGroup: 25, atomRank: 1)
!3692 = !DILocation(line: 0, scope: !3592)
!3693 = !DILocation(line: 1603, column: 33, scope: !3592)
!3694 = !DILocation(line: 1603, column: 42, scope: !3592)
!3695 = !DILocation(line: 1603, column: 35, scope: !3592)
!3696 = !DILocation(line: 1603, column: 45, scope: !3592, atomGroup: 27, atomRank: 2)
!3697 = !DILocation(line: 1604, column: 33, scope: !3592)
!3698 = !DILocation(line: 1604, column: 42, scope: !3592)
!3699 = !DILocation(line: 1604, column: 35, scope: !3592)
!3700 = !DILocation(line: 1604, column: 45, scope: !3592, atomGroup: 28, atomRank: 2)
!3701 = !DILocation(line: 1605, column: 33, scope: !3592)
!3702 = !DILocation(line: 1605, column: 42, scope: !3592)
!3703 = !DILocation(line: 1605, column: 35, scope: !3592)
!3704 = !DILocation(line: 1605, column: 45, scope: !3592, atomGroup: 29, atomRank: 2)
!3705 = !DILocation(line: 1607, column: 50, scope: !3592)
!3706 = !DILocation(line: 1607, column: 52, scope: !3592)
!3707 = !DILocation(line: 1607, column: 41, scope: !3592)
!3708 = !DILocation(line: 1607, column: 69, scope: !3592)
!3709 = !DILocation(line: 1607, column: 71, scope: !3592)
!3710 = !DILocation(line: 1607, column: 60, scope: !3592)
!3711 = !DILocation(line: 1607, column: 88, scope: !3592)
!3712 = !DILocation(line: 1607, column: 90, scope: !3592)
!3713 = !DILocation(line: 1607, column: 79, scope: !3592)
!3714 = !DILocation(line: 1607, column: 107, scope: !3592)
!3715 = !DILocation(line: 1607, column: 109, scope: !3592)
!3716 = !DILocation(line: 1607, column: 98, scope: !3592)
!3717 = !DILocation(line: 1607, column: 201, scope: !3592)
!3718 = !DILocation(line: 1607, column: 219, scope: !3592)
!3719 = !DILocation(line: 1607, column: 21, scope: !3592)
!3720 = !DILocation(line: 1609, column: 50, scope: !3592)
!3721 = !DILocation(line: 1609, column: 52, scope: !3592)
!3722 = !DILocation(line: 1609, column: 41, scope: !3592)
!3723 = !DILocation(line: 1609, column: 69, scope: !3592)
!3724 = !DILocation(line: 1609, column: 71, scope: !3592)
!3725 = !DILocation(line: 1609, column: 60, scope: !3592)
!3726 = !DILocation(line: 1609, column: 88, scope: !3592)
!3727 = !DILocation(line: 1609, column: 90, scope: !3592)
!3728 = !DILocation(line: 1609, column: 79, scope: !3592)
!3729 = !DILocation(line: 1609, column: 107, scope: !3592)
!3730 = !DILocation(line: 1609, column: 109, scope: !3592)
!3731 = !DILocation(line: 1609, column: 98, scope: !3592)
!3732 = !DILocation(line: 1609, column: 204, scope: !3592)
!3733 = !DILocation(line: 1609, column: 222, scope: !3592)
!3734 = !DILocation(line: 1609, column: 21, scope: !3592)
!3735 = !DILocation(line: 1611, column: 50, scope: !3592)
!3736 = !DILocation(line: 1611, column: 52, scope: !3592)
!3737 = !DILocation(line: 1611, column: 41, scope: !3592)
!3738 = !DILocation(line: 1611, column: 69, scope: !3592)
!3739 = !DILocation(line: 1611, column: 71, scope: !3592)
!3740 = !DILocation(line: 1611, column: 60, scope: !3592)
!3741 = !DILocation(line: 1611, column: 88, scope: !3592)
!3742 = !DILocation(line: 1611, column: 90, scope: !3592)
!3743 = !DILocation(line: 1611, column: 79, scope: !3592)
!3744 = !DILocation(line: 1611, column: 107, scope: !3592)
!3745 = !DILocation(line: 1611, column: 109, scope: !3592)
!3746 = !DILocation(line: 1611, column: 98, scope: !3592)
!3747 = !DILocation(line: 1611, column: 131, scope: !3592)
!3748 = !DILocation(line: 1611, column: 139, scope: !3592)
!3749 = !DILocation(line: 1611, column: 147, scope: !3592)
!3750 = !DILocation(line: 1611, column: 207, scope: !3592)
!3751 = !DILocation(line: 1611, column: 225, scope: !3592)
!3752 = !DILocation(line: 1611, column: 21, scope: !3592)
!3753 = !DILocation(line: 1612, column: 17, scope: !3592)
!3754 = !DILocation(line: 1614, column: 13, scope: !3596)
!3755 = !DILocation(line: 1615, column: 13, scope: !3596)
!3756 = !DILocation(line: 1617, column: 9, scope: !3598)
!3757 = !DILocation(line: 1618, column: 9, scope: !3598)
!3758 = !DILocation(line: 1619, column: 9, scope: !3598)
!3759 = !DILocation(line: 1620, column: 9, scope: !3598)
!3760 = !DILocation(line: 1621, column: 9, scope: !3598)
!3761 = !DILocation(line: 1622, column: 19, scope: !3598, atomGroup: 33, atomRank: 1)
!3762 = distinct !DIAssignID()
!3763 = !DILocation(line: 1623, column: 19, scope: !3598, atomGroup: 34, atomRank: 1)
!3764 = distinct !DIAssignID()
!3765 = !DILocation(line: 1624, column: 19, scope: !3598, atomGroup: 35, atomRank: 1)
!3766 = distinct !DIAssignID()
!3767 = !DILocation(line: 1625, column: 19, scope: !3598, atomGroup: 36, atomRank: 1)
!3768 = distinct !DIAssignID()
!3769 = !DILocation(line: 1626, column: 9, scope: !3598)
!3770 = !DILocation(line: 1627, column: 21, scope: !3598)
!3771 = !DILocation(line: 1627, column: 32, scope: !3598)
!3772 = !DILocation(line: 1627, column: 23, scope: !3598)
!3773 = !DILocation(line: 1627, column: 43, scope: !3598)
!3774 = !DILocation(line: 1627, column: 34, scope: !3598)
!3775 = !DILocation(line: 1627, column: 54, scope: !3598)
!3776 = !DILocation(line: 1627, column: 45, scope: !3598)
!3777 = !DILocation(line: 1627, column: 57, scope: !3598, atomGroup: 37, atomRank: 2)
!3778 = !DILocation(line: 1629, column: 13, scope: !3779)
!3779 = distinct !DILexicalBlock(scope: !3780, file: !265, line: 1628, column: 33)
!3780 = distinct !DILexicalBlock(scope: !3598, file: !265, line: 1628, column: 9)
!3781 = !DILocation(line: 1630, column: 13, scope: !3779)
!3782 = !DILocation(line: 1631, column: 13, scope: !3779)
!3783 = !DILocation(line: 1632, column: 48, scope: !3779)
!3784 = !DILocation(line: 1632, column: 13, scope: !3779)
!3785 = !DILocation(line: 1573, column: 31, scope: !3599, atomGroup: 44, atomRank: 2)
!3786 = !DILocation(line: 1573, column: 25, scope: !3599)
!3787 = !DILocation(line: 1573, column: 14, scope: !3599, atomGroup: 11, atomRank: 1)
!3788 = !DILocation(line: 1573, column: 5, scope: !3548, atomGroup: 12, atomRank: 1)
!3789 = distinct !{!3789, !3790, !3791}
!3790 = !DILocation(line: 1573, column: 5, scope: !3548)
!3791 = !DILocation(line: 1635, column: 5, scope: !3548)
!3792 = !DILocation(line: 1636, column: 5, scope: !3548)
!3793 = !DILocation(line: 1637, column: 1, scope: !3548)
!3794 = !DILocation(line: 1637, column: 1, scope: !3548, atomGroup: 46, atomRank: 1)
!3795 = !DISubprogram(name: "BtlScene_IsEffectHidden", scope: !265, file: !265, line: 69, type: !1040, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3796 = !DISubprogram(name: "Vec4_Sub", scope: !265, file: !265, line: 29, type: !3481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3797 = !DISubprogram(name: "Vec3_Cross", scope: !265, file: !265, line: 35, type: !3481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3798 = !DISubprogram(name: "Vec3_ScaleAdd", scope: !265, file: !265, line: 43, type: !2902, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3799 = !DISubprogram(name: "Vec3_Dot", scope: !265, file: !265, line: 34, type: !3800, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3800 = !DISubroutineType(types: !3801)
!3801 = !{!32, !498, !498}
!3802 = !DISubprogram(name: "Vec3_Dist", scope: !265, file: !265, line: 48, type: !3800, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3803 = distinct !DISubprogram(name: "EftTrail_DrawSprite", scope: !265, file: !265, line: 1668, type: !3804, scopeLine: 1669, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3806, keyInstructions: true)
!3804 = !DISubroutineType(types: !3805)
!3805 = !{null, !10, !10, !10, !10, !32, !32, !32, !32, !32, !32, !32, !32, !32, !32, !32, !59, !17}
!3806 = !{!3807, !3808, !3809, !3810, !3811, !3812, !3813, !3814, !3815, !3816, !3817, !3818, !3819, !3820, !3821, !3822, !3823, !3824, !3825, !3826, !3827, !3828, !3829, !3830, !3831, !3832, !3833, !3834, !3835}
!3807 = !DILocalVariable(name: "r", arg: 1, scope: !3803, file: !265, line: 1668, type: !10)
!3808 = !DILocalVariable(name: "g", arg: 2, scope: !3803, file: !265, line: 1668, type: !10)
!3809 = !DILocalVariable(name: "b", arg: 3, scope: !3803, file: !265, line: 1668, type: !10)
!3810 = !DILocalVariable(name: "a", arg: 4, scope: !3803, file: !265, line: 1668, type: !10)
!3811 = !DILocalVariable(name: "x", arg: 5, scope: !3803, file: !265, line: 1668, type: !32)
!3812 = !DILocalVariable(name: "y", arg: 6, scope: !3803, file: !265, line: 1668, type: !32)
!3813 = !DILocalVariable(name: "z", arg: 7, scope: !3803, file: !265, line: 1668, type: !32)
!3814 = !DILocalVariable(name: "w", arg: 8, scope: !3803, file: !265, line: 1668, type: !32)
!3815 = !DILocalVariable(name: "h", arg: 9, scope: !3803, file: !265, line: 1668, type: !32)
!3816 = !DILocalVariable(name: "u0", arg: 10, scope: !3803, file: !265, line: 1668, type: !32)
!3817 = !DILocalVariable(name: "v0", arg: 11, scope: !3803, file: !265, line: 1668, type: !32)
!3818 = !DILocalVariable(name: "u1", arg: 12, scope: !3803, file: !265, line: 1668, type: !32)
!3819 = !DILocalVariable(name: "v1", arg: 13, scope: !3803, file: !265, line: 1668, type: !32)
!3820 = !DILocalVariable(name: "scale", arg: 14, scope: !3803, file: !265, line: 1668, type: !32)
!3821 = !DILocalVariable(name: "rot", arg: 15, scope: !3803, file: !265, line: 1669, type: !32)
!3822 = !DILocalVariable(name: "layer", arg: 16, scope: !3803, file: !265, line: 1669, type: !59)
!3823 = !DILocalVariable(name: "tex0", arg: 17, scope: !3803, file: !265, line: 1669, type: !17)
!3824 = !DILocalVariable(name: "scr", scope: !3803, file: !265, line: 1670, type: !3577)
!3825 = !DILocalVariable(name: "c", scope: !3803, file: !265, line: 1671, type: !93)
!3826 = !DILocalVariable(name: "pos", scope: !3803, file: !265, line: 1672, type: !40)
!3827 = !DILocalVariable(name: "dir", scope: !3803, file: !265, line: 1673, type: !40)
!3828 = !DILocalVariable(name: "m", scope: !3803, file: !265, line: 1674, type: !747)
!3829 = !DILocalVariable(name: "p", scope: !3803, file: !265, line: 1675, type: !228)
!3830 = !DILocalVariable(name: "e", scope: !3803, file: !265, line: 1676, type: !2824)
!3831 = !DILocalVariable(name: "i", scope: !3803, file: !265, line: 1677, type: !59)
!3832 = !DILocalVariable(name: "l", scope: !3803, file: !265, line: 1678, type: !59)
!3833 = !DILocalVariable(name: "oz", scope: !3803, file: !265, line: 1679, type: !59)
!3834 = !DILocalVariable(name: "hh", scope: !3803, file: !265, line: 1680, type: !32)
!3835 = !DILocalVariable(name: "ww", scope: !3803, file: !265, line: 1681, type: !32)
!3836 = distinct !DIAssignID()
!3837 = !DILocation(line: 0, scope: !3803)
!3838 = distinct !DIAssignID()
!3839 = distinct !DIAssignID()
!3840 = distinct !DIAssignID()
!3841 = distinct !DIAssignID()
!3842 = !DILocation(line: 1670, column: 5, scope: !3803)
!3843 = !DILocation(line: 1671, column: 5, scope: !3803)
!3844 = !DILocation(line: 1672, column: 5, scope: !3803)
!3845 = !DILocation(line: 1673, column: 5, scope: !3803)
!3846 = !DILocation(line: 1674, column: 5, scope: !3803)
!3847 = !DILocation(line: 1683, column: 13, scope: !3848, atomGroup: 1, atomRank: 2)
!3848 = distinct !DILexicalBlock(scope: !3803, file: !265, line: 1683, column: 9)
!3849 = !DILocation(line: 1683, column: 13, scope: !3848, atomGroup: 1, atomRank: 1)
!3850 = !DILocation(line: 1684, column: 13, scope: !3851, atomGroup: 2, atomRank: 2)
!3851 = distinct !DILexicalBlock(scope: !3848, file: !265, line: 1683, column: 30)
!3852 = !DILocation(line: 1685, column: 5, scope: !3851)
!3853 = !DILocation(line: 1685, column: 20, scope: !3854, atomGroup: 3, atomRank: 2)
!3854 = distinct !DILexicalBlock(scope: !3848, file: !265, line: 1685, column: 16)
!3855 = !DILocation(line: 1685, column: 20, scope: !3854, atomGroup: 3, atomRank: 1)
!3856 = !DILocation(line: 1686, column: 13, scope: !3857, atomGroup: 4, atomRank: 2)
!3857 = distinct !DILexicalBlock(scope: !3854, file: !265, line: 1685, column: 40)
!3858 = !DILocation(line: 1687, column: 5, scope: !3857)
!3859 = !DILocation(line: 1688, column: 12, scope: !3803, atomGroup: 5, atomRank: 2)
!3860 = !DILocation(line: 1689, column: 12, scope: !3803, atomGroup: 6, atomRank: 2)
!3861 = !DILocation(line: 1690, column: 8, scope: !3803, atomGroup: 7, atomRank: 2)
!3862 = !DILocation(line: 1691, column: 8, scope: !3803, atomGroup: 8, atomRank: 2)
!3863 = !DILocation(line: 1692, column: 5, scope: !3803)
!3864 = !DILocation(line: 1693, column: 21, scope: !3803)
!3865 = !DILocation(line: 1693, column: 34, scope: !3803)
!3866 = !DILocation(line: 1693, column: 20, scope: !3803)
!3867 = !DILocation(line: 1693, column: 5, scope: !3803)
!3868 = !DILocation(line: 1694, column: 5, scope: !3803)
!3869 = !DILocation(line: 1695, column: 5, scope: !3803)
!3870 = !DILocation(line: 1696, column: 21, scope: !3803)
!3871 = !DILocation(line: 1696, column: 26, scope: !3803)
!3872 = !DILocation(line: 1696, column: 5, scope: !3803)
!3873 = !DILocation(line: 1697, column: 15, scope: !3803)
!3874 = !DILocation(line: 1697, column: 5, scope: !3803)
!3875 = !DILocation(line: 1698, column: 15, scope: !3803)
!3876 = !DILocation(line: 1698, column: 5, scope: !3803)
!3877 = !DILocation(line: 1699, column: 15, scope: !3803)
!3878 = !DILocation(line: 1699, column: 5, scope: !3803)
!3879 = !DILocation(line: 1701, column: 9, scope: !3880)
!3880 = distinct !DILexicalBlock(scope: !3881, file: !265, line: 1700, column: 29)
!3881 = distinct !DILexicalBlock(scope: !3803, file: !265, line: 1700, column: 5)
!3882 = !DILocation(line: 1702, column: 9, scope: !3880)
!3883 = !DILocation(line: 1703, column: 14, scope: !3880)
!3884 = !DILocation(line: 1703, column: 16, scope: !3880, atomGroup: 12, atomRank: 1)
!3885 = !DILocation(line: 1703, column: 16, scope: !3880, atomGroup: 235, atomRank: 1)
!3886 = !DILocation(line: 1703, column: 16, scope: !3880, atomGroup: 239, atomRank: 1)
!3887 = !DILocation(line: 1703, column: 16, scope: !3880, atomGroup: 243, atomRank: 1)
!3888 = !DILocation(line: 1705, column: 29, scope: !3803)
!3889 = !DILocation(line: 1705, column: 42, scope: !3803)
!3890 = !DILocation(line: 1705, column: 28, scope: !3803)
!3891 = !DILocation(line: 1705, column: 5, scope: !3803)
!3892 = !DILocation(line: 1706, column: 36, scope: !3893)
!3893 = distinct !DILexicalBlock(scope: !3803, file: !265, line: 1706, column: 9)
!3894 = !DILocation(line: 1706, column: 45, scope: !3893)
!3895 = !DILocation(line: 1706, column: 54, scope: !3893)
!3896 = !DILocation(line: 1706, column: 9, scope: !3893)
!3897 = !DILocation(line: 1706, column: 9, scope: !3893, atomGroup: 15, atomRank: 2)
!3898 = !DILocation(line: 1706, column: 9, scope: !3893, atomGroup: 15, atomRank: 1)
!3899 = !DILocation(line: 1709, column: 40, scope: !3803, atomGroup: 17, atomRank: 2)
!3900 = !DILocation(line: 1710, column: 40, scope: !3803, atomGroup: 18, atomRank: 2)
!3901 = !DILocation(line: 1710, column: 12, scope: !3803, atomGroup: 18, atomRank: 1)
!3902 = !DILocation(line: 1711, column: 8, scope: !3803)
!3903 = !DILocation(line: 1711, column: 13, scope: !3803, atomGroup: 19, atomRank: 1)
!3904 = !DILocation(line: 1712, column: 15, scope: !3803, atomGroup: 20, atomRank: 1)
!3905 = !DILocation(line: 1713, column: 8, scope: !3803)
!3906 = !DILocation(line: 1713, column: 13, scope: !3803, atomGroup: 21, atomRank: 1)
!3907 = !DILocation(line: 1714, column: 8, scope: !3803)
!3908 = !DILocation(line: 1714, column: 13, scope: !3803, atomGroup: 22, atomRank: 1)
!3909 = !DILocation(line: 1715, column: 8, scope: !3803)
!3910 = !DILocation(line: 1715, column: 15, scope: !3803, atomGroup: 23, atomRank: 1)
!3911 = !DILocation(line: 1716, column: 8, scope: !3803)
!3912 = !DILocation(line: 1716, column: 13, scope: !3803, atomGroup: 24, atomRank: 1)
!3913 = !DILocation(line: 1718, column: 11, scope: !3914, atomGroup: 26, atomRank: 2)
!3914 = distinct !DILexicalBlock(scope: !3803, file: !265, line: 1718, column: 9)
!3915 = !DILocation(line: 1718, column: 11, scope: !3914, atomGroup: 26, atomRank: 1)
!3916 = !DILocation(line: 1721, column: 8, scope: !3803)
!3917 = !DILocation(line: 1721, column: 16, scope: !3803, atomGroup: 28, atomRank: 1)
!3918 = !DILocation(line: 1722, column: 14, scope: !3803)
!3919 = !DILocation(line: 1722, column: 16, scope: !3803, atomGroup: 29, atomRank: 1)
!3920 = !DILocation(line: 1723, column: 14, scope: !3803)
!3921 = !DILocation(line: 1723, column: 16, scope: !3803, atomGroup: 30, atomRank: 1)
!3922 = !DILocation(line: 1724, column: 14, scope: !3803)
!3923 = !DILocation(line: 1724, column: 16, scope: !3803, atomGroup: 31, atomRank: 1)
!3924 = !DILocation(line: 1725, column: 14, scope: !3803)
!3925 = !DILocation(line: 1725, column: 16, scope: !3803, atomGroup: 32, atomRank: 1)
!3926 = !DILocation(line: 1726, column: 8, scope: !3803)
!3927 = !DILocation(line: 1726, column: 13, scope: !3803, atomGroup: 33, atomRank: 1)
!3928 = !DILocation(line: 1727, column: 8, scope: !3803)
!3929 = !DILocation(line: 1727, column: 13, scope: !3803, atomGroup: 34, atomRank: 1)
!3930 = !DILocation(line: 1728, column: 8, scope: !3803)
!3931 = !DILocation(line: 1728, column: 14, scope: !3803, atomGroup: 35, atomRank: 1)
!3932 = !DILocation(line: 1729, column: 12, scope: !3803)
!3933 = !DILocation(line: 1729, column: 14, scope: !3803, atomGroup: 36, atomRank: 1)
!3934 = !DILocation(line: 1730, column: 8, scope: !3803)
!3935 = !DILocation(line: 1730, column: 14, scope: !3803, atomGroup: 37, atomRank: 1)
!3936 = !DILocation(line: 1731, column: 12, scope: !3803)
!3937 = !DILocation(line: 1731, column: 14, scope: !3803, atomGroup: 38, atomRank: 1)
!3938 = !DILocation(line: 1732, column: 8, scope: !3803)
!3939 = !DILocation(line: 1732, column: 14, scope: !3803, atomGroup: 39, atomRank: 1)
!3940 = !DILocation(line: 1733, column: 12, scope: !3803)
!3941 = !DILocation(line: 1733, column: 14, scope: !3803, atomGroup: 40, atomRank: 1)
!3942 = !DILocation(line: 1734, column: 8, scope: !3803)
!3943 = !DILocation(line: 1734, column: 14, scope: !3803, atomGroup: 41, atomRank: 1)
!3944 = !DILocation(line: 1735, column: 12, scope: !3803)
!3945 = !DILocation(line: 1735, column: 14, scope: !3803, atomGroup: 42, atomRank: 1)
!3946 = !DILocation(line: 1736, column: 24, scope: !3803)
!3947 = !DILocation(line: 1736, column: 8, scope: !3803)
!3948 = !DILocation(line: 1736, column: 15, scope: !3803)
!3949 = !DILocation(line: 1736, column: 15, scope: !3803, atomGroup: 43, atomRank: 2)
!3950 = !DILocation(line: 1736, column: 15, scope: !3803, atomGroup: 43, atomRank: 1)
!3951 = !DILocation(line: 1737, column: 24, scope: !3803)
!3952 = !DILocation(line: 1737, column: 15, scope: !3803)
!3953 = !DILocation(line: 1737, column: 15, scope: !3803, atomGroup: 44, atomRank: 2)
!3954 = !DILocation(line: 1737, column: 15, scope: !3803, atomGroup: 44, atomRank: 1)
!3955 = !DILocation(line: 1738, column: 24, scope: !3803)
!3956 = !DILocation(line: 1738, column: 15, scope: !3803)
!3957 = !DILocation(line: 1738, column: 15, scope: !3803, atomGroup: 45, atomRank: 2)
!3958 = !DILocation(line: 1739, column: 15, scope: !3803, atomGroup: 46, atomRank: 2)
!3959 = !DILocation(line: 1739, column: 15, scope: !3803, atomGroup: 46, atomRank: 1)
!3960 = !DILocation(line: 1740, column: 24, scope: !3803)
!3961 = !DILocation(line: 1740, column: 8, scope: !3803)
!3962 = !DILocation(line: 1740, column: 15, scope: !3803)
!3963 = !DILocation(line: 1740, column: 15, scope: !3803, atomGroup: 47, atomRank: 2)
!3964 = !DILocation(line: 1740, column: 15, scope: !3803, atomGroup: 47, atomRank: 1)
!3965 = !DILocation(line: 1741, column: 24, scope: !3803)
!3966 = !DILocation(line: 1741, column: 15, scope: !3803)
!3967 = !DILocation(line: 1741, column: 15, scope: !3803, atomGroup: 48, atomRank: 2)
!3968 = !DILocation(line: 1741, column: 15, scope: !3803, atomGroup: 48, atomRank: 1)
!3969 = !DILocation(line: 1742, column: 24, scope: !3803)
!3970 = !DILocation(line: 1742, column: 15, scope: !3803)
!3971 = !DILocation(line: 1742, column: 15, scope: !3803, atomGroup: 49, atomRank: 2)
!3972 = !DILocation(line: 1743, column: 15, scope: !3803, atomGroup: 50, atomRank: 2)
!3973 = !DILocation(line: 1743, column: 15, scope: !3803, atomGroup: 50, atomRank: 1)
!3974 = !DILocation(line: 1744, column: 24, scope: !3803)
!3975 = !DILocation(line: 1744, column: 8, scope: !3803)
!3976 = !DILocation(line: 1744, column: 15, scope: !3803)
!3977 = !DILocation(line: 1744, column: 15, scope: !3803, atomGroup: 51, atomRank: 2)
!3978 = !DILocation(line: 1744, column: 15, scope: !3803, atomGroup: 51, atomRank: 1)
!3979 = !DILocation(line: 1745, column: 24, scope: !3803)
!3980 = !DILocation(line: 1745, column: 15, scope: !3803)
!3981 = !DILocation(line: 1745, column: 15, scope: !3803, atomGroup: 52, atomRank: 2)
!3982 = !DILocation(line: 1745, column: 15, scope: !3803, atomGroup: 52, atomRank: 1)
!3983 = !DILocation(line: 1746, column: 24, scope: !3803)
!3984 = !DILocation(line: 1746, column: 15, scope: !3803)
!3985 = !DILocation(line: 1746, column: 15, scope: !3803, atomGroup: 53, atomRank: 2)
!3986 = !DILocation(line: 1747, column: 15, scope: !3803, atomGroup: 54, atomRank: 2)
!3987 = !DILocation(line: 1747, column: 15, scope: !3803, atomGroup: 54, atomRank: 1)
!3988 = !DILocation(line: 1748, column: 24, scope: !3803)
!3989 = !DILocation(line: 1748, column: 8, scope: !3803)
!3990 = !DILocation(line: 1748, column: 15, scope: !3803)
!3991 = !DILocation(line: 1748, column: 15, scope: !3803, atomGroup: 55, atomRank: 2)
!3992 = !DILocation(line: 1748, column: 15, scope: !3803, atomGroup: 55, atomRank: 1)
!3993 = !DILocation(line: 1749, column: 24, scope: !3803)
!3994 = !DILocation(line: 1749, column: 15, scope: !3803)
!3995 = !DILocation(line: 1749, column: 15, scope: !3803, atomGroup: 56, atomRank: 2)
!3996 = !DILocation(line: 1749, column: 15, scope: !3803, atomGroup: 56, atomRank: 1)
!3997 = !DILocation(line: 1750, column: 24, scope: !3803)
!3998 = !DILocation(line: 1750, column: 15, scope: !3803)
!3999 = !DILocation(line: 1750, column: 15, scope: !3803, atomGroup: 57, atomRank: 2)
!4000 = !DILocation(line: 1751, column: 15, scope: !3803, atomGroup: 58, atomRank: 2)
!4001 = !DILocation(line: 1751, column: 15, scope: !3803, atomGroup: 58, atomRank: 1)
!4002 = !DILocation(line: 1752, column: 17, scope: !3803)
!4003 = !DILocation(line: 1752, column: 19, scope: !3803, atomGroup: 59, atomRank: 2)
!4004 = !DILocation(line: 1753, column: 12, scope: !4005, atomGroup: 60, atomRank: 2)
!4005 = distinct !DILexicalBlock(scope: !3803, file: !265, line: 1753, column: 9)
!4006 = !DILocation(line: 1753, column: 12, scope: !4005, atomGroup: 60, atomRank: 1)
!4007 = !DILocation(line: 1754, column: 14, scope: !4008)
!4008 = distinct !DILexicalBlock(scope: !4005, file: !265, line: 1753, column: 17)
!4009 = !DILocation(line: 1755, column: 5, scope: !4008)
!4010 = !DILocation(line: 1755, column: 19, scope: !4011, atomGroup: 62, atomRank: 2)
!4011 = distinct !DILexicalBlock(scope: !4005, file: !265, line: 1755, column: 16)
!4012 = !DILocation(line: 0, scope: !4011)
!4013 = !DILocation(line: 1755, column: 19, scope: !4011, atomGroup: 62, atomRank: 1)
!4014 = !DILocation(line: 1756, column: 14, scope: !4015)
!4015 = distinct !DILexicalBlock(scope: !4011, file: !265, line: 1755, column: 30)
!4016 = !DILocation(line: 1757, column: 5, scope: !4015)
!4017 = !DILocation(line: 1758, column: 14, scope: !4018)
!4018 = distinct !DILexicalBlock(scope: !4011, file: !265, line: 1757, column: 12)
!4019 = !DILocation(line: 0, scope: !4005)
!4020 = !DILocation(line: 1760, column: 8, scope: !3803)
!4021 = !DILocation(line: 1760, column: 14, scope: !3803)
!4022 = !DILocation(line: 1760, column: 19, scope: !3803, atomGroup: 65, atomRank: 1)
!4023 = !DILocation(line: 1761, column: 13, scope: !3803, atomGroup: 66, atomRank: 1)
!4024 = !DILocation(line: 1762, column: 1, scope: !3803)
!4025 = !DILocation(line: 1762, column: 1, scope: !3803, atomGroup: 67, atomRank: 1)
!4026 = !DISubprogram(name: "Vu0Cur_ProjectPoints", scope: !265, file: !265, line: 49, type: !4027, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4027 = !DISubroutineType(types: !4028)
!4028 = !{!59, !4029, !498, !59}
!4029 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3578, size: 64)
!4030 = !DISubprogram(name: "ClipVtx_Set", scope: !265, file: !265, line: 50, type: !4031, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4031 = !DISubroutineType(types: !4032)
!4032 = !{null, !4033, !498, !498, !498}
!4033 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3559, size: 64)
!4034 = !DISubprogram(name: "EftGfx_DrawPolyAvgZ", scope: !265, file: !265, line: 51, type: !4035, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4035 = !DISubroutineType(types: !4036)
!4036 = !{null, !4033, !59, !59, !59, !59, !17, !59}
!4037 = !DISubprogram(name: "Vec4_Set", scope: !265, file: !265, line: 27, type: !4038, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4038 = !DISubroutineType(types: !4039)
!4039 = !{null, !498, !32, !32, !32, !32}
!4040 = !DISubprogram(name: "EftMath_MtxFromDir", scope: !265, file: !265, line: 52, type: !4041, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4041 = !DISubroutineType(types: !4042)
!4042 = !{null, !746, !498, !32}
!4043 = !DISubprogram(name: "Mtx_MulVec4", scope: !265, file: !265, line: 41, type: !4044, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4044 = !DISubroutineType(types: !4045)
!4045 = !{null, !498, !746, !498}
!4046 = !DISubprogram(name: "Mtx_ProjectPoints", scope: !265, file: !265, line: 53, type: !4047, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4047 = !DISubroutineType(types: !4048)
!4048 = !{null, !4029, !746, !498, !59}
!4049 = !DISubprogram(name: "IVec4_InGsRange4", scope: !265, file: !265, line: 54, type: !4050, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4050 = !DISubroutineType(types: !4051)
!4051 = !{!59, !4029, !4029, !4029, !4029}
!4052 = distinct !DISubprogram(name: "EftCharaFx_Emit", scope: !265, file: !265, line: 1774, type: !4053, scopeLine: 1774, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4055, keyInstructions: true)
!4053 = !DISubroutineType(types: !4054)
!4054 = !{null, !59, !549, !1203, !1325, !498}
!4055 = !{!4056, !4057, !4058, !4059, !4060, !4061, !4090, !4091, !4092, !4097}
!4056 = !DILocalVariable(name: "objId", arg: 1, scope: !4052, file: !265, line: 1774, type: !59)
!4057 = !DILocalVariable(name: "task", arg: 2, scope: !4052, file: !265, line: 1774, type: !549)
!4058 = !DILocalVariable(name: "set", arg: 3, scope: !4052, file: !265, line: 1774, type: !1203)
!4059 = !DILocalVariable(name: "state", arg: 4, scope: !4052, file: !265, line: 1774, type: !1325)
!4060 = !DILocalVariable(name: "pos", arg: 5, scope: !4052, file: !265, line: 1774, type: !498)
!4061 = !DILocalVariable(name: "w", scope: !4052, file: !265, line: 1775, type: !4062)
!4062 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4063, size: 32)
!4063 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftCharaFx", file: !5, line: 413, baseType: !4064)
!4064 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftCharaFx", file: !5, line: 395, size: 17152, elements: !4065)
!4065 = !{!4066, !4068, !4069, !4075, !4076, !4078, !4079, !4080, !4081, !4082, !4083, !4084, !4085, !4086, !4087, !4088, !4089}
!4066 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !4064, file: !5, line: 396, baseType: !4067, size: 256)
!4067 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 256, elements: !181)
!4068 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !4064, file: !5, line: 397, baseType: !40, size: 128, offset: 256)
!4069 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !4064, file: !5, line: 398, baseType: !4070, size: 64, offset: 384)
!4070 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftCharaFxArg", file: !5, line: 384, baseType: !4071)
!4071 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftCharaFxArg", file: !5, line: 381, size: 64, elements: !4072)
!4072 = !{!4073, !4074}
!4073 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !4071, file: !5, line: 382, baseType: !59, size: 32)
!4074 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !4071, file: !5, line: 383, baseType: !32, size: 32, offset: 32)
!4075 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !4064, file: !5, line: 399, baseType: !1251, size: 32, offset: 448)
!4076 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !4064, file: !5, line: 400, baseType: !4077, size: 11456, offset: 480)
!4077 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1253, size: 11456, elements: !181)
!4078 = !DIDerivedType(tag: DW_TAG_member, name: "unk5D4", scope: !4064, file: !5, line: 401, baseType: !127, size: 96, offset: 11936)
!4079 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !4064, file: !5, line: 402, baseType: !1261, size: 4736, offset: 12032)
!4080 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4064, file: !5, line: 403, baseType: !21, size: 32, offset: 16768)
!4081 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !4064, file: !5, line: 404, baseType: !32, size: 32, offset: 16800)
!4082 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !4064, file: !5, line: 405, baseType: !21, size: 32, offset: 16832)
!4083 = !DIDerivedType(tag: DW_TAG_member, name: "unk83C", scope: !4064, file: !5, line: 406, baseType: !32, size: 32, offset: 16864)
!4084 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !4064, file: !5, line: 407, baseType: !32, size: 32, offset: 16896)
!4085 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !4064, file: !5, line: 408, baseType: !59, size: 32, offset: 16928)
!4086 = !DIDerivedType(tag: DW_TAG_member, name: "nodeA", scope: !4064, file: !5, line: 409, baseType: !59, size: 32, offset: 16960)
!4087 = !DIDerivedType(tag: DW_TAG_member, name: "nodeB", scope: !4064, file: !5, line: 410, baseType: !59, size: 32, offset: 16992)
!4088 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !4064, file: !5, line: 411, baseType: !32, size: 32, offset: 17024)
!4089 = !DIDerivedType(tag: DW_TAG_member, name: "unk854", scope: !4064, file: !5, line: 412, baseType: !127, size: 96, offset: 17056)
!4090 = !DILocalVariable(name: "group", scope: !4052, file: !265, line: 1776, type: !59)
!4091 = !DILocalVariable(name: "sub", scope: !4052, file: !265, line: 1777, type: !59)
!4092 = !DILocalVariable(name: "def", scope: !4093, file: !265, line: 1781, type: !1215)
!4093 = distinct !DILexicalBlock(scope: !4094, file: !265, line: 1780, column: 40)
!4094 = distinct !DILexicalBlock(scope: !4095, file: !265, line: 1780, column: 13)
!4095 = distinct !DILexicalBlock(scope: !4096, file: !265, line: 1779, column: 44)
!4096 = distinct !DILexicalBlock(scope: !4052, file: !265, line: 1779, column: 5)
!4097 = !DILocalVariable(name: "spawn", scope: !4098, file: !265, line: 1784, type: !59)
!4098 = distinct !DILexicalBlock(scope: !4099, file: !265, line: 1783, column: 52)
!4099 = distinct !DILexicalBlock(scope: !4093, file: !265, line: 1783, column: 13)
!4100 = !DILocation(line: 0, scope: !4052)
!4101 = !DILocation(line: 1775, column: 43, scope: !4052)
!4102 = !DILocation(line: 1775, column: 43, scope: !4052, atomGroup: 1, atomRank: 2)
!4103 = !DILocation(line: 1779, column: 5, scope: !4052, atomGroup: 256, atomRank: 1)
!4104 = !DILocation(line: 1780, column: 19, scope: !4094)
!4105 = !DILocation(line: 1780, column: 13, scope: !4094)
!4106 = !DILocation(line: 1780, column: 29, scope: !4094)
!4107 = !DILocation(line: 1780, column: 24, scope: !4094)
!4108 = !DILocation(line: 1780, column: 24, scope: !4094, atomGroup: 5, atomRank: 2)
!4109 = !DILocation(line: 1780, column: 24, scope: !4094, atomGroup: 5, atomRank: 1)
!4110 = !DILocation(line: 1781, column: 53, scope: !4093)
!4111 = !DILocation(line: 1781, column: 71, scope: !4093, atomGroup: 6, atomRank: 2)
!4112 = !DILocation(line: 0, scope: !4093)
!4113 = !DILocation(line: 1783, column: 38, scope: !4099)
!4114 = !DILocation(line: 1783, column: 31, scope: !4099, atomGroup: 253, atomRank: 1)
!4115 = !DILocation(line: 1783, column: 13, scope: !4093, atomGroup: 254, atomRank: 1)
!4116 = !DILocation(line: 1784, column: 88, scope: !4098)
!4117 = !DILocation(line: 1784, column: 94, scope: !4098)
!4118 = !DILocation(line: 1784, column: 108, scope: !4098)
!4119 = !DILocation(line: 1784, column: 29, scope: !4098, atomGroup: 10, atomRank: 2)
!4120 = !DILocation(line: 0, scope: !4098)
!4121 = !DILocation(line: 1786, column: 27, scope: !4122, atomGroup: 11, atomRank: 2)
!4122 = distinct !DILexicalBlock(scope: !4098, file: !265, line: 1786, column: 21)
!4123 = !DILocation(line: 1786, column: 27, scope: !4122, atomGroup: 11, atomRank: 1)
!4124 = !DILocation(line: 1787, column: 106, scope: !4125)
!4125 = distinct !DILexicalBlock(scope: !4122, file: !265, line: 1786, column: 33)
!4126 = !DILocation(line: 1787, column: 21, scope: !4125)
!4127 = !DILocation(line: 1788, column: 17, scope: !4125)
!4128 = !DILocation(line: 1783, column: 48, scope: !4099, atomGroup: 12, atomRank: 2)
!4129 = !DILocation(line: 1783, column: 33, scope: !4099)
!4130 = !DILocation(line: 1783, column: 31, scope: !4099, atomGroup: 8, atomRank: 1)
!4131 = !DILocation(line: 1783, column: 13, scope: !4093, atomGroup: 9, atomRank: 1)
!4132 = distinct !{!4132, !4133, !4134}
!4133 = !DILocation(line: 1783, column: 13, scope: !4093)
!4134 = !DILocation(line: 1789, column: 13, scope: !4093)
!4135 = !DILocation(line: 1779, column: 40, scope: !4096, atomGroup: 14, atomRank: 2)
!4136 = !DILocation(line: 1779, column: 27, scope: !4096, atomGroup: 3, atomRank: 1)
!4137 = !DILocation(line: 1779, column: 5, scope: !4052, atomGroup: 4, atomRank: 1)
!4138 = distinct !{!4138, !4139, !4140}
!4139 = !DILocation(line: 1779, column: 5, scope: !4052)
!4140 = !DILocation(line: 1791, column: 5, scope: !4052)
!4141 = !DILocation(line: 1792, column: 1, scope: !4052, atomGroup: 16, atomRank: 1)
!4142 = distinct !DISubprogram(name: "EftCharaFx_Init", scope: !265, file: !265, line: 1795, type: !4143, scopeLine: 1795, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4146, keyInstructions: true)
!4143 = !DISubroutineType(types: !4144)
!4144 = !{null, !549, !4145}
!4145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4070, size: 64)
!4146 = !{!4147, !4148, !4149, !4150, !4151, !4152, !4153, !4154}
!4147 = !DILocalVariable(name: "task", arg: 1, scope: !4142, file: !265, line: 1795, type: !549)
!4148 = !DILocalVariable(name: "arg", arg: 2, scope: !4142, file: !265, line: 1795, type: !4145)
!4149 = !DILocalVariable(name: "mgr", scope: !4142, file: !265, line: 1796, type: !1337)
!4150 = !DILocalVariable(name: "w", scope: !4142, file: !265, line: 1797, type: !4062)
!4151 = !DILocalVariable(name: "dir", scope: !4142, file: !265, line: 1798, type: !98)
!4152 = !DILocalVariable(name: "set", scope: !4142, file: !265, line: 1799, type: !1251)
!4153 = !DILocalVariable(name: "from", scope: !4142, file: !265, line: 1800, type: !40)
!4154 = !DILocalVariable(name: "chara", scope: !4142, file: !265, line: 1801, type: !59)
!4155 = distinct !DIAssignID()
!4156 = !DILocation(line: 0, scope: !4142)
!4157 = !DILocation(line: 1796, column: 39, scope: !4142)
!4158 = !DILocation(line: 1796, column: 64, scope: !4142)
!4159 = !DILocation(line: 1796, column: 64, scope: !4142, atomGroup: 1, atomRank: 2)
!4160 = !DILocation(line: 1797, column: 43, scope: !4142)
!4161 = !DILocation(line: 1797, column: 43, scope: !4142, atomGroup: 2, atomRank: 2)
!4162 = !DILocation(line: 1798, column: 37, scope: !4142, atomGroup: 3, atomRank: 2)
!4163 = !DILocation(line: 1799, column: 45, scope: !4142, atomGroup: 4, atomRank: 2)
!4164 = !DILocation(line: 1800, column: 5, scope: !4142)
!4165 = !DILocation(line: 1803, column: 12, scope: !4142)
!4166 = !DILocation(line: 1803, column: 5, scope: !4142)
!4167 = !DILocation(line: 1804, column: 8, scope: !4142)
!4168 = !DILocation(line: 1804, column: 14, scope: !4142, atomGroup: 5, atomRank: 1)
!4169 = !DILocation(line: 1805, column: 8, scope: !4142)
!4170 = !DILocation(line: 1805, column: 14, scope: !4142)
!4171 = !DILocation(line: 1805, column: 14, scope: !4142, atomGroup: 6, atomRank: 2)
!4172 = !DILocation(line: 1805, column: 14, scope: !4142, atomGroup: 6, atomRank: 1)
!4173 = !DILocation(line: 1806, column: 21, scope: !4142)
!4174 = !DILocation(line: 1806, column: 21, scope: !4142, atomGroup: 7, atomRank: 2)
!4175 = !DILocation(line: 1806, column: 8, scope: !4142)
!4176 = !DILocation(line: 1806, column: 14, scope: !4142, atomGroup: 7, atomRank: 1)
!4177 = !DILocation(line: 1807, column: 38, scope: !4142)
!4178 = !DILocation(line: 1807, column: 13, scope: !4142, atomGroup: 8, atomRank: 2)
!4179 = !DILocation(line: 1808, column: 15, scope: !4180, atomGroup: 9, atomRank: 1)
!4180 = distinct !DILexicalBlock(scope: !4142, file: !265, line: 1808, column: 9)
!4181 = !DILocation(line: 1824, column: 42, scope: !4142)
!4182 = !DILocation(line: 1809, column: 12, scope: !4183)
!4183 = distinct !DILexicalBlock(scope: !4180, file: !265, line: 1808, column: 24)
!4184 = !DILocation(line: 1809, column: 18, scope: !4183, atomGroup: 10, atomRank: 1)
!4185 = !DILocation(line: 1810, column: 12, scope: !4183)
!4186 = !DILocation(line: 1810, column: 19, scope: !4183, atomGroup: 11, atomRank: 1)
!4187 = !DILocation(line: 1811, column: 12, scope: !4183)
!4188 = !DILocation(line: 1811, column: 17, scope: !4183, atomGroup: 12, atomRank: 1)
!4189 = !DILocation(line: 1812, column: 12, scope: !4183)
!4190 = !DILocation(line: 1812, column: 18, scope: !4183, atomGroup: 13, atomRank: 1)
!4191 = !DILocation(line: 1813, column: 18, scope: !4183)
!4192 = !DILocation(line: 1813, column: 18, scope: !4183, atomGroup: 14, atomRank: 2)
!4193 = !DILocation(line: 1813, column: 18, scope: !4183, atomGroup: 14, atomRank: 1)
!4194 = !DILocation(line: 1814, column: 5, scope: !4183)
!4195 = !DILocation(line: 1815, column: 12, scope: !4196)
!4196 = distinct !DILexicalBlock(scope: !4197, file: !265, line: 1814, column: 31)
!4197 = distinct !DILexicalBlock(scope: !4180, file: !265, line: 1814, column: 16)
!4198 = !DILocation(line: 1815, column: 17, scope: !4196, atomGroup: 16, atomRank: 1)
!4199 = !DILocation(line: 1816, column: 12, scope: !4196)
!4200 = !DILocation(line: 1816, column: 18, scope: !4196, atomGroup: 17, atomRank: 1)
!4201 = !DILocation(line: 1817, column: 12, scope: !4196)
!4202 = !DILocation(line: 1817, column: 18, scope: !4196, atomGroup: 18, atomRank: 1)
!4203 = !DILocation(line: 1818, column: 5, scope: !4196)
!4204 = !DILocation(line: 1819, column: 12, scope: !4205)
!4205 = distinct !DILexicalBlock(scope: !4206, file: !265, line: 1818, column: 31)
!4206 = distinct !DILexicalBlock(scope: !4197, file: !265, line: 1818, column: 16)
!4207 = !DILocation(line: 1819, column: 17, scope: !4205, atomGroup: 20, atomRank: 1)
!4208 = !DILocation(line: 1820, column: 12, scope: !4205)
!4209 = !DILocation(line: 1820, column: 18, scope: !4205, atomGroup: 21, atomRank: 1)
!4210 = !DILocation(line: 1821, column: 12, scope: !4205)
!4211 = !DILocation(line: 1821, column: 18, scope: !4205, atomGroup: 22, atomRank: 1)
!4212 = !DILocation(line: 1822, column: 24, scope: !4205)
!4213 = !DILocation(line: 1822, column: 18, scope: !4205, atomGroup: 23, atomRank: 2)
!4214 = !DILocation(line: 1822, column: 18, scope: !4205, atomGroup: 23, atomRank: 1)
!4215 = !DILocation(line: 1823, column: 5, scope: !4205)
!4216 = !DILocation(line: 1824, column: 32, scope: !4142)
!4217 = !DILocation(line: 1824, column: 5, scope: !4142)
!4218 = !DILocation(line: 1825, column: 32, scope: !4142)
!4219 = !DILocation(line: 1825, column: 42, scope: !4142)
!4220 = !DILocation(line: 1825, column: 49, scope: !4142)
!4221 = !DILocation(line: 1825, column: 48, scope: !4142)
!4222 = !DILocation(line: 1825, column: 5, scope: !4142)
!4223 = !DILocation(line: 1826, column: 32, scope: !4142)
!4224 = !DILocation(line: 1826, column: 42, scope: !4142)
!4225 = !DILocation(line: 1826, column: 5, scope: !4142)
!4226 = !DILocation(line: 1827, column: 32, scope: !4142)
!4227 = !DILocation(line: 1827, column: 42, scope: !4142)
!4228 = !DILocation(line: 1827, column: 49, scope: !4142)
!4229 = !DILocation(line: 1827, column: 5, scope: !4142)
!4230 = !DILocation(line: 1828, column: 5, scope: !4142)
!4231 = !DILocation(line: 1829, column: 12, scope: !4142)
!4232 = !DILocation(line: 1829, column: 14, scope: !4142, atomGroup: 24, atomRank: 1)
!4233 = !DILocation(line: 1830, column: 5, scope: !4142)
!4234 = !DILocation(line: 1831, column: 8, scope: !4142)
!4235 = !DILocation(line: 1831, column: 12, scope: !4142, atomGroup: 25, atomRank: 1)
!4236 = !DILocation(line: 1832, column: 23, scope: !4142)
!4237 = !DILocation(line: 1832, column: 32, scope: !4142)
!4238 = !DILocation(line: 1832, column: 28, scope: !4142)
!4239 = !DILocation(line: 1832, column: 5, scope: !4142)
!4240 = !DILocation(line: 1833, column: 26, scope: !4142)
!4241 = !DILocation(line: 1833, column: 23, scope: !4142)
!4242 = !DILocation(line: 1833, column: 32, scope: !4142)
!4243 = !DILocation(line: 1833, column: 31, scope: !4142)
!4244 = !DILocation(line: 1833, column: 5, scope: !4142)
!4245 = !DILocation(line: 1834, column: 8, scope: !4142)
!4246 = !DILocation(line: 1834, column: 14, scope: !4142)
!4247 = !DILocation(line: 1834, column: 14, scope: !4142, atomGroup: 26, atomRank: 2)
!4248 = !DILocation(line: 1834, column: 14, scope: !4142, atomGroup: 26, atomRank: 1)
!4249 = !DILocation(line: 1835, column: 24, scope: !4142)
!4250 = !DILocation(line: 1835, column: 21, scope: !4142)
!4251 = !DILocation(line: 1835, column: 37, scope: !4142)
!4252 = !DILocation(line: 1835, column: 5, scope: !4142)
!4253 = !DILocation(line: 1836, column: 14, scope: !4142)
!4254 = !DILocation(line: 1836, column: 14, scope: !4142, atomGroup: 27, atomRank: 2)
!4255 = !DILocation(line: 1836, column: 14, scope: !4142, atomGroup: 27, atomRank: 1)
!4256 = !DILocation(line: 1837, column: 39, scope: !4142)
!4257 = !DILocation(line: 1837, column: 36, scope: !4142)
!4258 = !DILocation(line: 1837, column: 15, scope: !4142, atomGroup: 28, atomRank: 3)
!4259 = !DILocation(line: 1837, column: 15, scope: !4142, atomGroup: 28, atomRank: 2)
!4260 = !DILocation(line: 1837, column: 8, scope: !4142)
!4261 = !DILocation(line: 1837, column: 13, scope: !4142, atomGroup: 28, atomRank: 1)
!4262 = !DILocation(line: 1838, column: 38, scope: !4142)
!4263 = !DILocation(line: 1838, column: 44, scope: !4142, atomGroup: 29, atomRank: 2)
!4264 = !DILocation(line: 1838, column: 32, scope: !4142, atomGroup: 29, atomRank: 1)
!4265 = !DILocation(line: 1838, column: 82, scope: !4142)
!4266 = !DILocation(line: 1838, column: 84, scope: !4142, atomGroup: 30, atomRank: 2)
!4267 = !DILocation(line: 1838, column: 59, scope: !4142, atomGroup: 30, atomRank: 1)
!4268 = !DILocation(line: 1838, column: 118, scope: !4142)
!4269 = !DILocation(line: 1838, column: 59, scope: !4142)
!4270 = !DILocation(line: 1838, column: 32, scope: !4142)
!4271 = !DILocation(line: 1838, column: 5, scope: !4142)
!4272 = !DILocation(line: 1839, column: 1, scope: !4142)
!4273 = !DILocation(line: 1839, column: 1, scope: !4142, atomGroup: 31, atomRank: 1)
!4274 = !DISubprogram(name: "BtlCharApi_GetChara", scope: !265, file: !265, line: 82, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4275 = distinct !DISubprogram(name: "EftCharaFx_Term", scope: !265, file: !265, line: 1842, type: !585, scopeLine: 1842, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4276, keyInstructions: true)
!4276 = !{!4277, !4278, !4279}
!4277 = !DILocalVariable(name: "task", arg: 1, scope: !4275, file: !265, line: 1842, type: !549)
!4278 = !DILocalVariable(name: "w", scope: !4275, file: !265, line: 1843, type: !4062)
!4279 = !DILocalVariable(name: "arg", scope: !4275, file: !265, line: 1844, type: !4280)
!4280 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4070, size: 32)
!4281 = !DILocation(line: 0, scope: !4275)
!4282 = !DILocation(line: 1843, column: 43, scope: !4275)
!4283 = !DILocation(line: 1843, column: 43, scope: !4275, atomGroup: 1, atomRank: 2)
!4284 = !DILocation(line: 1844, column: 46, scope: !4275, atomGroup: 2, atomRank: 2)
!4285 = !DILocation(line: 1846, column: 26, scope: !4275)
!4286 = !DILocation(line: 1846, column: 23, scope: !4275)
!4287 = !DILocation(line: 1846, column: 35, scope: !4275)
!4288 = !DILocation(line: 1846, column: 31, scope: !4275)
!4289 = !DILocation(line: 1846, column: 5, scope: !4275)
!4290 = !DILocation(line: 1847, column: 26, scope: !4275)
!4291 = !DILocation(line: 1847, column: 23, scope: !4275)
!4292 = !DILocation(line: 1847, column: 32, scope: !4275)
!4293 = !DILocation(line: 1847, column: 31, scope: !4275)
!4294 = !DILocation(line: 1847, column: 5, scope: !4275)
!4295 = !DILocation(line: 1848, column: 8, scope: !4275)
!4296 = !DILocation(line: 1848, column: 14, scope: !4275, atomGroup: 3, atomRank: 1)
!4297 = !DILocation(line: 1849, column: 29, scope: !4275)
!4298 = !DILocation(line: 1849, column: 5, scope: !4275)
!4299 = !DILocation(line: 1850, column: 1, scope: !4275, atomGroup: 4, atomRank: 1)
!4300 = !DISubprogram(name: "EftCharSlot_Clear3", scope: !265, file: !265, line: 1768, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4301 = distinct !DISubprogram(name: "EftCharaFx_Update", scope: !265, file: !265, line: 1854, type: !585, scopeLine: 1854, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4302, keyInstructions: true)
!4302 = !{!4303, !4304, !4305, !4306, !4307, !4308, !4309, !4310}
!4303 = !DILocalVariable(name: "task", arg: 1, scope: !4301, file: !265, line: 1854, type: !549)
!4304 = !DILocalVariable(name: "w", scope: !4301, file: !265, line: 1855, type: !4062)
!4305 = !DILocalVariable(name: "arg", scope: !4301, file: !265, line: 1856, type: !4280)
!4306 = !DILocalVariable(name: "from", scope: !4301, file: !265, line: 1857, type: !40)
!4307 = !DILocalVariable(name: "m", scope: !4301, file: !265, line: 1858, type: !747)
!4308 = !DILocalVariable(name: "side", scope: !4301, file: !265, line: 1859, type: !40)
!4309 = !DILocalVariable(name: "i", scope: !4301, file: !265, line: 1860, type: !59)
!4310 = !DILocalVariable(name: "dir", scope: !4311, file: !265, line: 1863, type: !98)
!4311 = distinct !DILexicalBlock(scope: !4312, file: !265, line: 1862, column: 51)
!4312 = distinct !DILexicalBlock(scope: !4301, file: !265, line: 1862, column: 9)
!4313 = distinct !DIAssignID()
!4314 = !DILocation(line: 0, scope: !4301)
!4315 = distinct !DIAssignID()
!4316 = distinct !DIAssignID()
!4317 = !DILocation(line: 1855, column: 43, scope: !4301)
!4318 = !DILocation(line: 1855, column: 43, scope: !4301, atomGroup: 1, atomRank: 2)
!4319 = !DILocation(line: 1856, column: 46, scope: !4301, atomGroup: 2, atomRank: 2)
!4320 = !DILocation(line: 1857, column: 5, scope: !4301)
!4321 = !DILocation(line: 1858, column: 5, scope: !4301)
!4322 = !DILocation(line: 1859, column: 5, scope: !4301)
!4323 = !DILocation(line: 1862, column: 40, scope: !4312)
!4324 = !DILocation(line: 1862, column: 10, scope: !4312)
!4325 = !DILocation(line: 1862, column: 10, scope: !4312, atomGroup: 3, atomRank: 2)
!4326 = !DILocation(line: 1862, column: 9, scope: !4312, atomGroup: 3, atomRank: 1)
!4327 = !DILocation(line: 1865, column: 36, scope: !4311)
!4328 = !DILocation(line: 1865, column: 46, scope: !4311)
!4329 = !DILocation(line: 1865, column: 52, scope: !4311)
!4330 = !DILocation(line: 1865, column: 9, scope: !4311)
!4331 = !DILocation(line: 1866, column: 19, scope: !4311, atomGroup: 4, atomRank: 2)
!4332 = !DILocation(line: 0, scope: !4311)
!4333 = !DILocation(line: 1867, column: 36, scope: !4311)
!4334 = !DILocation(line: 1867, column: 46, scope: !4311)
!4335 = !DILocation(line: 1867, column: 53, scope: !4311)
!4336 = !DILocation(line: 1867, column: 52, scope: !4311)
!4337 = !DILocation(line: 1867, column: 9, scope: !4311)
!4338 = !DILocation(line: 1868, column: 36, scope: !4311)
!4339 = !DILocation(line: 1868, column: 46, scope: !4311)
!4340 = !DILocation(line: 1868, column: 9, scope: !4311)
!4341 = !DILocation(line: 1869, column: 36, scope: !4311)
!4342 = !DILocation(line: 1869, column: 46, scope: !4311)
!4343 = !DILocation(line: 1869, column: 53, scope: !4311)
!4344 = !DILocation(line: 1869, column: 9, scope: !4311)
!4345 = !DILocation(line: 1870, column: 9, scope: !4311)
!4346 = !DILocation(line: 1871, column: 16, scope: !4311)
!4347 = !DILocation(line: 1871, column: 18, scope: !4311, atomGroup: 5, atomRank: 1)
!4348 = !DILocation(line: 1872, column: 9, scope: !4311)
!4349 = !DILocation(line: 1873, column: 40, scope: !4311)
!4350 = !DILocation(line: 1873, column: 50, scope: !4311)
!4351 = !DILocation(line: 1873, column: 47, scope: !4311)
!4352 = !DILocation(line: 1873, column: 9, scope: !4311)
!4353 = !DILocation(line: 1874, column: 16, scope: !4354)
!4354 = distinct !DILexicalBlock(scope: !4311, file: !265, line: 1874, column: 13)
!4355 = !DILocation(line: 1874, column: 22, scope: !4354)
!4356 = !DILocation(line: 1874, column: 22, scope: !4354, atomGroup: 6, atomRank: 2)
!4357 = !DILocation(line: 1874, column: 22, scope: !4354, atomGroup: 6, atomRank: 1)
!4358 = !DILocation(line: 1875, column: 40, scope: !4359)
!4359 = distinct !DILexicalBlock(scope: !4354, file: !265, line: 1874, column: 30)
!4360 = !DILocation(line: 1875, column: 50, scope: !4359)
!4361 = !DILocation(line: 1875, column: 13, scope: !4359)
!4362 = !DILocation(line: 1876, column: 29, scope: !4359)
!4363 = !DILocation(line: 1876, column: 40, scope: !4359)
!4364 = !DILocation(line: 1876, column: 51, scope: !4359)
!4365 = !DILocation(line: 1876, column: 13, scope: !4359)
!4366 = !DILocation(line: 1877, column: 13, scope: !4359)
!4367 = !DILocation(line: 1878, column: 41, scope: !4359)
!4368 = !DILocation(line: 1878, column: 13, scope: !4359)
!4369 = !DILocation(line: 1881, column: 21, scope: !4370)
!4370 = distinct !DILexicalBlock(scope: !4371, file: !265, line: 1880, column: 29)
!4371 = distinct !DILexicalBlock(scope: !4372, file: !265, line: 1880, column: 21)
!4372 = distinct !DILexicalBlock(scope: !4373, file: !265, line: 1879, column: 37)
!4373 = distinct !DILexicalBlock(scope: !4359, file: !265, line: 1879, column: 13)
!4374 = !DILocation(line: 1883, column: 21, scope: !4375)
!4375 = distinct !DILexicalBlock(scope: !4371, file: !265, line: 1882, column: 24)
!4376 = !DILocation(line: 1889, column: 38, scope: !4377)
!4377 = distinct !DILexicalBlock(scope: !4378, file: !265, line: 1888, column: 46)
!4378 = distinct !DILexicalBlock(scope: !4379, file: !265, line: 1888, column: 17)
!4379 = distinct !DILexicalBlock(scope: !4380, file: !265, line: 1887, column: 33)
!4380 = distinct !DILexicalBlock(scope: !4311, file: !265, line: 1887, column: 9)
!4381 = !DILocation(line: 1889, column: 54, scope: !4377)
!4382 = !DILocation(line: 1889, column: 51, scope: !4377)
!4383 = !DILocation(line: 1889, column: 59, scope: !4377)
!4384 = !DILocation(line: 1889, column: 17, scope: !4377)
!4385 = !DILocation(line: 1888, column: 21, scope: !4378)
!4386 = !DILocation(line: 1888, column: 27, scope: !4378)
!4387 = !DILocation(line: 1888, column: 27, scope: !4378, atomGroup: 265, atomRank: 2)
!4388 = !DILocation(line: 1888, column: 35, scope: !4378, atomGroup: 265, atomRank: 1)
!4389 = !DILocation(line: 1889, column: 60, scope: !4377)
!4390 = !DILocation(line: 1892, column: 16, scope: !4391)
!4391 = distinct !DILexicalBlock(scope: !4311, file: !265, line: 1892, column: 13)
!4392 = !DILocation(line: 1890, column: 13, scope: !4377)
!4393 = !DILocation(line: 1892, column: 22, scope: !4391)
!4394 = !DILocation(line: 1892, column: 22, scope: !4391, atomGroup: 20, atomRank: 2)
!4395 = !DILocation(line: 1892, column: 22, scope: !4391, atomGroup: 20, atomRank: 1)
!4396 = !DILocation(line: 1893, column: 22, scope: !4397, atomGroup: 21, atomRank: 2)
!4397 = distinct !DILexicalBlock(scope: !4391, file: !265, line: 1892, column: 30)
!4398 = !DILocation(line: 1893, column: 22, scope: !4397, atomGroup: 21, atomRank: 1)
!4399 = !DILocation(line: 1894, column: 28, scope: !4400)
!4400 = distinct !DILexicalBlock(scope: !4397, file: !265, line: 1894, column: 17)
!4401 = !DILocation(line: 1894, column: 28, scope: !4400, atomGroup: 22, atomRank: 2)
!4402 = !DILocation(line: 1894, column: 17, scope: !4400, atomGroup: 22, atomRank: 1)
!4403 = !DILocation(line: 1895, column: 26, scope: !4404, atomGroup: 23, atomRank: 2)
!4404 = distinct !DILexicalBlock(scope: !4400, file: !265, line: 1894, column: 37)
!4405 = !DILocation(line: 1895, column: 26, scope: !4404, atomGroup: 23, atomRank: 1)
!4406 = !DILocation(line: 1896, column: 36, scope: !4404)
!4407 = !DILocation(line: 1896, column: 33, scope: !4404)
!4408 = !DILocation(line: 1896, column: 41, scope: !4404)
!4409 = !DILocation(line: 1896, column: 17, scope: !4404)
!4410 = !DILocation(line: 1897, column: 36, scope: !4404)
!4411 = !DILocation(line: 1897, column: 33, scope: !4404)
!4412 = !DILocation(line: 1897, column: 42, scope: !4404)
!4413 = !DILocation(line: 1897, column: 41, scope: !4404)
!4414 = !DILocation(line: 1897, column: 17, scope: !4404)
!4415 = !DILocation(line: 1898, column: 13, scope: !4404)
!4416 = !DILocation(line: 1901, column: 12, scope: !4417)
!4417 = distinct !DILexicalBlock(scope: !4301, file: !265, line: 1901, column: 9)
!4418 = !DILocation(line: 1901, column: 18, scope: !4417)
!4419 = !DILocation(line: 1901, column: 18, scope: !4417, atomGroup: 24, atomRank: 2)
!4420 = !DILocation(line: 1901, column: 18, scope: !4417, atomGroup: 24, atomRank: 1)
!4421 = !DILocation(line: 1902, column: 9, scope: !4422)
!4422 = distinct !DILexicalBlock(scope: !4417, file: !265, line: 1901, column: 26)
!4423 = !DILocation(line: 1903, column: 5, scope: !4422)
!4424 = !DILocation(line: 1904, column: 1, scope: !4301)
!4425 = !DILocation(line: 1904, column: 1, scope: !4301, atomGroup: 25, atomRank: 1)
!4426 = !DISubprogram(name: "BtlCharApi_GetNodeMtx", scope: !265, file: !265, line: 89, type: !4427, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4427 = !DISubroutineType(types: !4428)
!4428 = !{null, !59, !59, !746}
!4429 = distinct !DISubprogram(name: "EftCharaFx_Reset", scope: !265, file: !265, line: 1907, type: !585, scopeLine: 1907, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4430, keyInstructions: true)
!4430 = !{!4431, !4432}
!4431 = !DILocalVariable(name: "task", arg: 1, scope: !4429, file: !265, line: 1907, type: !549)
!4432 = !DILocalVariable(name: "w", scope: !4429, file: !265, line: 1908, type: !4062)
!4433 = !DILocation(line: 0, scope: !4429)
!4434 = !DILocation(line: 1908, column: 43, scope: !4429)
!4435 = !DILocation(line: 1908, column: 43, scope: !4429, atomGroup: 1, atomRank: 2)
!4436 = !DILocation(line: 1910, column: 14, scope: !4437)
!4437 = distinct !DILexicalBlock(scope: !4429, file: !265, line: 1910, column: 9)
!4438 = !DILocation(line: 1910, column: 20, scope: !4437)
!4439 = !DILocation(line: 1910, column: 20, scope: !4437, atomGroup: 2, atomRank: 2)
!4440 = !DILocation(line: 1910, column: 9, scope: !4437, atomGroup: 2, atomRank: 1)
!4441 = !DILocation(line: 1911, column: 18, scope: !4442, atomGroup: 3, atomRank: 2)
!4442 = distinct !DILexicalBlock(scope: !4437, file: !265, line: 1910, column: 29)
!4443 = !DILocation(line: 1911, column: 18, scope: !4442, atomGroup: 3, atomRank: 1)
!4444 = !DILocation(line: 1912, column: 28, scope: !4442)
!4445 = !DILocation(line: 1912, column: 25, scope: !4442)
!4446 = !DILocation(line: 1912, column: 37, scope: !4442)
!4447 = !DILocation(line: 1912, column: 33, scope: !4442)
!4448 = !DILocation(line: 1912, column: 9, scope: !4442)
!4449 = !DILocation(line: 1913, column: 28, scope: !4442)
!4450 = !DILocation(line: 1913, column: 25, scope: !4442)
!4451 = !DILocation(line: 1913, column: 34, scope: !4442)
!4452 = !DILocation(line: 1913, column: 33, scope: !4442)
!4453 = !DILocation(line: 1913, column: 9, scope: !4442)
!4454 = !DILocation(line: 1914, column: 5, scope: !4442)
!4455 = !DILocation(line: 1915, column: 5, scope: !4429)
!4456 = !DILocation(line: 1916, column: 1, scope: !4429, atomGroup: 4, atomRank: 1)
!4457 = distinct !DISubprogram(name: "EftCharaFx_PostUpdate", scope: !265, file: !265, line: 1919, type: !585, scopeLine: 1919, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4458, keyInstructions: true)
!4458 = !{!4459, !4460}
!4459 = !DILocalVariable(name: "task", arg: 1, scope: !4457, file: !265, line: 1919, type: !549)
!4460 = !DILocalVariable(name: "w", scope: !4457, file: !265, line: 1920, type: !4062)
!4461 = !DILocation(line: 0, scope: !4457)
!4462 = !DILocation(line: 1920, column: 43, scope: !4457)
!4463 = !DILocation(line: 1920, column: 43, scope: !4457, atomGroup: 1, atomRank: 2)
!4464 = !DILocation(line: 1922, column: 12, scope: !4465)
!4465 = distinct !DILexicalBlock(scope: !4457, file: !265, line: 1922, column: 9)
!4466 = !DILocation(line: 1922, column: 18, scope: !4465)
!4467 = !DILocation(line: 1922, column: 18, scope: !4465, atomGroup: 2, atomRank: 2)
!4468 = !DILocation(line: 1922, column: 18, scope: !4465, atomGroup: 2, atomRank: 1)
!4469 = !DILocation(line: 1923, column: 37, scope: !4470)
!4470 = distinct !DILexicalBlock(scope: !4471, file: !265, line: 1923, column: 13)
!4471 = distinct !DILexicalBlock(scope: !4465, file: !265, line: 1922, column: 26)
!4472 = !DILocation(line: 1923, column: 34, scope: !4470)
!4473 = !DILocation(line: 1923, column: 46, scope: !4470)
!4474 = !DILocation(line: 1923, column: 42, scope: !4470)
!4475 = !DILocation(line: 1923, column: 14, scope: !4470)
!4476 = !DILocation(line: 1923, column: 14, scope: !4470, atomGroup: 3, atomRank: 2)
!4477 = !DILocation(line: 0, scope: !4470)
!4478 = !DILocation(line: 1923, column: 13, scope: !4470, atomGroup: 3, atomRank: 1)
!4479 = !DILocation(line: 1928, column: 32, scope: !4471)
!4480 = !DILocation(line: 1928, column: 29, scope: !4471)
!4481 = !DILocation(line: 1928, column: 38, scope: !4471)
!4482 = !DILocation(line: 1928, column: 37, scope: !4471)
!4483 = !DILocation(line: 1928, column: 9, scope: !4471)
!4484 = !DILocation(line: 1929, column: 12, scope: !4471)
!4485 = !DILocation(line: 1929, column: 18, scope: !4471, atomGroup: 6, atomRank: 1)
!4486 = !DILocation(line: 1931, column: 14, scope: !4457)
!4487 = !DILocation(line: 1930, column: 5, scope: !4471)
!4488 = !DILocation(line: 1931, column: 14, scope: !4457, atomGroup: 7, atomRank: 2)
!4489 = !DILocation(line: 1931, column: 14, scope: !4457, atomGroup: 7, atomRank: 1)
!4490 = !DILocation(line: 1932, column: 1, scope: !4457, atomGroup: 8, atomRank: 1)
!4491 = distinct !DISubprogram(name: "EftCharaFx_Draw", scope: !265, file: !265, line: 1935, type: !585, scopeLine: 1935, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4492, keyInstructions: true)
!4492 = !{!4493}
!4493 = !DILocalVariable(name: "task", arg: 1, scope: !4491, file: !265, line: 1935, type: !549)
!4494 = !DILocation(line: 0, scope: !4491)
!4495 = !DILocation(line: 1936, column: 1, scope: !4491, atomGroup: 1, atomRank: 1)
!4496 = distinct !DISubprogram(name: "EftCharaFxMgr_Init", scope: !265, file: !265, line: 1940, type: !547, scopeLine: 1940, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4497, keyInstructions: true)
!4497 = !{!4498, !4499, !4500, !4501, !4502, !4503, !4504, !4506}
!4498 = !DILocalVariable(name: "task", arg: 1, scope: !4496, file: !265, line: 1940, type: !549)
!4499 = !DILocalVariable(name: "arg", arg: 2, scope: !4496, file: !265, line: 1940, type: !550)
!4500 = !DILocalVariable(name: "mgr", scope: !4496, file: !265, line: 1941, type: !1337)
!4501 = !DILocalVariable(name: "set", scope: !4496, file: !265, line: 1942, type: !1251)
!4502 = !DILocalVariable(name: "pack", scope: !4496, file: !265, line: 1943, type: !296)
!4503 = !DILocalVariable(name: "list", scope: !4496, file: !265, line: 1944, type: !99)
!4504 = !DILocalVariable(name: "__r2l36", scope: !4505, file: !265, line: 1946, type: !18)
!4505 = distinct !DILexicalBlock(scope: !4496, file: !265, line: 1946, column: 17)
!4506 = !DILocalVariable(name: "__r2l37", scope: !4505, file: !265, line: 1946, type: !59)
!4507 = !DILocation(line: 0, scope: !4496)
!4508 = !DILocation(line: 1941, column: 45, scope: !4496)
!4509 = !DILocation(line: 1941, column: 45, scope: !4496, atomGroup: 1, atomRank: 2)
!4510 = !DILocation(line: 0, scope: !4505)
!4511 = !DILocation(line: 1946, column: 87, scope: !4505, atomGroup: 4, atomRank: 2)
!4512 = !DILocation(line: 1946, column: 110, scope: !4505, atomGroup: 2, atomRank: 2)
!4513 = !DILocation(line: 1946, column: 16, scope: !4496, atomGroup: 2, atomRank: 2)
!4514 = !DILocation(line: 1946, column: 14, scope: !4496, atomGroup: 2, atomRank: 1)
!4515 = !DILocation(line: 1947, column: 5, scope: !4496)
!4516 = !DILocation(line: 1948, column: 16, scope: !4496, atomGroup: 5, atomRank: 2)
!4517 = !DILocation(line: 1949, column: 38, scope: !4496)
!4518 = !DILocation(line: 1949, column: 12, scope: !4496, atomGroup: 6, atomRank: 3)
!4519 = !DILocation(line: 1949, column: 12, scope: !4496, atomGroup: 6, atomRank: 2)
!4520 = !DILocation(line: 1950, column: 10, scope: !4496)
!4521 = !DILocation(line: 1950, column: 15, scope: !4496, atomGroup: 7, atomRank: 1)
!4522 = !DILocation(line: 1951, column: 14, scope: !4523, atomGroup: 8, atomRank: 2)
!4523 = distinct !DILexicalBlock(scope: !4496, file: !265, line: 1951, column: 9)
!4524 = !DILocation(line: 1951, column: 14, scope: !4523, atomGroup: 8, atomRank: 1)
!4525 = !DILocation(line: 1952, column: 28, scope: !4526)
!4526 = distinct !DILexicalBlock(scope: !4523, file: !265, line: 1951, column: 20)
!4527 = !DILocation(line: 1952, column: 9, scope: !4526)
!4528 = !DILocation(line: 1953, column: 5, scope: !4526)
!4529 = !DILocation(line: 1954, column: 12, scope: !4496, atomGroup: 9, atomRank: 3)
!4530 = !DILocation(line: 1955, column: 21, scope: !4496)
!4531 = !DILocation(line: 1955, column: 29, scope: !4496)
!4532 = !DILocation(line: 0, scope: !1628, inlinedAt: !4533)
!4533 = distinct !DILocation(line: 1955, column: 5, scope: !4496)
!4534 = !DILocation(line: 904, column: 40, scope: !1628, inlinedAt: !4533)
!4535 = !DILocation(line: 904, column: 50, scope: !1628, inlinedAt: !4533)
!4536 = !DILocation(line: 904, column: 40, scope: !1628, inlinedAt: !4533, atomGroup: 1, atomRank: 2)
!4537 = !DILocation(line: 906, column: 22, scope: !1628, inlinedAt: !4533, atomGroup: 2, atomRank: 2)
!4538 = !DILocation(line: 906, column: 8, scope: !1628, inlinedAt: !4533)
!4539 = !DILocation(line: 906, column: 5, scope: !1628, inlinedAt: !4533)
!4540 = !DILocation(line: 906, column: 20, scope: !1628, inlinedAt: !4533, atomGroup: 2, atomRank: 1)
!4541 = !DILocation(line: 1956, column: 1, scope: !4496, atomGroup: 10, atomRank: 1)
!4542 = distinct !DISubprogram(name: "EftCharaFxMgr_Term", scope: !265, file: !265, line: 1959, type: !585, scopeLine: 1959, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4543, keyInstructions: true)
!4543 = !{!4544, !4545, !4546, !4550}
!4544 = !DILocalVariable(name: "task", arg: 1, scope: !4542, file: !265, line: 1959, type: !549)
!4545 = !DILocalVariable(name: "mgr", scope: !4542, file: !265, line: 1960, type: !1337)
!4546 = !DILocalVariable(name: "__r2l38", scope: !4547, file: !265, line: 1966, type: !1251)
!4547 = distinct !DILexicalBlock(scope: !4548, file: !265, line: 1966, column: 10)
!4548 = distinct !DILexicalBlock(scope: !4549, file: !265, line: 1965, column: 24)
!4549 = distinct !DILexicalBlock(scope: !4542, file: !265, line: 1965, column: 9)
!4550 = !DILocalVariable(name: "__r2l39", scope: !4547, file: !265, line: 1966, type: !59)
!4551 = !DILocation(line: 0, scope: !4542)
!4552 = !DILocation(line: 1960, column: 45, scope: !4542)
!4553 = !DILocation(line: 1960, column: 45, scope: !4542, atomGroup: 1, atomRank: 2)
!4554 = !DILocation(line: 1962, column: 14, scope: !4555)
!4555 = distinct !DILexicalBlock(scope: !4542, file: !265, line: 1962, column: 9)
!4556 = !DILocation(line: 1962, column: 19, scope: !4555)
!4557 = !DILocation(line: 1962, column: 24, scope: !4555, atomGroup: 2, atomRank: 2)
!4558 = !DILocation(line: 1962, column: 24, scope: !4555, atomGroup: 2, atomRank: 1)
!4559 = !DILocation(line: 1963, column: 25, scope: !4560)
!4560 = distinct !DILexicalBlock(scope: !4555, file: !265, line: 1962, column: 30)
!4561 = !DILocation(line: 1963, column: 9, scope: !4560)
!4562 = !DILocation(line: 1965, column: 14, scope: !4549)
!4563 = !DILocation(line: 1964, column: 5, scope: !4560)
!4564 = !DILocation(line: 1965, column: 18, scope: !4549, atomGroup: 3, atomRank: 2)
!4565 = !DILocation(line: 1965, column: 18, scope: !4549, atomGroup: 3, atomRank: 1)
!4566 = !DILocation(line: 0, scope: !4547)
!4567 = !DILocation(line: 1966, column: 69, scope: !4547, atomGroup: 5, atomRank: 2)
!4568 = !DILocation(line: 1966, column: 114, scope: !4547)
!4569 = !DILocation(line: 1966, column: 92, scope: !4547)
!4570 = !DILocation(line: 1967, column: 5, scope: !4548)
!4571 = !DILocation(line: 1968, column: 1, scope: !4542, atomGroup: 6, atomRank: 1)
!4572 = distinct !DISubprogram(name: "EftCharaFxMgr_Update", scope: !265, file: !265, line: 1971, type: !585, scopeLine: 1971, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4573, keyInstructions: true)
!4573 = !{!4574, !4575}
!4574 = !DILocalVariable(name: "task", arg: 1, scope: !4572, file: !265, line: 1971, type: !549)
!4575 = !DILocalVariable(name: "mgr", scope: !4572, file: !265, line: 1972, type: !1337)
!4576 = !DILocation(line: 0, scope: !4572)
!4577 = !DILocation(line: 1972, column: 45, scope: !4572)
!4578 = !DILocation(line: 1972, column: 45, scope: !4572, atomGroup: 1, atomRank: 2)
!4579 = !DILocation(line: 1974, column: 14, scope: !4580)
!4580 = distinct !DILexicalBlock(scope: !4572, file: !265, line: 1974, column: 9)
!4581 = !DILocation(line: 1974, column: 19, scope: !4580)
!4582 = !DILocation(line: 1974, column: 24, scope: !4580, atomGroup: 2, atomRank: 2)
!4583 = !DILocation(line: 1974, column: 24, scope: !4580, atomGroup: 2, atomRank: 1)
!4584 = !DILocation(line: 1975, column: 28, scope: !4585)
!4585 = distinct !DILexicalBlock(scope: !4580, file: !265, line: 1974, column: 30)
!4586 = !DILocation(line: 1975, column: 9, scope: !4585)
!4587 = !DILocation(line: 1976, column: 5, scope: !4585)
!4588 = !DILocation(line: 1977, column: 1, scope: !4572, atomGroup: 3, atomRank: 1)
!4589 = distinct !DISubprogram(name: "EftCharaFx_Start", scope: !265, file: !265, line: 1980, type: !4590, scopeLine: 1980, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4592, keyInstructions: true)
!4590 = !DISubroutineType(types: !4591)
!4591 = !{!59, !4145}
!4592 = !{!4593, !4594, !4595, !4596}
!4593 = !DILocalVariable(name: "arg", arg: 1, scope: !4589, file: !265, line: 1980, type: !4145)
!4594 = !DILocalVariable(name: "init", scope: !4589, file: !265, line: 1981, type: !4070)
!4595 = !DILocalVariable(name: "list", scope: !4589, file: !265, line: 1982, type: !99)
!4596 = !DILocalVariable(name: "task", scope: !4589, file: !265, line: 1983, type: !310)
!4597 = distinct !DIAssignID()
!4598 = !DILocation(line: 0, scope: !4589)
!4599 = !DILocation(line: 1981, column: 5, scope: !4589)
!4600 = !DILocation(line: 1985, column: 12, scope: !4589, atomGroup: 1, atomRank: 1)
!4601 = distinct !DIAssignID()
!4602 = !DILocation(line: 1986, column: 31, scope: !4603)
!4603 = distinct !DILexicalBlock(scope: !4589, file: !265, line: 1986, column: 9)
!4604 = !DILocation(line: 1986, column: 9, scope: !4603)
!4605 = !DILocation(line: 1986, column: 38, scope: !4603, atomGroup: 2, atomRank: 2)
!4606 = !DILocation(line: 1986, column: 38, scope: !4603, atomGroup: 2, atomRank: 1)
!4607 = !DILocation(line: 0, scope: !1736, inlinedAt: !4608)
!4608 = distinct !DILocation(line: 1989, column: 12, scope: !4589)
!4609 = !DILocation(line: 911, column: 40, scope: !1736, inlinedAt: !4608)
!4610 = !DILocation(line: 911, column: 50, scope: !1736, inlinedAt: !4608)
!4611 = !DILocation(line: 911, column: 40, scope: !1736, inlinedAt: !4608, atomGroup: 1, atomRank: 2)
!4612 = !DILocation(line: 913, column: 12, scope: !1736, inlinedAt: !4608)
!4613 = !DILocation(line: 913, column: 12, scope: !1736, inlinedAt: !4608, atomGroup: 3, atomRank: 3)
!4614 = !DILocation(line: 1990, column: 14, scope: !4615, atomGroup: 5, atomRank: 2)
!4615 = distinct !DILexicalBlock(scope: !4589, file: !265, line: 1990, column: 9)
!4616 = !DILocation(line: 1990, column: 14, scope: !4615, atomGroup: 5, atomRank: 1)
!4617 = !DILocation(line: 913, column: 12, scope: !1736, inlinedAt: !4608, atomGroup: 3, atomRank: 2)
!4618 = !DILocation(line: 1993, column: 12, scope: !4589, atomGroup: 7, atomRank: 3)
!4619 = !DILocation(line: 1993, column: 12, scope: !4589, atomGroup: 7, atomRank: 2)
!4620 = !DILocation(line: 1994, column: 14, scope: !4621, atomGroup: 8, atomRank: 2)
!4621 = distinct !DILexicalBlock(scope: !4589, file: !265, line: 1994, column: 9)
!4622 = !DILocation(line: 1994, column: 14, scope: !4621, atomGroup: 8, atomRank: 1)
!4623 = !DILocation(line: 1997, column: 27, scope: !4589)
!4624 = !DILocation(line: 1997, column: 5, scope: !4589)
!4625 = !DILocation(line: 1998, column: 5, scope: !4589, atomGroup: 10, atomRank: 1)
!4626 = !DILocation(line: 1999, column: 1, scope: !4589)
!4627 = !DILocation(line: 1999, column: 1, scope: !4589, atomGroup: 11, atomRank: 1)
!4628 = !DISubprogram(name: "EftCharSlot_Get3", scope: !265, file: !265, line: 1769, type: !1798, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4629 = !DISubprogram(name: "EftCharSlot_Set3", scope: !265, file: !265, line: 1767, type: !1773, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

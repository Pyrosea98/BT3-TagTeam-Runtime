; ModuleID = '/src/src/battle/eft_det_a.c'
source_filename = "/src/src/battle/eft_det_a.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%union.EftDetVec = type { %struct.anon }
%struct.anon = type { float, float, float, float }
%struct.EftDetResult = type { i32, i32, i32, i32, i64, i64 }
%struct.anon.0 = type { i32, i32, [16 x i32], i32 }
%struct.EftTexPackImage = type { [48 x i8], i64, [8 x i8] }
%struct.EftTexSetEntry = type { i64, i32, i32 }
%struct.EftDetMtx = type { [4 x %union.EftDetVec] }
%struct.EftDetSphere = type { %union.EftDetVec, float, [3 x float] }
%struct.EftDetCapsule = type { %union.EftDetVec, %union.EftDetVec, float, [3 x float] }
%struct.EftDetRec = type { i32, i32, i32, i32, %union.EftDetVec, %union.EftDetVec, %union.EftDetVec, %union.EftDetVec, i32, [3 x i32], i32, i32, i32, i32, %struct.EftDetShape }
%struct.EftDetShape = type { i32, float, float, i32, i32, [3 x i32], %union.EftDetVec, %union.EftDetVec, %struct.EftDetTri, i32, %struct.EftDetBox, i32, %union.EftDetVec, %union.EftDetVec, float, float, i32, [84 x i8] }
%struct.EftDetTri = type { [3 x %union.EftDetVec], %union.EftDetVec }
%struct.EftDetBox = type { [3 x float], [3 x float] }
%struct.EftDetStageCtx = type { [2 x %union.EftDetVec], float, [3 x float], [2 x %union.EftDetVec], %union.EftDetVec, %union.EftDetVec, float, [3 x float], i32, float, i32, i32 }
%struct.StgGroundOut = type { float, float, float, float, %union.EftDetVec, i32, [12 x i8] }
%struct.TdEvent = type { i32, i32, i32, i32, float, float, float, float, float, float, float, float, float }
%struct.StgGroundCtx = type { i32, float }

@gEftVram = external local_unnamed_addr global i32, align 4
@__const.EftVolleyAim_Spread.fwd = private unnamed_addr constant %union.EftDetVec { %struct.anon { float 0.000000e+00, float 0.000000e+00, float 1.000000e+00, float 1.000000e+00 } }, align 16
@gEftVolleyAimScripts = external local_unnamed_addr global [0 x i32], align 4
@gPortBodyTouch = common dso_local local_unnamed_addr global [32 x i32] zeroinitializer, align 16, !dbg !0
@__const.EftDet_PrepareAll.prepare = private unnamed_addr constant [7 x i32] [i32 ptrtoint (ptr @EftDet_PrepareSpheres to i32), i32 ptrtoint (ptr @EftDet_PrepareCapsule to i32), i32 ptrtoint (ptr @EftDet_PrepareNone to i32), i32 ptrtoint (ptr @EftDet_PrepareNone to i32), i32 ptrtoint (ptr @EftDet_PrepareNone to i32), i32 ptrtoint (ptr @EftDet_PrepareNone to i32), i32 ptrtoint (ptr @EftDet_PrepareNone to i32)], align 16
@D_002FEAF8 = external local_unnamed_addr constant [0 x float], align 4
@D_002EC2C0 = external global %union.EftDetVec, align 16
@__const.EftDet_FighterPass.test = private unnamed_addr constant [7 x i32] [i32 ptrtoint (ptr @EftDet_SpheresVsFighter to i32), i32 ptrtoint (ptr @EftDet_CapsuleVsFighter to i32), i32 ptrtoint (ptr @EftDet_NoneVsFighter to i32), i32 ptrtoint (ptr @EftDet_NoneVsFighter to i32), i32 ptrtoint (ptr @EftDet_NoneVsFighter to i32), i32 ptrtoint (ptr @EftDet_NoneVsFighter to i32), i32 ptrtoint (ptr @EftDet_NoneVsFighter to i32)], align 16
@sPortShotPass = internal unnamed_addr global i32 0, align 4, !dbg !211
@gPortTarget = external local_unnamed_addr global [0 x i32], align 4
@gStgColMesh = external local_unnamed_addr global i32, align 4
@D_002EC2E0 = external global %union.EftDetVec, align 16
@D_002FEAFC = external local_unnamed_addr constant [0 x float], align 4
@gStgGroundResult = external global %struct.EftDetResult, align 8
@__const.StgGround_UpdateFighter.extent = private unnamed_addr constant %union.EftDetVec { %struct.anon { float 0x3FB9999980000000, float 1.000000e+00, float 0x3FB9999980000000, float 1.000000e+00 } }, align 16
@__const.StgGround_UpdateFighter.hitPos = private unnamed_addr constant %union.EftDetVec { %struct.anon { float 1.000000e+00, float 0.000000e+00, float 1.000000e+00, float 1.000000e+00 } }, align 16
@sPortShotMemo = internal global [32 x %struct.anon.0] zeroinitializer, align 16, !dbg !216
@sPortShotNext = internal unnamed_addr global i32 0, align 4, !dbg !214

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTexSet_Load8(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !235 {
  %3 = alloca ptr addrspace(271), align 4, !DIAssignID !275
    #dbg_assign(i1 poison, !255, !DIExpression(), !275, ptr %3, !DIExpression(), !276)
    #dbg_value(ptr %0, !253, !DIExpression(), !276)
    #dbg_value(ptr %1, !254, !DIExpression(), !276)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !277
  %4 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 136) #9, !dbg !278
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %1, ptr noundef %1) #9, !dbg !279
  %5 = load ptr addrspace(271), ptr %3, align 4, !dbg !280
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !281
    #dbg_value(i32 %6, !273, !DIExpression(), !276)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !282
  store i32 %6, ptr %7, align 8, !dbg !283
  call void @EftTexSet_CheckCount(i32 noundef %6, i32 noundef 8) #9, !dbg !284
    #dbg_value(i32 0, !274, !DIExpression(), !276)
  %8 = load i32, ptr %7, align 8, !dbg !285
  %9 = icmp sgt i32 %8, 0, !dbg !287
  br i1 %9, label %10, label %28, !dbg !288

10:                                               ; preds = %2
  %11 = load ptr addrspace(271), ptr %3, align 4
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16
  br label %13, !dbg !288

13:                                               ; preds = %10, %13
  %14 = phi i64 [ 0, %10 ], [ %24, %13 ]
    #dbg_value(i64 %14, !274, !DIExpression(), !276)
  %15 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !289
  %16 = trunc nuw nsw i64 %14 to i32, !dbg !291
  %17 = getelementptr inbounds nuw %struct.EftTexPackImage, ptr addrspace(271) %15, i32 %16, !dbg !291
  %18 = getelementptr inbounds nuw %struct.EftTexSetEntry, ptr %0, i64 %14, !dbg !292
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !293
  store ptr addrspace(271) %17, ptr %19, align 8, !dbg !294
  %20 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !295
  %21 = getelementptr inbounds nuw %struct.EftTexPackImage, ptr addrspace(271) %20, i32 %16, !dbg !296
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 48, !dbg !297
  %23 = load i64, ptr addrspace(271) %22, align 8, !dbg !298
  store i64 %23, ptr %18, align 8, !dbg !299
  %24 = add nuw nsw i64 %14, 1, !dbg !300
    #dbg_value(i64 %24, !274, !DIExpression(), !276)
  %25 = load i32, ptr %7, align 8, !dbg !285
  %26 = sext i32 %25 to i64, !dbg !301
  %27 = icmp slt i64 %24, %26, !dbg !301
  br i1 %27, label %13, label %28, !dbg !302, !llvm.loop !303

28:                                               ; preds = %13, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !306
  ret void, !dbg !307
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !308 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !311 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !314 dso_local void @EftTexSet_CheckCount(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTexSet_Load16(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !317 {
  %3 = alloca ptr addrspace(271), align 4, !DIAssignID !333
    #dbg_assign(i1 poison, !330, !DIExpression(), !333, ptr %3, !DIExpression(), !334)
    #dbg_value(ptr %0, !328, !DIExpression(), !334)
    #dbg_value(ptr %1, !329, !DIExpression(), !334)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !335
  %4 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 264) #9, !dbg !336
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %1, ptr noundef %1) #9, !dbg !337
  %5 = load ptr addrspace(271), ptr %3, align 4, !dbg !338
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !339
    #dbg_value(i32 %6, !331, !DIExpression(), !334)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !340
  store i32 %6, ptr %7, align 8, !dbg !341
  call void @EftTexSet_CheckCount(i32 noundef %6, i32 noundef 16) #9, !dbg !342
    #dbg_value(i32 0, !332, !DIExpression(), !334)
  %8 = load i32, ptr %7, align 8, !dbg !343
  %9 = icmp sgt i32 %8, 0, !dbg !345
  br i1 %9, label %10, label %28, !dbg !346

10:                                               ; preds = %2
  %11 = load ptr addrspace(271), ptr %3, align 4
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16
  br label %13, !dbg !346

13:                                               ; preds = %10, %13
  %14 = phi i64 [ 0, %10 ], [ %24, %13 ]
    #dbg_value(i64 %14, !332, !DIExpression(), !334)
  %15 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !347
  %16 = trunc nuw nsw i64 %14 to i32, !dbg !349
  %17 = getelementptr inbounds nuw %struct.EftTexPackImage, ptr addrspace(271) %15, i32 %16, !dbg !349
  %18 = getelementptr inbounds nuw %struct.EftTexSetEntry, ptr %0, i64 %14, !dbg !350
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !351
  store ptr addrspace(271) %17, ptr %19, align 8, !dbg !352
  %20 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !353
  %21 = getelementptr inbounds nuw %struct.EftTexPackImage, ptr addrspace(271) %20, i32 %16, !dbg !354
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 48, !dbg !355
  %23 = load i64, ptr addrspace(271) %22, align 8, !dbg !356
  store i64 %23, ptr %18, align 8, !dbg !357
  %24 = add nuw nsw i64 %14, 1, !dbg !358
    #dbg_value(i64 %24, !332, !DIExpression(), !334)
  %25 = load i32, ptr %7, align 8, !dbg !343
  %26 = sext i32 %25 to i64, !dbg !359
  %27 = icmp slt i64 %24, %26, !dbg !359
  br i1 %27, label %13, label %28, !dbg !360, !llvm.loop !361

28:                                               ; preds = %13, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !364
  ret void, !dbg !365
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTexSet_Load34(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !366 {
  %3 = alloca ptr addrspace(271), align 4, !DIAssignID !384
    #dbg_assign(i1 poison, !381, !DIExpression(), !384, ptr %3, !DIExpression(), !385)
    #dbg_value(ptr %0, !379, !DIExpression(), !385)
    #dbg_value(ptr %1, !380, !DIExpression(), !385)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !386
  %4 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 552) #9, !dbg !387
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %1, ptr noundef %1) #9, !dbg !388
  %5 = load ptr addrspace(271), ptr %3, align 4, !dbg !389
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !390
    #dbg_value(i32 %6, !382, !DIExpression(), !385)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 544, !dbg !391
  store i32 %6, ptr %7, align 8, !dbg !392
  call void @EftTexSet_CheckCount(i32 noundef %6, i32 noundef 34) #9, !dbg !393
    #dbg_value(i32 0, !383, !DIExpression(), !385)
  %8 = load i32, ptr %7, align 8, !dbg !394
  %9 = icmp sgt i32 %8, 0, !dbg !396
  br i1 %9, label %10, label %28, !dbg !397

10:                                               ; preds = %2
  %11 = load ptr addrspace(271), ptr %3, align 4
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16
  br label %13, !dbg !397

13:                                               ; preds = %10, %13
  %14 = phi i64 [ 0, %10 ], [ %24, %13 ]
    #dbg_value(i64 %14, !383, !DIExpression(), !385)
  %15 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !398
  %16 = trunc nuw nsw i64 %14 to i32, !dbg !400
  %17 = getelementptr inbounds nuw %struct.EftTexPackImage, ptr addrspace(271) %15, i32 %16, !dbg !400
  %18 = getelementptr inbounds nuw %struct.EftTexSetEntry, ptr %0, i64 %14, !dbg !401
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !402
  store ptr addrspace(271) %17, ptr %19, align 8, !dbg !403
  %20 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !404
  %21 = getelementptr inbounds nuw %struct.EftTexPackImage, ptr addrspace(271) %20, i32 %16, !dbg !405
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 48, !dbg !406
  %23 = load i64, ptr addrspace(271) %22, align 8, !dbg !407
  store i64 %23, ptr %18, align 8, !dbg !408
  %24 = add nuw nsw i64 %14, 1, !dbg !409
    #dbg_value(i64 %24, !383, !DIExpression(), !385)
  %25 = load i32, ptr %7, align 8, !dbg !394
  %26 = sext i32 %25 to i64, !dbg !410
  %27 = icmp slt i64 %24, %26, !dbg !410
  br i1 %27, label %13, label %28, !dbg !411, !llvm.loop !412

28:                                               ; preds = %13, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !415
  ret void, !dbg !416
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -2147483648, 2147472640) i32 @EftVram_GetUsed() local_unnamed_addr #3 !dbg !417 {
  %1 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !420
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !422
  br i1 %2, label %7, label %3, !dbg !423

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2052, !dbg !424
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !424
  %6 = add nsw i32 %5, -11008, !dbg !425
  br label %7, !dbg !426

7:                                                ; preds = %0, %3
  %8 = phi i32 [ %6, %3 ], [ 0, %0 ], !dbg !427
  ret i32 %8, !dbg !428
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @EftVram_GetCapacity() local_unnamed_addr #4 !dbg !429 {
  ret i32 5375, !dbg !430
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVram_Upload(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !431 {
  %4 = alloca [12 x i32], align 16, !DIAssignID !463
    #dbg_assign(i1 poison, !460, !DIExpression(), !463, ptr %4, !DIExpression(), !464)
    #dbg_value(ptr %0, !457, !DIExpression(), !464)
    #dbg_value(i32 %1, !458, !DIExpression(), !464)
    #dbg_value(i32 %2, !459, !DIExpression(), !464)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !465
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %4, i8 0, i64 48, i1 false), !dbg !466, !DIAssignID !467
    #dbg_assign(i8 0, !460, !DIExpression(), !467, ptr %4, !DIExpression(), !464)
  store i32 268435458, ptr %4, align 16, !dbg !466, !DIAssignID !468
    #dbg_assign(i32 268435458, !460, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !468, ptr %4, !DIExpression(), !464)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !469
  store i32 1342177282, ptr %5, align 4, !dbg !466, !DIAssignID !470
    #dbg_assign(i32 1342177282, !460, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !470, ptr %5, !DIExpression(), !464)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !469
  store i32 32769, ptr %6, align 16, !dbg !466, !DIAssignID !471
    #dbg_assign(i32 32769, !460, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !471, ptr %6, !DIExpression(), !464)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !469
  store i32 268435456, ptr %7, align 4, !dbg !466, !DIAssignID !472
    #dbg_assign(i32 268435456, !460, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !472, ptr %7, !DIExpression(), !464)
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !469
  store i32 14, ptr %8, align 8, !dbg !466, !DIAssignID !473
    #dbg_assign(i32 14, !460, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !473, ptr %8, !DIExpression(), !464)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !469
  store i32 80, ptr %9, align 8, !dbg !466, !DIAssignID !474
    #dbg_assign(i32 80, !460, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !474, ptr %9, !DIExpression(), !464)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !475
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !476
    #dbg_value(ptr addrspace(271) %11, !462, !DIExpression(), !464)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !477
  br i1 %12, label %46, label %13, !dbg !479

13:                                               ; preds = %3
  %14 = icmp sgt i32 %1, -1, !dbg !480
  br i1 %14, label %15, label %29, !dbg !482

15:                                               ; preds = %13
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !483
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !483
  %18 = icmp eq i32 %17, 0, !dbg !484
  br i1 %18, label %29, label %19, !dbg !485

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !486
    #dbg_assign(i32 0, !460, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !488, ptr %4, !DIExpression(DW_OP_plus_uconst, 32), !464)
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !489
  %22 = shl i32 %21, 16, !dbg !490
  %23 = or i32 %22, %1, !dbg !490
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !491
  store i32 %23, ptr %24, align 4, !dbg !492, !DIAssignID !493
    #dbg_assign(i32 %23, !460, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !493, ptr %24, !DIExpression(), !464)
  call void @Dma_AddData(ptr noundef nonnull %4, i32 noundef 48) #9, !dbg !494
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 56, !dbg !495
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !495
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !496
  %28 = load i32, ptr addrspace(271) %16, align 4, !dbg !497
  call void @Dma_AddRef(ptr noundef %27, i32 noundef %28) #9, !dbg !498
  br label %29, !dbg !499

29:                                               ; preds = %19, %15, %13
  %30 = icmp sgt i32 %2, -1, !dbg !500
  br i1 %30, label %31, label %46, !dbg !502

31:                                               ; preds = %29
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !503
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !503
  %34 = icmp eq i32 %33, 0, !dbg !504
  br i1 %34, label %46, label %35, !dbg !505

35:                                               ; preds = %31
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 28, !dbg !506
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !508
  store i32 0, ptr %37, align 16, !dbg !509, !DIAssignID !510
    #dbg_assign(i32 0, !460, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !510, ptr %37, !DIExpression(), !464)
  %38 = load i32, ptr addrspace(271) %36, align 4, !dbg !511
  %39 = shl i32 %38, 16, !dbg !512
  %40 = or i32 %39, %2, !dbg !512
  %41 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !513
  store i32 %40, ptr %41, align 4, !dbg !514, !DIAssignID !515
    #dbg_assign(i32 %40, !460, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !515, ptr %41, !DIExpression(), !464)
  call void @Dma_AddData(ptr noundef nonnull %4, i32 noundef 48) #9, !dbg !516
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 60, !dbg !517
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !517
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !518
  %45 = load i32, ptr addrspace(271) %32, align 4, !dbg !519
  call void @Dma_AddRef(ptr noundef %44, i32 noundef %45) #9, !dbg !520
  br label %46, !dbg !521

46:                                               ; preds = %29, %31, %35, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !522
  ret void, !dbg !523
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #5

; Function Attrs: noimplicitfloat
declare !dbg !524 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !527 dso_local void @Dma_AddRef(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @EftVolleyAim_Lerp(float noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #4 !dbg !528 {
    #dbg_value(float %0, !532, !DIExpression(), !535)
    #dbg_value(float %1, !533, !DIExpression(), !535)
    #dbg_value(float %2, !534, !DIExpression(), !535)
  %4 = fsub float %1, %0, !dbg !536
  %5 = fmul float %4, %2, !dbg !537
  %6 = fadd float %0, %5, !dbg !538
  ret float %6, !dbg !539
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @EftVolleyAim_GetFighterDistSq() local_unnamed_addr #0 !dbg !540 {
  %1 = alloca %union.EftDetVec, align 16, !DIAssignID !547
    #dbg_assign(i1 poison, !544, !DIExpression(), !547, ptr %1, !DIExpression(), !548)
  %2 = alloca %union.EftDetVec, align 16, !DIAssignID !549
    #dbg_assign(i1 poison, !545, !DIExpression(), !549, ptr %2, !DIExpression(), !548)
  %3 = alloca %union.EftDetVec, align 16, !DIAssignID !550
    #dbg_assign(i1 poison, !546, !DIExpression(), !550, ptr %3, !DIExpression(), !548)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !551
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !552
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !553
  call void @BtlCharApi_GetBasePos(i32 noundef 0, ptr noundef nonnull %1) #9, !dbg !554
  call void @BtlCharApi_GetBasePos(i32 noundef 1, ptr noundef nonnull %2) #9, !dbg !555
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %1, ptr noundef nonnull %2) #9, !dbg !556
  %4 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %3) #9, !dbg !557
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !558
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !558
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !558
  ret float %4, !dbg !559
}

; Function Attrs: noimplicitfloat
declare !dbg !560 dso_local void @BtlCharApi_GetBasePos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !564 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !567 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolleyAim_GetToOpponent(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !570 {
  %3 = alloca %union.EftDetVec, align 16, !DIAssignID !579
    #dbg_assign(i1 poison, !574, !DIExpression(), !579, ptr %3, !DIExpression(), !580)
  %4 = alloca %union.EftDetVec, align 16, !DIAssignID !581
    #dbg_assign(i1 poison, !575, !DIExpression(), !581, ptr %4, !DIExpression(), !580)
    #dbg_value(i32 %0, !572, !DIExpression(), !580)
    #dbg_value(ptr %1, !573, !DIExpression(), !580)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !582
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !583
    #dbg_value(ptr %3, !576, !DIExpression(), !584)
  %5 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %0) #9, !dbg !585
    #dbg_value(i32 %5, !578, !DIExpression(), !584)
  call void @BtlCharApi_GetBasePos(i32 noundef %5, ptr noundef nonnull %3) #9, !dbg !586
  call void @BtlCharApi_GetBasePos(i32 noundef %0, ptr noundef nonnull %4) #9, !dbg !587
  call void @Vec4_Sub(ptr noundef %1, ptr noundef nonnull %3, ptr noundef nonnull %4) #9, !dbg !588
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !589
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !589
  ret void, !dbg !590
}

; Function Attrs: noimplicitfloat
declare !dbg !591 dso_local i32 @BtlCharApi_GetOpponentObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @EftVolleyAim_GetNodeSide(i32 noundef %0) local_unnamed_addr #4 !dbg !594 {
    #dbg_value(i32 %0, !596, !DIExpression(), !598)
    #dbg_value(i32 0, !597, !DIExpression(), !598)
  %2 = add i32 %0, -32, !dbg !599
  %3 = icmp ult i32 %2, 14, !dbg !599
  %4 = zext i1 %3 to i32, !dbg !599
    #dbg_value(i32 %4, !597, !DIExpression(), !598)
  ret i32 %4, !dbg !600
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolleyAim_InitShot(i32 noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, float noundef %6, float noundef %7) local_unnamed_addr #0 !dbg !601 {
    #dbg_value(i32 %0, !614, !DIExpression(), !631)
    #dbg_value(ptr %1, !615, !DIExpression(), !631)
    #dbg_value(i32 %2, !616, !DIExpression(), !631)
    #dbg_value(i32 %3, !617, !DIExpression(), !631)
    #dbg_value(i32 %4, !618, !DIExpression(), !631)
    #dbg_value(i32 %5, !619, !DIExpression(), !631)
    #dbg_value(float %6, !620, !DIExpression(), !631)
    #dbg_value(float %7, !621, !DIExpression(), !631)
    #dbg_value(i32 %5, !623, !DIExpression(), !632)
    #dbg_value(i32 %4, !625, !DIExpression(), !632)
    #dbg_value(i32 %3, !626, !DIExpression(), !632)
  %9 = tail call i32 @BtlCharApi_IsLockedOn(i32 noundef %0) #9, !dbg !633
    #dbg_value(i32 %9, !627, !DIExpression(), !632)
    #dbg_value(i32 %2, !628, !DIExpression(), !632)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !634
    #dbg_value(ptr %10, !629, !DIExpression(), !632)
    #dbg_value(i32 %0, !630, !DIExpression(), !632)
  %11 = tail call i32 @EftVolleyAim_Spread(i32 noundef %0, ptr noundef nonnull %10, i32 noundef %2, i32 poison, i32 noundef %3, i32 noundef %4, i32 noundef %5) #10, !dbg !635
    #dbg_value(i32 %11, !622, !DIExpression(), !631)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !636
  store float %6, ptr %12, align 4, !dbg !637
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !638
  store float %7, ptr %13, align 8, !dbg !639
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !640
  store i32 %11, ptr %14, align 16, !dbg !641
  ret void, !dbg !642
}

; Function Attrs: noimplicitfloat
declare !dbg !643 dso_local i32 @BtlCharApi_IsLockedOn(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 2) i32 @EftVolleyAim_Spread(i32 noundef %0, ptr noundef %1, i32 noundef %2, i32 %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #0 !dbg !644 {
  %8 = alloca %union.EftDetVec, align 16, !DIAssignID !676
    #dbg_assign(i1 poison, !544, !DIExpression(), !676, ptr %8, !DIExpression(), !677)
  %9 = alloca %union.EftDetVec, align 16, !DIAssignID !679
    #dbg_assign(i1 poison, !545, !DIExpression(), !679, ptr %9, !DIExpression(), !677)
  %10 = alloca %union.EftDetVec, align 16, !DIAssignID !680
  %11 = alloca %struct.EftDetMtx, align 16, !DIAssignID !681
    #dbg_assign(i1 poison, !655, !DIExpression(), !681, ptr %11, !DIExpression(), !682)
  %12 = alloca %union.EftDetVec, align 16, !DIAssignID !683
    #dbg_assign(i1 poison, !672, !DIExpression(), !683, ptr %12, !DIExpression(), !684)
    #dbg_value(i32 %0, !648, !DIExpression(), !682)
    #dbg_value(ptr %1, !649, !DIExpression(), !682)
    #dbg_value(i32 %2, !650, !DIExpression(), !682)
    #dbg_value(i32 poison, !651, !DIExpression(), !682)
    #dbg_value(i32 %4, !652, !DIExpression(), !682)
    #dbg_value(i32 %5, !653, !DIExpression(), !682)
    #dbg_value(i32 %6, !654, !DIExpression(), !682)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #8, !dbg !685
    #dbg_value(float 0x3F91DF4680000000, !661, !DIExpression(), !682)
    #dbg_value(float 0x3F91DF4680000000, !662, !DIExpression(), !682)
    #dbg_value(i32 -1, !663, !DIExpression(), !682)
    #dbg_assign(i1 poison, !546, !DIExpression(), !680, ptr %10, !DIExpression(), !677)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #8, !dbg !686
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #8, !dbg !687
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #8, !dbg !688
  call void @BtlCharApi_GetBasePos(i32 noundef 0, ptr noundef nonnull %8) #9, !dbg !689
  call void @BtlCharApi_GetBasePos(i32 noundef 1, ptr noundef nonnull %9) #9, !dbg !690
  call void @Vec4_Sub(ptr noundef nonnull %10, ptr noundef nonnull %8, ptr noundef nonnull %9) #9, !dbg !691
  %13 = call float @Vec3_Dot(ptr noundef nonnull %10, ptr noundef nonnull %10) #9, !dbg !692
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #8, !dbg !693
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #8, !dbg !693
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #8, !dbg !693
    #dbg_value(float %13, !664, !DIExpression(), !682)
    #dbg_value(float 0x3FCBECDE20000000, !665, !DIExpression(), !682)
    #dbg_value(float 0x3FC6571820000000, !666, !DIExpression(), !682)
  switch i32 %2, label %14 [
    i32 9, label %255
    i32 7, label %29
    i32 8, label %29
    i32 10, label %172
    i32 12, label %201
  ], !dbg !694

14:                                               ; preds = %7
  %15 = icmp eq i32 %5, 0, !dbg !696
  br i1 %15, label %29, label %16, !dbg !702

16:                                               ; preds = %14
  %17 = fcmp olt float %13, 2.500000e+05, !dbg !703
  br i1 %17, label %18, label %29, !dbg !705

18:                                               ; preds = %16
  %19 = fcmp ogt float %13, 1.000000e+04, !dbg !706
  br i1 %19, label %20, label %25, !dbg !709

20:                                               ; preds = %18
  %21 = fadd float %13, -1.000000e+04, !dbg !710
  %22 = fdiv float %21, 2.400000e+05, !dbg !712
    #dbg_value(float 5.000000e-01, !532, !DIExpression(), !713)
    #dbg_value(float 1.000000e+00, !533, !DIExpression(), !713)
    #dbg_value(float %22, !534, !DIExpression(), !713)
  %23 = fmul float %22, 5.000000e-01, !dbg !715
  %24 = fadd float %23, 5.000000e-01, !dbg !716
    #dbg_value(float %24, !670, !DIExpression(), !682)
  br label %25, !dbg !717

25:                                               ; preds = %18, %20
  %26 = phi float [ %24, %20 ], [ 5.000000e-01, %18 ], !dbg !718
    #dbg_value(float %26, !670, !DIExpression(), !682)
  %27 = fmul float %26, 0x3FCBECDE20000000, !dbg !719
    #dbg_value(float %27, !665, !DIExpression(), !682)
  %28 = fmul float %26, 0x3FC6571820000000, !dbg !720
    #dbg_value(float %28, !666, !DIExpression(), !682)
  br label %29, !dbg !721

29:                                               ; preds = %14, %7, %7, %16, %25
  %30 = phi float [ 0x3F91DF4680000000, %16 ], [ 0x3F81DF4680000000, %7 ], [ 0x3F91DF4680000000, %14 ], [ 0x3F91DF4680000000, %25 ], [ 0x3F81DF4680000000, %7 ], !dbg !682
  %31 = phi float [ 0x3FCBECDE20000000, %16 ], [ 0x3FBBECDE20000000, %7 ], [ 0x3F96571800000000, %14 ], [ %27, %25 ], [ 0x3FBBECDE20000000, %7 ], !dbg !682
  %32 = phi float [ 0x3FC6571820000000, %16 ], [ 0x3FC6571820000000, %7 ], [ 0x3F91DF4660000000, %14 ], [ %28, %25 ], [ 0x3FC6571820000000, %7 ], !dbg !682
    #dbg_value(float 0x3F91DF4680000000, !661, !DIExpression(), !682)
    #dbg_value(float %32, !666, !DIExpression(), !682)
    #dbg_value(float %31, !665, !DIExpression(), !682)
    #dbg_value(float %30, !662, !DIExpression(), !682)
  switch i32 %2, label %230 [
    i32 0, label %33
    i32 1, label %41
    i32 2, label %56
    i32 3, label %77
    i32 4, label %88
    i32 5, label %114
    i32 6, label %134
    i32 7, label %160
    i32 8, label %166
    i32 10, label %172
    i32 11, label %186
    i32 12, label %201
  ], !dbg !722

33:                                               ; preds = %29
  %34 = fneg float %31, !dbg !723
  %35 = fsub float %34, %30, !dbg !725
  %36 = fadd float %30, %31, !dbg !726
  %37 = call float @BtlScene_RandRangeF(float noundef %35, float noundef %36) #9, !dbg !727
    #dbg_value(float %37, !667, !DIExpression(), !682)
  %38 = fsub float 0xBF91DF4680000000, %32, !dbg !728
  %39 = fadd float %32, 0x3F91DF4680000000, !dbg !729
  %40 = call float @BtlScene_RandRangeF(float noundef %38, float noundef %39) #9, !dbg !730
    #dbg_value(float %40, !668, !DIExpression(), !682)
  br label %230, !dbg !731

41:                                               ; preds = %29
  %42 = fmul float %31, 2.000000e+00, !dbg !732
  %43 = sitofp i32 %6 to float, !dbg !733
  %44 = fdiv float %42, %43, !dbg !734
  %45 = sitofp i32 %5 to float, !dbg !735
  %46 = fmul float %44, %45, !dbg !736
  %47 = fsub float %46, %31, !dbg !737
  %48 = fneg float %30, !dbg !738
  %49 = call float @BtlScene_RandRangeF(float noundef %48, float noundef %30) #9, !dbg !739
  %50 = fadd float %47, %49, !dbg !740
    #dbg_value(float %50, !667, !DIExpression(), !682)
  %51 = fsub float 0xBF91DF4680000000, %32, !dbg !741
  %52 = fmul float %51, 5.000000e-01, !dbg !742
  %53 = fadd float %32, 0x3F91DF4680000000, !dbg !743
  %54 = fmul float %53, 5.000000e-01, !dbg !744
  %55 = call float @BtlScene_RandRangeF(float noundef %52, float noundef %54) #9, !dbg !745
    #dbg_value(float %55, !668, !DIExpression(), !682)
  br label %230, !dbg !746

56:                                               ; preds = %29
  %57 = icmp sgt i32 %5, 3, !dbg !747
  br i1 %57, label %58, label %64, !dbg !749

58:                                               ; preds = %56
  %59 = lshr i32 %5, 2, !dbg !750
  %60 = uitofp nneg i32 %59 to float, !dbg !752
  %61 = call float @Port_powf(float noundef 5.000000e-01, float noundef %60) #9, !dbg !753
    #dbg_value(float %61, !670, !DIExpression(), !682)
  %62 = fmul float %31, %61, !dbg !754
    #dbg_value(float %62, !665, !DIExpression(), !682)
  %63 = fmul float %32, %61, !dbg !755
    #dbg_value(float %63, !666, !DIExpression(), !682)
  br label %64, !dbg !756

64:                                               ; preds = %58, %56
  %65 = phi float [ %62, %58 ], [ %31, %56 ], !dbg !682
  %66 = phi float [ %63, %58 ], [ %32, %56 ], !dbg !682
    #dbg_value(float %66, !666, !DIExpression(), !682)
    #dbg_value(float %65, !665, !DIExpression(), !682)
  %67 = fneg float %30, !dbg !757
  %68 = call float @BtlScene_RandRangeF(float noundef %67, float noundef %30) #9, !dbg !758
  %69 = fadd float %65, %68, !dbg !759
    #dbg_value(float %69, !667, !DIExpression(), !682)
  %70 = srem i32 %5, 2, !dbg !760
  %71 = icmp eq i32 %70, %4, !dbg !762
  %72 = fneg float %69
  %73 = select i1 %71, float %69, float %72, !dbg !763
    #dbg_value(float %73, !667, !DIExpression(), !682)
  %74 = fsub float 0xBF91DF4680000000, %66, !dbg !764
  %75 = fadd float %66, 0x3F91DF4680000000, !dbg !765
  %76 = call float @BtlScene_RandRangeF(float noundef %74, float noundef %75) #9, !dbg !766
    #dbg_value(float %76, !668, !DIExpression(), !682)
  br label %230, !dbg !767

77:                                               ; preds = %29
  %78 = call float @BtlScene_RandRangeF(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000) #9, !dbg !768
    #dbg_value(float %78, !669, !DIExpression(), !682)
  %79 = call float @Mathf_SinFast(float noundef %78) #9, !dbg !769
  %80 = fmul float %31, %79, !dbg !770
  %81 = fneg float %30, !dbg !771
  %82 = call float @BtlScene_RandRangeF(float noundef %81, float noundef %30) #9, !dbg !772
  %83 = fadd float %80, %82, !dbg !773
    #dbg_value(float %83, !667, !DIExpression(), !682)
  %84 = call float @Mathf_CosFast(float noundef %78) #9, !dbg !774
  %85 = fmul float %32, %84, !dbg !775
  %86 = call float @BtlScene_RandRangeF(float noundef 0xBF91DF4680000000, float noundef 0x3F91DF4680000000) #9, !dbg !776
  %87 = fadd float %85, %86, !dbg !777
    #dbg_value(float %87, !668, !DIExpression(), !682)
  br label %230, !dbg !778

88:                                               ; preds = %29
  %89 = add nsw i32 %6, 2, !dbg !779
  %90 = sitofp i32 %89 to float, !dbg !780
  %91 = fdiv float 0x401921FB40000000, %90, !dbg !781
    #dbg_value(float %91, !669, !DIExpression(), !682)
  %92 = sdiv i32 %5, 2, !dbg !782
    #dbg_value(i32 %92, !671, !DIExpression(), !682)
  %93 = srem i32 %5, 2, !dbg !783
  %94 = icmp eq i32 %93, %4, !dbg !785
  %95 = add nsw i32 %92, 1, !dbg !786
  %96 = sitofp i32 %95 to float, !dbg !786
  %97 = fmul float %91, %96, !dbg !786
  br i1 %94, label %98, label %100, !dbg !787

98:                                               ; preds = %88
  %99 = fadd float %97, 0xBFF921FB40000000, !dbg !788
    #dbg_value(float %99, !669, !DIExpression(), !682)
  br label %103, !dbg !790

100:                                              ; preds = %88
  %101 = fsub float 0xBFF921FB40000000, %97, !dbg !791
  %102 = call float @EftMath_WrapAngle(float noundef %101) #9, !dbg !793
    #dbg_value(float %102, !669, !DIExpression(), !682)
  br label %103

103:                                              ; preds = %100, %98
  %104 = phi float [ %99, %98 ], [ %102, %100 ], !dbg !786
    #dbg_value(float %104, !669, !DIExpression(), !682)
  %105 = call float @Mathf_CosFast(float noundef %104) #9, !dbg !794
  %106 = fmul float %31, %105, !dbg !795
  %107 = fneg float %30, !dbg !796
  %108 = call float @BtlScene_RandRangeF(float noundef %107, float noundef %30) #9, !dbg !797
  %109 = fadd float %106, %108, !dbg !798
    #dbg_value(float %109, !667, !DIExpression(), !682)
  %110 = call float @Mathf_SinFast(float noundef %104) #9, !dbg !799
  %111 = fmul float %32, %110, !dbg !800
  %112 = call float @BtlScene_RandRangeF(float noundef 0xBF91DF4680000000, float noundef 0x3F91DF4680000000) #9, !dbg !801
  %113 = fadd float %111, %112, !dbg !802
    #dbg_value(float %113, !668, !DIExpression(), !682)
  br label %230, !dbg !803

114:                                              ; preds = %29
  %115 = add nsw i32 %6, -1, !dbg !804
  %116 = sitofp i32 %115 to float, !dbg !805
  %117 = fdiv float 0x400921FB40000000, %116, !dbg !806
    #dbg_value(float %117, !669, !DIExpression(), !682)
  %118 = sdiv i32 %5, 2, !dbg !807
    #dbg_value(i32 %118, !671, !DIExpression(), !682)
  %119 = srem i32 %5, 2, !dbg !808
  %120 = icmp eq i32 %119, %4, !dbg !810
  %121 = sitofp i32 %118 to float, !dbg !811
  %122 = fmul float %117, %121, !dbg !811
  %123 = fsub float 0x400921FB40000000, %122, !dbg !812
  %124 = select i1 %120, float %122, float %123, !dbg !812
    #dbg_value(float %124, !669, !DIExpression(), !682)
  %125 = call float @Mathf_CosFast(float noundef %124) #9, !dbg !813
  %126 = fmul float %31, %125, !dbg !814
  %127 = fneg float %30, !dbg !815
  %128 = call float @BtlScene_RandRangeF(float noundef %127, float noundef %30) #9, !dbg !816
  %129 = fadd float %126, %128, !dbg !817
    #dbg_value(float %129, !667, !DIExpression(), !682)
  %130 = call float @Mathf_SinFast(float noundef %124) #9, !dbg !818
  %131 = fmul float %32, %130, !dbg !819
  %132 = call float @BtlScene_RandRangeF(float noundef 0xBF91DF4680000000, float noundef 0x3F91DF4680000000) #9, !dbg !820
  %133 = fadd float %131, %132, !dbg !821
    #dbg_value(float %133, !668, !DIExpression(), !682)
  br label %230, !dbg !822

134:                                              ; preds = %29
  %135 = add nsw i32 %6, -1, !dbg !823
  %136 = sitofp i32 %135 to float, !dbg !824
  %137 = fdiv float 0x400921FB40000000, %136, !dbg !825
    #dbg_value(float %137, !669, !DIExpression(), !682)
  %138 = srem i32 %5, 2, !dbg !826
  %139 = icmp eq i32 %138, %4, !dbg !828
  %140 = sdiv i32 %5, 2, !dbg !829
  %141 = sitofp i32 %140 to float, !dbg !829
  %142 = fmul float %137, %141, !dbg !829
  %143 = fsub float 0x400921FB40000000, %142, !dbg !830
  %144 = select i1 %139, float %142, float %143, !dbg !830
    #dbg_value(float %144, !669, !DIExpression(), !682)
  %145 = and i32 %140, -2147483647, !dbg !831
  %146 = icmp eq i32 %145, 1, !dbg !831
  %147 = fmul float %31, 5.000000e-01, !dbg !833
  %148 = fmul float %32, 5.000000e-01, !dbg !833
  %149 = select i1 %146, float %147, float %31, !dbg !833
  %150 = select i1 %146, float %148, float %32, !dbg !833
    #dbg_value(float %150, !666, !DIExpression(), !682)
    #dbg_value(float %149, !665, !DIExpression(), !682)
  %151 = call float @Mathf_CosFast(float noundef %144) #9, !dbg !834
  %152 = fmul float %149, %151, !dbg !835
  %153 = fneg float %30, !dbg !836
  %154 = call float @BtlScene_RandRangeF(float noundef %153, float noundef %30) #9, !dbg !837
  %155 = fadd float %152, %154, !dbg !838
    #dbg_value(float %155, !667, !DIExpression(), !682)
  %156 = call float @Mathf_SinFast(float noundef %144) #9, !dbg !839
  %157 = fmul float %150, %156, !dbg !840
  %158 = call float @BtlScene_RandRangeF(float noundef 0xBF91DF4680000000, float noundef 0x3F91DF4680000000) #9, !dbg !841
  %159 = fadd float %157, %158, !dbg !842
    #dbg_value(float %159, !668, !DIExpression(), !682)
  br label %230, !dbg !843

160:                                              ; preds = %29
    #dbg_value(float 0x3FF921FB40000000, !668, !DIExpression(), !682)
    #dbg_value(i32 0, !663, !DIExpression(), !682)
  %161 = fneg float %31, !dbg !844
  %162 = fsub float %161, %30, !dbg !845
  %163 = fadd float %30, %31, !dbg !846
  %164 = call float @BtlScene_RandRangeF(float noundef %162, float noundef %163) #9, !dbg !847
    #dbg_value(float %164, !667, !DIExpression(), !682)
  %165 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !848
  store float 0.000000e+00, ptr %165, align 4, !dbg !849
  br label %239, !dbg !850

166:                                              ; preds = %29
    #dbg_value(float 0x3FE921FB40000000, !668, !DIExpression(), !682)
    #dbg_value(i32 1, !663, !DIExpression(), !682)
  %167 = fneg float %31, !dbg !851
  %168 = fsub float %167, %30, !dbg !852
  %169 = fadd float %30, %31, !dbg !853
  %170 = call float @BtlScene_RandRangeF(float noundef %168, float noundef %169) #9, !dbg !854
    #dbg_value(float %170, !667, !DIExpression(), !682)
  %171 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !855
  store float 0.000000e+00, ptr %171, align 4, !dbg !856
  br label %239, !dbg !857

172:                                              ; preds = %7, %29
  %173 = phi float [ 0x3F91DF4680000000, %29 ], [ 0x3F4C9870A0000000, %7 ]
  %174 = phi float [ %32, %29 ], [ 0x3F81DF4660000000, %7 ]
  %175 = phi float [ %31, %29 ], [ 0x3F71DF4660000000, %7 ]
  %176 = phi float [ %30, %29 ], [ 0x3F36E05A20000000, %7 ]
  %177 = fadd float %175, %176, !dbg !858
    #dbg_value(float %177, !667, !DIExpression(), !682)
  %178 = fneg float %174, !dbg !859
  %179 = fsub float %178, %173, !dbg !860
  %180 = fadd float %173, %174, !dbg !861
  %181 = call float @BtlScene_RandRangeF(float noundef %179, float noundef %180) #9, !dbg !862
    #dbg_value(float %181, !668, !DIExpression(), !682)
  %182 = and i32 %5, 1, !dbg !863
  %183 = icmp eq i32 %182, 0, !dbg !865
  %184 = fneg float %177
  %185 = select i1 %183, float %177, float %184, !dbg !866
  br label %230, !dbg !866

186:                                              ; preds = %29
  %187 = fmul float %31, 2.000000e+00, !dbg !867
  %188 = sitofp i32 %6 to float, !dbg !868
  %189 = fdiv float %187, %188, !dbg !869
  %190 = sitofp i32 %5 to float, !dbg !870
  %191 = fmul float %189, %190, !dbg !871
  %192 = fsub float %31, %191, !dbg !872
  %193 = fneg float %30, !dbg !873
  %194 = call float @BtlScene_RandRangeF(float noundef %193, float noundef %30) #9, !dbg !874
  %195 = fadd float %192, %194, !dbg !875
    #dbg_value(float %195, !667, !DIExpression(), !682)
  %196 = fsub float 0xBF91DF4680000000, %32, !dbg !876
  %197 = fmul float %196, 5.000000e-01, !dbg !877
  %198 = fadd float %32, 0x3F91DF4680000000, !dbg !878
  %199 = fmul float %198, 5.000000e-01, !dbg !879
  %200 = call float @BtlScene_RandRangeF(float noundef %197, float noundef %199) #9, !dbg !880
    #dbg_value(float %200, !668, !DIExpression(), !682)
  br label %230, !dbg !881

201:                                              ; preds = %7, %29
  %202 = phi float [ 0x3F91DF4680000000, %29 ], [ 0x3F4C9870A0000000, %7 ]
  %203 = phi float [ %32, %29 ], [ 0x3F81DF4660000000, %7 ]
  %204 = phi float [ %31, %29 ], [ 0x3F86571800000000, %7 ]
  %205 = phi float [ %30, %29 ], [ 0x3F4C9870A0000000, %7 ]
  %206 = icmp eq i32 %5, 0, !dbg !882
  br i1 %206, label %224, label %207, !dbg !884

207:                                              ; preds = %201
  %208 = and i32 %5, 1, !dbg !885
  %209 = icmp eq i32 %208, 0, !dbg !887
  %210 = call float @BtlScene_RandRangeF(float noundef 0.000000e+00, float noundef %205) #9, !dbg !888
  br i1 %209, label %217, label %211, !dbg !889

211:                                              ; preds = %207
  %212 = sdiv i32 %5, 2, !dbg !890
  %213 = sitofp i32 %212 to float, !dbg !892
  %214 = fmul float %204, %213, !dbg !893
  %215 = fadd float %204, %214, !dbg !894
  %216 = fadd float %215, %210, !dbg !895
    #dbg_value(float %216, !667, !DIExpression(), !682)
  br label %224, !dbg !896

217:                                              ; preds = %207
  %218 = ashr exact i32 %5, 1, !dbg !897
  %219 = sitofp i32 %218 to float, !dbg !899
  %220 = fmul float %204, %219, !dbg !900
  %221 = fadd float %204, %220, !dbg !901
  %222 = fadd float %221, %210, !dbg !902
  %223 = fneg float %222, !dbg !903
    #dbg_value(float %223, !667, !DIExpression(), !682)
  br label %224

224:                                              ; preds = %201, %211, %217
  %225 = phi float [ %223, %217 ], [ %216, %211 ], [ 0.000000e+00, %201 ], !dbg !904
    #dbg_value(float %225, !667, !DIExpression(), !682)
  %226 = fneg float %203, !dbg !905
  %227 = fsub float %226, %202, !dbg !906
  %228 = fadd float %202, %203, !dbg !907
  %229 = call float @BtlScene_RandRangeF(float noundef %227, float noundef %228) #9, !dbg !908
    #dbg_value(float %229, !668, !DIExpression(), !682)
  br label %230, !dbg !909

230:                                              ; preds = %172, %29, %224, %186, %134, %114, %103, %77, %64, %41, %33
  %231 = phi float [ %195, %186 ], [ %185, %172 ], [ %225, %224 ], [ %155, %134 ], [ %129, %114 ], [ %109, %103 ], [ %83, %77 ], [ %73, %64 ], [ %50, %41 ], [ %37, %33 ], [ 0.000000e+00, %29 ]
  %232 = phi float [ %200, %186 ], [ %181, %172 ], [ %229, %224 ], [ %159, %134 ], [ %133, %114 ], [ %113, %103 ], [ %87, %77 ], [ %76, %64 ], [ %55, %41 ], [ %40, %33 ], [ 0.000000e+00, %29 ]
    #dbg_value(float %232, !668, !DIExpression(), !682)
    #dbg_value(float %231, !667, !DIExpression(), !682)
    #dbg_value(i32 -1, !663, !DIExpression(), !682)
  %233 = call float @BtlCharApi_GetAltitude(i32 noundef %0) #9, !dbg !910
  %234 = fcmp olt float %233, 3.000000e+01, !dbg !914
  %235 = fcmp olt float %232, 0.000000e+00
  %236 = select i1 %234, i1 %235, i1 false, !dbg !915
  %237 = fmul float %232, 0x3FD9999980000000
  %238 = select i1 %236, float %237, float %232, !dbg !915
  br label %239, !dbg !915

239:                                              ; preds = %160, %166, %230
  %240 = phi float [ %231, %230 ], [ %164, %160 ], [ %170, %166 ]
  %241 = phi i32 [ -1, %230 ], [ 0, %160 ], [ 1, %166 ]
  %242 = phi float [ %238, %230 ], [ 0x3FF921FB40000000, %160 ], [ 0x3FE921FB40000000, %166 ], !dbg !682
    #dbg_value(float %242, !668, !DIExpression(), !682)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #8, !dbg !916
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %12, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftVolleyAim_Spread.fwd, i64 16, i1 false), !dbg !917, !DIAssignID !918
    #dbg_assign(i1 poison, !672, !DIExpression(), !918, ptr %12, !DIExpression(), !684)
  call void @Vec3_Clamp(ptr noundef %1, ptr noundef %1, float noundef -1.000000e+00, float noundef 1.000000e+00) #9, !dbg !919
  %243 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !920
  %244 = load float, ptr %243, align 4, !dbg !920
  %245 = fneg float %244, !dbg !921
  %246 = call float @Mathf_Asin(float noundef %245) #9, !dbg !922
    #dbg_value(float %246, !674, !DIExpression(), !684)
  %247 = load float, ptr %1, align 16, !dbg !923
  %248 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !924
  %249 = load float, ptr %248, align 8, !dbg !924
  %250 = call float @Port_atan2f(float noundef %247, float noundef %249) #9, !dbg !925
    #dbg_value(float %250, !675, !DIExpression(), !684)
  %251 = fadd float %242, %246, !dbg !926
  %252 = call float @EftMath_WrapAngle(float noundef %251) #9, !dbg !927
    #dbg_value(float %252, !674, !DIExpression(), !684)
  %253 = fadd float %240, %250, !dbg !928
  %254 = call float @EftMath_WrapAngle(float noundef %253) #9, !dbg !929
    #dbg_value(float %254, !675, !DIExpression(), !684)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %11) #9, !dbg !930
  call void @Mtx_RotateX(ptr noundef nonnull %11, ptr noundef nonnull %11, float noundef %252) #9, !dbg !931
  call void @Mtx_RotateY(ptr noundef nonnull %11, ptr noundef nonnull %11, float noundef %254) #9, !dbg !932
  call void @Mtx_MulVec4(ptr noundef nonnull %1, ptr noundef nonnull %11, ptr noundef nonnull %12) #9, !dbg !933
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #8, !dbg !934
  br label %255, !dbg !935

255:                                              ; preds = %7, %239
  %256 = phi i32 [ %241, %239 ], [ -1, %7 ], !dbg !682
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #8, !dbg !936
  ret i32 %256, !dbg !937
}

; Function Attrs: noimplicitfloat
declare !dbg !938 dso_local float @BtlScene_RandRangeF(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !941 dso_local float @Port_powf(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !944 dso_local float @Mathf_SinFast(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !947 dso_local float @Mathf_CosFast(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !948 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !949 dso_local float @BtlCharApi_GetAltitude(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !952 dso_local void @Vec3_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !955 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !956 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !957 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !961 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !964 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !965 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolleyAim_Steer(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !968 {
  %5 = alloca %union.EftDetVec, align 16, !DIAssignID !985
    #dbg_assign(i1 poison, !976, !DIExpression(), !985, ptr %5, !DIExpression(), !986)
  %6 = alloca %union.EftDetVec, align 16, !DIAssignID !987
    #dbg_assign(i1 poison, !977, !DIExpression(), !987, ptr %6, !DIExpression(), !986)
  %7 = alloca %union.EftDetVec, align 16, !DIAssignID !988
    #dbg_assign(i1 poison, !978, !DIExpression(), !988, ptr %7, !DIExpression(), !986)
  %8 = alloca %union.EftDetVec, align 16, !DIAssignID !989
    #dbg_assign(i1 poison, !979, !DIExpression(), !989, ptr %8, !DIExpression(), !986)
  %9 = alloca %union.EftDetVec, align 16, !DIAssignID !990
    #dbg_assign(i1 poison, !980, !DIExpression(), !990, ptr %9, !DIExpression(), !986)
    #dbg_value(ptr %0, !972, !DIExpression(), !986)
    #dbg_value(i32 %1, !973, !DIExpression(), !986)
    #dbg_value(ptr %2, !974, !DIExpression(), !986)
    #dbg_value(i32 %3, !975, !DIExpression(), !986)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !991
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !992
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !993
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #8, !dbg !994
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #8, !dbg !995
  %10 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %1) #9, !dbg !996
    #dbg_value(i32 %10, !981, !DIExpression(), !986)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !997
  tail call void @Port_StoryShotSteer(i32 noundef %1, ptr noundef %0, ptr noundef nonnull %11) #9, !dbg !999
  %12 = icmp slt i32 %10, 0, !dbg !1000
  br i1 %12, label %44, label %13, !dbg !1002

13:                                               ; preds = %4
  call void @BtlCharApi_GetNodePos(i32 noundef %10, i32 noundef 17, ptr noundef nonnull %5) #9, !dbg !1003
  %14 = icmp eq ptr %2, null, !dbg !1004
  br i1 %14, label %16, label %15, !dbg !1006

15:                                               ; preds = %13
  call void @Vec3_Add(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef nonnull %2) #9, !dbg !1007
  br label %16, !dbg !1009

16:                                               ; preds = %15, %13
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %5, ptr noundef nonnull %0) #9, !dbg !1010
  %17 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef nonnull %7) #9, !dbg !1011
  %18 = call float @Port_sqrtf(float noundef %17) #9, !dbg !1012
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1013
  %20 = load float, ptr %19, align 4, !dbg !1013
  %21 = fdiv float %18, %20, !dbg !1014
    #dbg_value(float %21, !982, !DIExpression(), !986)
  %22 = fcmp ogt float %21, 1.500000e+01, !dbg !1015
  %23 = select i1 %22, float 1.500000e+01, float %21, !dbg !1017
    #dbg_value(float %23, !982, !DIExpression(), !986)
  call void @BtlCharApi_GetFrameMove(i32 noundef %10, ptr noundef nonnull %6) #9, !dbg !1018
  %24 = fmul float %23, 5.000000e-01, !dbg !1019
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %24) #9, !dbg !1020
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef nonnull %6) #9, !dbg !1021
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %5, ptr noundef nonnull %0) #9, !dbg !1022
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #9, !dbg !1023
  call void @Vec3_Normalize(ptr noundef nonnull %11, ptr noundef nonnull %11) #9, !dbg !1024
  %25 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef nonnull %11) #9, !dbg !1025
    #dbg_value(float %25, !983, !DIExpression(), !986)
  %26 = icmp eq i32 %3, 0, !dbg !1026
  br i1 %26, label %31, label %27, !dbg !1028

27:                                               ; preds = %16
  %28 = icmp eq i32 %3, 1, !dbg !1029
  %29 = fcmp ogt float %25, 0.000000e+00
  %30 = select i1 %28, i1 %29, i1 false, !dbg !1030
  br i1 %30, label %31, label %41, !dbg !1030

31:                                               ; preds = %27, %16
  %32 = fcmp olt float %25, 0.000000e+00, !dbg !1031
  %33 = fcmp ogt float %25, 1.000000e+00, !dbg !1034
  %34 = select i1 %33, float 1.000000e+00, float %25, !dbg !1034
  %35 = select i1 %32, float 0.000000e+00, float %34, !dbg !1034
    #dbg_value(float %35, !984, !DIExpression(), !986)
  %36 = call float @Mathf_Acos(float noundef %35) #9, !dbg !1035
    #dbg_value(float %36, !982, !DIExpression(), !986)
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1036
  %38 = load float, ptr %37, align 8, !dbg !1036
  %39 = fcmp olt float %38, %36, !dbg !1038
  %40 = select i1 %39, float %38, float %36, !dbg !1039
    #dbg_value(float %40, !982, !DIExpression(), !986)
  call void @Vec3_Cross(ptr noundef nonnull %8, ptr noundef nonnull %11, ptr noundef nonnull %7) #9, !dbg !1040
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #9, !dbg !1041
  call void @Vec3_RotateAxis(ptr noundef nonnull %11, ptr noundef nonnull %11, ptr noundef nonnull %8, float noundef %40) #9, !dbg !1042
  call void @Vec3_Normalize(ptr noundef nonnull %11, ptr noundef nonnull %11) #9, !dbg !1043
  br label %41, !dbg !1044

41:                                               ; preds = %31, %27
  %42 = load float, ptr %19, align 4, !dbg !1045
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %11, float noundef %42) #9, !dbg !1046
  call void @Vec4_Add(ptr noundef nonnull %0, ptr noundef nonnull %0, ptr noundef nonnull %9) #9, !dbg !1047
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1048
  store float 1.000000e+00, ptr %43, align 4, !dbg !1049
  br label %44, !dbg !1050

44:                                               ; preds = %4, %41
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #8, !dbg !1050
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #8, !dbg !1050
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !1050
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !1050
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1050
  ret void, !dbg !1051
}

; Function Attrs: noimplicitfloat
declare !dbg !1052 dso_local void @Port_StoryShotSteer(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1056 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1059 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1060 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1063 dso_local void @BtlCharApi_GetFrameMove(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1064 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1067 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1068 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1071 dso_local float @Mathf_Acos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1072 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1073 dso_local void @Vec3_RotateAxis(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVolleyAim_Update(i32 noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, float noundef %4, float noundef %5, float noundef %6) local_unnamed_addr #0 !dbg !1076 {
  %8 = alloca %union.EftDetVec, align 16, !DIAssignID !1105
    #dbg_assign(i1 poison, !574, !DIExpression(), !1105, ptr %8, !DIExpression(), !1106)
  %9 = alloca %union.EftDetVec, align 16, !DIAssignID !1115
  %10 = alloca %union.EftDetVec, align 16, !DIAssignID !1116
    #dbg_assign(i1 poison, !574, !DIExpression(), !1116, ptr %10, !DIExpression(), !1117)
  %11 = alloca %union.EftDetVec, align 16, !DIAssignID !1119
  %12 = alloca %union.EftDetVec, align 16, !DIAssignID !1120
    #dbg_assign(i1 poison, !574, !DIExpression(), !1120, ptr %12, !DIExpression(), !1121)
  %13 = alloca %union.EftDetVec, align 16, !DIAssignID !1126
  %14 = alloca %union.EftDetVec, align 16, !DIAssignID !1127
    #dbg_assign(i1 poison, !1087, !DIExpression(), !1127, ptr %14, !DIExpression(), !1128)
    #dbg_value(i32 %0, !1080, !DIExpression(), !1128)
    #dbg_value(ptr %1, !1081, !DIExpression(), !1128)
    #dbg_value(ptr %2, !1082, !DIExpression(), !1128)
    #dbg_value(i32 %3, !1083, !DIExpression(), !1128)
    #dbg_value(float %4, !1084, !DIExpression(), !1128)
    #dbg_value(float %5, !1085, !DIExpression(), !1128)
    #dbg_value(float %6, !1086, !DIExpression(), !1128)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #8, !dbg !1129
    #dbg_value(ptr addrspace(271) null, !1088, !DIExpression(), !1128)
    #dbg_value(i32 0, !1098, !DIExpression(), !1128)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1130
  %16 = load i32, ptr %15, align 16, !dbg !1130
  %17 = icmp ult i32 %16, 2, !dbg !1132
  br i1 %17, label %18, label %161, !dbg !1133

18:                                               ; preds = %7
  %19 = zext nneg i32 %16 to i64, !dbg !1134
  %20 = getelementptr inbounds nuw ptr addrspace(271), ptr @gEftVolleyAimScripts, i64 %19, !dbg !1134
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !1136
    #dbg_value(ptr addrspace(271) %21, !1088, !DIExpression(), !1128)
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !1137
  br i1 %22, label %161, label %23, !dbg !1138

23:                                               ; preds = %18
    #dbg_value(ptr addrspace(271) %21, !1088, !DIExpression(), !1128)
    #dbg_value(i32 0, !1098, !DIExpression(), !1128)
  %24 = load i32, ptr addrspace(271) %21, align 4, !dbg !1139
  %25 = icmp eq i32 %24, 0, !dbg !1140
  br i1 %25, label %161, label %26, !dbg !1141

26:                                               ; preds = %23
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %28 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %29 = icmp ne i32 %3, 0
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 36
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 40
  br label %33, !dbg !1141

33:                                               ; preds = %26, %156
  %34 = phi i32 [ %24, %26 ], [ %159, %156 ]
  %35 = phi ptr addrspace(271) [ %21, %26 ], [ %158, %156 ]
  %36 = phi i32 [ 0, %26 ], [ %157, %156 ]
    #dbg_value(ptr addrspace(271) %35, !1088, !DIExpression(), !1128)
    #dbg_value(i32 %36, !1098, !DIExpression(), !1128)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !1142
  %38 = load i8, ptr addrspace(271) %37, align 4, !dbg !1142
  %39 = uitofp i8 %38 to float, !dbg !1143
  %40 = fcmp ult float %4, %39, !dbg !1144
  br i1 %40, label %156, label %41, !dbg !1145

41:                                               ; preds = %33
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 5, !dbg !1146
  %43 = load i8, ptr addrspace(271) %42, align 1, !dbg !1146
  %44 = uitofp i8 %43 to float, !dbg !1147
  %45 = fcmp ugt float %4, %44, !dbg !1148
  br i1 %45, label %156, label %46, !dbg !1149

46:                                               ; preds = %41
  switch i32 %34, label %156 [
    i32 1, label %47
    i32 2, label %71
    i32 3, label %95
    i32 4, label %145
    i32 5, label %147
    i32 6, label %151
  ], !dbg !1150

47:                                               ; preds = %46
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 6, !dbg !1151
  %49 = load i8, ptr addrspace(271) %48, align 2, !dbg !1151
  %50 = uitofp i8 %49 to float, !dbg !1152
  %51 = fmul float %6, %50, !dbg !1153
  %52 = fmul float %51, 0x3FB9999980000000, !dbg !1154
    #dbg_value(float %52, !1103, !DIExpression(), !1128)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 7, !dbg !1155
  %54 = load i8, ptr addrspace(271) %53, align 1, !dbg !1155
  %55 = uitofp i8 %54 to float, !dbg !1156
  %56 = fmul float %6, %55, !dbg !1157
  %57 = fmul float %56, 0x3FB9999980000000, !dbg !1158
    #dbg_value(float %57, !1104, !DIExpression(), !1128)
    #dbg_value(float 1.000000e+00, !1102, !DIExpression(), !1128)
  %58 = fcmp une float %4, %39, !dbg !1159
  br i1 %58, label %59, label %66, !dbg !1161

59:                                               ; preds = %47
  %60 = fsub float %4, %39, !dbg !1162
  %61 = zext i8 %43 to i32, !dbg !1164
  %62 = zext i8 %38 to i32, !dbg !1165
  %63 = sub nsw i32 %61, %62, !dbg !1166
  %64 = sitofp i32 %63 to float, !dbg !1167
  %65 = fdiv float %60, %64, !dbg !1168
    #dbg_value(float %65, !1102, !DIExpression(), !1128)
  br label %66, !dbg !1169

66:                                               ; preds = %59, %47
  %67 = phi float [ %65, %59 ], [ 1.000000e+00, %47 ], !dbg !1170
    #dbg_value(float %67, !1102, !DIExpression(), !1128)
    #dbg_value(float %52, !532, !DIExpression(), !1171)
    #dbg_value(float %57, !533, !DIExpression(), !1171)
    #dbg_value(float %67, !534, !DIExpression(), !1171)
  %68 = fsub float %57, %52, !dbg !1173
  %69 = fmul float %68, %67, !dbg !1174
  %70 = fadd float %52, %69, !dbg !1175
  store float %70, ptr %32, align 8, !dbg !1176
  br label %156, !dbg !1177

71:                                               ; preds = %46
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 6, !dbg !1178
  %73 = load i8, ptr addrspace(271) %72, align 2, !dbg !1178
  %74 = uitofp i8 %73 to float, !dbg !1179
  %75 = fmul float %5, %74, !dbg !1180
  %76 = fmul float %75, 0x3FB9999980000000, !dbg !1181
    #dbg_value(float %76, !1103, !DIExpression(), !1128)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 7, !dbg !1182
  %78 = load i8, ptr addrspace(271) %77, align 1, !dbg !1182
  %79 = uitofp i8 %78 to float, !dbg !1183
  %80 = fmul float %5, %79, !dbg !1184
  %81 = fmul float %80, 0x3FB9999980000000, !dbg !1185
    #dbg_value(float %81, !1104, !DIExpression(), !1128)
    #dbg_value(float 1.000000e+00, !1102, !DIExpression(), !1128)
  %82 = fcmp une float %4, %39, !dbg !1186
  br i1 %82, label %83, label %90, !dbg !1188

83:                                               ; preds = %71
  %84 = fsub float %4, %39, !dbg !1189
  %85 = zext i8 %43 to i32, !dbg !1191
  %86 = zext i8 %38 to i32, !dbg !1192
  %87 = sub nsw i32 %85, %86, !dbg !1193
  %88 = sitofp i32 %87 to float, !dbg !1194
  %89 = fdiv float %84, %88, !dbg !1195
    #dbg_value(float %89, !1102, !DIExpression(), !1128)
  br label %90, !dbg !1196

90:                                               ; preds = %83, %71
  %91 = phi float [ %89, %83 ], [ 1.000000e+00, %71 ], !dbg !1170
    #dbg_value(float %91, !1102, !DIExpression(), !1128)
    #dbg_value(float %76, !532, !DIExpression(), !1197)
    #dbg_value(float %81, !533, !DIExpression(), !1197)
    #dbg_value(float %91, !534, !DIExpression(), !1197)
  %92 = fsub float %81, %76, !dbg !1199
  %93 = fmul float %92, %91, !dbg !1200
  %94 = fadd float %76, %93, !dbg !1201
  store float %94, ptr %31, align 4, !dbg !1202
  br label %156, !dbg !1203

95:                                               ; preds = %46
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 7, !dbg !1204
  %97 = load i8, ptr addrspace(271) %96, align 1, !dbg !1204
  %98 = zext i8 %97 to i32, !dbg !1205
  %99 = call i32 @BtlScene_RandRange(i32 noundef 0, i32 noundef %98) #9, !dbg !1206
  %100 = icmp eq i32 %99, 0, !dbg !1207
  %101 = or i1 %29, %100, !dbg !1208
  br i1 %101, label %102, label %107, !dbg !1208

102:                                              ; preds = %95
  call void @Vec4_Set(ptr noundef %2, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !1209
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 6, !dbg !1211
  %104 = load i8, ptr addrspace(271) %103, align 2, !dbg !1211
  %105 = uitofp i8 %104 to float, !dbg !1212
  %106 = fmul float %105, 0x3FA47AE140000000, !dbg !1213
    #dbg_value(float %106, !1101, !DIExpression(), !1128)
  br label %136, !dbg !1214

107:                                              ; preds = %95
  %108 = load i8, ptr addrspace(271) %96, align 1, !dbg !1215
  %109 = lshr i8 %108, 1, !dbg !1216
  %110 = zext nneg i8 %109 to i32, !dbg !1216
  %111 = call i32 @BtlScene_RandRange(i32 noundef 0, i32 noundef %110) #9, !dbg !1217
  %112 = icmp eq i32 %111, 0, !dbg !1218
  br i1 %112, label %113, label %118, !dbg !1219

113:                                              ; preds = %107
  call void @Vec4_Set(ptr noundef %2, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !1220
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 6, !dbg !1222
  %115 = load i8, ptr addrspace(271) %114, align 2, !dbg !1222
  %116 = uitofp i8 %115 to float, !dbg !1223
  %117 = fmul float %116, 0x3FD9999980000000, !dbg !1224
    #dbg_value(float %117, !1101, !DIExpression(), !1128)
  br label %136, !dbg !1225

118:                                              ; preds = %107
    #dbg_assign(i1 poison, !575, !DIExpression(), !1126, ptr %13, !DIExpression(), !1121)
    #dbg_value(i32 %0, !572, !DIExpression(), !1121)
    #dbg_value(ptr %2, !573, !DIExpression(), !1121)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #8, !dbg !1226
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #8, !dbg !1227
    #dbg_value(ptr %12, !576, !DIExpression(), !1228)
  %119 = call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %0) #9, !dbg !1229
    #dbg_value(i32 %119, !578, !DIExpression(), !1228)
  call void @BtlCharApi_GetBasePos(i32 noundef %119, ptr noundef nonnull %12) #9, !dbg !1230
  call void @BtlCharApi_GetBasePos(i32 noundef %0, ptr noundef nonnull %13) #9, !dbg !1231
  call void @Vec4_Sub(ptr noundef %2, ptr noundef nonnull %12, ptr noundef nonnull %13) #9, !dbg !1232
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #8, !dbg !1233
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #8, !dbg !1233
  %120 = call float @Vec3_LengthSq(ptr noundef %2) #9, !dbg !1234
    #dbg_value(float %120, !1099, !DIExpression(), !1128)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 6, !dbg !1235
  %122 = load i8, ptr addrspace(271) %121, align 2, !dbg !1235
  %123 = zext i8 %122 to i32, !dbg !1236
  %124 = mul nuw nsw i32 %123, %123, !dbg !1237
  %125 = uitofp nneg i32 %124 to float, !dbg !1238
  %126 = fcmp olt float %120, %125, !dbg !1239
  br i1 %126, label %127, label %129, !dbg !1240

127:                                              ; preds = %118
  %128 = call float @Port_sqrtf(float noundef %120) #9, !dbg !1241
  br label %131, !dbg !1242

129:                                              ; preds = %118
  %130 = uitofp i8 %122 to float, !dbg !1243
  br label %131, !dbg !1242

131:                                              ; preds = %129, %127
  %132 = phi float [ %128, %127 ], [ %130, %129 ], !dbg !1242
  %133 = fmul float %132, -5.000000e-01, !dbg !1244
    #dbg_value(float %133, !1100, !DIExpression(), !1128)
  call void @Vec3_Normalize(ptr noundef %2, ptr noundef %2) #9, !dbg !1245
  call void @Vec3_Scale(ptr noundef %2, ptr noundef %2, float noundef %133) #9, !dbg !1246
  %134 = load i8, ptr addrspace(271) %121, align 2, !dbg !1247
  %135 = uitofp i8 %134 to float, !dbg !1248
    #dbg_value(float %135, !1101, !DIExpression(), !1128)
  br label %136

136:                                              ; preds = %113, %131, %102
  %137 = phi float [ %106, %102 ], [ %117, %113 ], [ %135, %131 ], !dbg !1249
    #dbg_value(float %137, !1101, !DIExpression(), !1128)
  %138 = fneg float %137, !dbg !1250
  %139 = call float @BtlScene_RandRangeF(float noundef %138, float noundef %137) #9, !dbg !1251
  %140 = load float, ptr %2, align 16, !dbg !1252
  %141 = fadd float %139, %140, !dbg !1253
  store float %141, ptr %2, align 16, !dbg !1254
  store float 0.000000e+00, ptr %27, align 4, !dbg !1255
  %142 = call float @BtlScene_RandRangeF(float noundef %138, float noundef %137) #9, !dbg !1256
  %143 = load float, ptr %30, align 8, !dbg !1257
  %144 = fadd float %142, %143, !dbg !1258
  store float %144, ptr %30, align 8, !dbg !1259
  br label %156, !dbg !1260

145:                                              ; preds = %46
    #dbg_assign(i1 poison, !575, !DIExpression(), !1119, ptr %11, !DIExpression(), !1117)
    #dbg_value(i32 %0, !572, !DIExpression(), !1117)
    #dbg_value(ptr %2, !573, !DIExpression(), !1117)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #8, !dbg !1261
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #8, !dbg !1262
    #dbg_value(ptr %10, !576, !DIExpression(), !1263)
  %146 = call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %0) #9, !dbg !1264
    #dbg_value(i32 %146, !578, !DIExpression(), !1263)
  call void @BtlCharApi_GetBasePos(i32 noundef %146, ptr noundef nonnull %10) #9, !dbg !1265
  call void @BtlCharApi_GetBasePos(i32 noundef %0, ptr noundef nonnull %11) #9, !dbg !1266
  call void @Vec4_Sub(ptr noundef %2, ptr noundef nonnull %10, ptr noundef nonnull %11) #9, !dbg !1267
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #8, !dbg !1268
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #8, !dbg !1268
  store float 0.000000e+00, ptr %27, align 4, !dbg !1269
  call void @Vec3_Normalize(ptr noundef %2, ptr noundef %2) #9, !dbg !1270
  call void @Vec3_Scale(ptr noundef %2, ptr noundef %2, float noundef -1.000000e+03) #9, !dbg !1271
  br label %156, !dbg !1272

147:                                              ; preds = %46
    #dbg_assign(i1 poison, !575, !DIExpression(), !1115, ptr %9, !DIExpression(), !1106)
    #dbg_value(i32 %0, !572, !DIExpression(), !1106)
    #dbg_value(ptr %2, !573, !DIExpression(), !1106)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #8, !dbg !1273
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #8, !dbg !1274
    #dbg_value(ptr %8, !576, !DIExpression(), !1275)
  %148 = call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %0) #9, !dbg !1276
    #dbg_value(i32 %148, !578, !DIExpression(), !1275)
  call void @BtlCharApi_GetBasePos(i32 noundef %148, ptr noundef nonnull %8) #9, !dbg !1277
  call void @BtlCharApi_GetBasePos(i32 noundef %0, ptr noundef nonnull %9) #9, !dbg !1278
  call void @Vec4_Sub(ptr noundef %2, ptr noundef nonnull %8, ptr noundef nonnull %9) #9, !dbg !1279
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #8, !dbg !1280
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #8, !dbg !1280
  store float 0.000000e+00, ptr %27, align 4, !dbg !1281
  call void @Vec3_Normalize(ptr noundef %2, ptr noundef %2) #9, !dbg !1282
  call void @Vec3_Scale(ptr noundef %2, ptr noundef %2, float noundef -1.000000e+03) #9, !dbg !1283
  call void @Vec3_Normalize(ptr noundef nonnull %14, ptr noundef %1) #9, !dbg !1284
  store float 0.000000e+00, ptr %28, align 4, !dbg !1285, !DIAssignID !1286
    #dbg_assign(float 0.000000e+00, !1087, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1286, ptr %28, !DIExpression(), !1128)
  call void @Vec4_Scale(ptr noundef nonnull %14, ptr noundef nonnull %14, float noundef -4.000000e+02) #9, !dbg !1287
  call void @Vec4_Add(ptr noundef %2, ptr noundef %2, ptr noundef nonnull %14) #9, !dbg !1288
  %149 = load float, ptr %27, align 4, !dbg !1289
  %150 = fadd float %149, -1.000000e+03, !dbg !1290
  store float %150, ptr %27, align 4, !dbg !1291
  br label %156, !dbg !1292

151:                                              ; preds = %46
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 6, !dbg !1293
  %153 = load i8, ptr addrspace(271) %152, align 2, !dbg !1293
  %154 = icmp eq i8 %153, 0, !dbg !1295
  %155 = select i1 %154, i32 %36, i32 1, !dbg !1296
  br label %156, !dbg !1296

156:                                              ; preds = %151, %33, %41, %46, %147, %145, %136, %90, %66
  %157 = phi i32 [ %36, %46 ], [ %36, %66 ], [ %36, %90 ], [ %36, %136 ], [ %36, %145 ], [ %36, %147 ], [ %36, %33 ], [ %155, %151 ], [ %36, %41 ], !dbg !1128
    #dbg_value(i32 %157, !1098, !DIExpression(), !1128)
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !1297
    #dbg_value(ptr addrspace(271) %158, !1088, !DIExpression(), !1128)
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !1139
  %160 = icmp eq i32 %159, 0, !dbg !1298
  br i1 %160, label %161, label %33, !dbg !1299, !llvm.loop !1300

161:                                              ; preds = %156, %23, %7, %18
  %162 = phi i32 [ 0, %7 ], [ 0, %18 ], [ 0, %23 ], [ %157, %156 ], !dbg !1303
    #dbg_value(i32 %162, !1098, !DIExpression(), !1128)
  call void @EftVolleyAim_Steer(ptr noundef %1, i32 noundef %0, ptr noundef %2, i32 noundef %162) #10, !dbg !1304
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #8, !dbg !1305
  ret void, !dbg !1306
}

; Function Attrs: noimplicitfloat
declare !dbg !1307 dso_local i32 @BtlScene_RandRange(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1310 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1313 dso_local float @Vec3_LengthSq(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1316 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlBodyHit_TestVolumes(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1317 {
  %3 = alloca %union.EftDetVec, align 16, !DIAssignID !1330
    #dbg_assign(i1 poison, !1325, !DIExpression(), !1330, ptr %3, !DIExpression(), !1331)
  %4 = alloca %union.EftDetVec, align 16, !DIAssignID !1332
    #dbg_assign(i1 poison, !1326, !DIExpression(), !1332, ptr %4, !DIExpression(), !1331)
  %5 = alloca float, align 4, !DIAssignID !1333
    #dbg_assign(i1 poison, !1327, !DIExpression(), !1333, ptr %5, !DIExpression(), !1331)
    #dbg_value(ptr %0, !1323, !DIExpression(), !1331)
    #dbg_value(ptr %1, !1324, !DIExpression(), !1331)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1334
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !1335
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !1336
    #dbg_value(i32 0, !1329, !DIExpression(), !1331)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 106672
  %7 = load i32, ptr %6, align 16, !dbg !1337
  %8 = icmp sgt i32 %7, 0, !dbg !1339
  br i1 %8, label %9, label %11, !dbg !1340

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 98464
  br label %17, !dbg !1340

11:                                               ; preds = %32, %2
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 106676
    #dbg_value(i32 0, !1329, !DIExpression(), !1331)
  %13 = load i32, ptr %12, align 4, !dbg !1341
  %14 = icmp sgt i32 %13, 0, !dbg !1343
  br i1 %14, label %15, label %57, !dbg !1344

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 99072
  br label %37, !dbg !1344

17:                                               ; preds = %9, %32
  %18 = phi i64 [ 0, %9 ], [ %33, %32 ]
    #dbg_value(i64 %18, !1329, !DIExpression(), !1331)
  %19 = load ptr addrspace(271), ptr %1, align 4, !dbg !1345
    #dbg_value(ptr addrspace(271) %19, !1328, !DIExpression(), !1331)
  %20 = getelementptr inbounds nuw %struct.EftDetSphere, ptr %10, i64 %18
  br label %21, !dbg !1347

21:                                               ; preds = %27, %17
  %22 = phi ptr addrspace(271) [ %19, %17 ], [ %28, %27 ], !dbg !1348
    #dbg_value(ptr addrspace(271) %22, !1328, !DIExpression(), !1331)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 64, !dbg !1349
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1352
  %25 = call i32 @ColSphere_ContactObb(ptr noundef nonnull %20, ptr noundef %24, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5) #9, !dbg !1353
  %26 = icmp eq i32 %25, 0, !dbg !1354
  br i1 %26, label %27, label %57, !dbg !1355

27:                                               ; preds = %21
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 464, !dbg !1356
    #dbg_value(ptr addrspace(271) %28, !1328, !DIExpression(), !1331)
  %29 = load i32, ptr addrspace(271) %22, align 4, !dbg !1357
  %30 = and i32 %29, 1, !dbg !1358
  %31 = icmp eq i32 %30, 0, !dbg !1359
  br i1 %31, label %21, label %32, !dbg !1360, !llvm.loop !1361

32:                                               ; preds = %27
  %33 = add nuw nsw i64 %18, 1, !dbg !1363
    #dbg_value(i64 %33, !1329, !DIExpression(), !1331)
  %34 = load i32, ptr %6, align 16, !dbg !1337
  %35 = sext i32 %34 to i64, !dbg !1364
  %36 = icmp slt i64 %33, %35, !dbg !1364
  br i1 %36, label %17, label %11, !dbg !1365, !llvm.loop !1366

37:                                               ; preds = %15, %52
  %38 = phi i64 [ 0, %15 ], [ %53, %52 ]
    #dbg_value(i64 %38, !1329, !DIExpression(), !1331)
  %39 = load ptr addrspace(271), ptr %1, align 4, !dbg !1369
    #dbg_value(ptr addrspace(271) %39, !1328, !DIExpression(), !1331)
  %40 = getelementptr inbounds nuw [400 x i8], ptr %16, i64 %38
  br label %41, !dbg !1371

41:                                               ; preds = %47, %37
  %42 = phi ptr addrspace(271) [ %39, %37 ], [ %48, %47 ], !dbg !1372
    #dbg_value(ptr addrspace(271) %42, !1328, !DIExpression(), !1331)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 64, !dbg !1373
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !1376
  %45 = call i32 @ColObb_Overlaps(ptr noundef nonnull %40, ptr noundef %44) #9, !dbg !1377
  %46 = icmp eq i32 %45, 0, !dbg !1378
  br i1 %46, label %47, label %57, !dbg !1379

47:                                               ; preds = %41
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 464, !dbg !1380
    #dbg_value(ptr addrspace(271) %48, !1328, !DIExpression(), !1331)
  %49 = load i32, ptr addrspace(271) %42, align 4, !dbg !1381
  %50 = and i32 %49, 1, !dbg !1382
  %51 = icmp eq i32 %50, 0, !dbg !1383
  br i1 %51, label %41, label %52, !dbg !1384, !llvm.loop !1385

52:                                               ; preds = %47
  %53 = add nuw nsw i64 %38, 1, !dbg !1387
    #dbg_value(i64 %53, !1329, !DIExpression(), !1331)
  %54 = load i32, ptr %12, align 4, !dbg !1341
  %55 = sext i32 %54 to i64, !dbg !1388
  %56 = icmp slt i64 %53, %55, !dbg !1388
  br i1 %56, label %37, label %57, !dbg !1389, !llvm.loop !1390

57:                                               ; preds = %21, %52, %41, %11
  %58 = phi i32 [ 0, %11 ], [ 1, %41 ], [ 0, %52 ], [ 1, %21 ], !dbg !1331
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1393
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1393
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1393
  ret i32 %58, !dbg !1394
}

; Function Attrs: noimplicitfloat
declare !dbg !1395 dso_local i32 @ColSphere_ContactObb(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1400 dso_local i32 @ColObb_Overlaps(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlBodyHit_Test(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1403 {
    #dbg_value(ptr %0, !1407, !DIExpression(), !1413)
    #dbg_value(ptr %1, !1408, !DIExpression(), !1413)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3245, !dbg !1414
  %4 = load i8, ptr %3, align 1, !dbg !1414
  %5 = icmp slt i8 %4, 0, !dbg !1416
  br i1 %5, label %57, label %6, !dbg !1417

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 5728, !dbg !1418
  %8 = load ptr addrspace(271), ptr %7, align 16, !dbg !1419
    #dbg_value(ptr addrspace(271) %8, !1409, !DIExpression(), !1413)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 5728, !dbg !1420
  %10 = load ptr addrspace(271), ptr %9, align 16, !dbg !1421
    #dbg_value(ptr addrspace(271) %10, !1410, !DIExpression(), !1413)
  %11 = icmp eq ptr addrspace(271) %8, null, !dbg !1422
  %12 = icmp eq ptr addrspace(271) %10, null
  %13 = select i1 %11, i1 true, i1 %12, !dbg !1424
  br i1 %13, label %57, label %14, !dbg !1424

14:                                               ; preds = %6
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 3920, !dbg !1425
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1426
    #dbg_value(ptr addrspace(271) %16, !1411, !DIExpression(), !1413)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1427
  br i1 %17, label %57, label %18, !dbg !1429

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 98432, !dbg !1430
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1432
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 4032, !dbg !1433
  %22 = tail call i32 @ColBox_Overlaps(ptr noundef %20, ptr noundef nonnull %21) #9, !dbg !1434
  %23 = icmp eq i32 %22, 0, !dbg !1435
  br i1 %23, label %57, label %24, !dbg !1436

24:                                               ; preds = %18
  %25 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1437
  %26 = tail call i32 @BtlBodyHit_TestVolumes(ptr noundef %25, ptr noundef nonnull %15) #10, !dbg !1439
  %27 = icmp eq i32 %26, 0, !dbg !1440
  br i1 %27, label %57, label %28, !dbg !1441

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1442
  %30 = load i32, ptr %29, align 16, !dbg !1442
    #dbg_value(i32 %30, !1444, !DIExpression(), !1450)
  %31 = icmp ugt i32 %30, 31, !dbg !1452
  br i1 %31, label %42, label %32, !dbg !1453

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1454
  %34 = load i32, ptr %33, align 16, !dbg !1454
    #dbg_value(i32 %34, !1444, !DIExpression(), !1455)
  %35 = icmp ugt i32 %34, 31, !dbg !1457
  br i1 %35, label %42, label %36, !dbg !1458

36:                                               ; preds = %32
    #dbg_value(i32 %34, !1459, !DIExpression(), !1464)
    #dbg_value(i32 %34, !1444, !DIExpression(), !1467)
  %37 = shl nuw i32 1, %34, !dbg !1469
  %38 = zext nneg i32 %30 to i64, !dbg !1470
  %39 = getelementptr inbounds nuw i32, ptr @gPortBodyTouch, i64 %38, !dbg !1470
  %40 = load i32, ptr %39, align 4, !dbg !1471
  %41 = or i32 %40, %37, !dbg !1472
  store i32 %41, ptr %39, align 4, !dbg !1473
  br label %42, !dbg !1474

42:                                               ; preds = %36, %32, %28
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1475
  %44 = load i32, ptr %43, align 16, !dbg !1475
  %45 = and i32 %44, 3, !dbg !1476
  %46 = shl nuw nsw i32 16777216, %45, !dbg !1477
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 98336, !dbg !1478
  %48 = load i32, ptr addrspace(271) %47, align 16, !dbg !1479
  %49 = or i32 %46, %48, !dbg !1480
  store i32 %49, ptr addrspace(271) %47, align 16, !dbg !1481
  %50 = load i32, ptr %29, align 16, !dbg !1482
  %51 = icmp ult i32 %50, 4, !dbg !1484
  br i1 %51, label %52, label %57, !dbg !1485

52:                                               ; preds = %42
  %53 = shl nuw i32 268435456, %50, !dbg !1486
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 98336, !dbg !1488
  %55 = load i32, ptr addrspace(271) %54, align 16, !dbg !1489
  %56 = or i32 %55, %53, !dbg !1490
  store i32 %56, ptr addrspace(271) %54, align 16, !dbg !1491
  br label %57, !dbg !1492

57:                                               ; preds = %42, %52, %24, %18, %14, %6, %2
  %58 = phi i32 [ 0, %14 ], [ 0, %2 ], [ 0, %6 ], [ 1, %42 ], [ 0, %24 ], [ 0, %18 ], [ 1, %52 ], !dbg !1413
  ret i32 %58, !dbg !1493
}

; Function Attrs: noimplicitfloat
declare !dbg !1494 dso_local i32 @ColBox_Overlaps(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlBodyHit_Update() local_unnamed_addr #0 !dbg !1498 {
  %1 = tail call i32 @BattleSide_GetObjId(i32 noundef 0) #9, !dbg !1524
  %2 = tail call ptr @BtlObj_Get(i32 noundef %1) #9, !dbg !1525
    #dbg_value(ptr addrspace(271) poison, !1502, !DIExpression(), !1526)
  %3 = tail call i32 @BattleSide_GetObjId(i32 noundef 1) #9, !dbg !1527
  %4 = tail call ptr @BtlObj_Get(i32 noundef %3) #9, !dbg !1528
    #dbg_value(ptr %4, !1504, !DIExpression(), !1529)
    #dbg_value(ptr addrspace(271) poison, !1506, !DIExpression(), !1529)
  %5 = tail call i32 @BtlBodyHit_Test(ptr noundef %2, ptr noundef %4) #10, !dbg !1530
  %6 = tail call i32 @BattleSide_GetObjId(i32 noundef 1) #9, !dbg !1531
  %7 = tail call ptr @BtlObj_Get(i32 noundef %6) #9, !dbg !1532
  %8 = tail call i32 @BattleSide_GetObjId(i32 noundef 0) #9, !dbg !1533
  %9 = tail call ptr @BtlObj_Get(i32 noundef %8) #9, !dbg !1534
    #dbg_value(ptr %9, !1507, !DIExpression(), !1535)
    #dbg_value(ptr addrspace(271) poison, !1509, !DIExpression(), !1535)
  %10 = tail call i32 @BtlBodyHit_Test(ptr noundef %7, ptr noundef %9) #10, !dbg !1536
    #dbg_value(i32 2, !1510, !DIExpression(), !1537)
  %11 = tail call i32 @BtlChar_GetCount() #9, !dbg !1538
  %12 = icmp sgt i32 %11, 2, !dbg !1539
  br i1 %12, label %13, label %33, !dbg !1540

13:                                               ; preds = %0, %29
  %14 = phi i32 [ %30, %29 ], [ 2, %0 ]
    #dbg_value(i32 %14, !1510, !DIExpression(), !1537)
  %15 = tail call i32 @Port_FighterObjId(i32 noundef %14) #9, !dbg !1541
    #dbg_value(i32 %15, !1513, !DIExpression(), !1542)
    #dbg_value(i32 0, !1512, !DIExpression(), !1537)
  %16 = icmp sgt i32 %15, -1
  br i1 %16, label %17, label %29, !dbg !1543

17:                                               ; preds = %13, %17
  %18 = phi i32 [ %27, %17 ], [ 0, %13 ]
    #dbg_value(i32 %18, !1512, !DIExpression(), !1537)
  %19 = tail call i32 @Port_FighterObjId(i32 noundef %18) #9, !dbg !1544
  %20 = tail call ptr @BtlObj_Get(i32 noundef %19) #9, !dbg !1545
    #dbg_value(ptr addrspace(271) poison, !1502, !DIExpression(), !1526)
  %21 = tail call ptr @BtlObj_Get(i32 noundef %15) #9, !dbg !1546
    #dbg_value(ptr %21, !1516, !DIExpression(), !1547)
    #dbg_value(ptr addrspace(271) poison, !1520, !DIExpression(), !1547)
  %22 = tail call i32 @BtlBodyHit_Test(ptr noundef %20, ptr noundef %21) #10, !dbg !1548
  %23 = tail call ptr @BtlObj_Get(i32 noundef %15) #9, !dbg !1549
  %24 = tail call i32 @Port_FighterObjId(i32 noundef %18) #9, !dbg !1550
  %25 = tail call ptr @BtlObj_Get(i32 noundef %24) #9, !dbg !1551
    #dbg_value(ptr %25, !1521, !DIExpression(), !1552)
    #dbg_value(ptr addrspace(271) poison, !1523, !DIExpression(), !1552)
  %26 = tail call i32 @BtlBodyHit_Test(ptr noundef %23, ptr noundef %25) #10, !dbg !1553
  %27 = add nuw nsw i32 %18, 1, !dbg !1554
    #dbg_value(i32 %27, !1512, !DIExpression(), !1537)
  %28 = icmp eq i32 %27, %14, !dbg !1555
  br i1 %28, label %29, label %17, !dbg !1556, !llvm.loop !1557

29:                                               ; preds = %17, %13
  %30 = add nuw nsw i32 %14, 1, !dbg !1560
    #dbg_value(i32 %30, !1510, !DIExpression(), !1537)
  %31 = tail call i32 @BtlChar_GetCount() #9, !dbg !1538
  %32 = icmp slt i32 %30, %31, !dbg !1561
  br i1 %32, label %13, label %33, !dbg !1562, !llvm.loop !1563

33:                                               ; preds = %29, %0
  ret void, !dbg !1566
}

; Function Attrs: noimplicitfloat
declare !dbg !1567 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1570 dso_local i32 @BattleSide_GetObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1571 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1572 dso_local i32 @Port_FighterObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @EftDet_PrepareSpheres(ptr noundef %0) #0 !dbg !1573 {
  %2 = alloca %struct.EftDetCapsule, align 16, !DIAssignID !1579
    #dbg_assign(i1 poison, !1576, !DIExpression(), !1579, ptr %2, !DIExpression(), !1580)
    #dbg_value(ptr %0, !1575, !DIExpression(), !1580)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !1581
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1582
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1583
    #dbg_value(ptr addrspace(271) %4, !1577, !DIExpression(), !1580)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1584
  %6 = load ptr addrspace(271), ptr %5, align 16, !dbg !1585
    #dbg_value(ptr addrspace(271) %6, !1578, !DIExpression(), !1580)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1586
  %8 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1587
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !1588
  %10 = load float, ptr addrspace(271) %9, align 16, !dbg !1588
  call void @ColCapsule_Set(ptr noundef nonnull %2, ptr noundef %7, ptr noundef %8, float noundef %10) #9, !dbg !1589
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1590
  call void @ColBounds_OfCapsule(ptr noundef nonnull %11, ptr noundef nonnull %2) #9, !dbg !1591
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1592
  call void @Vec3_Sub(ptr noundef nonnull %12, ptr noundef %8, ptr noundef %7) #9, !dbg !1593
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1594
  call void @Vec3_Normalize(ptr noundef nonnull %13, ptr noundef nonnull %12) #9, !dbg !1595
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1596
  %15 = load i32, ptr %14, align 16, !dbg !1596
  %16 = call i32 @BtlStage_FindZoneNear(i32 noundef %15, ptr noundef %8) #9, !dbg !1597
  store i32 %16, ptr %14, align 16, !dbg !1598
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1599
  ret i32 1, !dbg !1600
}

; Function Attrs: noimplicitfloat
declare !dbg !1601 dso_local void @ColCapsule_Set(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1605 dso_local void @ColBounds_OfCapsule(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1608 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1609 dso_local i32 @BtlStage_FindZoneNear(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @EftDet_PrepareCapsule(ptr noundef %0) #0 !dbg !1612 {
    #dbg_value(ptr %0, !1614, !DIExpression(), !1618)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1619
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1620
    #dbg_value(ptr addrspace(271) %3, !1615, !DIExpression(), !1618)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1621
    #dbg_value(ptr addrspace(271) %4, !1616, !DIExpression(), !1618)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1622
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1623
  tail call void @ColBounds_OfCapsule(ptr noundef nonnull %5, ptr noundef %6) #9, !dbg !1624
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1625
  %8 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1626
  tail call void @Vec3_Sub(ptr noundef nonnull %7, ptr noundef %8, ptr noundef %6) #9, !dbg !1627
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1628
  tail call void @Vec3_Normalize(ptr noundef nonnull %9, ptr noundef nonnull %7) #9, !dbg !1629
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1630
  %11 = load i32, ptr %10, align 16, !dbg !1630
  %12 = tail call i32 @BtlStage_FindZoneNear(i32 noundef %11, ptr noundef %8) #9, !dbg !1631
  store i32 %12, ptr %10, align 16, !dbg !1632
  ret i32 1, !dbg !1633
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @EftDet_PrepareNone(ptr readnone captures(none) %0) #4 !dbg !1634 {
    #dbg_value(ptr poison, !1636, !DIExpression(), !1637)
  ret i32 1, !dbg !1638
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDet_PrepareAll() local_unnamed_addr #0 !dbg !1639 {
  %1 = tail call ptr @EftHit_GetList() #9, !dbg !1691
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1692
    #dbg_value(ptr addrspace(271) %2, !1645, !DIExpression(), !1693)
    #dbg_value(i32 0, !1690, !DIExpression(), !1693)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 25600
  %4 = load i32, ptr addrspace(271) %3, align 16, !dbg !1694
  %5 = icmp sgt i32 %4, 0, !dbg !1696
  br i1 %5, label %6, label %24, !dbg !1697

6:                                                ; preds = %0
  %7 = load float, ptr @D_002FEAF8, align 4
  br label %8, !dbg !1697

8:                                                ; preds = %6, %8
  %9 = phi i32 [ 0, %6 ], [ %21, %8 ]
    #dbg_value(i32 %9, !1690, !DIExpression(), !1693)
  %10 = getelementptr inbounds nuw %struct.EftDetRec, ptr addrspace(271) %2, i32 %9, !dbg !1698
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 112, !dbg !1700
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 312, !dbg !1701
  store i32 0, ptr addrspace(271) %12, align 8, !dbg !1702
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 308, !dbg !1703
  store float %7, ptr addrspace(271) %13, align 4, !dbg !1704
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 304, !dbg !1705
  store float %7, ptr addrspace(271) %14, align 16, !dbg !1706
  %15 = load i32, ptr addrspace(271) %11, align 16, !dbg !1707
  %16 = sext i32 %15 to i64, !dbg !1708
  %17 = getelementptr inbounds ptr addrspace(271), ptr @__const.EftDet_PrepareAll.prepare, i64 %16, !dbg !1708
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !1708
  %19 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1709
  %p32fix.1 = addrspacecast ptr addrspace(271) %18 to ptr
  %20 = tail call i32 %p32fix.1(ptr noundef %19) #9, !dbg !1710
  %21 = add nuw nsw i32 %9, 1, !dbg !1711
    #dbg_value(i32 %21, !1690, !DIExpression(), !1693)
  %22 = load i32, ptr addrspace(271) %3, align 16, !dbg !1694
  %23 = icmp slt i32 %21, %22, !dbg !1712
  br i1 %23, label %8, label %24, !dbg !1713, !llvm.loop !1714

24:                                               ; preds = %8, %0
  ret void, !dbg !1717
}

; Function Attrs: noimplicitfloat
declare !dbg !1718 dso_local ptr @EftHit_GetList() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDet_Update() local_unnamed_addr #0 !dbg !1722 {
  %1 = tail call ptr @Battle_GetWork() #9, !dbg !1723
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !1725
  %3 = load i64, ptr %2, align 8, !dbg !1725
  %4 = and i64 %3, 256, !dbg !1726
  %5 = icmp eq i64 %4, 0, !dbg !1727
  br i1 %5, label %6, label %31, !dbg !1728

6:                                                ; preds = %0
  %7 = tail call ptr @EftHit_GetList() #9, !dbg !1729
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1731
    #dbg_value(ptr addrspace(271) %8, !1645, !DIExpression(), !1732)
    #dbg_value(i32 0, !1690, !DIExpression(), !1732)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 25600
  %10 = load i32, ptr addrspace(271) %9, align 16, !dbg !1733
  %11 = icmp sgt i32 %10, 0, !dbg !1734
  br i1 %11, label %12, label %30, !dbg !1735

12:                                               ; preds = %6
  %13 = load float, ptr @D_002FEAF8, align 4
  br label %14, !dbg !1735

14:                                               ; preds = %14, %12
  %15 = phi i32 [ 0, %12 ], [ %27, %14 ]
    #dbg_value(i32 %15, !1690, !DIExpression(), !1732)
  %16 = getelementptr inbounds nuw %struct.EftDetRec, ptr addrspace(271) %8, i32 %15, !dbg !1736
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 112, !dbg !1737
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 312, !dbg !1738
  store i32 0, ptr addrspace(271) %18, align 8, !dbg !1739
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 308, !dbg !1740
  store float %13, ptr addrspace(271) %19, align 4, !dbg !1741
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 304, !dbg !1742
  store float %13, ptr addrspace(271) %20, align 16, !dbg !1743
  %21 = load i32, ptr addrspace(271) %17, align 16, !dbg !1744
  %22 = sext i32 %21 to i64, !dbg !1745
  %23 = getelementptr inbounds ptr addrspace(271), ptr @__const.EftDet_PrepareAll.prepare, i64 %22, !dbg !1745
  %24 = load ptr addrspace(271), ptr %23, align 4, !dbg !1745
  %25 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1746
  %p32fix.2 = addrspacecast ptr addrspace(271) %24 to ptr
  %26 = tail call i32 %p32fix.2(ptr noundef %25) #9, !dbg !1747
  %27 = add nuw nsw i32 %15, 1, !dbg !1748
    #dbg_value(i32 %27, !1690, !DIExpression(), !1732)
  %28 = load i32, ptr addrspace(271) %9, align 16, !dbg !1733
  %29 = icmp slt i32 %27, %28, !dbg !1749
  br i1 %29, label %14, label %30, !dbg !1750, !llvm.loop !1751

30:                                               ; preds = %14, %6
  tail call void @EftDet_ClashPass() #10, !dbg !1754
  tail call void @EftDet_StagePass() #10, !dbg !1755
  tail call void @EftDet_FighterPass() #10, !dbg !1756
  br label %31, !dbg !1757

31:                                               ; preds = %0, %30
  ret void, !dbg !1758
}

; Function Attrs: noimplicitfloat
declare !dbg !1759 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDet_ClashPass() local_unnamed_addr #0 !dbg !1771 {
  %1 = alloca %union.EftDetVec, align 16
  %2 = alloca %union.EftDetVec, align 16
  %3 = alloca %union.EftDetVec, align 16
  %4 = alloca %union.EftDetVec, align 16
  %5 = alloca %union.EftDetVec, align 16
  %6 = alloca %union.EftDetVec, align 16
  %7 = alloca %union.EftDetVec, align 16
  %8 = alloca %union.EftDetVec, align 16
  %9 = alloca %union.EftDetVec, align 16
  %10 = alloca %union.EftDetVec, align 16
  %11 = tail call ptr @EftHit_GetList() #9, !dbg !1784
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !1785
    #dbg_value(ptr addrspace(271) %12, !1773, !DIExpression(), !1786)
    #dbg_value(i32 0, !1774, !DIExpression(), !1786)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 25600
  %14 = load i32, ptr addrspace(271) %13, align 16, !dbg !1787
  %15 = icmp sgt i32 %14, 1, !dbg !1788
  br i1 %15, label %16, label %142, !dbg !1789

16:                                               ; preds = %0, %137
  %17 = phi i32 [ %139, %137 ], [ 0, %0 ]
    #dbg_value(i32 %17, !1774, !DIExpression(), !1786)
  %18 = getelementptr inbounds nuw %struct.EftDetRec, ptr addrspace(271) %12, i32 %17, !dbg !1790
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1791
  %20 = call i32 @EftHit_CanHit(ptr noundef %19, i32 noundef 2) #9, !dbg !1792
  %21 = icmp ne i32 %20, 0, !dbg !1793
  %22 = load i32, ptr addrspace(271) %13, align 16, !dbg !1787
    #dbg_value(i32 %17, !1775, !DIExpression(), !1786)
  %23 = icmp slt i32 %17, %22
  %24 = select i1 %21, i1 %23, i1 false, !dbg !1794
  br i1 %24, label %25, label %137, !dbg !1794

25:                                               ; preds = %16
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 112
  %27 = addrspacecast ptr addrspace(271) %26 to ptr
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 312
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 144
  %30 = addrspacecast ptr addrspace(271) %29 to ptr
  br label %31, !dbg !1795

31:                                               ; preds = %25, %133
  %32 = phi i32 [ %17, %25 ], [ %134, %133 ]
    #dbg_value(i32 %32, !1775, !DIExpression(), !1786)
    #dbg_value(i32 0, !1776, !DIExpression(), !1796)
  %33 = load i32, ptr addrspace(271) %18, align 16, !dbg !1797
  %34 = getelementptr inbounds nuw %struct.EftDetRec, ptr addrspace(271) %12, i32 %32, !dbg !1799
  %35 = load i32, ptr addrspace(271) %34, align 16, !dbg !1800
  %36 = icmp eq i32 %33, %35, !dbg !1801
  br i1 %36, label %133, label %37, !dbg !1802

37:                                               ; preds = %31
  %38 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1803
  %39 = call i32 @EftHit_CanHit(ptr noundef %38, i32 noundef 2) #9, !dbg !1806
  %40 = icmp eq i32 %39, 0, !dbg !1807
  br i1 %40, label %133, label %41, !dbg !1808

41:                                               ; preds = %37
  %42 = call i32 @BtlChar_GetCount() #9, !dbg !1809
  %43 = icmp sgt i32 %42, 2, !dbg !1813
  br i1 %43, label %44, label %57, !dbg !1814

44:                                               ; preds = %41
  %45 = load i32, ptr addrspace(271) %18, align 16, !dbg !1815
  %46 = call i32 @BtlChar_GetCount() #9, !dbg !1816
  %47 = icmp ult i32 %45, %46, !dbg !1817
  br i1 %47, label %48, label %57, !dbg !1818

48:                                               ; preds = %44
  %49 = load i32, ptr addrspace(271) %34, align 16, !dbg !1819
  %50 = call i32 @BtlChar_GetCount() #9, !dbg !1820
  %51 = icmp ult i32 %49, %50, !dbg !1821
  br i1 %51, label %52, label %57, !dbg !1822

52:                                               ; preds = %48
  %53 = load i32, ptr addrspace(271) %18, align 16, !dbg !1823
  %54 = load i32, ptr addrspace(271) %34, align 16, !dbg !1824
  %55 = call i32 @Port_IsEnemy(i32 noundef %53, i32 noundef %54) #9, !dbg !1825
  %56 = icmp eq i32 %55, 0, !dbg !1826
  br i1 %56, label %133, label %57, !dbg !1827

57:                                               ; preds = %52, %48, %44, %41
  %58 = load i32, ptr addrspace(271) %26, align 16, !dbg !1828
  switch i32 %58, label %131 [
    i32 0, label %59
    i32 1, label %67
  ], !dbg !1830

59:                                               ; preds = %57
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 112, !dbg !1831
  %61 = load i32, ptr addrspace(271) %60, align 16, !dbg !1832
  switch i32 %61, label %131 [
    i32 0, label %62
    i32 1, label %80
  ], !dbg !1833

62:                                               ; preds = %59
  %63 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !1834
  %64 = call i32 @EftDet_SpheresVsSpheres(ptr noundef %27, ptr noundef %63) #10, !dbg !1837
  %65 = icmp eq i32 %64, 0, !dbg !1838
    #dbg_value(i32 poison, !1776, !DIExpression(), !1796)
  %66 = call i32 @EftHit_Clash(ptr noundef %19, ptr noundef %38) #9, !dbg !1839
    #dbg_value(i32 %66, !1783, !DIExpression(), !1796)
  br i1 %65, label %133, label %85, !dbg !1840

67:                                               ; preds = %57
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 112, !dbg !1842
  %69 = load i32, ptr addrspace(271) %68, align 16, !dbg !1844
  switch i32 %69, label %131 [
    i32 1, label %70
    i32 0, label %75
  ], !dbg !1845

70:                                               ; preds = %67
  %71 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1846
  %72 = call i32 @EftDet_CapsuleVsCapsule(ptr noundef %27, ptr noundef %71) #10, !dbg !1849
  %73 = icmp eq i32 %72, 0, !dbg !1850
    #dbg_value(i32 poison, !1776, !DIExpression(), !1796)
  %74 = call i32 @EftHit_Clash(ptr noundef %19, ptr noundef %38) #9, !dbg !1851
    #dbg_value(i32 %74, !1783, !DIExpression(), !1796)
  br i1 %73, label %133, label %85, !dbg !1852

75:                                               ; preds = %67
  %76 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1853
  %77 = call i32 @EftDet_CapsuleVsSpheres(ptr noundef %27, ptr noundef %76) #10, !dbg !1859
  %78 = icmp eq i32 %77, 0, !dbg !1860
    #dbg_value(i32 poison, !1776, !DIExpression(), !1796)
  %79 = call i32 @EftHit_Clash(ptr noundef %19, ptr noundef %38) #9, !dbg !1861
    #dbg_value(i32 %79, !1783, !DIExpression(), !1796)
  br i1 %78, label %133, label %85, !dbg !1862

80:                                               ; preds = %59
  %81 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !1863
  %82 = call i32 @EftDet_CapsuleVsSpheres(ptr noundef %81, ptr noundef %27) #10, !dbg !1865
  %83 = icmp eq i32 %82, 0, !dbg !1866
    #dbg_value(i32 poison, !1776, !DIExpression(), !1796)
  %84 = call i32 @EftHit_Clash(ptr noundef %19, ptr noundef %38) #9, !dbg !1867
    #dbg_value(i32 %84, !1783, !DIExpression(), !1796)
  br i1 %83, label %133, label %85, !dbg !1868

85:                                               ; preds = %62, %75, %70, %80
  %86 = phi i32 [ %74, %70 ], [ %84, %80 ], [ %79, %75 ], [ %66, %62 ]
  %87 = load i32, ptr addrspace(271) %28, align 8, !dbg !1869
  %88 = or i32 %87, 4, !dbg !1871
  store i32 %88, ptr addrspace(271) %28, align 8, !dbg !1872
  %89 = and i32 %86, 1, !dbg !1873
  %90 = icmp eq i32 %89, 0, !dbg !1875
  br i1 %90, label %92, label %91, !dbg !1876

91:                                               ; preds = %85
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !1877
  %p32fix.3 = addrspacecast ptr addrspace(271) %29 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %1, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.3, i64 16, i1 false), !dbg !1877
  call void @EftHit_SetTaskFlag(i32 noundef %17, i32 noundef 8, ptr dead_on_return noundef nonnull %1) #9, !dbg !1877
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !1877
  br label %92, !dbg !1879

92:                                               ; preds = %91, %85
  %93 = and i32 %86, 2, !dbg !1880
  %94 = icmp eq i32 %93, 0, !dbg !1882
  br i1 %94, label %97, label %95, !dbg !1883

95:                                               ; preds = %92
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 144, !dbg !1884
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !1886
  %p32fix.4 = addrspacecast ptr addrspace(271) %96 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.4, i64 16, i1 false), !dbg !1886
  call void @EftHit_SetTaskFlag(i32 noundef %32, i32 noundef 8, ptr dead_on_return noundef nonnull %2) #9, !dbg !1886
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1886
  br label %97, !dbg !1887

97:                                               ; preds = %95, %92
  %98 = and i32 %86, 4, !dbg !1888
  %99 = icmp eq i32 %98, 0, !dbg !1890
  br i1 %99, label %133, label %100, !dbg !1891

100:                                              ; preds = %97
  %101 = load i32, ptr addrspace(271) %18, align 16, !dbg !1892
  %102 = call i32 @BtlCharApi_IsSightBlocked(i32 noundef %101) #9, !dbg !1895
  %103 = icmp eq i32 %102, 0, !dbg !1896
  br i1 %103, label %106, label %104, !dbg !1897

104:                                              ; preds = %100
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1898
  %p32fix.5 = addrspacecast ptr addrspace(271) %29 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !1898
  call void @EftHit_SetTaskFlag(i32 noundef %17, i32 noundef 8, ptr dead_on_return noundef nonnull %3) #9, !dbg !1898
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1898
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 144, !dbg !1900
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !1901
  %p32fix.6 = addrspacecast ptr addrspace(271) %105 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.6, i64 16, i1 false), !dbg !1901
  call void @EftHit_SetTaskFlag(i32 noundef %32, i32 noundef 8, ptr dead_on_return noundef nonnull %4) #9, !dbg !1901
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1901
  br label %133, !dbg !1902

106:                                              ; preds = %100
  %107 = call i32 @BtlSeq_GetState() #9, !dbg !1903
  %108 = icmp sgt i32 %107, 3, !dbg !1905
  br i1 %108, label %109, label %111, !dbg !1906

109:                                              ; preds = %106
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !1907
  %p32fix.7 = addrspacecast ptr addrspace(271) %29 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.7, i64 16, i1 false), !dbg !1907
  call void @EftHit_SetTaskFlag(i32 noundef %17, i32 noundef 8, ptr dead_on_return noundef nonnull %5) #9, !dbg !1907
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1907
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 144, !dbg !1909
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !1910
  %p32fix.8 = addrspacecast ptr addrspace(271) %110 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %6, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.8, i64 16, i1 false), !dbg !1910
  call void @EftHit_SetTaskFlag(i32 noundef %32, i32 noundef 8, ptr dead_on_return noundef nonnull %6) #9, !dbg !1910
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !1910
  br label %133, !dbg !1911

111:                                              ; preds = %106
  %112 = call i32 @BtlChar_GetCount() #9, !dbg !1912
  %113 = icmp sgt i32 %112, 2, !dbg !1915
  br i1 %113, label %114, label %126, !dbg !1916

114:                                              ; preds = %111
  %115 = load i32, ptr addrspace(271) %18, align 16, !dbg !1917
  %116 = load i32, ptr addrspace(271) %34, align 16, !dbg !1920
  %117 = call i32 @Port_ClashPair(i32 noundef %115, i32 noundef %116) #9, !dbg !1921
  %118 = icmp eq i32 %117, 0, !dbg !1922
  br i1 %118, label %133, label %119, !dbg !1923

119:                                              ; preds = %114
  %120 = load i32, ptr addrspace(271) %18, align 16, !dbg !1924
  call void @BtlCharApi_SetHeldFlagAA(i32 noundef %120) #9, !dbg !1926
  %121 = load i32, ptr addrspace(271) %34, align 16, !dbg !1927
  call void @BtlCharApi_SetHeldFlagAA(i32 noundef %121) #9, !dbg !1928
  %122 = call i32 @EftStruggle_IsActive() #9, !dbg !1929
  %123 = icmp eq i32 %122, 0, !dbg !1931
  br i1 %123, label %124, label %133, !dbg !1932

124:                                              ; preds = %119
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !1933
  %p32fix.9 = addrspacecast ptr addrspace(271) %29 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.9, i64 16, i1 false), !dbg !1933
  call void @EftHit_SetTaskFlag(i32 noundef %17, i32 noundef 256, ptr dead_on_return noundef nonnull %7) #9, !dbg !1933
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !1933
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 144, !dbg !1935
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #8, !dbg !1936
  %p32fix.10 = addrspacecast ptr addrspace(271) %125 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %8, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.10, i64 16, i1 false), !dbg !1936
  call void @EftHit_SetTaskFlag(i32 noundef %32, i32 noundef 256, ptr dead_on_return noundef nonnull %8) #9, !dbg !1936
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #8, !dbg !1936
  call void @EftStruggle_Start(ptr noundef %30, ptr noundef %19, ptr noundef %38) #9, !dbg !1937
  br label %133, !dbg !1938

126:                                              ; preds = %111
  call void @BtlCharApi_SetHeldFlagAA(i32 noundef 0) #9, !dbg !1939
  call void @BtlCharApi_SetHeldFlagAA(i32 noundef 1) #9, !dbg !1941
  %127 = call i32 @EftStruggle_IsActive() #9, !dbg !1942
  %128 = icmp eq i32 %127, 0, !dbg !1944
  br i1 %128, label %129, label %133, !dbg !1945

129:                                              ; preds = %126
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #8, !dbg !1946
  %p32fix.11 = addrspacecast ptr addrspace(271) %29 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %9, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.11, i64 16, i1 false), !dbg !1946
  call void @EftHit_SetTaskFlag(i32 noundef %17, i32 noundef 256, ptr dead_on_return noundef nonnull %9) #9, !dbg !1946
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #8, !dbg !1946
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 144, !dbg !1948
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #8, !dbg !1949
  %p32fix.12 = addrspacecast ptr addrspace(271) %130 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %10, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.12, i64 16, i1 false), !dbg !1949
  call void @EftHit_SetTaskFlag(i32 noundef %32, i32 noundef 256, ptr dead_on_return noundef nonnull %10) #9, !dbg !1949
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #8, !dbg !1949
  call void @EftStruggle_Start(ptr noundef %30, ptr noundef %19, ptr noundef %38) #9, !dbg !1950
  br label %133, !dbg !1951

131:                                              ; preds = %59, %67, %57
    #dbg_value(i32 poison, !1776, !DIExpression(), !1796)
  %132 = call i32 @EftHit_Clash(ptr noundef %19, ptr noundef %38) #9, !dbg !1952
    #dbg_value(i32 poison, !1783, !DIExpression(), !1796)
  br label %133, !dbg !1868

133:                                              ; preds = %62, %75, %70, %31, %80, %104, %119, %124, %114, %129, %126, %109, %97, %37, %131, %52
  %134 = add nuw nsw i32 %32, 1, !dbg !1953
    #dbg_value(i32 %134, !1775, !DIExpression(), !1786)
  %135 = load i32, ptr addrspace(271) %13, align 16, !dbg !1954
  %136 = icmp slt i32 %134, %135, !dbg !1955
  br i1 %136, label %31, label %137, !dbg !1956, !llvm.loop !1957

137:                                              ; preds = %133, %16
  %138 = phi i32 [ %22, %16 ], [ %135, %133 ], !dbg !1787
  %139 = add nuw nsw i32 %17, 1, !dbg !1960
    #dbg_value(i32 %139, !1774, !DIExpression(), !1786)
  %140 = add nsw i32 %138, -1, !dbg !1961
  %141 = icmp slt i32 %139, %140, !dbg !1962
  br i1 %141, label %16, label %142, !dbg !1963, !llvm.loop !1964

142:                                              ; preds = %137, %0
  ret void, !dbg !1967
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDet_StagePass() local_unnamed_addr #0 !dbg !1968 {
  %1 = alloca %union.EftDetVec, align 16
  %2 = tail call ptr @EftHit_GetList() #9, !dbg !1982
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1983
    #dbg_value(ptr addrspace(271) %3, !1970, !DIExpression(), !1984)
    #dbg_value(i32 0, !1973, !DIExpression(), !1984)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 25600
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !1985
  %6 = icmp sgt i32 %5, 0, !dbg !1986
  br i1 %6, label %7, label %62, !dbg !1987

7:                                                ; preds = %0, %58
  %8 = phi i32 [ %59, %58 ], [ 0, %0 ]
    #dbg_value(i32 %8, !1973, !DIExpression(), !1984)
  %9 = getelementptr inbounds nuw %struct.EftDetRec, ptr addrspace(271) %3, i32 %8, !dbg !1988
    #dbg_value(ptr addrspace(271) %9, !1971, !DIExpression(), !1984)
  %10 = load i32, ptr addrspace(271) %9, align 16, !dbg !1989
  %11 = call i32 @Port_StoryTechniqueDonor(i32 noundef %10) #9, !dbg !1992
  %12 = icmp sgt i32 %11, -1, !dbg !1993
  br i1 %12, label %58, label %13, !dbg !1994

13:                                               ; preds = %7
  %14 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1995
  %15 = call i32 @EftHit_CanHit(ptr noundef %14, i32 noundef 0) #9, !dbg !1996
  %16 = icmp eq i32 %15, 0, !dbg !1997
  br i1 %16, label %58, label %17, !dbg !1998

17:                                               ; preds = %13
    #dbg_value(i32 0, !1974, !DIExpression(), !1999)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 100, !dbg !2000
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !2000
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !2001
  br i1 %20, label %33, label %21, !dbg !2002

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 36, !dbg !2003
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !2004
    #dbg_value(ptr addrspace(271) %23, !1979, !DIExpression(), !2005)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !2006
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !2006
  %26 = icmp eq i8 %25, 0, !dbg !2008
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 5, !dbg !2009
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !2009
  br i1 %26, label %29, label %31, !dbg !2010

29:                                               ; preds = %21
  %30 = icmp eq i8 %28, 4, !dbg !2011
  br label %33, !dbg !2014

31:                                               ; preds = %21
  %32 = icmp eq i8 %28, 9, !dbg !2015
    #dbg_value(i1 %32, !1974, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1999)
  br label %33

33:                                               ; preds = %29, %31, %17
  %34 = phi i1 [ false, %17 ], [ %32, %31 ], [ %30, %29 ]
  %35 = zext i1 %34 to i32, !dbg !1999
    #dbg_value(i32 %35, !1974, !DIExpression(), !1999)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 112, !dbg !2017
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !2019
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !2020
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !2020
  %40 = icmp eq i32 %39, 0, !dbg !2021
  %41 = zext i1 %40 to i32, !dbg !2021
  %42 = call i32 @EftDet_TestStage(ptr noundef %37, i32 noundef %41, i32 noundef %35) #10, !dbg !2022
  %43 = icmp eq i32 %42, 0, !dbg !2023
  br i1 %43, label %58, label %44, !dbg !2024

44:                                               ; preds = %33
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 160, !dbg !2025
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !2028
  call void @Port_TerrainTechniqueContact(ptr noundef %14, ptr noundef %46, i32 noundef 1) #10, !dbg !2029
  %47 = call i32 @EftHit_IsStoppedByHit(ptr noundef %14) #9, !dbg !2030
  %48 = icmp eq i32 %47, 0, !dbg !2032
  br i1 %48, label %58, label %49, !dbg !2033

49:                                               ; preds = %44
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !2034
  %p32fix.13 = addrspacecast ptr addrspace(271) %45 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %1, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.13, i64 16, i1 false), !dbg !2034
  call void @EftHit_SetTaskFlag(i32 noundef %8, i32 noundef 4, ptr dead_on_return noundef nonnull %1) #9, !dbg !2034
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !2034
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 176, !dbg !2036
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !2037
  %52 = call i32 @EftHit_NotifyBlastTask(i32 noundef %8, ptr noundef %51) #9, !dbg !2038
  call void @BtlColl_PlayContactSound(ptr noundef %14) #9, !dbg !2039
  %53 = load i32, ptr addrspace(271) %38, align 4, !dbg !2040
  %54 = icmp eq i32 %53, 1, !dbg !2042
  br i1 %54, label %55, label %58, !dbg !2043

55:                                               ; preds = %49
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !2044
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !2046
  call void @BtlCharApi_ShakeCamsNear(ptr noundef %57, float noundef 1.000000e+02, float noundef 1.500000e+03, float noundef 3.000000e+00, float noundef 5.000000e-01) #9, !dbg !2047
  call void @BtlCharApi_RumbleNear(ptr noundef %57, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #9, !dbg !2048
  br label %58, !dbg !2049

58:                                               ; preds = %33, %49, %55, %44, %13, %7
  %59 = add nuw nsw i32 %8, 1, !dbg !2050
    #dbg_value(i32 %59, !1973, !DIExpression(), !1984)
  %60 = load i32, ptr addrspace(271) %4, align 16, !dbg !1985
  %61 = icmp slt i32 %59, %60, !dbg !2051
  br i1 %61, label %7, label %62, !dbg !2052, !llvm.loop !2053

62:                                               ; preds = %58, %0
  ret void, !dbg !2056
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDet_FighterPass() local_unnamed_addr #0 !dbg !2057 {
  %1 = alloca %union.EftDetVec, align 16
  %2 = alloca %union.EftDetVec, align 16
  %3 = alloca %union.EftDetVec, align 16
  %4 = alloca %union.EftDetVec, align 16
  %5 = alloca %union.EftDetVec, align 16
  %6 = tail call ptr @EftHit_GetList() #9, !dbg !2092
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2093
    #dbg_value(ptr addrspace(271) %7, !2061, !DIExpression(), !2094)
  %8 = load i32, ptr @sPortShotPass, align 4, !dbg !2095
  %9 = add i32 %8, 1, !dbg !2096
  store i32 %9, ptr @sPortShotPass, align 4, !dbg !2097
    #dbg_value(i32 0, !2063, !DIExpression(), !2094)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 25600
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !2098
  %12 = icmp sgt i32 %11, 0, !dbg !2099
  br i1 %12, label %13, label %299, !dbg !2100

13:                                               ; preds = %0, %295
  %14 = phi i32 [ %296, %295 ], [ 0, %0 ]
    #dbg_value(i32 %14, !2063, !DIExpression(), !2094)
  %15 = getelementptr inbounds nuw %struct.EftDetRec, ptr addrspace(271) %7, i32 %14, !dbg !2101
    #dbg_value(ptr addrspace(271) %15, !2062, !DIExpression(), !2094)
  %16 = load i32, ptr addrspace(271) %15, align 16, !dbg !2102
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 112, !dbg !2104
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 244, !dbg !2105
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !2106
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 256, !dbg !2107
  %21 = load float, ptr addrspace(271) %20, align 16, !dbg !2108
  %22 = fadd float %19, %21, !dbg !2109
  %23 = fmul float %22, 5.000000e-01, !dbg !2110
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 248, !dbg !2111
  %25 = load float, ptr addrspace(271) %24, align 8, !dbg !2111
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 260, !dbg !2112
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !2112
  %28 = fadd float %25, %27, !dbg !2113
  %29 = fmul float %28, 5.000000e-01, !dbg !2114
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 252, !dbg !2115
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !2115
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 264, !dbg !2116
  %33 = load float, ptr addrspace(271) %32, align 8, !dbg !2116
  %34 = fadd float %31, %33, !dbg !2117
  %35 = fmul float %34, 5.000000e-01, !dbg !2118
  call void @Port_StoryShotReport(i32 noundef %16, float noundef %23, float noundef %29, float noundef %35) #9, !dbg !2119
  %36 = load i32, ptr addrspace(271) %15, align 16, !dbg !2120
  %37 = call i32 @Port_StorySpiritBallPass(i32 noundef %36) #9, !dbg !2123
  %38 = icmp eq i32 %37, 0, !dbg !2124
  br i1 %38, label %39, label %295, !dbg !2125

39:                                               ; preds = %13
  %40 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !2126
  %41 = call i32 @EftHit_CanHit(ptr noundef %40, i32 noundef 1) #9, !dbg !2127
  %42 = icmp eq i32 %41, 0, !dbg !2128
  br i1 %42, label %295, label %43, !dbg !2129

43:                                               ; preds = %39
  %44 = load i32, ptr addrspace(271) %15, align 16, !dbg !2130
  %45 = xor i32 %44, 1, !dbg !2131
    #dbg_value(i32 %45, !2064, !DIExpression(), !2132)
  %46 = icmp ne i32 %44, 1, !dbg !2133
    #dbg_value(ptr addrspace(271) poison, !2070, !DIExpression(), !2132)
    #dbg_value(ptr addrspace(271) poison, !2070, !DIExpression(), !2132)
  %47 = zext i1 %46 to i32
  %48 = call i32 @BattleSide_GetObjId(i32 noundef %47) #9, !dbg !2135
  %49 = call ptr @BtlObj_Get(i32 noundef %48) #9, !dbg !2135
    #dbg_value(ptr addrspace(271) poison, !2070, !DIExpression(), !2132)
  %50 = call i32 @Port_FighterObjId(i32 noundef 2) #9, !dbg !2136
  %51 = icmp sgt i32 %50, -1, !dbg !2137
  br i1 %51, label %52, label %236, !dbg !2138

52:                                               ; preds = %43
  %53 = load i32, ptr addrspace(271) %15, align 16, !dbg !2139
  %54 = call i32 @BtlChar_GetCount() #9, !dbg !2140
  %55 = icmp ult i32 %53, %54, !dbg !2141
  br i1 %55, label %56, label %236, !dbg !2142

56:                                               ; preds = %52
  %57 = load i32, ptr addrspace(271) %15, align 16, !dbg !2143
    #dbg_value(i32 %57, !2071, !DIExpression(), !2144)
  %58 = sext i32 %57 to i64, !dbg !2145
  %59 = getelementptr inbounds i32, ptr @gPortTarget, i64 %58, !dbg !2145
  %60 = load i32, ptr %59, align 4, !dbg !2146
    #dbg_value(i32 %60, !2075, !DIExpression(), !2144)
  %61 = call i32 @Port_FighterObjId(i32 noundef %60) #9, !dbg !2147
    #dbg_value(i32 %61, !2064, !DIExpression(), !2132)
  %62 = call ptr @BtlObj_Get(i32 noundef %61) #9, !dbg !2148
    #dbg_value(ptr addrspace(271) poison, !2070, !DIExpression(), !2132)
  %63 = load i32, ptr addrspace(271) %17, align 16, !dbg !2149
  %64 = sext i32 %63 to i64, !dbg !2150
  %65 = getelementptr inbounds ptr addrspace(271), ptr @__const.EftDet_FighterPass.test, i64 %64, !dbg !2150
  %66 = load ptr addrspace(271), ptr %65, align 4, !dbg !2150
  %67 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2151
  %p32fix.14 = addrspacecast ptr addrspace(271) %66 to ptr
  %68 = call i32 %p32fix.14(ptr noundef %62, ptr noundef %67) #9, !dbg !2152
  %69 = icmp eq i32 %68, 0, !dbg !2153
  br i1 %69, label %70, label %95, !dbg !2154

70:                                               ; preds = %56
    #dbg_value(i32 0, !2076, !DIExpression(), !2144)
  %71 = call i32 @BtlChar_GetCount() #9, !dbg !2155
  %72 = icmp sgt i32 %71, 0, !dbg !2156
  br i1 %72, label %73, label %95, !dbg !2157

73:                                               ; preds = %70, %91
  %74 = phi i32 [ %92, %91 ], [ 0, %70 ]
    #dbg_value(i32 %74, !2076, !DIExpression(), !2144)
  %75 = icmp eq i32 %74, %60, !dbg !2158
  br i1 %75, label %91, label %76, !dbg !2159

76:                                               ; preds = %73
  %77 = call i32 @Port_IsEnemy(i32 noundef %57, i32 noundef %74) #9, !dbg !2160
  %78 = icmp eq i32 %77, 0, !dbg !2161
  br i1 %78, label %91, label %79, !dbg !2162

79:                                               ; preds = %76
    #dbg_value(ptr addrspace(271) %17, !2077, !DIExpression(), !2163)
  %80 = call i32 @Port_FighterObjId(i32 noundef %74) #9, !dbg !2164
  %81 = call ptr @BtlObj_Get(i32 noundef %80) #9, !dbg !2165
    #dbg_value(ptr %81, !2085, !DIExpression(), !2163)
  %82 = load i32, ptr addrspace(271) %17, align 16, !dbg !2166
  %83 = sext i32 %82 to i64, !dbg !2167
  %84 = getelementptr inbounds ptr addrspace(271), ptr @__const.EftDet_FighterPass.test, i64 %83, !dbg !2167
  %85 = load ptr addrspace(271), ptr %84, align 4, !dbg !2167
  %p32fix.15 = addrspacecast ptr addrspace(271) %85 to ptr
  %86 = call i32 %p32fix.15(ptr noundef %81, ptr noundef %67) #9, !dbg !2168
  %87 = icmp eq i32 %86, 0, !dbg !2169
  br i1 %87, label %91, label %88, !dbg !2170

88:                                               ; preds = %79
  %89 = call i32 @Port_FighterObjId(i32 noundef %74) #9, !dbg !2171
    #dbg_value(i32 %89, !2064, !DIExpression(), !2132)
  %90 = call ptr @BtlObj_Get(i32 noundef %89) #9, !dbg !2173
    #dbg_value(ptr addrspace(271) poison, !2070, !DIExpression(), !2132)
  br label %95, !dbg !2174

91:                                               ; preds = %73, %76, %79
  %92 = add nuw nsw i32 %74, 1, !dbg !2175
    #dbg_value(i32 %92, !2076, !DIExpression(), !2144)
  %93 = call i32 @BtlChar_GetCount() #9, !dbg !2155
  %94 = icmp slt i32 %92, %93, !dbg !2176
  br i1 %94, label %73, label %95, !dbg !2177, !llvm.loop !2178

95:                                               ; preds = %91, %70, %88, %56
  %96 = phi ptr [ %62, %56 ], [ %90, %88 ], [ %62, %70 ], [ %62, %91 ]
  %97 = phi i32 [ %61, %56 ], [ %89, %88 ], [ %61, %70 ], [ %61, %91 ], !dbg !2144
    #dbg_value(i32 %97, !2064, !DIExpression(), !2132)
    #dbg_value(ptr addrspace(271) poison, !2070, !DIExpression(), !2132)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !2181
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !2181
  %100 = icmp eq i32 %99, 1, !dbg !2183
  br i1 %100, label %101, label %236, !dbg !2184

101:                                              ; preds = %95
  %102 = load i32, ptr addrspace(271) %17, align 16, !dbg !2185
  %103 = sext i32 %102 to i64, !dbg !2188
  %104 = getelementptr inbounds ptr addrspace(271), ptr @__const.EftDet_FighterPass.test, i64 %103, !dbg !2188
  %105 = load ptr addrspace(271), ptr %104, align 4, !dbg !2188
  %106 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !2188
    #dbg_value(ptr %40, !2189, !DIExpression(), !2212)
    #dbg_value(i32 %97, !2195, !DIExpression(), !2212)
    #dbg_value(ptr %106, !2196, !DIExpression(), !2212)
    #dbg_value(i32 %14, !2197, !DIExpression(), !2212)
  %107 = load i32, ptr %40, align 16, !dbg !2214
    #dbg_value(i32 %107, !2198, !DIExpression(), !2212)
  %108 = getelementptr inbounds nuw i8, ptr %40, i64 96, !dbg !2215
  %109 = load ptr addrspace(271), ptr %108, align 16, !dbg !2215
    #dbg_value(ptr poison, !2216, !DIExpression(), !2222)
    #dbg_value(i32 0, !2221, !DIExpression(), !2222)
  br label %110, !dbg !2224

110:                                              ; preds = %142, %101
  %111 = phi i64 [ 0, %101 ], [ %143, %142 ]
    #dbg_value(i64 %111, !2221, !DIExpression(), !2222)
  %112 = getelementptr inbounds nuw %struct.anon.0, ptr @sPortShotMemo, i64 %111, !dbg !2225
  %113 = load ptr addrspace(271), ptr %112, align 16, !dbg !2229
  %114 = icmp eq ptr addrspace(271) %113, %109, !dbg !2230
  br i1 %114, label %115, label %127, !dbg !2231

115:                                              ; preds = %137, %132, %127, %110
  %116 = phi i64 [ %111, %110 ], [ %128, %127 ], [ %133, %132 ], [ %138, %137 ]
  %117 = phi ptr [ %112, %110 ], [ %129, %127 ], [ %134, %132 ], [ %139, %137 ], !dbg !2225
  %118 = trunc nuw nsw i64 %116 to i32, !dbg !2232
  %119 = load i32, ptr @sPortShotPass, align 4, !dbg !2232
  %120 = getelementptr inbounds nuw i8, ptr %117, i64 72, !dbg !2235
  %121 = load i32, ptr %120, align 4, !dbg !2235
  %122 = sub i32 %119, %121, !dbg !2236
  %123 = icmp ugt i32 %122, 30, !dbg !2237
  br i1 %123, label %124, label %126, !dbg !2238

124:                                              ; preds = %115
  %125 = getelementptr inbounds nuw i8, ptr %117, i64 4, !dbg !2239
  store i32 0, ptr %125, align 4, !dbg !2241
  br label %126, !dbg !2242

126:                                              ; preds = %124, %115
  store i32 %119, ptr %120, align 4, !dbg !2243
  br label %154, !dbg !2244

127:                                              ; preds = %110
  %128 = or disjoint i64 %111, 1, !dbg !2245
    #dbg_value(i64 %128, !2221, !DIExpression(), !2222)
  %129 = getelementptr inbounds nuw %struct.anon.0, ptr @sPortShotMemo, i64 %128, !dbg !2225
  %130 = load ptr addrspace(271), ptr %129, align 4, !dbg !2229
  %131 = icmp eq ptr addrspace(271) %130, %109, !dbg !2246
  br i1 %131, label %115, label %132, !dbg !2247

132:                                              ; preds = %127
  %133 = or disjoint i64 %111, 2, !dbg !2248
    #dbg_value(i64 %133, !2221, !DIExpression(), !2222)
  %134 = getelementptr inbounds nuw %struct.anon.0, ptr @sPortShotMemo, i64 %133, !dbg !2225
  %135 = load ptr addrspace(271), ptr %134, align 8, !dbg !2229
  %136 = icmp eq ptr addrspace(271) %135, %109, !dbg !2249
  br i1 %136, label %115, label %137, !dbg !2250

137:                                              ; preds = %132
  %138 = or disjoint i64 %111, 3, !dbg !2251
    #dbg_value(i64 %138, !2221, !DIExpression(), !2222)
  %139 = getelementptr inbounds nuw %struct.anon.0, ptr @sPortShotMemo, i64 %138, !dbg !2225
  %140 = load ptr addrspace(271), ptr %139, align 4, !dbg !2229
  %141 = icmp eq ptr addrspace(271) %140, %109, !dbg !2252
  br i1 %141, label %115, label %142, !dbg !2253

142:                                              ; preds = %137
  %143 = add nuw nsw i64 %111, 4, !dbg !2254
    #dbg_value(i64 %143, !2221, !DIExpression(), !2222)
  %144 = icmp eq i64 %143, 32, !dbg !2255
  br i1 %144, label %145, label %110, !dbg !2256, !llvm.loop !2257

145:                                              ; preds = %142
  %146 = load i32, ptr @sPortShotNext, align 4, !dbg !2260
  %147 = add i32 %146, 1, !dbg !2261
  store i32 %147, ptr @sPortShotNext, align 4, !dbg !2262
  %148 = and i32 %146, 31, !dbg !2263
    #dbg_value(i32 %148, !2221, !DIExpression(), !2222)
  %149 = zext nneg i32 %148 to i64, !dbg !2264
  %150 = getelementptr inbounds nuw %struct.anon.0, ptr @sPortShotMemo, i64 %149, !dbg !2264
  %151 = call ptr @memset(ptr noundef nonnull %150, i32 noundef 0, i32 noundef 76) #9, !dbg !2265
  store ptr addrspace(271) %109, ptr %150, align 4, !dbg !2266
  %152 = load i32, ptr @sPortShotPass, align 4, !dbg !2267
  %153 = getelementptr inbounds nuw i8, ptr %150, i64 72, !dbg !2268
  store i32 %152, ptr %153, align 4, !dbg !2269
  br label %154, !dbg !2270

154:                                              ; preds = %145, %126
  %155 = phi i32 [ %118, %126 ], [ %148, %145 ], !dbg !2222
    #dbg_value(i32 %155, !2200, !DIExpression(), !2212)
  %156 = call i32 @EftHit_IsMultiHit(ptr noundef nonnull %40) #9, !dbg !2271
    #dbg_value(i32 %156, !2201, !DIExpression(), !2212)
  %157 = call i32 @EftHit_GetDefUnkB(ptr noundef nonnull %40) #9, !dbg !2272
  %158 = icmp sgt i32 %157, 0, !dbg !2273
  br i1 %158, label %159, label %161, !dbg !2274

159:                                              ; preds = %154
  %160 = call i32 @EftHit_GetDefUnkB(ptr noundef nonnull %40) #9, !dbg !2275
  br label %161, !dbg !2272

161:                                              ; preds = %159, %154
  %162 = phi i32 [ %160, %159 ], [ 8, %154 ], !dbg !2276
    #dbg_value(i32 %162, !2202, !DIExpression(), !2212)
    #dbg_value(i32 0, !2199, !DIExpression(), !2212)
  %163 = call i32 @BtlChar_GetCount() #9, !dbg !2277
  %164 = icmp sgt i32 %163, 0, !dbg !2278
  br i1 %164, label %165, label %236, !dbg !2279

165:                                              ; preds = %161
  %166 = getelementptr inbounds nuw i8, ptr %40, i64 112
  %167 = getelementptr inbounds nuw i8, ptr %40, i64 312
  %168 = getelementptr inbounds nuw i8, ptr %40, i64 304
  %169 = getelementptr inbounds nuw i8, ptr %40, i64 308
  %170 = sext i32 %155 to i64
  %171 = getelementptr inbounds %struct.anon.0, ptr @sPortShotMemo, i64 %170
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 4
  %173 = icmp eq i32 %156, 0
  %174 = getelementptr inbounds nuw i8, ptr %171, i64 8
  %175 = getelementptr inbounds nuw i8, ptr %40, i64 160
  br label %176, !dbg !2279

176:                                              ; preds = %226, %165
  %177 = phi i64 [ 0, %165 ], [ %227, %226 ]
    #dbg_value(i64 %177, !2199, !DIExpression(), !2212)
  %178 = trunc nuw nsw i64 %177 to i32, !dbg !2280
  %179 = call i32 @Port_FighterObjId(i32 noundef %178) #9, !dbg !2280
    #dbg_value(i32 %179, !2203, !DIExpression(), !2281)
  %180 = icmp eq i32 %179, %97, !dbg !2282
  br i1 %180, label %226, label %181, !dbg !2283

181:                                              ; preds = %176
  %182 = call i32 @Port_IsEnemy(i32 noundef %107, i32 noundef %178) #9, !dbg !2284
  %183 = icmp eq i32 %182, 0, !dbg !2285
  br i1 %183, label %226, label %184, !dbg !2286

184:                                              ; preds = %181
    #dbg_value(ptr %166, !2206, !DIExpression(), !2287)
  %185 = call ptr @BtlObj_Get(i32 noundef %179) #9, !dbg !2288
    #dbg_value(ptr %185, !2209, !DIExpression(), !2287)
  %186 = call i32 %106(ptr noundef %185, ptr noundef nonnull %166) #9, !dbg !2289
  %187 = icmp eq i32 %186, 0, !dbg !2290
  br i1 %187, label %226, label %188, !dbg !2291

188:                                              ; preds = %184
  %189 = load i32, ptr %167, align 8, !dbg !2292
  %190 = and i32 %189, 1, !dbg !2294
  %191 = icmp eq i32 %190, 0, !dbg !2295
  br i1 %191, label %196, label %192, !dbg !2296

192:                                              ; preds = %188
  %193 = load float, ptr %168, align 16, !dbg !2297
  %194 = load float, ptr %169, align 4, !dbg !2298
  %195 = fcmp ult float %193, %194, !dbg !2299
  br i1 %195, label %196, label %226, !dbg !2300

196:                                              ; preds = %192, %188
  %197 = load i32, ptr %172, align 4, !dbg !2301
  %198 = shl nuw nsw i32 1, %178, !dbg !2303
  %199 = and i32 %197, %198, !dbg !2304
  %200 = icmp eq i32 %199, 0, !dbg !2305
  br i1 %200, label %201, label %203, !dbg !2306

201:                                              ; preds = %196
  %202 = load i32, ptr @sPortShotPass, align 4, !dbg !2307
  br label %210, !dbg !2306

203:                                              ; preds = %196
  br i1 %173, label %226, label %204, !dbg !2308

204:                                              ; preds = %203
  %205 = load i32, ptr @sPortShotPass, align 4, !dbg !2309
  %206 = getelementptr inbounds nuw i32, ptr %174, i64 %177, !dbg !2310
  %207 = load i32, ptr %206, align 4, !dbg !2310
  %208 = sub i32 %205, %207, !dbg !2311
  %209 = icmp ult i32 %208, %162, !dbg !2312
  br i1 %209, label %226, label %210, !dbg !2313

210:                                              ; preds = %204, %201
  %211 = phi i32 [ %202, %201 ], [ %205, %204 ], !dbg !2307
  %212 = or i32 %197, %198, !dbg !2314
  store i32 %212, ptr %172, align 4, !dbg !2315
  %213 = getelementptr inbounds nuw i32, ptr %174, i64 %177, !dbg !2316
  store i32 %211, ptr %213, align 4, !dbg !2317
  call void @Port_BeamLog(i32 noundef %107, i32 noundef %179, i32 noundef %97) #9, !dbg !2318
  call void @Port_TargetHit(i32 noundef %107, i32 noundef %179) #9, !dbg !2320
  %214 = call i32 @BtlColl_TryDodge(i32 noundef %179, ptr noundef nonnull %40) #9, !dbg !2321
  %215 = icmp eq i32 %214, 0, !dbg !2323
  br i1 %215, label %216, label %226, !dbg !2324

216:                                              ; preds = %210
  %217 = load ptr addrspace(271), ptr %108, align 16, !dbg !2325
  %218 = addrspacecast ptr addrspace(271) %217 to ptr, !dbg !2326
  %219 = call i32 @Port_BigBeamTry(ptr noundef %218, i32 noundef %179, ptr noundef nonnull %40, ptr noundef nonnull %175) #9, !dbg !2327
    #dbg_value(i32 %219, !2210, !DIExpression(), !2328)
  %220 = icmp eq i32 %219, 0, !dbg !2329
  br i1 %220, label %221, label %233, !dbg !2331

221:                                              ; preds = %216
  %222 = call i32 @BtlColl_TryGuard(i32 noundef %179, ptr noundef nonnull %40) #9, !dbg !2332
  %223 = icmp eq i32 %222, 0, !dbg !2334
  br i1 %223, label %224, label %226, !dbg !2335

224:                                              ; preds = %221
  %225 = call i32 @BtlColl_Hit(i32 noundef %179, ptr noundef nonnull %40) #9, !dbg !2336
  br label %226, !dbg !2338

226:                                              ; preds = %224, %221, %210, %204, %203, %192, %184, %181, %176
  %227 = add nuw nsw i64 %177, 1, !dbg !2339
    #dbg_value(i64 %227, !2199, !DIExpression(), !2212)
  %228 = call i32 @BtlChar_GetCount() #9, !dbg !2277
  %229 = sext i32 %228 to i64, !dbg !2340
  %230 = icmp slt i64 %227, %229, !dbg !2340
  %231 = icmp samesign ult i64 %177, 15, !dbg !2341
  %232 = select i1 %230, i1 %231, i1 false, !dbg !2341
  br i1 %232, label %176, label %236, !dbg !2342, !llvm.loop !2343

233:                                              ; preds = %216
  %234 = icmp eq i32 %219, 1, !dbg !2346
  %235 = select i1 %234, i32 64, i32 128, !dbg !2348
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !2349
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %1, ptr noundef nonnull align 16 dereferenceable(16) %175, i64 16, i1 false), !dbg !2349
  call void @EftHit_SetTaskFlag(i32 noundef %14, i32 noundef %235, ptr dead_on_return noundef nonnull %1) #9, !dbg !2349
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !2349
  br label %295, !dbg !2350

236:                                              ; preds = %226, %161, %95, %52, %43
  %237 = phi ptr [ %49, %43 ], [ %49, %52 ], [ %96, %95 ], [ %96, %161 ], [ %96, %226 ]
  %238 = phi i32 [ %45, %43 ], [ %45, %52 ], [ %97, %95 ], [ %97, %161 ], [ %97, %226 ], !dbg !2132
    #dbg_value(i32 %238, !2064, !DIExpression(), !2132)
    #dbg_value(ptr addrspace(271) poison, !2070, !DIExpression(), !2132)
  %239 = load i32, ptr addrspace(271) %17, align 16, !dbg !2351
  %240 = sext i32 %239 to i64, !dbg !2352
  %241 = getelementptr inbounds ptr addrspace(271), ptr @__const.EftDet_FighterPass.test, i64 %240, !dbg !2352
  %242 = load ptr addrspace(271), ptr %241, align 4, !dbg !2352
  %243 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2353
  %p32fix.16 = addrspacecast ptr addrspace(271) %242 to ptr
  %244 = call i32 %p32fix.16(ptr noundef %237, ptr noundef %243) #9, !dbg !2354
  %245 = icmp eq i32 %244, 0, !dbg !2355
  br i1 %245, label %295, label %246, !dbg !2356

246:                                              ; preds = %236
    #dbg_value(i32 0, !2069, !DIExpression(), !2132)
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 312, !dbg !2357
  %248 = load i32, ptr addrspace(271) %247, align 8, !dbg !2357
  %249 = and i32 %248, 1, !dbg !2359
  %250 = icmp eq i32 %249, 0, !dbg !2360
  br i1 %250, label %257, label %251, !dbg !2361

251:                                              ; preds = %246
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 304, !dbg !2362
  %253 = load float, ptr addrspace(271) %252, align 16, !dbg !2362
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 308, !dbg !2363
  %255 = load float, ptr addrspace(271) %254, align 4, !dbg !2363
  %256 = fcmp olt float %253, %255, !dbg !2364
  br i1 %256, label %257, label %295, !dbg !2365

257:                                              ; preds = %251, %246
    #dbg_value(i32 poison, !2069, !DIExpression(), !2132)
  %258 = or i32 %248, 2, !dbg !2366
  store i32 %258, ptr addrspace(271) %247, align 8, !dbg !2367
  call void @EftHit_MarkLastHit(ptr noundef %40) #9, !dbg !2368
  %259 = call i32 @Port_FighterObjId(i32 noundef 2) #9, !dbg !2369
  %260 = icmp sgt i32 %259, -1, !dbg !2372
  br i1 %260, label %261, label %263, !dbg !2373

261:                                              ; preds = %257
  %262 = load i32, ptr addrspace(271) %15, align 16, !dbg !2374
  call void @Port_TargetHit(i32 noundef %262, i32 noundef %238) #9, !dbg !2376
  br label %263, !dbg !2377

263:                                              ; preds = %261, %257
  %264 = call i32 @BtlColl_TryDodge(i32 noundef %238, ptr noundef %40) #9, !dbg !2378
  %265 = icmp eq i32 %264, 0, !dbg !2380
  br i1 %265, label %266, label %295, !dbg !2381

266:                                              ; preds = %263
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 96, !dbg !2382
  %268 = load ptr addrspace(271), ptr addrspace(271) %267, align 16, !dbg !2382
  %269 = addrspacecast ptr addrspace(271) %268 to ptr, !dbg !2383
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 160, !dbg !2384
  %271 = addrspacecast ptr addrspace(271) %270 to ptr, !dbg !2385
  %272 = call i32 @Port_BigBeamTry(ptr noundef %269, i32 noundef %238, ptr noundef %40, ptr noundef %271) #9, !dbg !2386
    #dbg_value(i32 %272, !2086, !DIExpression(), !2387)
  %273 = icmp eq i32 %272, 0, !dbg !2388
  br i1 %273, label %277, label %274, !dbg !2390

274:                                              ; preds = %266
  %275 = icmp eq i32 %272, 1, !dbg !2391
  %276 = select i1 %275, i32 64, i32 128, !dbg !2393
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !2394
  %p32fix.17 = addrspacecast ptr addrspace(271) %270 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.17, i64 16, i1 false), !dbg !2394
  call void @EftHit_SetTaskFlag(i32 noundef %14, i32 noundef %276, ptr dead_on_return noundef nonnull %2) #9, !dbg !2394
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !2394
  br label %295

277:                                              ; preds = %266
  %278 = call i32 @BtlColl_TryDeflect(i32 noundef %238, ptr noundef %40) #9, !dbg !2395
  %279 = icmp eq i32 %278, 0, !dbg !2397
  br i1 %279, label %281, label %280, !dbg !2398

280:                                              ; preds = %277
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !2399
  %p32fix.18 = addrspacecast ptr addrspace(271) %270 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.18, i64 16, i1 false), !dbg !2399
  call void @EftHit_SetTaskFlag(i32 noundef %14, i32 noundef 64, ptr dead_on_return noundef nonnull %3) #9, !dbg !2399
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !2399
  br label %295, !dbg !2401

281:                                              ; preds = %277
  %282 = call i32 @BtlColl_TryReflect(i32 noundef %238, ptr noundef %40) #9, !dbg !2402
  %283 = icmp eq i32 %282, 0, !dbg !2404
  br i1 %283, label %285, label %284, !dbg !2405

284:                                              ; preds = %281
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !2406
  %p32fix.19 = addrspacecast ptr addrspace(271) %270 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.19, i64 16, i1 false), !dbg !2406
  call void @EftHit_SetTaskFlag(i32 noundef %14, i32 noundef 128, ptr dead_on_return noundef nonnull %4) #9, !dbg !2406
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !2406
  br label %295, !dbg !2408

285:                                              ; preds = %281
  %286 = call i32 @BtlColl_TryAbsorb(i32 noundef %238, ptr noundef %40) #9, !dbg !2409
  %287 = icmp eq i32 %286, 0, !dbg !2411
  br i1 %287, label %289, label %288, !dbg !2412

288:                                              ; preds = %285
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !2413
  %p32fix.20 = addrspacecast ptr addrspace(271) %270 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.20, i64 16, i1 false), !dbg !2413
  call void @EftHit_SetTaskFlag(i32 noundef %14, i32 noundef 32, ptr dead_on_return noundef nonnull %5) #9, !dbg !2413
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !2413
  br label %295, !dbg !2415

289:                                              ; preds = %285
  %290 = call i32 @EftHit_IsMultiHit(ptr noundef %40) #9, !dbg !2416
  %291 = icmp eq i32 %290, 0, !dbg !2418
  br i1 %291, label %294, label %292, !dbg !2419

292:                                              ; preds = %289
  %293 = call i32 @EftDet_HitFighterMulti(ptr noundef %40, i32 noundef %238, i32 noundef %14) #10, !dbg !2420
  br label %295, !dbg !2422

294:                                              ; preds = %289
  call void @EftDet_HitFighter(ptr noundef %40, i32 noundef %238, i32 noundef %14) #10, !dbg !2423
  br label %295

295:                                              ; preds = %233, %274, %263, %251, %284, %292, %294, %288, %280, %236, %39, %13
  %296 = add nuw nsw i32 %14, 1, !dbg !2425
    #dbg_value(i32 %296, !2063, !DIExpression(), !2094)
  %297 = load i32, ptr addrspace(271) %10, align 16, !dbg !2098
  %298 = icmp slt i32 %296, %297, !dbg !2426
  br i1 %298, label %13, label %299, !dbg !2427, !llvm.loop !2428

299:                                              ; preds = %295, %0
  ret void, !dbg !2431
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftDet_SpheresVsFighter(ptr noundef %0, ptr noundef %1) #0 !dbg !2432 {
  %3 = alloca float, align 4, !DIAssignID !2442
    #dbg_assign(i1 poison, !2436, !DIExpression(), !2442, ptr %3, !DIExpression(), !2443)
    #dbg_value(ptr %0, !2434, !DIExpression(), !2443)
    #dbg_value(ptr %1, !2435, !DIExpression(), !2443)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !2444
    #dbg_value(ptr addrspace(271) poison, !2437, !DIExpression(), !2443)
    #dbg_value(i32 0, !2438, !DIExpression(), !2443)
    #dbg_value(float 1.000000e+00, !2439, !DIExpression(), !2443)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2445
  %5 = load ptr addrspace(271), ptr %4, align 16, !dbg !2446
    #dbg_value(ptr addrspace(271) %5, !2440, !DIExpression(), !2443)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !2447
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4056, !dbg !2449
  %8 = tail call i32 @ColBox_Overlaps(ptr noundef nonnull %6, ptr noundef nonnull %7) #9, !dbg !2450
  %9 = icmp eq i32 %8, 0, !dbg !2451
  br i1 %9, label %90, label %10, !dbg !2452

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3920, !dbg !2453
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !2454
    #dbg_value(ptr addrspace(271) %12, !2437, !DIExpression(), !2443)
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2455
    #dbg_value(ptr addrspace(271) %13, !2441, !DIExpression(), !2443)
  %14 = addrspacecast ptr addrspace(271) %5 to ptr
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 160
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 164
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 36
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 168
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 44
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 176
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 180
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 52
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 184
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 56
  br label %31, !dbg !2456

31:                                               ; preds = %77, %10
  %32 = phi i32 [ 0, %10 ], [ %78, %77 ], !dbg !2457
  %33 = phi float [ 1.000000e+00, %10 ], [ %79, %77 ], !dbg !2458
  %34 = phi ptr addrspace(271) [ %13, %10 ], [ %83, %77 ], !dbg !2459
    #dbg_value(ptr addrspace(271) %34, !2441, !DIExpression(), !2443)
    #dbg_value(float %33, !2439, !DIExpression(), !2443)
    #dbg_value(i32 %32, !2438, !DIExpression(), !2443)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 32, !dbg !2460
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !2464
  %37 = call i32 @ColSphere_SweepSphere(ptr noundef %14, ptr noundef %36, ptr noundef nonnull %15, ptr noundef nonnull @D_002EC2C0, ptr noundef nonnull %3) #9, !dbg !2465
  %38 = icmp eq i32 %37, 0, !dbg !2466
  br i1 %38, label %77, label %39, !dbg !2467

39:                                               ; preds = %31
  %40 = load float, ptr %3, align 4, !dbg !2468
  %41 = fcmp ole float %40, 0x3EB0C6F7A0000000, !dbg !2471
  %42 = fcmp oge float %40, 1.000000e+00
  %43 = or i1 %41, %42, !dbg !2472
  br i1 %43, label %44, label %49, !dbg !2472

44:                                               ; preds = %39
  %45 = call i32 @ColSphere_TestSphere(ptr noundef %14, ptr noundef %36) #9, !dbg !2473
  %46 = icmp eq i32 %45, 0, !dbg !2476
  br i1 %46, label %77, label %47, !dbg !2477

47:                                               ; preds = %44
  call void @Vec4_Copy(ptr noundef nonnull %16, ptr noundef %14) #9, !dbg !2478
  call void @Vec4_Copy(ptr noundef nonnull %26, ptr noundef %14) #9, !dbg !2480
  %48 = add nsw i32 %32, 1, !dbg !2481
    #dbg_value(i32 %48, !2438, !DIExpression(), !2443)
  br label %84, !dbg !2482

49:                                               ; preds = %39
  %50 = fcmp olt float %40, %33, !dbg !2483
  br i1 %50, label %51, label %77, !dbg !2485

51:                                               ; preds = %49
  %52 = add nsw i32 %32, 1, !dbg !2486
    #dbg_value(i32 %52, !2438, !DIExpression(), !2443)
  %53 = load float, ptr addrspace(271) %5, align 16, !dbg !2488
  %54 = load float, ptr %15, align 16, !dbg !2489
  %55 = fmul float %40, %54, !dbg !2490
  %56 = fadd float %53, %55, !dbg !2491
  store float %56, ptr %16, align 16, !dbg !2492
  %57 = load float, ptr addrspace(271) %17, align 4, !dbg !2493
  %58 = load float, ptr %18, align 4, !dbg !2494
  %59 = fmul float %40, %58, !dbg !2495
  %60 = fadd float %57, %59, !dbg !2496
  store float %60, ptr %19, align 4, !dbg !2497
  %61 = load float, ptr addrspace(271) %20, align 8, !dbg !2498
  %62 = load float, ptr %21, align 8, !dbg !2499
  %63 = fmul float %40, %62, !dbg !2500
  %64 = fadd float %61, %63, !dbg !2501
  store float %64, ptr %22, align 8, !dbg !2502
  store float 1.000000e+00, ptr %23, align 4, !dbg !2503
  %65 = load float, ptr addrspace(271) %24, align 16, !dbg !2504
  %66 = load float, ptr %25, align 16, !dbg !2505
  %67 = fmul float %65, %66, !dbg !2506
  %68 = fadd float %56, %67, !dbg !2507
  store float %68, ptr %26, align 16, !dbg !2508
  %69 = load float, ptr addrspace(271) %24, align 16, !dbg !2509
  %70 = load float, ptr %27, align 4, !dbg !2510
  %71 = fmul float %69, %70, !dbg !2511
  %72 = fadd float %60, %71, !dbg !2512
  store float %72, ptr %28, align 4, !dbg !2513
  %73 = load float, ptr addrspace(271) %24, align 16, !dbg !2514
  %74 = load float, ptr %29, align 8, !dbg !2515
  %75 = fmul float %73, %74, !dbg !2516
  %76 = fadd float %64, %75, !dbg !2517
  store float %76, ptr %30, align 8, !dbg !2518
    #dbg_value(float %40, !2439, !DIExpression(), !2443)
  br label %77, !dbg !2519

77:                                               ; preds = %44, %51, %49, %31
  %78 = phi i32 [ %32, %44 ], [ %52, %51 ], [ %32, %49 ], [ %32, %31 ], !dbg !2443
  %79 = phi float [ %33, %44 ], [ %40, %51 ], [ %33, %49 ], [ %33, %31 ], !dbg !2443
    #dbg_value(float %79, !2439, !DIExpression(), !2443)
    #dbg_value(i32 %78, !2438, !DIExpression(), !2443)
  %80 = load i32, ptr addrspace(271) %34, align 4, !dbg !2520
  %81 = and i32 %80, 1, !dbg !2522
  %82 = icmp eq i32 %81, 0, !dbg !2523
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 464, !dbg !2524
    #dbg_value(ptr addrspace(271) %83, !2441, !DIExpression(), !2443)
  br i1 %82, label %31, label %84, !dbg !2525, !llvm.loop !2526

84:                                               ; preds = %77, %47
  %85 = phi i32 [ %48, %47 ], [ %78, %77 ], !dbg !2443
    #dbg_value(i32 %85, !2438, !DIExpression(), !2443)
  %86 = icmp eq i32 %85, 0, !dbg !2529
  br i1 %86, label %90, label %87, !dbg !2531

87:                                               ; preds = %84
  %88 = call float @Vec3_Dist(ptr noundef %14, ptr noundef nonnull %16) #9, !dbg !2532
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 192, !dbg !2534
  store float %88, ptr %89, align 16, !dbg !2535
  br label %90, !dbg !2536

90:                                               ; preds = %84, %2, %87
  %91 = phi i32 [ 1, %87 ], [ 0, %2 ], [ 0, %84 ], !dbg !2443
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !2537
  ret i32 %91, !dbg !2538
}

; Function Attrs: noimplicitfloat
declare !dbg !2539 dso_local i32 @ColSphere_SweepSphere(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2540 dso_local i32 @ColSphere_TestSphere(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2543 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2544 dso_local float @Vec3_Dist(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftDet_CapsuleVsFighter(ptr noundef %0, ptr noundef %1) #0 !dbg !2547 {
  %3 = alloca %struct.EftDetSphere, align 16, !DIAssignID !2558
    #dbg_assign(i1 poison, !2551, !DIExpression(), !2558, ptr %3, !DIExpression(), !2559)
  %4 = alloca float, align 4, !DIAssignID !2560
    #dbg_assign(i1 poison, !2552, !DIExpression(), !2560, ptr %4, !DIExpression(), !2559)
    #dbg_value(ptr %0, !2549, !DIExpression(), !2559)
    #dbg_value(ptr %1, !2550, !DIExpression(), !2559)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !2561
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !2562
    #dbg_value(ptr addrspace(271) poison, !2553, !DIExpression(), !2559)
    #dbg_value(i32 0, !2554, !DIExpression(), !2559)
    #dbg_value(float 1.000000e+00, !2555, !DIExpression(), !2559)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2563
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2564
    #dbg_value(ptr addrspace(271) %6, !2556, !DIExpression(), !2559)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !2565
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4056, !dbg !2567
  %9 = tail call i32 @ColBox_Overlaps(ptr noundef nonnull %7, ptr noundef nonnull %8) #9, !dbg !2568
  %10 = icmp eq i32 %9, 0, !dbg !2569
  br i1 %10, label %92, label %11, !dbg !2570

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3920, !dbg !2571
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !2572
    #dbg_value(ptr addrspace(271) %13, !2553, !DIExpression(), !2559)
  %14 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2573
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !2574
  %16 = load float, ptr addrspace(271) %15, align 16, !dbg !2574
  call void @ColSphere_Set(ptr noundef nonnull %3, ptr noundef %14, float noundef %16) #9, !dbg !2575
  %17 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2576
    #dbg_value(ptr addrspace(271) %17, !2557, !DIExpression(), !2559)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 160
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 164
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 36
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 168
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 44
  %27 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 176
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 180
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 52
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 184
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 56
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 60
  br label %35, !dbg !2577

35:                                               ; preds = %79, %11
  %36 = phi i32 [ 0, %11 ], [ %80, %79 ], !dbg !2578
  %37 = phi float [ 1.000000e+00, %11 ], [ %81, %79 ], !dbg !2579
  %38 = phi ptr addrspace(271) [ %17, %11 ], [ %85, %79 ], !dbg !2580
    #dbg_value(ptr addrspace(271) %38, !2557, !DIExpression(), !2559)
    #dbg_value(float %37, !2555, !DIExpression(), !2559)
    #dbg_value(i32 %36, !2554, !DIExpression(), !2559)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 32, !dbg !2581
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !2585
  %41 = call i32 @ColSphere_SweepSphere(ptr noundef nonnull %3, ptr noundef %40, ptr noundef nonnull %18, ptr noundef nonnull @D_002EC2C0, ptr noundef nonnull %4) #9, !dbg !2586
  %42 = icmp eq i32 %41, 0, !dbg !2587
  br i1 %42, label %79, label %43, !dbg !2588

43:                                               ; preds = %35
  %44 = load float, ptr %4, align 4, !dbg !2589
  %45 = fcmp ole float %44, 0x3EB0C6F7A0000000, !dbg !2592
  %46 = fcmp oge float %44, 1.000000e+00
  %47 = or i1 %45, %46, !dbg !2593
  br i1 %47, label %48, label %53, !dbg !2593

48:                                               ; preds = %43
  %49 = call i32 @ColSphere_TestSphere(ptr noundef nonnull %3, ptr noundef %40) #9, !dbg !2594
  %50 = icmp eq i32 %49, 0, !dbg !2597
  br i1 %50, label %79, label %51, !dbg !2598

51:                                               ; preds = %48
  %52 = add nsw i32 %36, 1, !dbg !2599
    #dbg_value(i32 %52, !2554, !DIExpression(), !2559)
  call void @Vec4_Copy(ptr noundef nonnull %19, ptr noundef nonnull %3) #9, !dbg !2601
  call void @Vec4_Copy(ptr noundef nonnull %29, ptr noundef nonnull %3) #9, !dbg !2602
  br label %86, !dbg !2603

53:                                               ; preds = %43
  %54 = fcmp olt float %44, %37, !dbg !2604
  br i1 %54, label %55, label %79, !dbg !2606

55:                                               ; preds = %53
  %56 = add nsw i32 %36, 1, !dbg !2607
    #dbg_value(i32 %56, !2554, !DIExpression(), !2559)
  %57 = load float, ptr %3, align 16, !dbg !2609
  %58 = load float, ptr %18, align 16, !dbg !2610
  %59 = fmul float %44, %58, !dbg !2611
  %60 = fadd float %57, %59, !dbg !2612
  store float %60, ptr %19, align 16, !dbg !2613
  %61 = load float, ptr %20, align 4, !dbg !2614
  %62 = load float, ptr %21, align 4, !dbg !2615
  %63 = fmul float %44, %62, !dbg !2616
  %64 = fadd float %61, %63, !dbg !2617
  store float %64, ptr %22, align 4, !dbg !2618
  %65 = load float, ptr %23, align 8, !dbg !2619
  %66 = load float, ptr %24, align 8, !dbg !2620
  %67 = fmul float %44, %66, !dbg !2621
  %68 = fadd float %65, %67, !dbg !2622
  store float %68, ptr %25, align 8, !dbg !2623
  store float 1.000000e+00, ptr %26, align 4, !dbg !2624
  %69 = load float, ptr %27, align 16, !dbg !2625
  %70 = load float, ptr %28, align 16, !dbg !2626
  %71 = fmul float %69, %70, !dbg !2627
  %72 = fadd float %60, %71, !dbg !2628
  store float %72, ptr %29, align 16, !dbg !2629
  %73 = load float, ptr %30, align 4, !dbg !2630
  %74 = fmul float %69, %73, !dbg !2631
  %75 = fadd float %64, %74, !dbg !2632
  store float %75, ptr %31, align 4, !dbg !2633
  %76 = load float, ptr %32, align 8, !dbg !2634
  %77 = fmul float %69, %76, !dbg !2635
  %78 = fadd float %68, %77, !dbg !2636
  store float %78, ptr %33, align 8, !dbg !2637
  store float 1.000000e+00, ptr %34, align 4, !dbg !2638
    #dbg_value(float %44, !2555, !DIExpression(), !2559)
  br label %79, !dbg !2639

79:                                               ; preds = %48, %55, %53, %35
  %80 = phi i32 [ %36, %48 ], [ %56, %55 ], [ %36, %53 ], [ %36, %35 ], !dbg !2559
  %81 = phi float [ %37, %48 ], [ %44, %55 ], [ %37, %53 ], [ %37, %35 ], !dbg !2559
    #dbg_value(float %81, !2555, !DIExpression(), !2559)
    #dbg_value(i32 %80, !2554, !DIExpression(), !2559)
  %82 = load i32, ptr addrspace(271) %38, align 4, !dbg !2640
  %83 = and i32 %82, 1, !dbg !2642
  %84 = icmp eq i32 %83, 0, !dbg !2643
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 464, !dbg !2644
    #dbg_value(ptr addrspace(271) %85, !2557, !DIExpression(), !2559)
  br i1 %84, label %35, label %86, !dbg !2645, !llvm.loop !2646

86:                                               ; preds = %79, %51
  %87 = phi i32 [ %52, %51 ], [ %80, %79 ], !dbg !2559
    #dbg_value(i32 %87, !2554, !DIExpression(), !2559)
  %88 = icmp eq i32 %87, 0, !dbg !2649
  br i1 %88, label %92, label %89, !dbg !2651

89:                                               ; preds = %86
  %90 = call float @Vec3_Dist(ptr noundef %14, ptr noundef nonnull %19) #9, !dbg !2652
  %91 = getelementptr inbounds nuw i8, ptr %1, i64 192, !dbg !2654
  store float %90, ptr %91, align 16, !dbg !2655
  br label %92, !dbg !2656

92:                                               ; preds = %86, %2, %89
  %93 = phi i32 [ 1, %89 ], [ 0, %2 ], [ 0, %86 ], !dbg !2559
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !2657
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !2657
  ret i32 %93, !dbg !2658
}

; Function Attrs: noimplicitfloat
declare !dbg !2659 dso_local void @ColSphere_Set(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @EftDet_NoneVsFighter(ptr readnone captures(none) %0, ptr readnone captures(none) %1) #4 !dbg !2662 {
    #dbg_value(ptr poison, !2664, !DIExpression(), !2666)
    #dbg_value(ptr poison, !2665, !DIExpression(), !2666)
  ret i32 0, !dbg !2667
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDet_HitFighter(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2668 {
  %4 = alloca %union.EftDetVec, align 16
  %5 = alloca %union.EftDetVec, align 16
    #dbg_value(ptr %0, !2672, !DIExpression(), !2675)
    #dbg_value(i32 %1, !2673, !DIExpression(), !2675)
    #dbg_value(i32 %2, !2674, !DIExpression(), !2675)
  %6 = tail call i32 @BtlColl_TryGuard(i32 noundef %1, ptr noundef %0) #9, !dbg !2676
  %7 = icmp eq i32 %6, 0, !dbg !2678
  br i1 %7, label %13, label %8, !dbg !2679

8:                                                ; preds = %3
  %9 = tail call i32 @EftHit_RearmImpact(ptr noundef %0) #9, !dbg !2680
  %10 = icmp eq i32 %9, 0, !dbg !2683
  br i1 %10, label %21, label %11, !dbg !2684

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !2685
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !2687
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull align 16 dereferenceable(16) %12, i64 16, i1 false), !dbg !2687
  call void @EftHit_SetTaskFlag(i32 noundef %2, i32 noundef 2, ptr dead_on_return noundef nonnull %4) #9, !dbg !2687
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !2687
  br label %21, !dbg !2688

13:                                               ; preds = %3
  %14 = tail call i32 @BtlColl_Hit(i32 noundef %1, ptr noundef %0) #9, !dbg !2689
  %15 = icmp eq i32 %14, 0, !dbg !2691
  br i1 %15, label %21, label %16, !dbg !2692

16:                                               ; preds = %13
  %17 = tail call i32 @EftHit_RearmImpact(ptr noundef %0) #9, !dbg !2693
  %18 = icmp eq i32 %17, 0, !dbg !2696
  br i1 %18, label %21, label %19, !dbg !2697

19:                                               ; preds = %16
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !2698
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !2700
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) %20, i64 16, i1 false), !dbg !2700
  call void @EftHit_SetTaskFlag(i32 noundef %2, i32 noundef 1, ptr dead_on_return noundef nonnull %5) #9, !dbg !2700
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !2700
  br label %21, !dbg !2701

21:                                               ; preds = %13, %19, %16, %8, %11
  ret void, !dbg !2702
}

; Function Attrs: noimplicitfloat
declare !dbg !2703 dso_local i32 @BtlColl_TryGuard(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2706 dso_local i32 @EftHit_RearmImpact(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2709 dso_local void @EftHit_SetTaskFlag(i32 noundef, i32 noundef, ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2712 dso_local i32 @BtlColl_Hit(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @EftDet_HitFighterMulti(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2713 {
  %4 = alloca %union.EftDetVec, align 16
  %5 = alloca %union.EftDetVec, align 16
  %6 = alloca %union.EftDetVec, align 16
  %7 = alloca %union.EftDetVec, align 16
  %8 = alloca %union.EftDetVec, align 16
  %9 = alloca %union.EftDetVec, align 16
    #dbg_value(ptr %0, !2717, !DIExpression(), !2724)
    #dbg_value(i32 %1, !2718, !DIExpression(), !2724)
    #dbg_value(i32 %2, !2719, !DIExpression(), !2724)
  tail call void @EftHit_IncCountA(ptr noundef %0) #9, !dbg !2725
  %10 = tail call i32 @EftHit_GetDefUnkB(ptr noundef %0) #9, !dbg !2726
    #dbg_value(i32 %10, !2720, !DIExpression(), !2724)
  %11 = tail call i32 @EftHit_GetMaxHits(ptr noundef %0) #9, !dbg !2727
    #dbg_value(i32 %11, !2721, !DIExpression(), !2724)
  %12 = tail call i32 @EftHit_GetCountA(ptr noundef %0) #9, !dbg !2728
    #dbg_value(i32 %12, !2722, !DIExpression(), !2724)
  %13 = tail call i32 @EftHit_GetHitCount(ptr noundef %0) #9, !dbg !2729
    #dbg_value(i32 %13, !2723, !DIExpression(), !2724)
  %14 = icmp slt i32 %11, %13, !dbg !2730
  br i1 %14, label %15, label %17, !dbg !2732

15:                                               ; preds = %3
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !2733
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !2735
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull align 16 dereferenceable(16) %16, i64 16, i1 false), !dbg !2736
  call void @EftHit_SetTaskFlag(i32 noundef %2, i32 noundef 1, ptr dead_on_return noundef nonnull %4) #9, !dbg !2735
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !2735
  br label %52, !dbg !2737

17:                                               ; preds = %3
  %18 = icmp sgt i32 %13, 0, !dbg !2738
  %19 = icmp slt i32 %12, %10
  %20 = select i1 %18, i1 %19, i1 false, !dbg !2740
  br i1 %20, label %21, label %26, !dbg !2740

21:                                               ; preds = %17
  %22 = tail call i32 @EftHit_HasDefFlag20(ptr noundef %0) #9, !dbg !2741
  %23 = icmp eq i32 %22, 0, !dbg !2744
  br i1 %23, label %24, label %52, !dbg !2745

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !2746
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !2748
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) %25, i64 16, i1 false), !dbg !2748
  call void @EftHit_SetTaskFlag(i32 noundef %2, i32 noundef 32768, ptr dead_on_return noundef nonnull %5) #9, !dbg !2748
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !2748
  br label %52, !dbg !2749

26:                                               ; preds = %17
  %27 = tail call i32 @BtlColl_TryGuard(i32 noundef %1, ptr noundef %0) #9, !dbg !2750
  %28 = icmp eq i32 %27, 0, !dbg !2752
  br i1 %28, label %39, label %29, !dbg !2753

29:                                               ; preds = %26
  tail call void @EftHit_IncHitCount(ptr noundef %0) #9, !dbg !2754
  tail call void @EftHit_SetCountA(ptr noundef %0, i32 noundef 0) #9, !dbg !2756
  %30 = tail call i32 @EftHit_HasDefFlag20(ptr noundef %0) #9, !dbg !2757
  %31 = icmp eq i32 %30, 0, !dbg !2759
  br i1 %31, label %32, label %34, !dbg !2760

32:                                               ; preds = %29
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !2761
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !2763
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %6, ptr noundef nonnull align 16 dereferenceable(16) %33, i64 16, i1 false), !dbg !2763
  call void @EftHit_SetTaskFlag(i32 noundef %2, i32 noundef 32768, ptr dead_on_return noundef nonnull %6) #9, !dbg !2763
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !2763
  br label %34, !dbg !2764

34:                                               ; preds = %32, %29
  %35 = call i32 @EftHit_RearmImpact(ptr noundef %0) #9, !dbg !2765
  %36 = icmp eq i32 %35, 0, !dbg !2767
  br i1 %36, label %52, label %37, !dbg !2768

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !2769
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !2771
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, ptr noundef nonnull align 16 dereferenceable(16) %38, i64 16, i1 false), !dbg !2771
  call void @EftHit_SetTaskFlag(i32 noundef %2, i32 noundef 2, ptr dead_on_return noundef nonnull %7) #9, !dbg !2771
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !2771
  br label %52, !dbg !2772

39:                                               ; preds = %26
  %40 = tail call i32 @BtlColl_Hit(i32 noundef %1, ptr noundef %0) #9, !dbg !2773
  %41 = icmp eq i32 %40, 0, !dbg !2775
  br i1 %41, label %52, label %42, !dbg !2776

42:                                               ; preds = %39
  tail call void @EftHit_IncHitCount(ptr noundef %0) #9, !dbg !2777
  tail call void @EftHit_SetCountA(ptr noundef %0, i32 noundef 0) #9, !dbg !2779
  %43 = tail call i32 @EftHit_HasDefFlag20(ptr noundef %0) #9, !dbg !2780
  %44 = icmp eq i32 %43, 0, !dbg !2782
  br i1 %44, label %45, label %47, !dbg !2783

45:                                               ; preds = %42
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !2784
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #8, !dbg !2786
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %8, ptr noundef nonnull align 16 dereferenceable(16) %46, i64 16, i1 false), !dbg !2786
  call void @EftHit_SetTaskFlag(i32 noundef %2, i32 noundef 32768, ptr dead_on_return noundef nonnull %8) #9, !dbg !2786
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #8, !dbg !2786
  br label %47, !dbg !2787

47:                                               ; preds = %45, %42
  %48 = call i32 @EftHit_RearmImpact(ptr noundef %0) #9, !dbg !2788
  %49 = icmp eq i32 %48, 0, !dbg !2790
  br i1 %49, label %52, label %50, !dbg !2791

50:                                               ; preds = %47
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !2792
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #8, !dbg !2794
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %9, ptr noundef nonnull align 16 dereferenceable(16) %51, i64 16, i1 false), !dbg !2794
  call void @EftHit_SetTaskFlag(i32 noundef %2, i32 noundef 1, ptr dead_on_return noundef nonnull %9) #9, !dbg !2794
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #8, !dbg !2794
  br label %52, !dbg !2795

52:                                               ; preds = %24, %21, %39, %50, %47, %34, %37, %15
  ret i32 0, !dbg !2796
}

; Function Attrs: noimplicitfloat
declare !dbg !2797 dso_local void @EftHit_IncCountA(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2800 dso_local i32 @EftHit_GetDefUnkB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2801 dso_local i32 @EftHit_GetMaxHits(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2802 dso_local i32 @EftHit_GetCountA(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2803 dso_local i32 @EftHit_GetHitCount(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2804 dso_local i32 @EftHit_HasDefFlag20(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2805 dso_local void @EftHit_IncHitCount(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2806 dso_local void @EftHit_SetCountA(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2809 dso_local void @Port_StoryShotReport(i32 noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2812 dso_local i32 @Port_StorySpiritBallPass(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2813 dso_local i32 @EftHit_CanHit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2816 dso_local i32 @Port_IsEnemy(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2817 dso_local void @EftHit_MarkLastHit(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2818 dso_local void @Port_TargetHit(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2819 dso_local i32 @BtlColl_TryDodge(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2820 dso_local i32 @Port_BigBeamTry(ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !2825 dso_local i32 @BtlColl_TryDeflect(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2826 dso_local i32 @BtlColl_TryReflect(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2827 dso_local i32 @BtlColl_TryAbsorb(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2828 dso_local i32 @EftHit_IsMultiHit(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftDet_SpheresVsSpheres(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2829 {
  %3 = alloca %union.EftDetVec, align 16, !DIAssignID !2839
    #dbg_assign(i1 poison, !2835, !DIExpression(), !2839, ptr %3, !DIExpression(), !2840)
  %4 = alloca float, align 4, !DIAssignID !2841
    #dbg_assign(i1 poison, !2836, !DIExpression(), !2841, ptr %4, !DIExpression(), !2840)
    #dbg_value(ptr %0, !2833, !DIExpression(), !2840)
    #dbg_value(ptr %1, !2834, !DIExpression(), !2840)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !2842
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !2843
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2844
  %6 = load ptr addrspace(271), ptr %5, align 16, !dbg !2845
    #dbg_value(ptr addrspace(271) %6, !2837, !DIExpression(), !2840)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2846
  %8 = load ptr addrspace(271), ptr %7, align 16, !dbg !2847
    #dbg_value(ptr addrspace(271) %8, !2838, !DIExpression(), !2840)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !2848
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !2850
  %11 = tail call i32 @ColBox_Overlaps(ptr noundef nonnull %9, ptr noundef nonnull %10) #9, !dbg !2851
  %12 = icmp eq i32 %11, 0, !dbg !2852
  br i1 %12, label %137, label %13, !dbg !2853

13:                                               ; preds = %2
  %14 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2854
  %15 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !2856
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !2857
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !2858
  %18 = call i32 @ColSphere_SweepSphere(ptr noundef %14, ptr noundef %15, ptr noundef nonnull %16, ptr noundef nonnull %17, ptr noundef nonnull %4) #9, !dbg !2859
  %19 = icmp eq i32 %18, 0, !dbg !2860
  br i1 %19, label %137, label %20, !dbg !2861

20:                                               ; preds = %13
  %21 = load float, ptr %4, align 4, !dbg !2862
  %22 = fcmp ole float %21, 0x3EB0C6F7A0000000, !dbg !2865
  %23 = fcmp oge float %21, 1.000000e+00
  %24 = or i1 %22, %23, !dbg !2866
  br i1 %24, label %25, label %56, !dbg !2866

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2867
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2870
  %28 = call i32 @ColSphere_SeparateSphere(ptr noundef %14, ptr noundef %15, ptr noundef nonnull %26, ptr noundef nonnull %27, ptr noundef nonnull %3) #9, !dbg !2871
  %29 = icmp eq i32 %28, 0, !dbg !2872
  br i1 %29, label %137, label %30, !dbg !2873

30:                                               ; preds = %25
  %31 = load float, ptr %26, align 16, !dbg !2874
  %32 = load float, ptr %3, align 16, !dbg !2876
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !2877
  %34 = load float, ptr addrspace(271) %33, align 16, !dbg !2877
  %35 = fmul float %32, %34, !dbg !2878
  %36 = fadd float %31, %35, !dbg !2879
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2880
  store float %36, ptr %37, align 16, !dbg !2881
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !2882
  %39 = load float, ptr %38, align 4, !dbg !2882
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2883
  %41 = load float, ptr %40, align 4, !dbg !2883
  %42 = load float, ptr addrspace(271) %33, align 16, !dbg !2884
  %43 = fmul float %41, %42, !dbg !2885
  %44 = fadd float %39, %43, !dbg !2886
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !2887
  store float %44, ptr %45, align 4, !dbg !2888
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2889
  %47 = load float, ptr %46, align 8, !dbg !2889
  %48 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2890
  %49 = load float, ptr %48, align 8, !dbg !2890
  %50 = load float, ptr addrspace(271) %33, align 16, !dbg !2891
  %51 = fmul float %49, %50, !dbg !2892
  %52 = fadd float %47, %51, !dbg !2893
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2894
  store float %52, ptr %53, align 8, !dbg !2895
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2896
  store float 1.000000e+00, ptr %54, align 4, !dbg !2897
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2898
  call void @Vec4_Copy(ptr noundef nonnull %55, ptr noundef nonnull %37) #9, !dbg !2899
  br label %137, !dbg !2900

56:                                               ; preds = %20
  %57 = load float, ptr addrspace(271) %6, align 16, !dbg !2901
  %58 = load float, ptr %16, align 16, !dbg !2903
  %59 = fmul float %21, %58, !dbg !2904
  %60 = fadd float %57, %59, !dbg !2905
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2906
  store float %60, ptr %61, align 16, !dbg !2907
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !2908
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !2908
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !2909
  %65 = load float, ptr %64, align 4, !dbg !2909
  %66 = fmul float %21, %65, !dbg !2910
  %67 = fadd float %63, %66, !dbg !2911
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !2912
  store float %67, ptr %68, align 4, !dbg !2913
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !2914
  %70 = load float, ptr addrspace(271) %69, align 8, !dbg !2914
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !2915
  %72 = load float, ptr %71, align 8, !dbg !2915
  %73 = fmul float %21, %72, !dbg !2916
  %74 = fadd float %70, %73, !dbg !2917
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2918
  store float %74, ptr %75, align 8, !dbg !2919
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !2920
  store float 1.000000e+00, ptr %76, align 4, !dbg !2921
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !2922
  %78 = load float, ptr addrspace(271) %77, align 16, !dbg !2922
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !2923
  %80 = load float, ptr %79, align 16, !dbg !2924
  %81 = fmul float %78, %80, !dbg !2925
  %82 = fadd float %60, %81, !dbg !2926
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2927
  store float %82, ptr %83, align 16, !dbg !2928
  %84 = load float, ptr addrspace(271) %77, align 16, !dbg !2929
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !2930
  %86 = load float, ptr %85, align 4, !dbg !2930
  %87 = fmul float %84, %86, !dbg !2931
  %88 = fadd float %67, %87, !dbg !2932
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !2933
  store float %88, ptr %89, align 4, !dbg !2934
  %90 = load float, ptr addrspace(271) %77, align 16, !dbg !2935
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !2936
  %92 = load float, ptr %91, align 8, !dbg !2936
  %93 = fmul float %90, %92, !dbg !2937
  %94 = fadd float %74, %93, !dbg !2938
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2939
  store float %94, ptr %95, align 8, !dbg !2940
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2941
  store float 1.000000e+00, ptr %96, align 4, !dbg !2942
  %97 = load float, ptr addrspace(271) %8, align 16, !dbg !2943
  %98 = load float, ptr %17, align 16, !dbg !2944
  %99 = fmul float %21, %98, !dbg !2945
  %100 = fadd float %97, %99, !dbg !2946
  %101 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2947
  store float %100, ptr %101, align 16, !dbg !2948
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !2949
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !2949
  %104 = getelementptr inbounds nuw i8, ptr %1, i64 164, !dbg !2950
  %105 = load float, ptr %104, align 4, !dbg !2950
  %106 = fmul float %21, %105, !dbg !2951
  %107 = fadd float %103, %106, !dbg !2952
  %108 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !2953
  store float %107, ptr %108, align 4, !dbg !2954
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !2955
  %110 = load float, ptr addrspace(271) %109, align 8, !dbg !2955
  %111 = getelementptr inbounds nuw i8, ptr %1, i64 168, !dbg !2956
  %112 = load float, ptr %111, align 8, !dbg !2956
  %113 = fmul float %21, %112, !dbg !2957
  %114 = fadd float %110, %113, !dbg !2958
  %115 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !2959
  store float %114, ptr %115, align 8, !dbg !2960
  %116 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !2961
  store float 1.000000e+00, ptr %116, align 4, !dbg !2962
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !2963
  %118 = load float, ptr addrspace(271) %117, align 16, !dbg !2963
  %119 = getelementptr inbounds nuw i8, ptr %1, i64 176, !dbg !2964
  %120 = load float, ptr %119, align 16, !dbg !2965
  %121 = fmul float %118, %120, !dbg !2966
  %122 = fadd float %100, %121, !dbg !2967
  %123 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2968
  store float %122, ptr %123, align 16, !dbg !2969
  %124 = load float, ptr addrspace(271) %117, align 16, !dbg !2970
  %125 = getelementptr inbounds nuw i8, ptr %1, i64 180, !dbg !2971
  %126 = load float, ptr %125, align 4, !dbg !2971
  %127 = fmul float %124, %126, !dbg !2972
  %128 = fadd float %107, %127, !dbg !2973
  %129 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2974
  store float %128, ptr %129, align 4, !dbg !2975
  %130 = load float, ptr addrspace(271) %117, align 16, !dbg !2976
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 184, !dbg !2977
  %132 = load float, ptr %131, align 8, !dbg !2977
  %133 = fmul float %130, %132, !dbg !2978
  %134 = fadd float %114, %133, !dbg !2979
  %135 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2980
  store float %134, ptr %135, align 8, !dbg !2981
  %136 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !2982
  store float 1.000000e+00, ptr %136, align 4, !dbg !2983
  br label %137, !dbg !2984

137:                                              ; preds = %13, %25, %2, %56, %30
  %138 = phi i32 [ 1, %30 ], [ 0, %2 ], [ 1, %56 ], [ 0, %25 ], [ 0, %13 ], !dbg !2840
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !2985
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !2985
  ret i32 %138, !dbg !2986
}

; Function Attrs: noimplicitfloat
declare !dbg !2987 dso_local i32 @ColSphere_SeparateSphere(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftDet_CapsuleVsCapsule(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2990 {
  %3 = alloca %struct.EftDetSphere, align 16, !DIAssignID !3000
    #dbg_assign(i1 poison, !2994, !DIExpression(), !3000, ptr %3, !DIExpression(), !3001)
  %4 = alloca %struct.EftDetSphere, align 16, !DIAssignID !3002
    #dbg_assign(i1 poison, !2995, !DIExpression(), !3002, ptr %4, !DIExpression(), !3001)
  %5 = alloca %union.EftDetVec, align 16, !DIAssignID !3003
    #dbg_assign(i1 poison, !2996, !DIExpression(), !3003, ptr %5, !DIExpression(), !3001)
  %6 = alloca float, align 4, !DIAssignID !3004
    #dbg_assign(i1 poison, !2997, !DIExpression(), !3004, ptr %6, !DIExpression(), !3001)
    #dbg_value(ptr %0, !2992, !DIExpression(), !3001)
    #dbg_value(ptr %1, !2993, !DIExpression(), !3001)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !3005
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !3006
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !3007
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !3008
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3009
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3010
    #dbg_value(ptr addrspace(271) %8, !2998, !DIExpression(), !3001)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3011
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !3012
    #dbg_value(ptr addrspace(271) %10, !2999, !DIExpression(), !3001)
  %11 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3013
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !3014
  %13 = load float, ptr addrspace(271) %12, align 16, !dbg !3014
  call void @ColSphere_Set(ptr noundef nonnull %3, ptr noundef %11, float noundef %13) #9, !dbg !3015
  %14 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3016
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !3017
  %16 = load float, ptr addrspace(271) %15, align 16, !dbg !3017
  call void @ColSphere_Set(ptr noundef nonnull %4, ptr noundef %14, float noundef %16) #9, !dbg !3018
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !3019
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !3021
  %19 = call i32 @ColBox_Overlaps(ptr noundef nonnull %17, ptr noundef nonnull %18) #9, !dbg !3022
  %20 = icmp eq i32 %19, 0, !dbg !3023
  br i1 %20, label %137, label %21, !dbg !3024

21:                                               ; preds = %2
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !3025
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !3027
  %24 = call i32 @ColSphere_SweepSphere(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %22, ptr noundef nonnull %23, ptr noundef nonnull %6) #9, !dbg !3028
  %25 = icmp eq i32 %24, 0, !dbg !3029
  br i1 %25, label %137, label %26, !dbg !3030

26:                                               ; preds = %21
  %27 = load float, ptr %6, align 4, !dbg !3031
  %28 = fcmp ole float %27, 0x3EB0C6F7A0000000, !dbg !3034
  %29 = fcmp oge float %27, 1.000000e+00
  %30 = or i1 %28, %29, !dbg !3035
  br i1 %30, label %31, label %60, !dbg !3035

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3036
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3039
  %34 = call i32 @ColSphere_SeparateSphere(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %32, ptr noundef nonnull %33, ptr noundef nonnull %5) #9, !dbg !3040
  %35 = icmp eq i32 %34, 0, !dbg !3041
  br i1 %35, label %137, label %36, !dbg !3042

36:                                               ; preds = %31
  %37 = load float, ptr %32, align 16, !dbg !3043
  %38 = load float, ptr %5, align 16, !dbg !3045
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3046
  %40 = load float, ptr %39, align 16, !dbg !3046
  %41 = fmul float %38, %40, !dbg !3047
  %42 = fadd float %37, %41, !dbg !3048
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !3049
  store float %42, ptr %43, align 16, !dbg !3050
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3051
  %45 = load float, ptr %44, align 4, !dbg !3051
  %46 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !3052
  %47 = load float, ptr %46, align 4, !dbg !3052
  %48 = fmul float %40, %47, !dbg !3053
  %49 = fadd float %45, %48, !dbg !3054
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !3055
  store float %49, ptr %50, align 4, !dbg !3056
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3057
  %52 = load float, ptr %51, align 8, !dbg !3057
  %53 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !3058
  %54 = load float, ptr %53, align 8, !dbg !3058
  %55 = fmul float %40, %54, !dbg !3059
  %56 = fadd float %52, %55, !dbg !3060
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3061
  store float %56, ptr %57, align 8, !dbg !3062
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !3063
  store float 1.000000e+00, ptr %58, align 4, !dbg !3064
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3065
  call void @Vec4_Copy(ptr noundef nonnull %59, ptr noundef nonnull %43) #9, !dbg !3066
  br label %137, !dbg !3067

60:                                               ; preds = %26
  %61 = load float, ptr %3, align 16, !dbg !3068
  %62 = load float, ptr %22, align 16, !dbg !3070
  %63 = fmul float %27, %62, !dbg !3071
  %64 = fadd float %61, %63, !dbg !3072
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3073
  store float %64, ptr %65, align 16, !dbg !3074
  %66 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3075
  %67 = load float, ptr %66, align 4, !dbg !3075
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !3076
  %69 = load float, ptr %68, align 4, !dbg !3076
  %70 = fmul float %27, %69, !dbg !3077
  %71 = fadd float %67, %70, !dbg !3078
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3079
  store float %71, ptr %72, align 4, !dbg !3080
  %73 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3081
  %74 = load float, ptr %73, align 8, !dbg !3081
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !3082
  %76 = load float, ptr %75, align 8, !dbg !3082
  %77 = fmul float %27, %76, !dbg !3083
  %78 = fadd float %74, %77, !dbg !3084
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3085
  store float %78, ptr %79, align 8, !dbg !3086
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !3087
  store float 1.000000e+00, ptr %80, align 4, !dbg !3088
  %81 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3089
  %82 = load float, ptr %81, align 16, !dbg !3089
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !3090
  %84 = load float, ptr %83, align 16, !dbg !3091
  %85 = fmul float %82, %84, !dbg !3092
  %86 = fadd float %64, %85, !dbg !3093
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !3094
  store float %86, ptr %87, align 16, !dbg !3095
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !3096
  %89 = load float, ptr %88, align 4, !dbg !3096
  %90 = fmul float %82, %89, !dbg !3097
  %91 = fadd float %71, %90, !dbg !3098
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !3099
  store float %91, ptr %92, align 4, !dbg !3100
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !3101
  %94 = load float, ptr %93, align 8, !dbg !3101
  %95 = fmul float %82, %94, !dbg !3102
  %96 = fadd float %78, %95, !dbg !3103
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3104
  store float %96, ptr %97, align 8, !dbg !3105
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !3106
  store float 1.000000e+00, ptr %98, align 4, !dbg !3107
  %99 = load float, ptr %4, align 16, !dbg !3108
  %100 = load float, ptr %23, align 16, !dbg !3109
  %101 = fmul float %27, %100, !dbg !3110
  %102 = fadd float %99, %101, !dbg !3111
  %103 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3112
  store float %102, ptr %103, align 16, !dbg !3113
  %104 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3114
  %105 = load float, ptr %104, align 4, !dbg !3114
  %106 = getelementptr inbounds nuw i8, ptr %1, i64 164, !dbg !3115
  %107 = load float, ptr %106, align 4, !dbg !3115
  %108 = fmul float %27, %107, !dbg !3116
  %109 = fadd float %105, %108, !dbg !3117
  %110 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !3118
  store float %109, ptr %110, align 4, !dbg !3119
  %111 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !3120
  %112 = load float, ptr %111, align 8, !dbg !3120
  %113 = getelementptr inbounds nuw i8, ptr %1, i64 168, !dbg !3121
  %114 = load float, ptr %113, align 8, !dbg !3121
  %115 = fmul float %27, %114, !dbg !3122
  %116 = fadd float %112, %115, !dbg !3123
  %117 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !3124
  store float %116, ptr %117, align 8, !dbg !3125
  %118 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !3126
  store float 1.000000e+00, ptr %118, align 4, !dbg !3127
  %119 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !3128
  %120 = load float, ptr %119, align 16, !dbg !3128
  %121 = getelementptr inbounds nuw i8, ptr %1, i64 176, !dbg !3129
  %122 = load float, ptr %121, align 16, !dbg !3130
  %123 = fmul float %120, %122, !dbg !3131
  %124 = fadd float %102, %123, !dbg !3132
  %125 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3133
  store float %124, ptr %125, align 16, !dbg !3134
  %126 = getelementptr inbounds nuw i8, ptr %1, i64 180, !dbg !3135
  %127 = load float, ptr %126, align 4, !dbg !3135
  %128 = fmul float %120, %127, !dbg !3136
  %129 = fadd float %109, %128, !dbg !3137
  %130 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3138
  store float %129, ptr %130, align 4, !dbg !3139
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 184, !dbg !3140
  %132 = load float, ptr %131, align 8, !dbg !3140
  %133 = fmul float %120, %132, !dbg !3141
  %134 = fadd float %116, %133, !dbg !3142
  %135 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !3143
  store float %134, ptr %135, align 8, !dbg !3144
  %136 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !3145
  store float 1.000000e+00, ptr %136, align 4, !dbg !3146
  br label %137, !dbg !3147

137:                                              ; preds = %21, %31, %2, %60, %36
  %138 = phi i32 [ 1, %36 ], [ 0, %2 ], [ 1, %60 ], [ 0, %31 ], [ 0, %21 ], !dbg !3001
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !3148
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !3148
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !3148
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !3148
  ret i32 %138, !dbg !3149
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftDet_CapsuleVsSpheres(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3150 {
  %3 = alloca %struct.EftDetSphere, align 16, !DIAssignID !3159
    #dbg_assign(i1 poison, !3154, !DIExpression(), !3159, ptr %3, !DIExpression(), !3160)
  %4 = alloca %union.EftDetVec, align 16, !DIAssignID !3161
    #dbg_assign(i1 poison, !3155, !DIExpression(), !3161, ptr %4, !DIExpression(), !3160)
  %5 = alloca float, align 4, !DIAssignID !3162
    #dbg_assign(i1 poison, !3156, !DIExpression(), !3162, ptr %5, !DIExpression(), !3160)
    #dbg_value(ptr %0, !3152, !DIExpression(), !3160)
    #dbg_value(ptr %1, !3153, !DIExpression(), !3160)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !3163
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !3164
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !3165
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3166
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !3167
    #dbg_value(ptr addrspace(271) %7, !3157, !DIExpression(), !3160)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3168
  %9 = load ptr addrspace(271), ptr %8, align 16, !dbg !3169
    #dbg_value(ptr addrspace(271) %9, !3158, !DIExpression(), !3160)
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3170
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !3171
  %12 = load float, ptr addrspace(271) %11, align 16, !dbg !3171
  call void @ColSphere_Set(ptr noundef nonnull %3, ptr noundef %10, float noundef %12) #9, !dbg !3172
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !3173
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !3175
  %15 = call i32 @ColBox_Overlaps(ptr noundef nonnull %13, ptr noundef nonnull %14) #9, !dbg !3176
  %16 = icmp eq i32 %15, 0, !dbg !3177
  br i1 %16, label %136, label %17, !dbg !3178

17:                                               ; preds = %2
  %18 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !3179
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !3181
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !3182
  %21 = call i32 @ColSphere_SweepSphere(ptr noundef nonnull %3, ptr noundef %18, ptr noundef nonnull %19, ptr noundef nonnull %20, ptr noundef nonnull %5) #9, !dbg !3183
  %22 = icmp eq i32 %21, 0, !dbg !3184
  br i1 %22, label %136, label %23, !dbg !3185

23:                                               ; preds = %17
  %24 = load float, ptr %5, align 4, !dbg !3186
  %25 = fcmp ole float %24, 0x3EB0C6F7A0000000, !dbg !3189
  %26 = fcmp oge float %24, 1.000000e+00
  %27 = or i1 %25, %26, !dbg !3190
  br i1 %27, label %28, label %57, !dbg !3190

28:                                               ; preds = %23
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3191
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3194
  %31 = call i32 @ColSphere_SeparateSphere(ptr noundef nonnull %3, ptr noundef %18, ptr noundef nonnull %29, ptr noundef nonnull %30, ptr noundef nonnull %4) #9, !dbg !3195
  %32 = icmp eq i32 %31, 0, !dbg !3196
  br i1 %32, label %136, label %33, !dbg !3197

33:                                               ; preds = %28
  %34 = load float, ptr %29, align 16, !dbg !3198
  %35 = load float, ptr %4, align 16, !dbg !3200
  %36 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3201
  %37 = load float, ptr %36, align 16, !dbg !3201
  %38 = fmul float %35, %37, !dbg !3202
  %39 = fadd float %34, %38, !dbg !3203
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !3204
  store float %39, ptr %40, align 16, !dbg !3205
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3206
  %42 = load float, ptr %41, align 4, !dbg !3206
  %43 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3207
  %44 = load float, ptr %43, align 4, !dbg !3207
  %45 = fmul float %37, %44, !dbg !3208
  %46 = fadd float %42, %45, !dbg !3209
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !3210
  store float %46, ptr %47, align 4, !dbg !3211
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3212
  %49 = load float, ptr %48, align 8, !dbg !3212
  %50 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !3213
  %51 = load float, ptr %50, align 8, !dbg !3213
  %52 = fmul float %37, %51, !dbg !3214
  %53 = fadd float %49, %52, !dbg !3215
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3216
  store float %53, ptr %54, align 8, !dbg !3217
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !3218
  store float 1.000000e+00, ptr %55, align 4, !dbg !3219
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3220
  call void @Vec4_Copy(ptr noundef nonnull %56, ptr noundef nonnull %40) #9, !dbg !3221
  br label %136, !dbg !3222

57:                                               ; preds = %23
  %58 = load float, ptr %3, align 16, !dbg !3223
  %59 = load float, ptr %19, align 16, !dbg !3225
  %60 = fmul float %24, %59, !dbg !3226
  %61 = fadd float %58, %60, !dbg !3227
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3228
  store float %61, ptr %62, align 16, !dbg !3229
  %63 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3230
  %64 = load float, ptr %63, align 4, !dbg !3230
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !3231
  %66 = load float, ptr %65, align 4, !dbg !3231
  %67 = fmul float %24, %66, !dbg !3232
  %68 = fadd float %64, %67, !dbg !3233
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3234
  store float %68, ptr %69, align 4, !dbg !3235
  %70 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3236
  %71 = load float, ptr %70, align 8, !dbg !3236
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !3237
  %73 = load float, ptr %72, align 8, !dbg !3237
  %74 = fmul float %24, %73, !dbg !3238
  %75 = fadd float %71, %74, !dbg !3239
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3240
  store float %75, ptr %76, align 8, !dbg !3241
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !3242
  store float 1.000000e+00, ptr %77, align 4, !dbg !3243
  %78 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3244
  %79 = load float, ptr %78, align 16, !dbg !3244
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !3245
  %81 = load float, ptr %80, align 16, !dbg !3246
  %82 = fmul float %79, %81, !dbg !3247
  %83 = fadd float %61, %82, !dbg !3248
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !3249
  store float %83, ptr %84, align 16, !dbg !3250
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !3251
  %86 = load float, ptr %85, align 4, !dbg !3251
  %87 = fmul float %79, %86, !dbg !3252
  %88 = fadd float %68, %87, !dbg !3253
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !3254
  store float %88, ptr %89, align 4, !dbg !3255
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !3256
  %91 = load float, ptr %90, align 8, !dbg !3256
  %92 = fmul float %79, %91, !dbg !3257
  %93 = fadd float %75, %92, !dbg !3258
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3259
  store float %93, ptr %94, align 8, !dbg !3260
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !3261
  store float 1.000000e+00, ptr %95, align 4, !dbg !3262
  %96 = load float, ptr addrspace(271) %9, align 16, !dbg !3263
  %97 = load float, ptr %20, align 16, !dbg !3264
  %98 = fmul float %24, %97, !dbg !3265
  %99 = fadd float %96, %98, !dbg !3266
  %100 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3267
  store float %99, ptr %100, align 16, !dbg !3268
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !3269
  %102 = load float, ptr addrspace(271) %101, align 4, !dbg !3269
  %103 = getelementptr inbounds nuw i8, ptr %1, i64 164, !dbg !3270
  %104 = load float, ptr %103, align 4, !dbg !3270
  %105 = fmul float %24, %104, !dbg !3271
  %106 = fadd float %102, %105, !dbg !3272
  %107 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !3273
  store float %106, ptr %107, align 4, !dbg !3274
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !3275
  %109 = load float, ptr addrspace(271) %108, align 8, !dbg !3275
  %110 = getelementptr inbounds nuw i8, ptr %1, i64 168, !dbg !3276
  %111 = load float, ptr %110, align 8, !dbg !3276
  %112 = fmul float %24, %111, !dbg !3277
  %113 = fadd float %109, %112, !dbg !3278
  %114 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !3279
  store float %113, ptr %114, align 8, !dbg !3280
  %115 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !3281
  store float 1.000000e+00, ptr %115, align 4, !dbg !3282
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !3283
  %117 = load float, ptr addrspace(271) %116, align 16, !dbg !3283
  %118 = getelementptr inbounds nuw i8, ptr %1, i64 176, !dbg !3284
  %119 = load float, ptr %118, align 16, !dbg !3285
  %120 = fmul float %117, %119, !dbg !3286
  %121 = fadd float %99, %120, !dbg !3287
  %122 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3288
  store float %121, ptr %122, align 16, !dbg !3289
  %123 = load float, ptr addrspace(271) %116, align 16, !dbg !3290
  %124 = getelementptr inbounds nuw i8, ptr %1, i64 180, !dbg !3291
  %125 = load float, ptr %124, align 4, !dbg !3291
  %126 = fmul float %123, %125, !dbg !3292
  %127 = fadd float %106, %126, !dbg !3293
  %128 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3294
  store float %127, ptr %128, align 4, !dbg !3295
  %129 = load float, ptr addrspace(271) %116, align 16, !dbg !3296
  %130 = getelementptr inbounds nuw i8, ptr %1, i64 184, !dbg !3297
  %131 = load float, ptr %130, align 8, !dbg !3297
  %132 = fmul float %129, %131, !dbg !3298
  %133 = fadd float %113, %132, !dbg !3299
  %134 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !3300
  store float %133, ptr %134, align 8, !dbg !3301
  %135 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !3302
  store float 1.000000e+00, ptr %135, align 4, !dbg !3303
  br label %136, !dbg !3304

136:                                              ; preds = %17, %28, %2, %57, %33
  %137 = phi i32 [ 1, %33 ], [ 0, %2 ], [ 1, %57 ], [ 0, %28 ], [ 0, %17 ], !dbg !3160
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !3305
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !3305
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !3305
  ret i32 %137, !dbg !3306
}

; Function Attrs: noimplicitfloat
declare !dbg !3307 dso_local i32 @EftHit_Clash(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3310 dso_local i32 @BtlCharApi_IsSightBlocked(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3311 dso_local i32 @BtlSeq_GetState() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3312 dso_local i32 @Port_ClashPair(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3313 dso_local void @BtlCharApi_SetHeldFlagAA(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3316 dso_local i32 @EftStruggle_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3317 dso_local void @EftStruggle_Start(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftDet_StageCb(ptr noundef readonly captures(none) %0, ptr noundef %1) #0 !dbg !3320 {
  %3 = alloca %struct.EftDetTri, align 16, !DIAssignID !3362
    #dbg_assign(i1 poison, !3351, !DIExpression(), !3362, ptr %3, !DIExpression(), !3363)
  %4 = alloca %union.EftDetVec, align 16, !DIAssignID !3364
    #dbg_assign(i1 poison, !3352, !DIExpression(), !3364, ptr %4, !DIExpression(), !3363)
  %5 = alloca float, align 4, !DIAssignID !3365
    #dbg_assign(i1 poison, !3353, !DIExpression(), !3365, ptr %5, !DIExpression(), !3363)
    #dbg_value(ptr %0, !3349, !DIExpression(), !3363)
    #dbg_value(ptr %1, !3350, !DIExpression(), !3363)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !3366
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !3367
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !3368
  %6 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 16) #9, !dbg !3369
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !3370
  store float 1.000000e+00, ptr %7, align 4, !dbg !3371, !DIAssignID !3372
    #dbg_assign(float 1.000000e+00, !3352, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3372, ptr %7, !DIExpression(), !3363)
  %8 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !3373
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3373
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3374
  %11 = load i32, ptr %10, align 4, !dbg !3374
  %12 = call ptr @ColMesh_GetPoly(ptr noundef %9, i32 noundef %11) #9, !dbg !3375
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !3376
    #dbg_value(ptr addrspace(271) %13, !3354, !DIExpression(), !3363)
  %14 = load i32, ptr addrspace(271) %13, align 16, !dbg !3377
  %15 = and i32 %14, 134217728, !dbg !3379
  %16 = icmp eq i32 %15, 0, !dbg !3380
  br i1 %16, label %17, label %75, !dbg !3381

17:                                               ; preds = %2
  %18 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !3382
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !3382
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3383
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !3384
  call void @ColMesh_GetPolyVerts(ptr noundef %19, ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull %20, ptr noundef nonnull %21) #9, !dbg !3385
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !3386
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !3387
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !3388
  call void @Vec4_Copy(ptr noundef nonnull %22, ptr noundef %24) #9, !dbg !3389
  %25 = call i32 @ColSweep_TestTri(ptr noundef %1, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5) #9, !dbg !3390
  %26 = icmp eq i32 %25, 0, !dbg !3392
  br i1 %26, label %75, label %27, !dbg !3393

27:                                               ; preds = %17
  %28 = load float, ptr %5, align 4, !dbg !3394
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !3397
  %30 = load float, ptr %29, align 4, !dbg !3397
  %31 = fcmp olt float %28, %30, !dbg !3398
  br i1 %31, label %32, label %75, !dbg !3399

32:                                               ; preds = %27
  store float %28, ptr %29, align 4, !dbg !3400
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !3402
  store i32 1, ptr %33, align 8, !dbg !3403
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !3404
  %35 = load ptr addrspace(271), ptr %34, align 16, !dbg !3404
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 32, !dbg !3405
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !3406
  call void @Vec4_Copy(ptr noundef %37, ptr noundef nonnull %4) #9, !dbg !3407
  %38 = load ptr addrspace(271), ptr %34, align 16, !dbg !3408
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 64, !dbg !3409
  %p32fix.21 = addrspacecast ptr addrspace(271) %39 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %p32fix.21, ptr noundef nonnull align 16 dereferenceable(64) %3, i64 64, i1 false), !dbg !3410
  %40 = load float, ptr %29, align 4, !dbg !3411
  %41 = fcmp olt float %40, 0x3F847AE140000000, !dbg !3413
  br i1 %41, label %42, label %46, !dbg !3414

42:                                               ; preds = %32
  %43 = load ptr addrspace(271), ptr %34, align 16, !dbg !3415
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 48, !dbg !3417
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !3418
  call void @Vec4_Copy(ptr noundef %45, ptr noundef nonnull %4) #9, !dbg !3419
  br label %75, !dbg !3420

46:                                               ; preds = %32
  %47 = load float, ptr %4, align 16, !dbg !3421
  %48 = load float, ptr %22, align 16, !dbg !3423
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3424
  %50 = load float, ptr %49, align 16, !dbg !3424
  %51 = fmul float %48, %50, !dbg !3425
  %52 = fsub float %47, %51, !dbg !3426
  %53 = load ptr addrspace(271), ptr %34, align 16, !dbg !3427
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 48, !dbg !3428
  store float %52, ptr addrspace(271) %54, align 16, !dbg !3429
  %55 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3430
  %56 = load float, ptr %55, align 4, !dbg !3430
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !3431
  %58 = load float, ptr %57, align 4, !dbg !3431
  %59 = load float, ptr %49, align 16, !dbg !3432
  %60 = fmul float %58, %59, !dbg !3433
  %61 = fsub float %56, %60, !dbg !3434
  %62 = load ptr addrspace(271), ptr %34, align 16, !dbg !3435
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 52, !dbg !3436
  store float %61, ptr addrspace(271) %63, align 4, !dbg !3437
  %64 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !3438
  %65 = load float, ptr %64, align 8, !dbg !3438
  %66 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !3439
  %67 = load float, ptr %66, align 8, !dbg !3439
  %68 = load float, ptr %49, align 16, !dbg !3440
  %69 = fmul float %67, %68, !dbg !3441
  %70 = fsub float %65, %69, !dbg !3442
  %71 = load ptr addrspace(271), ptr %34, align 16, !dbg !3443
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 56, !dbg !3444
  store float %70, ptr addrspace(271) %72, align 8, !dbg !3445
  %73 = load ptr addrspace(271), ptr %34, align 16, !dbg !3446
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 60, !dbg !3447
  store float 1.000000e+00, ptr addrspace(271) %74, align 4, !dbg !3448
  br label %75

75:                                               ; preds = %17, %27, %42, %46, %2
  %76 = phi i32 [ 0, %27 ], [ 0, %2 ], [ 1, %42 ], [ 1, %46 ], [ 0, %17 ], !dbg !3363
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !3449
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !3449
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !3449
  ret i32 %76, !dbg !3450
}

; Function Attrs: noimplicitfloat
declare !dbg !3451 dso_local ptr @ColMesh_GetPoly(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3455 dso_local void @ColMesh_GetPolyVerts(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3458 dso_local i32 @ColSweep_TestTri(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftDet_TestStage(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !3462 {
  %4 = alloca %struct.EftDetStageCtx, align 16, !DIAssignID !3484
    #dbg_assign(i1 poison, !3469, !DIExpression(), !3484, ptr %4, !DIExpression(), !3485)
  %5 = alloca %struct.EftDetResult, align 8, !DIAssignID !3486
    #dbg_assign(i1 poison, !3470, !DIExpression(), !3486, ptr %5, !DIExpression(), !3485)
  %6 = alloca %struct.EftDetBox, align 4, !DIAssignID !3487
    #dbg_assign(i1 poison, !3480, !DIExpression(), !3487, ptr %6, !DIExpression(), !3485)
  %7 = alloca %struct.EftDetCapsule, align 16, !DIAssignID !3488
    #dbg_assign(i1 poison, !3481, !DIExpression(), !3488, ptr %7, !DIExpression(), !3485)
    #dbg_value(ptr %0, !3466, !DIExpression(), !3485)
    #dbg_value(i32 %1, !3467, !DIExpression(), !3485)
    #dbg_value(i32 %2, !3468, !DIExpression(), !3485)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !3489
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !3490
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !3491
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !3492
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !3493
  %9 = load i32, ptr %8, align 16, !dbg !3493
  %10 = icmp slt i32 %9, 0, !dbg !3495
  br i1 %10, label %116, label %11, !dbg !3496

11:                                               ; preds = %3
  %12 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 144) #9, !dbg !3497
  %13 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3498
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 128, !dbg !3499
  store ptr addrspace(271) %13, ptr %14, align 16, !dbg !3500, !DIAssignID !3501
    #dbg_assign(ptr addrspace(271) %13, !3469, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !3501, ptr %14, !DIExpression(), !3485)
  %15 = load i32, ptr %0, align 16, !dbg !3502
  switch i32 %15, label %72 [
    i32 0, label %16
    i32 1, label %50
  ], !dbg !3503

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3504
  %18 = load ptr addrspace(271), ptr %17, align 16, !dbg !3504
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !3506
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3507
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !3507
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !3508
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 16, !dbg !3509
  %24 = load float, ptr addrspace(271) %23, align 16, !dbg !3509
  call void @ColCapsule_Set(ptr noundef nonnull %7, ptr noundef %19, ptr noundef %22, float noundef %24) #9, !dbg !3510
  %25 = icmp eq i32 %2, 0, !dbg !3511
  br i1 %25, label %29, label %26, !dbg !3513

26:                                               ; preds = %16
  %27 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %28 = load float, ptr %27, align 16, !dbg !3514
  br label %35, !dbg !3513

29:                                               ; preds = %16
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3516
  %31 = load float, ptr %30, align 4, !dbg !3516
  %32 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !3518
  %33 = load float, ptr %32, align 16, !dbg !3519
  %34 = fmul float %31, %33, !dbg !3520
  store float %34, ptr %32, align 16, !dbg !3521, !DIAssignID !3522
    #dbg_assign(float %34, !3481, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3522, ptr %32, !DIExpression(), !3485)
  br label %35, !dbg !3523

35:                                               ; preds = %26, %29
  %36 = phi float [ %28, %26 ], [ %34, %29 ], !dbg !3514
  %37 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !3514
  %38 = fcmp olt float %36, 0x3FB47AE140000000, !dbg !3524
  br i1 %38, label %39, label %40, !dbg !3525

39:                                               ; preds = %35
  store float 0x3FB47AE140000000, ptr %37, align 16, !dbg !3526, !DIAssignID !3528
    #dbg_assign(float 0x3FB47AE140000000, !3481, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3528, ptr %37, !DIExpression(), !3485)
  br label %40, !dbg !3529

40:                                               ; preds = %39, %35
  call void @ColSweep_FromCapsule(ptr noundef nonnull %4, ptr noundef nonnull %7) #9, !dbg !3530
  call void @ColBounds_OfCapsule(ptr noundef nonnull %6, ptr noundef nonnull %7) #9, !dbg !3531
  %41 = getelementptr inbounds nuw i8, ptr %4, i64 112, !dbg !3532
  %42 = load float, ptr %41, align 16, !dbg !3532
  %43 = load float, ptr %37, align 16, !dbg !3534
  %44 = fcmp ogt float %42, %43, !dbg !3535
  %45 = getelementptr inbounds nuw i8, ptr %4, i64 132, !dbg !3536
  br i1 %44, label %46, label %48, !dbg !3537

46:                                               ; preds = %40
  %47 = fadd float %42, 0x3F50624DC0000000, !dbg !3538
  store float %47, ptr %45, align 4, !dbg !3540, !DIAssignID !3541
    #dbg_assign(float %47, !3469, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !3541, ptr %45, !DIExpression(), !3485)
  br label %72, !dbg !3542

48:                                               ; preds = %40
  %49 = fadd float %43, 0x3F50624DC0000000, !dbg !3543
  store float %49, ptr %45, align 4, !dbg !3545, !DIAssignID !3546
    #dbg_assign(float %49, !3469, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !3546, ptr %45, !DIExpression(), !3485)
  br label %72

50:                                               ; preds = %11
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3547
  %52 = load ptr addrspace(271), ptr %51, align 16, !dbg !3547
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 16, !dbg !3548
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !3549
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3550
  %56 = load ptr addrspace(271), ptr %55, align 4, !dbg !3550
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 16, !dbg !3551
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !3552
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 32, !dbg !3553
  %60 = load float, ptr addrspace(271) %59, align 16, !dbg !3553
  call void @ColCapsule_Set(ptr noundef nonnull %7, ptr noundef %54, ptr noundef %58, float noundef %60) #9, !dbg !3554
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3555
  %62 = load float, ptr %61, align 4, !dbg !3555
  %63 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !3556
  %64 = load float, ptr %63, align 16, !dbg !3557
  %65 = fmul float %62, %64, !dbg !3558
    #dbg_assign(float %65, !3481, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3559, ptr %63, !DIExpression(), !3485)
  %66 = fcmp olt float %65, 0x3FB47AE140000000, !dbg !3560
  %67 = select i1 %66, float 0x3FB47AE140000000, float %65, !dbg !3562
  store float %67, ptr %63, align 16, !dbg !3563, !DIAssignID !3559
  call void @ColSweep_FromCapsule(ptr noundef nonnull %4, ptr noundef nonnull %7) #9, !dbg !3564
  call void @ColBounds_OfCapsule(ptr noundef nonnull %6, ptr noundef nonnull %7) #9, !dbg !3565
  %68 = getelementptr inbounds nuw i8, ptr %4, i64 112, !dbg !3566
  %69 = load float, ptr %68, align 16, !dbg !3566
  %70 = fadd float %69, 0x3F50624DC0000000, !dbg !3567
  %71 = getelementptr inbounds nuw i8, ptr %4, i64 132, !dbg !3568
  store float %70, ptr %71, align 4, !dbg !3569, !DIAssignID !3570
    #dbg_assign(float %70, !3469, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !3570, ptr %71, !DIExpression(), !3485)
  br label %72, !dbg !3571

72:                                               ; preds = %46, %48, %11, %50
  %73 = load i32, ptr %8, align 16, !dbg !3572
  %74 = call ptr @BtlStage_GetZone(i32 noundef %73) #9, !dbg !3573
    #dbg_value(ptr addrspace(271) poison, !3482, !DIExpression(), !3485)
  call void @StgCol_SetModeAll() #9, !dbg !3574
  %75 = icmp eq i32 %2, 0, !dbg !3575
  br i1 %75, label %77, label %76, !dbg !3577

76:                                               ; preds = %72
  call void @StgCol_SetModeObjects() #9, !dbg !3578
  br label %77, !dbg !3580

77:                                               ; preds = %76, %72
  %78 = call i32 @StgCol_QueryZone(ptr noundef nonnull %5, ptr noundef %74, ptr noundef nonnull %6, ptr noundef nonnull %4, ptr noundef nonnull @EftDet_StageCb) #9, !dbg !3581
  %79 = icmp eq i32 %78, 0, !dbg !3583
  br i1 %79, label %116, label %80, !dbg !3584

80:                                               ; preds = %77
  %81 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !3585
  %82 = load i32, ptr %81, align 4, !dbg !3585
  %83 = icmp eq i32 %82, 0, !dbg !3587
  br i1 %83, label %97, label %84, !dbg !3588

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !3589
  %86 = load i64, ptr %85, align 8, !dbg !3589
  %87 = call i32 @StgCol_FirstBit(i64 noundef %86) #9, !dbg !3591
    #dbg_value(i32 %87, !3483, !DIExpression(), !3485)
  %88 = icmp sgt i32 %87, -1, !dbg !3592
  br i1 %88, label %89, label %97, !dbg !3594

89:                                               ; preds = %84
  %90 = icmp eq i32 %1, 1, !dbg !3595
  %91 = select i1 %90, i32 1, i32 999999, !dbg !3598
  %92 = call i32 @BtlStage_DamageObj(i32 noundef %87, i32 noundef %91) #9, !dbg !3599
  %93 = icmp eq i32 %92, 0, !dbg !3600
  br i1 %93, label %97, label %94, !dbg !3601

94:                                               ; preds = %89
  %95 = getelementptr inbounds nuw i8, ptr %4, i64 80, !dbg !3602
  %96 = call i32 @BtlStage_DestroyObj(i32 noundef -1, i32 noundef %87, ptr noundef nonnull %95) #9, !dbg !3604
  br label %116, !dbg !3605

97:                                               ; preds = %84, %89, %80
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !3606
  %99 = load i32, ptr %98, align 8, !dbg !3607
  %100 = or i32 %99, 1, !dbg !3608
  store i32 %100, ptr %98, align 8, !dbg !3609
  %101 = load i32, ptr %0, align 16, !dbg !3610
  switch i32 %101, label %116 [
    i32 0, label %102
    i32 1, label %109
  ], !dbg !3611

102:                                              ; preds = %97
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3612
  %104 = load ptr addrspace(271), ptr %103, align 16, !dbg !3612
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !3614
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3615
  %107 = call float @Vec3_Dist(ptr noundef %105, ptr noundef nonnull %106) #9, !dbg !3616
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !3617
  store float %107, ptr %108, align 4, !dbg !3618
  br label %116, !dbg !3619

109:                                              ; preds = %97
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3620
  %111 = load ptr addrspace(271), ptr %110, align 4, !dbg !3620
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !3621
  %113 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3622
  %114 = call float @Vec3_Dist(ptr noundef %112, ptr noundef nonnull %113) #9, !dbg !3623
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !3624
  store float %114, ptr %115, align 4, !dbg !3625
  br label %116, !dbg !3626

116:                                              ; preds = %102, %109, %97, %77, %3, %94
  %117 = phi i32 [ 0, %3 ], [ 0, %94 ], [ 0, %77 ], [ 1, %97 ], [ 1, %109 ], [ 1, %102 ], !dbg !3485
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !3627
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !3627
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !3627
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !3627
  ret i32 %117, !dbg !3628
}

; Function Attrs: noimplicitfloat
declare !dbg !3629 dso_local void @ColSweep_FromCapsule(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3632 dso_local ptr @BtlStage_GetZone(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3635 dso_local void @StgCol_SetModeAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3636 dso_local void @StgCol_SetModeObjects() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3637 dso_local i32 @StgCol_QueryZone(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3641 dso_local i32 @StgCol_FirstBit(i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3644 dso_local i32 @BtlStage_DamageObj(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3645 dso_local i32 @BtlStage_DestroyObj(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3648 dso_local i32 @Port_StoryTechniqueDonor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_TerrainTechniqueContact(ptr noundef readonly captures(address) %0, ptr noundef readonly captures(address) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !3649 {
  %4 = alloca i32, align 4, !DIAssignID !3735
  %5 = alloca %struct.StgGroundOut, align 16, !DIAssignID !3736
    #dbg_assign(i1 poison, !3666, !DIExpression(), !3736, ptr %5, !DIExpression(), !3737)
  %6 = alloca %struct.TdEvent, align 4, !DIAssignID !3738
    #dbg_assign(i1 poison, !3667, !DIExpression(), !3738, ptr %6, !DIExpression(), !3737)
  %7 = alloca { float, float, %union.EftDetVec, i32, [12 x i8] }, align 8, !DIAssignID !3739
    #dbg_assign(i1 poison, !3700, !DIExpression(DW_OP_LLVM_fragment, 64, 320), !3739, ptr %7, !DIExpression(), !3740)
  %8 = alloca { float, float, %union.EftDetVec, i32, [12 x i8] }, align 8, !DIAssignID !3741
    #dbg_assign(i1 poison, !3702, !DIExpression(DW_OP_LLVM_fragment, 64, 320), !3741, ptr %8, !DIExpression(), !3740)
  %9 = alloca %struct.StgGroundOut, align 16, !DIAssignID !3742
    #dbg_assign(i1 poison, !3703, !DIExpression(), !3742, ptr %9, !DIExpression(), !3740)
    #dbg_value(ptr %0, !3653, !DIExpression(), !3737)
    #dbg_value(ptr %1, !3654, !DIExpression(), !3737)
    #dbg_value(i32 %2, !3655, !DIExpression(), !3737)
  %10 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3743
    #dbg_value(ptr addrspace(271) %10, !3656, !DIExpression(), !3737)
  %11 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !3744
    #dbg_value(ptr addrspace(271) %11, !3657, !DIExpression(), !3737)
    #dbg_value(float 0.000000e+00, !3665, !DIExpression(), !3737)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !3745
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !3746
  %12 = tail call i32 @Port_TerrainEnabled() #9, !dbg !3747
  %13 = icmp ne i32 %12, 0, !dbg !3749
  %14 = icmp ne ptr addrspace(271) %10, null
  %15 = select i1 %13, i1 %14, i1 false, !dbg !3750
  %16 = icmp ne ptr addrspace(271) %11, null
  %17 = select i1 %15, i1 %16, i1 false, !dbg !3750
  br i1 %17, label %18, label %434, !dbg !3750

18:                                               ; preds = %3
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !3751
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !3751
  %21 = icmp eq i32 %20, 1, !dbg !3752
  br i1 %21, label %22, label %434, !dbg !3753

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 100, !dbg !3754
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !3754
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !3755
  br i1 %25, label %434, label %26, !dbg !3756

26:                                               ; preds = %22
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 36, !dbg !3757
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !3757
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !3758
  br i1 %29, label %434, label %30, !dbg !3759

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 112, !dbg !3760
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 124, !dbg !3761
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !3761
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !3762
  br i1 %34, label %434, label %35, !dbg !3763

35:                                               ; preds = %30
    #dbg_value(ptr addrspace(271) %28, !3658, !DIExpression(), !3737)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 66, !dbg !3764
  %37 = load i16, ptr addrspace(271) %36, align 2, !dbg !3765
    #dbg_value(i16 %37, !3659, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3737)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 5, !dbg !3766
  %39 = load i8, ptr addrspace(271) %38, align 1, !dbg !3767
    #dbg_value(i8 %39, !3660, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3737)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !3768
  %41 = load i8, ptr addrspace(271) %40, align 2, !dbg !3769
    #dbg_value(i8 %41, !3661, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3737)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 84, !dbg !3770
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !3771
    #dbg_value(float %43, !3662, !DIExpression(), !3737)
  %44 = load i32, ptr addrspace(271) %10, align 16, !dbg !3772
    #dbg_value(i32 %44, !3773, !DIExpression(), !3779)
  %45 = icmp ugt i32 %44, 15, !dbg !3781
  br i1 %45, label %82, label %46, !dbg !3781

46:                                               ; preds = %35
  %47 = tail call i32 @BtlCharApi_GetCostume(i32 noundef %44) #9, !dbg !3783
    #dbg_value(i32 %47, !3776, !DIExpression(), !3784)
  %48 = tail call i32 @BtlCharApi_GetChara(i32 noundef %44) #9, !dbg !3785
    #dbg_value(i32 %48, !3778, !DIExpression(), !3784)
  %49 = tail call i64 @Port_CharaPowerValue(i32 noundef %48, i32 noundef %47) #9, !dbg !3786
    #dbg_assign(i1 poison, !3787, !DIExpression(), !3735, ptr %4, !DIExpression(), !3797)
    #dbg_value(i64 %49, !3793, !DIExpression(), !3797)
  call void @llvm.lifetime.start.p0(ptr nonnull %4), !dbg !3799
    #dbg_value(i32 0, !3794, !DIExpression(), !3797)
  %50 = icmp slt i64 %49, 1, !dbg !3800
  br i1 %50, label %80, label %51, !dbg !3802

51:                                               ; preds = %46
    #dbg_value(i32 0, !3794, !DIExpression(), !3797)
    #dbg_value(i64 %49, !3793, !DIExpression(), !3797)
  %52 = icmp samesign ugt i64 %49, 10000000, !dbg !3803
  br i1 %52, label %53, label %61, !dbg !3804

53:                                               ; preds = %51, %53
  %54 = phi i32 [ %57, %53 ], [ 0, %51 ]
  %55 = phi i64 [ %56, %53 ], [ %49, %51 ]
    #dbg_value(i32 %54, !3794, !DIExpression(), !3797)
    #dbg_value(i64 %55, !3793, !DIExpression(), !3797)
  %56 = udiv i64 %55, 10, !dbg !3805
    #dbg_value(i64 %56, !3793, !DIExpression(), !3797)
  %57 = add nuw nsw i32 %54, 1, !dbg !3807
    #dbg_value(i32 %57, !3794, !DIExpression(), !3797)
  %58 = icmp ugt i64 %55, 100000009, !dbg !3808
  br i1 %58, label %53, label %59, !dbg !3809, !llvm.loop !3810

59:                                               ; preds = %53
  %60 = uitofp nneg i32 %57 to float, !dbg !3813
  br label %61, !dbg !3814

61:                                               ; preds = %59, %51
  %62 = phi i64 [ %49, %51 ], [ %56, %59 ]
  %63 = phi float [ 0.000000e+00, %51 ], [ %60, %59 ], !dbg !3815
  %64 = trunc nuw nsw i64 %62 to i32, !dbg !3814
  store volatile i32 %64, ptr %4, align 4, !dbg !3816, !DIAssignID !3817
    #dbg_assign(i32 %64, !3787, !DIExpression(), !3817, ptr %4, !DIExpression(), !3797)
  %65 = load volatile i32, ptr %4, align 4, !dbg !3818
  %66 = sitofp i32 %65 to float, !dbg !3819
  %67 = tail call float @Port_logf(float noundef %66) #9, !dbg !3820
  %68 = fmul float %67, 0x3FDBCB7B00000000, !dbg !3821
  %69 = fadd float %63, %68, !dbg !3822
  %70 = fmul float %69, 0x3FC9999980000000, !dbg !3823
    #dbg_value(float %70, !3795, !DIExpression(), !3797)
  %71 = fcmp olt float %70, 0x3FD9999980000000, !dbg !3824
  %72 = select i1 %71, float 0x3FD9999980000000, float %70, !dbg !3826
    #dbg_value(float %72, !3795, !DIExpression(), !3797)
  %73 = fcmp ogt float %72, 4.000000e+00, !dbg !3827
  %74 = select i1 %73, float 4.000000e+00, float %72, !dbg !3829
    #dbg_value(float %74, !3795, !DIExpression(), !3797)
  %75 = fmul float %74, 1.000000e+03, !dbg !3830
  %76 = fadd float %75, 5.000000e-01, !dbg !3831
  %77 = fptosi float %76 to i32, !dbg !3832
  %78 = sitofp i32 %77 to float, !dbg !3833
  %79 = fmul float %78, 0x3F50624DC0000000, !dbg !3834
  br label %80, !dbg !3835

80:                                               ; preds = %61, %46
  %81 = phi float [ %79, %61 ], [ 0x3FEFFFFFE0000000, %46 ], !dbg !3836
  call void @llvm.lifetime.end.p0(ptr nonnull %4), !dbg !3837
  br label %82, !dbg !3838

82:                                               ; preds = %35, %80
  %83 = phi float [ %81, %80 ], [ 0x3FEFFFFFE0000000, %35 ], !dbg !3839
    #dbg_value(float %83, !3663, !DIExpression(), !3737)
  %84 = icmp eq i8 %41, 0, !dbg !3840
  %85 = icmp eq i8 %39, 4
  %86 = select i1 %84, i1 %85, i1 false, !dbg !3842
  br i1 %86, label %434, label %87, !dbg !3842

87:                                               ; preds = %82
    #dbg_value(i8 %39, !3660, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3737)
    #dbg_value(i8 %41, !3661, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3737)
  %88 = icmp ne i8 %41, 0, !dbg !3843
  %89 = icmp eq i8 %39, 9
  %90 = select i1 %88, i1 %89, i1 false, !dbg !3844
  br i1 %90, label %434, label %91, !dbg !3844

91:                                               ; preds = %87
  %92 = icmp slt i16 %37, 0, !dbg !3845
  br i1 %92, label %99, label %93, !dbg !3847

93:                                               ; preds = %91
  %94 = tail call i32 @__fpclassifyf(float noundef %43) #9, !dbg !3848
  %95 = and i32 %94, 256, !dbg !3849
  %96 = icmp ne i32 %95, 0, !dbg !3850
  %97 = fcmp ole float %43, 0.000000e+00
  %98 = select i1 %96, i1 true, i1 %97, !dbg !3851
  br i1 %98, label %99, label %105, !dbg !3851

99:                                               ; preds = %91, %93
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 64, !dbg !3852
  %101 = load i16, ptr addrspace(271) %100, align 2, !dbg !3854
    #dbg_value(i16 %101, !3659, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3737)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 80, !dbg !3855
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !3856
    #dbg_value(float %103, !3662, !DIExpression(), !3737)
    #dbg_value(i16 %101, !3659, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3737)
  %104 = icmp slt i16 %101, 0, !dbg !3857
  br i1 %104, label %434, label %105, !dbg !3859

105:                                              ; preds = %93, %99
  %106 = phi i16 [ %101, %99 ], [ %37, %93 ]
  %107 = phi float [ %103, %99 ], [ %43, %93 ]
  %108 = zext nneg i16 %106 to i32, !dbg !3737
  %109 = tail call i32 @__fpclassifyf(float noundef %107) #9, !dbg !3860
  %110 = and i32 %109, 256, !dbg !3861
  %111 = icmp ne i32 %110, 0, !dbg !3862
  %112 = fcmp ole float %107, 0.000000e+00
  %113 = or i1 %112, %111, !dbg !3863
  br i1 %113, label %434, label %114, !dbg !3863

114:                                              ; preds = %105
  %115 = icmp eq i16 %106, 12, !dbg !3864
  br i1 %115, label %120, label %116, !dbg !3865

116:                                              ; preds = %114
  switch i16 %106, label %118 [
    i16 6, label %120
    i16 8, label %119
    i16 4, label %117
  ], !dbg !3866

117:                                              ; preds = %116
  br label %120, !dbg !3866

118:                                              ; preds = %116
  br label %120, !dbg !3867

119:                                              ; preds = %116
  br label %120, !dbg !3868

120:                                              ; preds = %117, %116, %119, %118, %114
  %121 = phi float [ 1.800000e+02, %114 ], [ 1.100000e+02, %116 ], [ 3.000000e+01, %118 ], [ 8.000000e+01, %119 ], [ 5.000000e+01, %117 ], !dbg !3869
    #dbg_value(float %121, !3664, !DIExpression(), !3737)
    #dbg_value(float %107, !3870, !DIExpression(), !3877)
    #dbg_value(float 2.500000e-01, !3875, !DIExpression(), !3877)
    #dbg_value(float 3.000000e+00, !3876, !DIExpression(), !3877)
  %122 = fcmp olt float %107, 2.500000e-01, !dbg !3879
  %123 = fcmp ogt float %107, 3.000000e+00, !dbg !3880
  %124 = select i1 %123, float 3.000000e+00, float %107, !dbg !3880
  %125 = select i1 %122, float 2.500000e-01, float %124, !dbg !3880
    #dbg_value(float %125, !3662, !DIExpression(), !3737)
  %126 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 52) #9, !dbg !3881
  %127 = load i32, ptr addrspace(271) %10, align 16, !dbg !3882
  %128 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !3883
  store i32 %127, ptr %128, align 4, !dbg !3884, !DIAssignID !3885
    #dbg_assign(i32 %127, !3667, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3885, ptr %128, !DIExpression(), !3737)
  %129 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !3886
  store i32 %108, ptr %129, align 4, !dbg !3887, !DIAssignID !3888
    #dbg_assign(i32 %108, !3667, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3888, ptr %129, !DIExpression(), !3737)
  %130 = load i32, ptr addrspace(271) %31, align 16, !dbg !3889
  switch i32 %130, label %434 [
    i32 1, label %131
    i32 0, label %320
  ], !dbg !3890

131:                                              ; preds = %120
  %132 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !3891
    #dbg_value(ptr addrspace(271) %132, !3685, !DIExpression(), !3740)
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 16, !dbg !3892
  %134 = load float, ptr addrspace(271) %133, align 16, !dbg !3893
  %135 = load float, ptr addrspace(271) %132, align 16, !dbg !3894
  %136 = fsub float %134, %135, !dbg !3895
    #dbg_value(float %136, !3688, !DIExpression(), !3740)
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 24, !dbg !3896
  %138 = load float, ptr addrspace(271) %137, align 8, !dbg !3896
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 8, !dbg !3897
  %140 = load float, ptr addrspace(271) %139, align 8, !dbg !3897
  %141 = fsub float %138, %140, !dbg !3898
    #dbg_value(float %141, !3689, !DIExpression(), !3740)
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 20, !dbg !3899
  %143 = load float, ptr addrspace(271) %142, align 4, !dbg !3899
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 4, !dbg !3900
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !3900
  %146 = fsub float %143, %145, !dbg !3901
    #dbg_value(float %146, !3690, !DIExpression(), !3740)
  %147 = fmul float %136, %136, !dbg !3902
  %148 = fmul float %141, %141, !dbg !3903
  %149 = fadd float %147, %148, !dbg !3904
  %150 = call float @Port_sqrtf(float noundef %149) #9, !dbg !3905
    #dbg_value(float %150, !3691, !DIExpression(), !3740)
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 32, !dbg !3906
  %152 = load float, ptr addrspace(271) %151, align 16, !dbg !3906
  %153 = fmul float %83, %152, !dbg !3907
    #dbg_value(float %153, !3870, !DIExpression(), !3908)
    #dbg_value(float 1.000000e+01, !3875, !DIExpression(), !3908)
    #dbg_value(float 2.400000e+02, !3876, !DIExpression(), !3908)
  %154 = fcmp olt float %153, 1.000000e+01, !dbg !3910
  %155 = fcmp ogt float %153, 2.400000e+02, !dbg !3911
  %156 = select i1 %155, float 2.400000e+02, float %153, !dbg !3911
  %157 = select i1 %154, float 1.000000e+01, float %156, !dbg !3911
    #dbg_value(float %157, !3692, !DIExpression(), !3740)
    #dbg_value(i32 -1, !3694, !DIExpression(), !3740)
    #dbg_value(i32 -1, !3695, !DIExpression(), !3740)
    #dbg_value(i32 0, !3696, !DIExpression(), !3740)
    #dbg_value(i32 0, !3697, !DIExpression(), !3740)
    #dbg_value(i32 0, !3698, !DIExpression(), !3740)
  %158 = fmul float %157, 5.000000e-01, !dbg !3912
    #dbg_value(float %158, !3913, !DIExpression(), !3919)
    #dbg_value(float 1.000000e+01, !3918, !DIExpression(), !3919)
    #dbg_value(i32 poison, !3699, !DIExpression(), !3740)
  call void @llvm.lifetime.start.p0(ptr nonnull %7), !dbg !3921
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(40) %7, i8 0, i64 40, i1 false), !dbg !3922, !DIAssignID !3923
    #dbg_value(float 0.000000e+00, !3700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float 0.000000e+00, !3700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_assign(i8 0, !3700, !DIExpression(DW_OP_LLVM_fragment, 64, 320), !3923, ptr %7, !DIExpression(), !3740)
    #dbg_value(float 0.000000e+00, !3701, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float 0.000000e+00, !3701, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_assign(i8 0, !3701, !DIExpression(DW_OP_LLVM_fragment, 64, 320), !3924, ptr poison, !DIExpression(), !3740)
  call void @llvm.lifetime.start.p0(ptr nonnull %8), !dbg !3921
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(40) %8, i8 0, i64 40, i1 false), !dbg !3925, !DIAssignID !3926
    #dbg_value(float 0.000000e+00, !3702, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float 0.000000e+00, !3702, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_assign(i8 0, !3702, !DIExpression(DW_OP_LLVM_fragment, 64, 320), !3926, ptr %8, !DIExpression(), !3740)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #8, !dbg !3921
  %159 = fcmp ult float %150, 1.000000e+01, !dbg !3927
  br i1 %159, label %287, label %160, !dbg !3928

160:                                              ; preds = %131
  %161 = fcmp ogt float %158, 1.000000e+01, !dbg !3929
  %162 = select i1 %161, float %158, float 1.000000e+01, !dbg !3930
  %163 = fdiv float %150, %162, !dbg !3931
  %164 = fptosi float %163 to i32, !dbg !3932
    #dbg_value(i32 %164, !3699, !DIExpression(), !3740)
  %165 = call i32 @llvm.smax.i32(i32 %164, i32 24), !dbg !3933
    #dbg_value(i32 %165, !3699, !DIExpression(), !3740)
  %166 = call i32 @llvm.umin.i32(i32 %165, i32 64), !dbg !3935
    #dbg_value(i32 %166, !3699, !DIExpression(), !3740)
  %167 = uitofp nneg i32 %166 to float
  %168 = fmul float %150, 0x3FC9999980000000
  %169 = fcmp ogt float %168, 3.000000e+01
  %170 = select i1 %169, float 3.000000e+01, float %168
    #dbg_value(i32 0, !3693, !DIExpression(), !3740)
    #dbg_value(i32 -1, !3694, !DIExpression(), !3740)
    #dbg_value(i32 -1, !3695, !DIExpression(), !3740)
    #dbg_value(i32 0, !3696, !DIExpression(), !3740)
    #dbg_value(i32 0, !3697, !DIExpression(), !3740)
    #dbg_value(i32 0, !3698, !DIExpression(), !3740)
    #dbg_value(float 0.000000e+00, !3702, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float 0.000000e+00, !3702, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_value(float 0.000000e+00, !3700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float 0.000000e+00, !3700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_value(float 0.000000e+00, !3701, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 240
  %172 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %173 = fmul float %157, 1.500000e+00
  %174 = getelementptr inbounds nuw i8, ptr %9, i64 8
  br label %175, !dbg !3937

175:                                              ; preds = %160, %221
  %176 = phi i32 [ 0, %160 ], [ %232, %221 ]
  %177 = phi i32 [ -1, %160 ], [ %231, %221 ]
  %178 = phi i32 [ -1, %160 ], [ %230, %221 ]
  %179 = phi i32 [ 0, %160 ], [ %229, %221 ]
  %180 = phi i32 [ 0, %160 ], [ %228, %221 ]
  %181 = phi i32 [ 0, %160 ], [ %227, %221 ]
  %182 = phi float [ 0.000000e+00, %160 ], [ %226, %221 ]
  %183 = phi float [ 0.000000e+00, %160 ], [ %225, %221 ]
  %184 = phi float [ 0.000000e+00, %160 ], [ %224, %221 ]
  %185 = phi float [ 0.000000e+00, %160 ], [ %223, %221 ]
  %186 = phi float [ 0.000000e+00, %160 ], [ %222, %221 ]
    #dbg_value(i32 %176, !3693, !DIExpression(), !3740)
    #dbg_value(i32 %177, !3694, !DIExpression(), !3740)
    #dbg_value(i32 %178, !3695, !DIExpression(), !3740)
    #dbg_value(i32 %179, !3696, !DIExpression(), !3740)
    #dbg_value(i32 %180, !3697, !DIExpression(), !3740)
    #dbg_value(i32 %181, !3698, !DIExpression(), !3740)
    #dbg_value(float %182, !3702, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float %183, !3702, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_value(float %184, !3700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float %185, !3700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_value(float %186, !3701, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
  %187 = uitofp nneg i32 %176 to float, !dbg !3938
  %188 = fdiv float %187, %167, !dbg !3939
    #dbg_value(float %188, !3704, !DIExpression(), !3940)
    #dbg_value(float poison, !3708, !DIExpression(), !3940)
  %189 = load float, ptr addrspace(271) %144, align 4, !dbg !3941
  %190 = fmul float %146, %188, !dbg !3942
  %191 = fadd float %190, %189, !dbg !3943
    #dbg_value(float %191, !3709, !DIExpression(), !3940)
    #dbg_value(float poison, !3710, !DIExpression(), !3940)
  %192 = fmul float %150, %188, !dbg !3944
    #dbg_value(float 3.000000e+01, !3945, !DIExpression(), !3949)
    #dbg_value(float %168, !3948, !DIExpression(), !3949)
  %193 = fcmp ogt float %192, %170, !dbg !3951
  br i1 %193, label %194, label %221, !dbg !3952

194:                                              ; preds = %175
  %195 = load float, ptr addrspace(271) %139, align 8, !dbg !3953
  %196 = load float, ptr addrspace(271) %132, align 16, !dbg !3954
  %197 = fmul float %141, %188, !dbg !3955
  %198 = fadd float %197, %195, !dbg !3956
    #dbg_value(float %198, !3710, !DIExpression(), !3940)
  %199 = fmul float %136, %188, !dbg !3957
  %200 = fadd float %199, %196, !dbg !3958
    #dbg_value(float %200, !3708, !DIExpression(), !3940)
  %201 = load i32, ptr addrspace(271) %171, align 16, !dbg !3959
  %202 = call fastcc i32 @td_probe_event(i32 noundef %201, float noundef %200, float noundef %191, float noundef %198, ptr noundef %9) #10, !dbg !3960
  %203 = icmp eq i32 %202, 0, !dbg !3961
  br i1 %203, label %221, label %204, !dbg !3962

204:                                              ; preds = %194
  %205 = load float, ptr %172, align 4, !dbg !3963
  %206 = fsub float %205, %191, !dbg !3964
  %207 = fcmp oge float %206, -2.000000e+00, !dbg !3965
  %208 = fcmp olt float %206, %173
    #dbg_value(i1 %208, !3711, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3940)
  %209 = and i1 %207, %208, !dbg !3966
  br i1 %209, label %210, label %221, !dbg !3966

210:                                              ; preds = %204
  %211 = icmp eq i32 %179, 0, !dbg !3967
  br i1 %211, label %212, label %214, !dbg !3971

212:                                              ; preds = %210
    #dbg_value(i32 %176, !3698, !DIExpression(), !3740)
  %213 = load float, ptr %9, align 16, !dbg !3972
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(40) %8, ptr noundef nonnull align 8 dereferenceable(40) %174, i64 40, i1 false), !dbg !3972, !DIAssignID !3974
    #dbg_value(float %213, !3702, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float %205, !3702, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_assign(i1 poison, !3702, !DIExpression(DW_OP_LLVM_fragment, 64, 320), !3974, ptr %8, !DIExpression(), !3740)
  br label %214, !dbg !3975

214:                                              ; preds = %212, %210
  %215 = phi float [ %183, %210 ], [ %205, %212 ], !dbg !3740
  %216 = phi float [ %182, %210 ], [ %213, %212 ], !dbg !3740
  %217 = phi i32 [ %181, %210 ], [ %176, %212 ], !dbg !3740
    #dbg_value(i32 %217, !3698, !DIExpression(), !3740)
    #dbg_value(float %216, !3702, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float %215, !3702, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
  %218 = add nsw i32 %179, 1, !dbg !3976
    #dbg_value(i32 %218, !3696, !DIExpression(), !3740)
  %219 = icmp slt i32 %179, %180, !dbg !3977
  br i1 %219, label %221, label %220, !dbg !3979

220:                                              ; preds = %214
    #dbg_value(i32 %218, !3697, !DIExpression(), !3740)
    #dbg_value(i32 %217, !3694, !DIExpression(), !3740)
    #dbg_value(i32 %176, !3695, !DIExpression(), !3740)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(40) %7, ptr noundef nonnull align 8 dereferenceable(40) %8, i64 40, i1 false), !dbg !3980, !DIAssignID !3982
    #dbg_value(float %216, !3700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float %215, !3700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_assign(i1 poison, !3700, !DIExpression(DW_OP_LLVM_fragment, 64, 320), !3982, ptr %7, !DIExpression(), !3740)
    #dbg_value(float poison, !3701, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float %205, !3701, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_assign(i1 poison, !3701, !DIExpression(DW_OP_LLVM_fragment, 64, 320), !3983, ptr poison, !DIExpression(), !3740)
  br label %221, !dbg !3984

221:                                              ; preds = %175, %194, %204, %214, %220
  %222 = phi float [ %205, %220 ], [ %186, %214 ], [ %186, %204 ], [ %186, %194 ], [ %186, %175 ], !dbg !3740
  %223 = phi float [ %215, %220 ], [ %185, %214 ], [ %185, %204 ], [ %185, %194 ], [ %185, %175 ], !dbg !3740
  %224 = phi float [ %216, %220 ], [ %184, %214 ], [ %184, %204 ], [ %184, %194 ], [ %184, %175 ], !dbg !3740
  %225 = phi float [ %215, %220 ], [ %215, %214 ], [ %183, %204 ], [ %183, %194 ], [ %183, %175 ], !dbg !3925
  %226 = phi float [ %216, %220 ], [ %216, %214 ], [ %182, %204 ], [ %182, %194 ], [ %182, %175 ], !dbg !3925
  %227 = phi i32 [ %217, %220 ], [ %217, %214 ], [ %181, %204 ], [ %181, %194 ], [ %181, %175 ], !dbg !3985
  %228 = phi i32 [ %218, %220 ], [ %180, %214 ], [ %180, %204 ], [ %180, %194 ], [ %180, %175 ], !dbg !3740
  %229 = phi i32 [ %218, %220 ], [ %218, %214 ], [ 0, %204 ], [ 0, %194 ], [ 0, %175 ], !dbg !3986
  %230 = phi i32 [ %176, %220 ], [ %178, %214 ], [ %178, %204 ], [ %178, %194 ], [ %178, %175 ], !dbg !3740
  %231 = phi i32 [ %217, %220 ], [ %177, %214 ], [ %177, %204 ], [ %177, %194 ], [ %177, %175 ], !dbg !3740
    #dbg_value(i32 %231, !3694, !DIExpression(), !3740)
    #dbg_value(i32 %230, !3695, !DIExpression(), !3740)
    #dbg_value(i32 %229, !3696, !DIExpression(), !3740)
    #dbg_value(i32 %228, !3697, !DIExpression(), !3740)
    #dbg_value(i32 %227, !3698, !DIExpression(), !3740)
    #dbg_value(float %226, !3702, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float %225, !3702, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_value(float %224, !3700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float %223, !3700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_value(float %222, !3701, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
  %232 = add nuw nsw i32 %176, 1, !dbg !3987
    #dbg_value(i32 %232, !3693, !DIExpression(), !3740)
    #dbg_value(float %226, !3702, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float %225, !3702, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_value(float %224, !3700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float %223, !3700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
  %233 = icmp eq i32 %176, %166, !dbg !3988
  br i1 %233, label %234, label %175, !dbg !3989, !llvm.loop !3990

234:                                              ; preds = %221
    #dbg_value(i32 %231, !3694, !DIExpression(), !3740)
    #dbg_value(i32 %230, !3695, !DIExpression(), !3740)
    #dbg_value(i32 %228, !3697, !DIExpression(), !3740)
    #dbg_value(float %224, !3700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3740)
    #dbg_value(float %223, !3700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
    #dbg_value(float %222, !3701, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3740)
  %235 = icmp sgt i32 %228, 1, !dbg !3993
  %236 = icmp sgt i32 %230, %231
  %237 = select i1 %235, i1 %236, i1 false, !dbg !3994
  br i1 %237, label %238, label %287, !dbg !3994

238:                                              ; preds = %234
    #dbg_value(float %222, !3665, !DIExpression(), !3737)
  %239 = sitofp i32 %231 to float, !dbg !3995
  %240 = fdiv float %239, %167, !dbg !3996
    #dbg_value(float %240, !3712, !DIExpression(), !3997)
  %241 = sitofp i32 %230 to float, !dbg !3998
  %242 = fdiv float %241, %167, !dbg !3999
    #dbg_value(float %242, !3715, !DIExpression(), !3997)
  store i32 1, ptr %6, align 4, !dbg !4000, !DIAssignID !4001
    #dbg_assign(i32 1, !3667, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4001, ptr %6, !DIExpression(), !3737)
  %243 = load float, ptr addrspace(271) %132, align 16, !dbg !4002
  %244 = fmul float %136, %240, !dbg !4003
  %245 = fadd float %244, %243, !dbg !4004
  %246 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !4005
  store float %245, ptr %246, align 4, !dbg !4006, !DIAssignID !4007
    #dbg_assign(float %245, !3667, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4007, ptr %246, !DIExpression(), !3737)
  %247 = load float, ptr addrspace(271) %139, align 8, !dbg !4008
  %248 = fmul float %141, %240, !dbg !4009
  %249 = fadd float %248, %247, !dbg !4010
  %250 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !4011
  store float %249, ptr %250, align 4, !dbg !4012, !DIAssignID !4013
    #dbg_assign(float %249, !3667, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !4013, ptr %250, !DIExpression(), !3737)
  %251 = load float, ptr addrspace(271) %132, align 16, !dbg !4014
  %252 = fmul float %136, %242, !dbg !4015
  %253 = fadd float %252, %251, !dbg !4016
  %254 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !4017
  store float %253, ptr %254, align 4, !dbg !4018, !DIAssignID !4019
    #dbg_assign(float %253, !3667, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4019, ptr %254, !DIExpression(), !3737)
  %255 = load float, ptr addrspace(271) %139, align 8, !dbg !4020
  %256 = fmul float %141, %242, !dbg !4021
  %257 = fadd float %256, %255, !dbg !4022
  %258 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !4023
  store float %257, ptr %258, align 4, !dbg !4024, !DIAssignID !4025
    #dbg_assign(float %257, !3667, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !4025, ptr %258, !DIExpression(), !3737)
  %259 = fsub float %253, %245, !dbg !4026
    #dbg_value(float %259, !3716, !DIExpression(), !4027)
  %260 = fsub float %257, %249, !dbg !4028
    #dbg_value(float %260, !3718, !DIExpression(), !4027)
  %261 = fmul float %259, %259, !dbg !4029
  %262 = fmul float %260, %260, !dbg !4030
  %263 = fadd float %261, %262, !dbg !4031
  %264 = call float @Port_sqrtf(float noundef %263) #9, !dbg !4032
    #dbg_value(float %264, !3719, !DIExpression(), !4027)
  %265 = fcmp ogt float %264, 1.500000e+03, !dbg !4033
  br i1 %265, label %266, label %279, !dbg !4035

266:                                              ; preds = %238
  %267 = load float, ptr %246, align 4, !dbg !4036
  %268 = fmul float %259, 1.500000e+03, !dbg !4038
  %269 = fdiv float %268, %264, !dbg !4039
  %270 = fadd float %269, %267, !dbg !4040
  store float %270, ptr %254, align 4, !dbg !4041, !DIAssignID !4042
    #dbg_assign(float %270, !3667, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4042, ptr %254, !DIExpression(), !3737)
  %271 = load float, ptr %250, align 4, !dbg !4043
  %272 = fmul float %260, 1.500000e+03, !dbg !4044
  %273 = fdiv float %272, %264, !dbg !4045
  %274 = fadd float %273, %271, !dbg !4046
  store float %274, ptr %258, align 4, !dbg !4047, !DIAssignID !4048
    #dbg_assign(float %274, !3667, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !4048, ptr %258, !DIExpression(), !3737)
  %275 = fsub float %222, %223, !dbg !4049
  %276 = fmul float %275, 1.500000e+03, !dbg !4050
  %277 = fdiv float %276, %264, !dbg !4051
  %278 = fadd float %223, %277, !dbg !4052
    #dbg_value(float %278, !3665, !DIExpression(), !3737)
  br label %279, !dbg !4053

279:                                              ; preds = %266, %238
  %280 = phi float [ %278, %266 ], [ %222, %238 ], !dbg !4054
    #dbg_value(float %280, !3665, !DIExpression(), !3737)
  store float %224, ptr %5, align 16, !dbg !4055, !DIAssignID !4056
  %281 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !4055
  store float %223, ptr %281, align 4, !dbg !4055, !DIAssignID !4057
  %282 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !4055
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(40) %282, ptr noundef nonnull align 8 dereferenceable(40) %7, i64 40, i1 false), !dbg !4055, !DIAssignID !4058
    #dbg_assign(float %224, !3666, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4056, ptr %5, !DIExpression(), !3737)
    #dbg_assign(float %223, !3666, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4057, ptr %281, !DIExpression(), !3737)
    #dbg_assign(i1 poison, !3666, !DIExpression(DW_OP_LLVM_fragment, 64, 320), !4058, ptr %282, !DIExpression(), !3737)
  %283 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !4059
  store float %223, ptr %283, align 4, !dbg !4060, !DIAssignID !4061
    #dbg_assign(float %223, !3667, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4061, ptr %283, !DIExpression(), !3737)
  %284 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !4062
  store float %157, ptr %284, align 4, !dbg !4063, !DIAssignID !4064
    #dbg_assign(float %157, !3667, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !4064, ptr %284, !DIExpression(), !3737)
    #dbg_value(float 6.000000e+01, !3945, !DIExpression(), !4065)
    #dbg_value(float %158, !3948, !DIExpression(), !4065)
  %285 = fcmp ogt float %158, 6.000000e+01, !dbg !4067
  %286 = select i1 %285, float 6.000000e+01, float %158, !dbg !4068
    #dbg_assign(float %286, !3667, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !4069, ptr %319, !DIExpression(), !3737)
  br label %316, !dbg !4070

287:                                              ; preds = %131, %234
  %288 = icmp eq i32 %2, 0, !dbg !4071
  br i1 %288, label %433, label %289, !dbg !4074

289:                                              ; preds = %287
  %290 = call fastcc i32 @td_contact_ground(ptr noundef %0, ptr noundef %1, i32 noundef 1, ptr noundef %5) #10, !dbg !4075
  %291 = icmp eq i32 %290, 0, !dbg !4076
  br i1 %291, label %433, label %292, !dbg !4077

292:                                              ; preds = %289
  %293 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !4078
  %294 = load float, ptr %293, align 4, !dbg !4078
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !4079
  %296 = load float, ptr addrspace(271) %295, align 4, !dbg !4079
  %297 = fsub float %294, %296, !dbg !4080
  %298 = fmul float %125, %121, !dbg !4081
  %299 = fmul float %83, %298, !dbg !4082
  %300 = fcmp ogt float %297, %299, !dbg !4083
  br i1 %300, label %433, label %301, !dbg !4084

301:                                              ; preds = %292
  %302 = load float, ptr addrspace(271) %11, align 16, !dbg !4085
  %303 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !4086
  store float %302, ptr %303, align 4, !dbg !4087, !DIAssignID !4088
    #dbg_assign(float %302, !3667, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4088, ptr %303, !DIExpression(), !3737)
  %304 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !4089
  store float %302, ptr %304, align 4, !dbg !4090, !DIAssignID !4091
    #dbg_assign(float %302, !3667, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4091, ptr %304, !DIExpression(), !3737)
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !4092
  %306 = load float, ptr addrspace(271) %305, align 8, !dbg !4093
  %307 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !4094
  store float %306, ptr %307, align 4, !dbg !4095, !DIAssignID !4096
    #dbg_assign(float %306, !3667, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !4096, ptr %307, !DIExpression(), !3737)
  %308 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !4097
  store float %306, ptr %308, align 4, !dbg !4098, !DIAssignID !4099
    #dbg_assign(float %306, !3667, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !4099, ptr %308, !DIExpression(), !3737)
  %309 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !4100
  store float %294, ptr %309, align 4, !dbg !4101, !DIAssignID !4102
    #dbg_assign(float %294, !3667, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4102, ptr %309, !DIExpression(), !3737)
    #dbg_value(float %299, !3870, !DIExpression(), !4103)
    #dbg_value(float 1.000000e+01, !3875, !DIExpression(), !4103)
    #dbg_value(float 6.000000e+02, !3876, !DIExpression(), !4103)
  %310 = fcmp olt float %299, 1.000000e+01, !dbg !4105
  %311 = fcmp ogt float %299, 6.000000e+02, !dbg !4106
  %312 = select i1 %311, float 6.000000e+02, float %299, !dbg !4106
  %313 = select i1 %310, float 1.000000e+01, float %312, !dbg !4106
  %314 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !4107
  store float %313, ptr %314, align 4, !dbg !4108, !DIAssignID !4109
    #dbg_assign(float %313, !3667, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !4109, ptr %314, !DIExpression(), !3737)
  %315 = fmul float %313, 0x3FD3333320000000, !dbg !4110
    #dbg_assign(float %315, !3667, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !4069, ptr %319, !DIExpression(), !3737)
  br label %316

316:                                              ; preds = %279, %301
  %317 = phi float [ %286, %279 ], [ %315, %301 ]
  %318 = phi float [ %280, %279 ], [ 0.000000e+00, %301 ], !dbg !3737
  %319 = getelementptr inbounds nuw i8, ptr %6, i64 40, !dbg !4111
  store float %317, ptr %319, align 4, !dbg !4111, !DIAssignID !4069
    #dbg_value(float %318, !3665, !DIExpression(), !3737)
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #8, !dbg !4112
  call void @llvm.lifetime.end.p0(ptr nonnull %8), !dbg !4112
  call void @llvm.lifetime.end.p0(ptr nonnull %7), !dbg !4112
  br label %383

320:                                              ; preds = %120
  %321 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !4113
    #dbg_value(ptr addrspace(271) %321, !3720, !DIExpression(), !4114)
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 16, !dbg !4115
  %323 = load float, ptr addrspace(271) %322, align 16, !dbg !4116
    #dbg_value(float %323, !3723, !DIExpression(), !4114)
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 116, !dbg !4117
  %325 = load float, ptr addrspace(271) %324, align 4, !dbg !4118
    #dbg_value(float %325, !3724, !DIExpression(), !4114)
  %326 = call i32 @__fpclassifyf(float noundef %323) #9, !dbg !4119
  %327 = and i32 %326, 256, !dbg !4121
  %328 = icmp ne i32 %327, 0, !dbg !4122
  %329 = fcmp olt float %323, 0.000000e+00
  %330 = or i1 %329, %328, !dbg !4123
  %331 = select i1 %330, float 0.000000e+00, float %323, !dbg !4123
    #dbg_value(float %331, !3723, !DIExpression(), !4114)
  %332 = call i32 @__fpclassifyf(float noundef %325) #9, !dbg !4124
  %333 = and i32 %332, 256, !dbg !4126
  %334 = icmp ne i32 %333, 0, !dbg !4127
  %335 = fcmp ole float %325, 0.000000e+00
  %336 = select i1 %334, i1 true, i1 %335, !dbg !4128
  %337 = select i1 %336, float 1.000000e+00, float %325, !dbg !4128
    #dbg_value(float %337, !3724, !DIExpression(), !4114)
  %338 = fmul float %125, %121, !dbg !4129
  %339 = fmul float %331, %337, !dbg !4130
    #dbg_value(float %338, !3913, !DIExpression(), !4131)
    #dbg_value(float %339, !3918, !DIExpression(), !4131)
  %340 = fcmp ogt float %338, %339, !dbg !4133
  %341 = select i1 %340, float %338, float %339, !dbg !4134
  %342 = fmul float %83, %341, !dbg !4135
    #dbg_value(float %342, !3727, !DIExpression(), !4136)
    #dbg_value(float %342, !3870, !DIExpression(), !4137)
    #dbg_value(float 1.000000e+01, !3875, !DIExpression(), !4137)
    #dbg_value(float 6.000000e+02, !3876, !DIExpression(), !4137)
  %343 = fcmp olt float %342, 1.000000e+01, !dbg !4139
  %344 = fcmp ogt float %342, 6.000000e+02, !dbg !4140
  %345 = select i1 %344, float 6.000000e+02, float %342, !dbg !4140
  %346 = select i1 %343, float 1.000000e+01, float %345, !dbg !4140
    #dbg_value(float %346, !3725, !DIExpression(), !4114)
  %347 = call fastcc i32 @td_contact_ground(ptr noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %5) #10, !dbg !4141
  %348 = icmp eq i32 %347, 0, !dbg !4143
  br i1 %348, label %434, label %349, !dbg !4144

349:                                              ; preds = %320
  %350 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !4145
  %351 = load float, ptr %350, align 4, !dbg !4145
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !4146
  %353 = load float, ptr addrspace(271) %352, align 4, !dbg !4146
  %354 = fsub float %351, %353, !dbg !4147
    #dbg_value(float 0.000000e+00, !3913, !DIExpression(), !4148)
    #dbg_value(float %354, !3918, !DIExpression(), !4148)
  %355 = fcmp olt float %354, 0.000000e+00, !dbg !4150
  %356 = select i1 %355, float 0.000000e+00, float %354, !dbg !4151
    #dbg_value(float %356, !3726, !DIExpression(), !4114)
  %357 = fcmp ult float %356, %346, !dbg !4152
  br i1 %357, label %358, label %434, !dbg !4154

358:                                              ; preds = %349
  %359 = load float, ptr addrspace(271) %11, align 16, !dbg !4155
  %360 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !4156
  store float %359, ptr %360, align 4, !dbg !4157, !DIAssignID !4158
    #dbg_assign(float %359, !3667, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4158, ptr %360, !DIExpression(), !3737)
  %361 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !4159
  store float %359, ptr %361, align 4, !dbg !4160, !DIAssignID !4161
    #dbg_assign(float %359, !3667, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4161, ptr %361, !DIExpression(), !3737)
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !4162
  %363 = load float, ptr addrspace(271) %362, align 8, !dbg !4163
  %364 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !4164
  store float %363, ptr %364, align 4, !dbg !4165, !DIAssignID !4166
    #dbg_assign(float %363, !3667, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !4166, ptr %364, !DIExpression(), !3737)
  %365 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !4167
  store float %363, ptr %365, align 4, !dbg !4168, !DIAssignID !4169
    #dbg_assign(float %363, !3667, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !4169, ptr %365, !DIExpression(), !3737)
  %366 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !4170
  store float %351, ptr %366, align 4, !dbg !4171, !DIAssignID !4172
    #dbg_assign(float %351, !3667, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4172, ptr %366, !DIExpression(), !3737)
  %367 = fmul float %346, %346, !dbg !4173
  %368 = fmul float %356, %356, !dbg !4174
  %369 = fsub float %367, %368, !dbg !4175
  %370 = call float @Port_sqrtf(float noundef %369) #9, !dbg !4176
  %371 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !4177
  store float %370, ptr %371, align 4, !dbg !4178, !DIAssignID !4179
    #dbg_assign(float %370, !3667, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !4179, ptr %371, !DIExpression(), !3737)
  %372 = fsub float %346, %356, !dbg !4180
  %373 = icmp eq i16 %106, 6, !dbg !4181
  %374 = or i1 %373, %115, !dbg !4182
  %375 = select i1 %374, float 0x3FD9999980000000, float 0x3FD3333320000000, !dbg !4183
  %376 = fmul float %375, %372, !dbg !4184
    #dbg_value(float 2.400000e+02, !3945, !DIExpression(), !4185)
    #dbg_value(float %376, !3948, !DIExpression(), !4185)
  %377 = fcmp ogt float %376, 2.400000e+02, !dbg !4187
  %378 = select i1 %377, float 2.400000e+02, float %376, !dbg !4188
  %379 = getelementptr inbounds nuw i8, ptr %6, i64 40, !dbg !4189
  store float %378, ptr %379, align 4, !dbg !4190, !DIAssignID !4191
    #dbg_assign(float %378, !3667, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !4191, ptr %379, !DIExpression(), !3737)
  %380 = fcmp uge float %370, 3.000000e+00, !dbg !4192
  %381 = fcmp uge float %378, 0x3FB9999980000000
  %382 = select i1 %380, i1 %381, i1 false, !dbg !4194
  br i1 %382, label %383, label %434

383:                                              ; preds = %316, %358
  %384 = phi float [ %318, %316 ], [ 0.000000e+00, %358 ], !dbg !3737
    #dbg_value(float %384, !3665, !DIExpression(), !3737)
  %385 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !4195
  %386 = load float, ptr %385, align 16, !dbg !4196
  %387 = fneg float %386, !dbg !4197
  %388 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !4198
  %389 = load float, ptr %388, align 4, !dbg !4198
  %390 = fdiv float %387, %389, !dbg !4199
  %391 = getelementptr inbounds nuw i8, ptr %6, i64 44, !dbg !4200
  store float %390, ptr %391, align 4, !dbg !4201, !DIAssignID !4202
    #dbg_assign(float %390, !3667, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !4202, ptr %391, !DIExpression(), !3737)
  %392 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !4203
  %393 = load float, ptr %392, align 8, !dbg !4203
  %394 = fneg float %393, !dbg !4204
  %395 = fdiv float %394, %389, !dbg !4205
  %396 = getelementptr inbounds nuw i8, ptr %6, i64 48, !dbg !4206
  store float %395, ptr %396, align 4, !dbg !4207, !DIAssignID !4208
    #dbg_assign(float %395, !3667, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !4208, ptr %396, !DIExpression(), !3737)
  %397 = load i32, ptr %6, align 4, !dbg !4209
  %398 = icmp eq i32 %397, 1, !dbg !4210
  br i1 %398, label %399, label %431, !dbg !4211

399:                                              ; preds = %383
  %400 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !4212
  %401 = load float, ptr %400, align 4, !dbg !4212
  %402 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !4213
  %403 = load float, ptr %402, align 4, !dbg !4213
  %404 = fsub float %401, %403, !dbg !4214
    #dbg_value(float %404, !3729, !DIExpression(), !4215)
  %405 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !4216
  %406 = load float, ptr %405, align 4, !dbg !4216
  %407 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !4217
  %408 = load float, ptr %407, align 4, !dbg !4217
  %409 = fsub float %406, %408, !dbg !4218
    #dbg_value(float %409, !3732, !DIExpression(), !4215)
  %410 = fmul float %404, %404, !dbg !4219
  %411 = fmul float %409, %409, !dbg !4220
  %412 = fadd float %410, %411, !dbg !4221
  %413 = call float @Port_sqrtf(float noundef %412) #9, !dbg !4222
    #dbg_value(float %413, !3733, !DIExpression(), !4215)
  %414 = fcmp ogt float %413, 1.000000e+00, !dbg !4223
  br i1 %414, label %415, label %420, !dbg !4224

415:                                              ; preds = %399
  %416 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !4225
  %417 = load float, ptr %416, align 4, !dbg !4225
  %418 = fsub float %384, %417, !dbg !4226
  %419 = fdiv float %418, %413, !dbg !4227
  br label %420, !dbg !4228

420:                                              ; preds = %399, %415
  %421 = phi float [ %419, %415 ], [ 0.000000e+00, %399 ], !dbg !4229
    #dbg_value(float %421, !3734, !DIExpression(), !4215)
  %422 = fcmp ugt float %413, 1.000000e+00, !dbg !4230
  br i1 %422, label %423, label %434, !dbg !4232

423:                                              ; preds = %420
  %424 = call float @Port_fabsf(float noundef %421) #9, !dbg !4233
  %425 = fcmp ogt float %424, 5.000000e-01, !dbg !4234
  br i1 %425, label %434, label %426, !dbg !4235

426:                                              ; preds = %423
  %427 = fdiv float %404, %413, !dbg !4236
  %428 = fmul float %427, %421, !dbg !4237
  store float %428, ptr %391, align 4, !dbg !4238, !DIAssignID !4239
    #dbg_assign(float %428, !3667, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !4239, ptr %391, !DIExpression(), !3737)
  %429 = fdiv float %409, %413, !dbg !4240
  %430 = fmul float %429, %421, !dbg !4241
  store float %430, ptr %396, align 4, !dbg !4242, !DIAssignID !4243
    #dbg_assign(float %430, !3667, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !4243, ptr %396, !DIExpression(), !3737)
  br label %431

431:                                              ; preds = %426, %383
  %432 = call i32 @Port_TerrainImpact(ptr noundef nonnull %6) #9, !dbg !4244
  br label %434, !dbg !4245

433:                                              ; preds = %289, %292, %287
    #dbg_value(float %318, !3665, !DIExpression(), !3737)
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #8, !dbg !4112
  call void @llvm.lifetime.end.p0(ptr nonnull %8), !dbg !4112
  call void @llvm.lifetime.end.p0(ptr nonnull %7), !dbg !4112
  br label %434

434:                                              ; preds = %433, %320, %349, %423, %420, %120, %99, %105, %82, %87, %3, %18, %22, %26, %30, %358, %431
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !4245
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !4245
  ret void, !dbg !4246
}

; Function Attrs: noimplicitfloat
declare !dbg !4247 dso_local i32 @EftHit_IsStoppedByHit(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4248 dso_local i32 @EftHit_NotifyBlastTask(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4251 dso_local void @BtlColl_PlayContactSound(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4252 dso_local void @BtlCharApi_ShakeCamsNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4253 dso_local void @BtlCharApi_RumbleNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgGround_ExtendBoxDown(ptr noundef %0) local_unnamed_addr #0 !dbg !4254 {
  %2 = alloca %union.EftDetVec, align 16, !DIAssignID !4261
    #dbg_assign(i1 poison, !4259, !DIExpression(), !4261, ptr %2, !DIExpression(), !4262)
  %3 = alloca %union.EftDetVec, align 16, !DIAssignID !4263
    #dbg_assign(i1 poison, !4260, !DIExpression(), !4263, ptr %3, !DIExpression(), !4262)
    #dbg_value(ptr %0, !4258, !DIExpression(), !4262)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !4264
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !4265
  call void @ColBox_GetCenter(ptr noundef %0, ptr noundef nonnull %2) #9, !dbg !4266
  call void @ColBox_GetHalf(ptr noundef %0, ptr noundef nonnull %3) #9, !dbg !4267
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4268
  %5 = load float, ptr %4, align 4, !dbg !4268
  %6 = fmul float %5, 2.000000e+00, !dbg !4269
  %7 = fadd float %6, 8.000000e+03, !dbg !4270
  %8 = fmul float %7, 5.000000e-01, !dbg !4271
  store float %8, ptr %4, align 4, !dbg !4272, !DIAssignID !4273
    #dbg_assign(float %8, !4260, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4273, ptr %4, !DIExpression(), !4262)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4274
  %10 = load float, ptr %9, align 4, !dbg !4274
  %11 = fadd float %10, %8, !dbg !4275
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !4276
  store float %11, ptr %12, align 4, !dbg !4277, !DIAssignID !4278
    #dbg_assign(float %11, !4259, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4278, ptr %12, !DIExpression(), !4262)
  call void @ColBox_SetCenterHalf(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %3) #9, !dbg !4279
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !4280
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !4280
  ret void, !dbg !4281
}

; Function Attrs: noimplicitfloat
declare !dbg !4282 dso_local void @ColBox_GetCenter(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4285 dso_local void @ColBox_GetHalf(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4286 dso_local void @ColBox_SetCenterHalf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgGround_TestTri(ptr noundef %0, ptr noundef %1, i32 noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !4289 {
    #dbg_value(ptr %0, !4294, !DIExpression(), !4310)
    #dbg_value(ptr %1, !4295, !DIExpression(), !4310)
    #dbg_value(i32 %2, !4296, !DIExpression(), !4310)
    #dbg_value(float %3, !4297, !DIExpression(), !4310)
    #dbg_value(i32 0, !4298, !DIExpression(), !4310)
    #dbg_value(i32 0, !4299, !DIExpression(), !4310)
  %5 = load float, ptr %1, align 16, !dbg !4311
    #dbg_value(float %5, !4300, !DIExpression(), !4310)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !4312
  %7 = load float, ptr %6, align 8, !dbg !4313
    #dbg_value(float %7, !4301, !DIExpression(), !4310)
  %8 = load float, ptr %0, align 16, !dbg !4314
    #dbg_value(float %8, !4302, !DIExpression(), !4310)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4315
  %10 = load float, ptr %9, align 8, !dbg !4316
    #dbg_value(float %10, !4303, !DIExpression(), !4310)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !4317
  %12 = load float, ptr %11, align 16, !dbg !4318
    #dbg_value(float %12, !4304, !DIExpression(), !4310)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !4319
  %14 = load float, ptr %13, align 8, !dbg !4320
    #dbg_value(float %14, !4305, !DIExpression(), !4310)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !4321
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !4322
  %17 = load float, ptr %16, align 4, !dbg !4322
  %18 = load float, ptr %15, align 16, !dbg !4323
  %19 = fmul float %8, %18, !dbg !4324
  %20 = fsub float %17, %19, !dbg !4325
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !4326
  %22 = load float, ptr %21, align 8, !dbg !4326
  %23 = fmul float %10, %22, !dbg !4327
  %24 = fsub float %20, %23, !dbg !4328
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !4329
  %26 = load float, ptr %25, align 4, !dbg !4329
  %27 = fdiv float %24, %26, !dbg !4330
    #dbg_value(float %27, !4306, !DIExpression(), !4310)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !4331
  %29 = load float, ptr %28, align 16, !dbg !4332
    #dbg_value(float %29, !4307, !DIExpression(), !4310)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !4333
  %31 = load float, ptr %30, align 8, !dbg !4334
    #dbg_value(float %31, !4308, !DIExpression(), !4310)
  %32 = fsub float %12, %5, !dbg !4335
  %33 = fsub float %10, %7, !dbg !4336
  %34 = fmul float %33, %32, !dbg !4337
  %35 = fsub float %14, %7, !dbg !4338
  %36 = fsub float %8, %5, !dbg !4339
  %37 = fmul float %36, %35, !dbg !4340
  %38 = fsub float %34, %37, !dbg !4341
    #dbg_value(float %38, !4309, !DIExpression(), !4310)
  %39 = fcmp ugt float %38, 0x3F50624DC0000000, !dbg !4342
  br i1 %39, label %59, label %40, !dbg !4344

40:                                               ; preds = %4
  %41 = fsub float %29, %12, !dbg !4345
  %42 = fsub float %10, %14, !dbg !4347
  %43 = fmul float %42, %41, !dbg !4348
  %44 = fsub float %31, %14, !dbg !4349
  %45 = fsub float %8, %12, !dbg !4350
  %46 = fmul float %45, %44, !dbg !4351
  %47 = fsub float %43, %46, !dbg !4352
    #dbg_value(float %47, !4309, !DIExpression(), !4310)
  %48 = fcmp ugt float %47, 0x3F50624DC0000000, !dbg !4353
  br i1 %48, label %59, label %49, !dbg !4355

49:                                               ; preds = %40
  %50 = fsub float %5, %29, !dbg !4356
  %51 = fsub float %10, %31, !dbg !4358
  %52 = fmul float %50, %51, !dbg !4359
  %53 = fsub float %7, %31, !dbg !4360
  %54 = fsub float %8, %29, !dbg !4361
  %55 = fmul float %54, %53, !dbg !4362
  %56 = fsub float %52, %55, !dbg !4363
    #dbg_value(float %56, !4309, !DIExpression(), !4310)
  %57 = fcmp ugt float %56, 0x3F50624DC0000000, !dbg !4364
  br i1 %57, label %59, label %58, !dbg !4366

58:                                               ; preds = %49
    #dbg_value(i32 1, !4299, !DIExpression(), !4310)
  br label %59, !dbg !4367

59:                                               ; preds = %40, %58, %49, %4
  %60 = phi i1 [ true, %58 ], [ false, %49 ], [ false, %40 ], [ false, %4 ], !dbg !4310
    #dbg_value(i32 poison, !4299, !DIExpression(), !4310)
  %61 = fcmp olt float %3, %27, !dbg !4369
  br i1 %61, label %62, label %70, !dbg !4371

62:                                               ; preds = %59
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4372
  %64 = load float, ptr %63, align 4, !dbg !4372
  %65 = fcmp olt float %27, %64, !dbg !4373
  %66 = and i1 %60, %65, !dbg !4374
  br i1 %66, label %67, label %70, !dbg !4374

67:                                               ; preds = %62
  store float %27, ptr %63, align 4, !dbg !4375
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4377
  store i32 %2, ptr %68, align 16, !dbg !4378
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4379
  tail call void @Vec4_Copy(ptr noundef nonnull %69, ptr noundef nonnull %15) #9, !dbg !4380
    #dbg_value(i32 1, !4298, !DIExpression(), !4310)
  br label %70, !dbg !4381

70:                                               ; preds = %67, %62, %59
  %71 = phi i32 [ 1, %67 ], [ 0, %62 ], [ 0, %59 ], !dbg !4310
    #dbg_value(i32 %71, !4298, !DIExpression(), !4310)
  ret i32 %71, !dbg !4382
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgGround_Cb(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) #0 !dbg !4383 {
  %3 = alloca %struct.EftDetTri, align 16, !DIAssignID !4398
    #dbg_assign(i1 poison, !4396, !DIExpression(), !4398, ptr %3, !DIExpression(), !4399)
    #dbg_value(ptr %0, !4394, !DIExpression(), !4399)
    #dbg_value(ptr %1, !4395, !DIExpression(), !4399)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !4400
  %4 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !4401
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4401
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !4402
  %7 = load i32, ptr %6, align 4, !dbg !4402
  %8 = tail call ptr @ColMesh_GetPoly(ptr noundef %5, i32 noundef %7) #9, !dbg !4403
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !4404
    #dbg_value(ptr addrspace(271) %9, !4397, !DIExpression(), !4399)
  %10 = load i32, ptr addrspace(271) %9, align 16, !dbg !4405
  %11 = and i32 %10, 134217728, !dbg !4407
  %12 = icmp eq i32 %11, 0, !dbg !4408
  br i1 %12, label %13, label %30, !dbg !4409

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !4410
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !4412
  %16 = tail call float @Vec3_Dot(ptr noundef nonnull @D_002EC2E0, ptr noundef %15) #9, !dbg !4413
  %17 = fcmp olt float %16, 0.000000e+00, !dbg !4414
  br i1 %17, label %18, label %30, !dbg !4415

18:                                               ; preds = %13
  %19 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !4416
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !4416
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !4417
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !4418
  call void @ColMesh_GetPolyVerts(ptr noundef %20, ptr noundef %8, ptr noundef nonnull %3, ptr noundef nonnull %21, ptr noundef nonnull %22) #9, !dbg !4419
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !4420
  call void @Vec4_Copy(ptr noundef nonnull %23, ptr noundef %15) #9, !dbg !4421
  %24 = load ptr addrspace(271), ptr %1, align 4, !dbg !4422
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !4423
  %26 = load i32, ptr addrspace(271) %9, align 16, !dbg !4424
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4425
  %28 = load float, ptr %27, align 4, !dbg !4425
  %29 = call i32 @StgGround_TestTri(ptr noundef %25, ptr noundef nonnull %3, i32 noundef %26, float noundef %28) #10, !dbg !4426
  br label %30, !dbg !4427

30:                                               ; preds = %13, %2, %18
  %31 = phi i32 [ 0, %2 ], [ %29, %18 ], [ 0, %13 ], !dbg !4399
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !4428
  ret i32 %31, !dbg !4429
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgGround_Probe(i32 noundef %0, ptr noundef %1, ptr noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !4430 {
  %5 = alloca %union.EftDetVec, align 16, !DIAssignID !4442
    #dbg_assign(i1 poison, !4259, !DIExpression(), !4442, ptr %5, !DIExpression(), !4443)
  %6 = alloca %union.EftDetVec, align 16, !DIAssignID !4445
  %7 = alloca %struct.StgGroundCtx, align 4, !DIAssignID !4446
    #dbg_assign(i1 poison, !4438, !DIExpression(), !4446, ptr %7, !DIExpression(), !4447)
  %8 = alloca %struct.EftDetBox, align 4, !DIAssignID !4448
    #dbg_assign(i1 poison, !4439, !DIExpression(), !4448, ptr %8, !DIExpression(), !4447)
  %9 = alloca %union.EftDetVec, align 16, !DIAssignID !4449
    #dbg_assign(i1 poison, !4440, !DIExpression(), !4449, ptr %9, !DIExpression(), !4447)
    #dbg_value(i32 %0, !4434, !DIExpression(), !4447)
    #dbg_value(ptr %1, !4435, !DIExpression(), !4447)
    #dbg_value(ptr %2, !4436, !DIExpression(), !4447)
    #dbg_value(float %3, !4437, !DIExpression(), !4447)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !4450
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #8, !dbg !4451
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #8, !dbg !4452
  %10 = icmp eq ptr %2, null, !dbg !4453
  br i1 %10, label %14, label %11, !dbg !4455

11:                                               ; preds = %4
  %12 = load float, ptr @D_002FEAFC, align 4, !dbg !4456
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !4458
  store float %12, ptr %13, align 4, !dbg !4459
  br label %14, !dbg !4460

14:                                               ; preds = %11, %4
  call void @ColBox_GetCenter(ptr noundef %1, ptr noundef nonnull %9) #9, !dbg !4461
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %8, ptr noundef nonnull align 4 dereferenceable(24) %1, i64 24, i1 false), !dbg !4462, !DIAssignID !4463
    #dbg_assign(i1 poison, !4439, !DIExpression(), !4463, ptr %8, !DIExpression(), !4447)
    #dbg_assign(i1 poison, !4260, !DIExpression(), !4445, ptr %6, !DIExpression(), !4443)
    #dbg_value(ptr %8, !4258, !DIExpression(), !4443)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !4464
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !4465
  call void @ColBox_GetCenter(ptr noundef nonnull %8, ptr noundef nonnull %5) #9, !dbg !4466
  call void @ColBox_GetHalf(ptr noundef nonnull %8, ptr noundef nonnull %6) #9, !dbg !4467
  %15 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !4468
  %16 = load float, ptr %15, align 4, !dbg !4468
  %17 = fmul float %16, 2.000000e+00, !dbg !4469
  %18 = fadd float %17, 8.000000e+03, !dbg !4470
  %19 = fmul float %18, 5.000000e-01, !dbg !4471
  store float %19, ptr %15, align 4, !dbg !4472, !DIAssignID !4473
    #dbg_assign(float %19, !4260, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4473, ptr %15, !DIExpression(), !4443)
  %20 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !4474
  %21 = load float, ptr %20, align 4, !dbg !4474
  %22 = fadd float %21, %19, !dbg !4475
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !4476
  store float %22, ptr %23, align 4, !dbg !4477, !DIAssignID !4478
    #dbg_assign(float %22, !4259, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4478, ptr %23, !DIExpression(), !4443)
  call void @ColBox_SetCenterHalf(ptr noundef nonnull %8, ptr noundef nonnull %5, ptr noundef nonnull %6) #9, !dbg !4479
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !4480
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !4480
    #dbg_assign(i64 0, !4438, !DIExpression(), !4481, ptr addrspace(271) poison, !DIExpression(), !4447)
  %24 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4482
  store ptr addrspace(271) %24, ptr %7, align 4, !dbg !4483, !DIAssignID !4484
    #dbg_assign(ptr addrspace(271) %24, !4438, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4484, ptr %7, !DIExpression(), !4447)
  %25 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !4485
  store float %3, ptr %25, align 4, !dbg !4486, !DIAssignID !4487
    #dbg_assign(float %3, !4438, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4487, ptr %25, !DIExpression(), !4447)
  %26 = call i32 @BtlStage_FindZoneNear(i32 noundef %0, ptr noundef nonnull %9) #9, !dbg !4488
  %27 = call ptr @BtlStage_GetZone(i32 noundef %26) #9, !dbg !4489
    #dbg_value(ptr addrspace(271) poison, !4441, !DIExpression(), !4447)
  call void @StgCol_SetModeAll() #9, !dbg !4490
  %28 = call i32 @StgCol_QueryZone(ptr noundef nonnull @gStgGroundResult, ptr noundef %27, ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @StgGround_Cb) #9, !dbg !4491
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #8, !dbg !4492
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #8, !dbg !4492
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !4492
  ret void, !dbg !4493
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgGround_UpdateFighter(ptr noundef %0) local_unnamed_addr #0 !dbg !4494 {
  %2 = alloca %struct.EftDetBox, align 4, !DIAssignID !4515
    #dbg_assign(i1 poison, !4499, !DIExpression(), !4515, ptr %2, !DIExpression(), !4516)
  %3 = alloca %union.EftDetVec, align 16, !DIAssignID !4517
    #dbg_assign(i1 poison, !4500, !DIExpression(), !4517, ptr %3, !DIExpression(), !4516)
  %4 = alloca %union.EftDetVec, align 16, !DIAssignID !4518
    #dbg_assign(i1 poison, !4501, !DIExpression(), !4518, ptr %4, !DIExpression(), !4516)
  %5 = alloca %union.EftDetVec, align 16, !DIAssignID !4519
    #dbg_assign(i1 poison, !4502, !DIExpression(), !4519, ptr %5, !DIExpression(), !4516)
    #dbg_value(ptr %0, !4498, !DIExpression(), !4516)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !4520
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !4521
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !4522
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull align 16 dereferenceable(16) @__const.StgGround_UpdateFighter.extent, i64 16, i1 false), !dbg !4523, !DIAssignID !4524
    #dbg_assign(i1 poison, !4501, !DIExpression(), !4524, ptr %4, !DIExpression(), !4516)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !4525
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) @__const.StgGround_UpdateFighter.hitPos, i64 16, i1 false), !dbg !4526, !DIAssignID !4527
    #dbg_assign(i1 poison, !4502, !DIExpression(), !4527, ptr %5, !DIExpression(), !4516)
    #dbg_value(ptr addrspace(271) poison, !4503, !DIExpression(), !4516)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4000, !dbg !4528
  %7 = load ptr addrspace(271), ptr %6, align 16, !dbg !4529
    #dbg_value(ptr addrspace(271) %7, !4505, !DIExpression(), !4516)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 5728, !dbg !4530
  %9 = load ptr addrspace(271), ptr %8, align 16, !dbg !4531
    #dbg_value(ptr addrspace(271) %9, !4506, !DIExpression(), !4516)
  %10 = icmp eq ptr addrspace(271) %7, null, !dbg !4532
  %11 = icmp eq ptr addrspace(271) %9, null
  %12 = select i1 %10, i1 true, i1 %11, !dbg !4534
  br i1 %12, label %37, label %13, !dbg !4534

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 2384, !dbg !4535
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !4536
    #dbg_value(ptr addrspace(271) %15, !4503, !DIExpression(), !4516)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 2416, !dbg !4537
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %16) #9, !dbg !4538
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !4539
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !4540
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4541
  store float %18, ptr %19, align 4, !dbg !4542, !DIAssignID !4543
    #dbg_assign(float %18, !4500, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4543, ptr %19, !DIExpression(), !4516)
  call void @ColBox_SetCenterHalf(ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %4) #9, !dbg !4544
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 98352, !dbg !4545
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !4546
  call void @Vec3_Copy(ptr noundef %21, ptr noundef nonnull %16) #9, !dbg !4547
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 212, !dbg !4548
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !4548
  %24 = load float, ptr addrspace(271) %17, align 4, !dbg !4549
  call void @StgGround_Probe(i32 noundef %23, ptr noundef nonnull %2, ptr noundef %21, float noundef %24) #10, !dbg !4550
  %25 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGroundResult, i64 12), align 4, !dbg !4551
  %26 = icmp eq i32 %25, 0, !dbg !4552
  br i1 %26, label %37, label %27, !dbg !4553

27:                                               ; preds = %13
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 98356, !dbg !4554
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !4554
  %30 = call ptr @BtlObj_GetNode(ptr noundef nonnull %0, i32 noundef 0) #9, !dbg !4555
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 68, !dbg !4555
  %32 = load float, ptr %31, align 4, !dbg !4555
  %33 = fcmp olt float %29, %32, !dbg !4556
  br i1 %33, label %34, label %37, !dbg !4557

34:                                               ; preds = %27
    #dbg_value(ptr %5, !4507, !DIExpression(), !4558)
  %35 = load i64, ptr getelementptr inbounds nuw (i8, ptr @gStgGroundResult, i64 24), align 8, !dbg !4559
  %36 = call i32 @StgCol_FirstBit(i64 noundef %35) #9, !dbg !4560
    #dbg_value(i32 %36, !4513, !DIExpression(), !4558)
    #dbg_value(ptr %0, !4514, !DIExpression(), !4558)
  call void @StgCol_FighterBreakObj(ptr noundef nonnull %0, i32 noundef %36, ptr noundef nonnull %5) #9, !dbg !4561
  br label %37, !dbg !4562

37:                                               ; preds = %13, %34, %27, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !4563
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !4563
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !4563
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !4563
  ret void, !dbg !4564
}

; Function Attrs: noimplicitfloat
declare !dbg !4565 dso_local void @Vec3_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4568 dso_local ptr @BtlObj_GetNode(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4579 dso_local void @StgCol_FighterBreakObj(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4582 dso_local i32 @Port_TerrainEnabled() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4586 dso_local i32 @__fpclassifyf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @td_probe_event(i32 noundef %0, float noundef %1, float noundef %2, float noundef %3, ptr noundef nonnull %4) unnamed_addr #0 !dbg !4590 {
  %6 = alloca %struct.EftDetBox, align 4, !DIAssignID !4601
    #dbg_assign(i1 poison, !4599, !DIExpression(), !4601, ptr %6, !DIExpression(), !4602)
  %7 = alloca float, align 4, !DIAssignID !4603
    #dbg_assign(i1 poison, !4600, !DIExpression(), !4603, ptr %7, !DIExpression(), !4602)
    #dbg_value(i32 %0, !4594, !DIExpression(), !4602)
    #dbg_value(float %1, !4595, !DIExpression(), !4602)
    #dbg_value(float %2, !4596, !DIExpression(), !4602)
    #dbg_value(float %3, !4597, !DIExpression(), !4602)
    #dbg_value(ptr %4, !4598, !DIExpression(), !4602)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !4604
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !4605
  %8 = tail call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 48) #9, !dbg !4606
  store float %1, ptr %4, align 16, !dbg !4607
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !4608
  store float %3, ptr %9, align 8, !dbg !4609
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !4610
  store float 1.000000e+00, ptr %10, align 4, !dbg !4611
  %11 = fadd float %1, 0xBFA9999980000000, !dbg !4612
  store float %11, ptr %6, align 4, !dbg !4613, !DIAssignID !4614
    #dbg_assign(float %11, !4599, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4614, ptr %6, !DIExpression(), !4602)
  %12 = fadd float %1, 0x3FA9999980000000, !dbg !4615
  %13 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !4616
  store float %12, ptr %13, align 4, !dbg !4617, !DIAssignID !4618
    #dbg_assign(float %12, !4599, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4618, ptr %13, !DIExpression(), !4602)
  %14 = fadd float %3, 0xBFA9999980000000, !dbg !4619
  %15 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !4620
  store float %14, ptr %15, align 4, !dbg !4621, !DIAssignID !4622
    #dbg_assign(float %14, !4599, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4622, ptr %15, !DIExpression(), !4602)
  %16 = fadd float %3, 0x3FA9999980000000, !dbg !4623
  %17 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !4624
  store float %16, ptr %17, align 4, !dbg !4625, !DIAssignID !4626
    #dbg_assign(float %16, !4599, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4626, ptr %17, !DIExpression(), !4602)
  %18 = fadd float %2, -2.000000e+00, !dbg !4627
  %19 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !4628
  store float %18, ptr %19, align 4, !dbg !4629, !DIAssignID !4630
    #dbg_assign(float %18, !4599, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4630, ptr %19, !DIExpression(), !4602)
  %20 = fadd float %2, 2.000000e+00, !dbg !4631
  %21 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !4632
  store float %20, ptr %21, align 4, !dbg !4633, !DIAssignID !4634
    #dbg_assign(float %20, !4599, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4634, ptr %21, !DIExpression(), !4602)
  call void @StgGround_Probe(i32 noundef %0, ptr noundef nonnull %6, ptr noundef nonnull %4, float noundef %18) #10, !dbg !4635
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !4636
  %23 = load float, ptr %22, align 4, !dbg !4636
  %24 = call i32 @__fpclassifyf(float noundef %23) #9, !dbg !4637
  %25 = and i32 %24, 256, !dbg !4638
  %26 = icmp eq i32 %25, 0, !dbg !4639
  br i1 %26, label %27, label %42, !dbg !4640

27:                                               ; preds = %5
  %28 = load float, ptr %22, align 4, !dbg !4641
  %29 = fcmp olt float %28, 1.000000e+06, !dbg !4642
  br i1 %29, label %30, label %42, !dbg !4643

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !4644
  %32 = load float, ptr %31, align 4, !dbg !4644
  %33 = fcmp olt float %32, 0xBFEA3D70A0000000, !dbg !4645
  br i1 %33, label %34, label %42, !dbg !4646

34:                                               ; preds = %30
  %35 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %7) #9, !dbg !4647
  %36 = icmp eq i32 %35, 0, !dbg !4648
  br i1 %36, label %42, label %37, !dbg !4649

37:                                               ; preds = %34
  %38 = load float, ptr %22, align 4, !dbg !4650
  %39 = load float, ptr %7, align 4, !dbg !4651
  %40 = fcmp ult float %38, %39, !dbg !4652
  %41 = zext i1 %40 to i32, !dbg !4653
  br label %42

42:                                               ; preds = %34, %37, %30, %27, %5
  %43 = phi i32 [ 0, %30 ], [ 0, %27 ], [ 0, %5 ], [ 1, %34 ], [ %41, %37 ], !dbg !4602
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !4654
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !4654
  ret i32 %43, !dbg !4655
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @td_contact_ground(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, ptr noundef nonnull %3) unnamed_addr #0 !dbg !4656 {
  %5 = alloca float, align 4, !DIAssignID !4668
    #dbg_assign(i1 poison, !4664, !DIExpression(), !4668, ptr %5, !DIExpression(), !4669)
    #dbg_value(ptr %0, !4660, !DIExpression(), !4669)
    #dbg_value(ptr %1, !4661, !DIExpression(), !4669)
    #dbg_value(i32 %2, !4662, !DIExpression(), !4669)
    #dbg_value(ptr %3, !4663, !DIExpression(), !4669)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !4670
  %6 = icmp eq i32 %2, 0, !dbg !4671
  br i1 %6, label %54, label %7, !dbg !4672

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !4673
  %9 = load float, ptr %8, align 4, !dbg !4673
  %10 = fcmp olt float %9, 0xBFEA3D70A0000000, !dbg !4674
  br i1 %10, label %11, label %54, !dbg !4675

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !4676
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !4677
    #dbg_value(ptr addrspace(271) %13, !4665, !DIExpression(), !4678)
  %14 = tail call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 48) #9, !dbg !4679
  %15 = load float, ptr %1, align 16, !dbg !4680
  store float %15, ptr %3, align 16, !dbg !4681
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !4682
  %17 = load float, ptr %16, align 8, !dbg !4683
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !4684
  store float %17, ptr %18, align 8, !dbg !4685
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !4686
  store float 1.000000e+00, ptr %19, align 4, !dbg !4687
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !4688
  %p32fix.22 = addrspacecast ptr addrspace(271) %13 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %20, ptr noundef align 16 dereferenceable(16) %p32fix.22, i64 16, i1 false), !dbg !4689
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !4690
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !4690
  %23 = load float, ptr addrspace(271) %13, align 16, !dbg !4691
  %24 = load float, ptr %1, align 16, !dbg !4692
  %25 = fmul float %23, %24, !dbg !4693
  %26 = fsub float %22, %25, !dbg !4694
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !4695
  %28 = load float, ptr addrspace(271) %27, align 8, !dbg !4695
  %29 = load float, ptr %16, align 8, !dbg !4696
  %30 = fmul float %28, %29, !dbg !4697
  %31 = fsub float %26, %30, !dbg !4698
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !4699
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !4699
  %34 = fdiv float %31, %33, !dbg !4700
  %35 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4701
  store float %34, ptr %35, align 4, !dbg !4702
  %36 = tail call i32 @__fpclassifyf(float noundef %34) #9, !dbg !4703
  %37 = and i32 %36, 256, !dbg !4704
  %38 = icmp eq i32 %37, 0, !dbg !4705
  br i1 %38, label %39, label %63, !dbg !4706

39:                                               ; preds = %11
  %40 = load float, ptr %35, align 4, !dbg !4707
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4708
  %42 = load float, ptr %41, align 4, !dbg !4708
  %43 = fsub float %40, %42, !dbg !4709
  %44 = tail call float @Port_fabsf(float noundef %43) #9, !dbg !4710
  %45 = fcmp olt float %44, 2.400000e+02, !dbg !4711
  br i1 %45, label %46, label %63, !dbg !4712

46:                                               ; preds = %39
  %47 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %5) #9, !dbg !4713
  %48 = icmp eq i32 %47, 0, !dbg !4714
  br i1 %48, label %63, label %49, !dbg !4715

49:                                               ; preds = %46
  %50 = load float, ptr %35, align 4, !dbg !4716
  %51 = load float, ptr %5, align 4, !dbg !4717
  %52 = fcmp ult float %50, %51, !dbg !4718
  %53 = zext i1 %52 to i32, !dbg !4719
  br label %63

54:                                               ; preds = %7, %4
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !4720
  %56 = load i32, ptr %55, align 16, !dbg !4720
  %57 = load float, ptr %1, align 16, !dbg !4721
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4722
  %59 = load float, ptr %58, align 4, !dbg !4722
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !4723
  %61 = load float, ptr %60, align 8, !dbg !4723
  %62 = tail call fastcc i32 @td_probe_event(i32 noundef %56, float noundef %57, float noundef %59, float noundef %61, ptr noundef %3) #10, !dbg !4724
  br label %63, !dbg !4725

63:                                               ; preds = %11, %39, %49, %46, %54
  %64 = phi i32 [ %62, %54 ], [ 0, %39 ], [ 0, %11 ], [ 1, %46 ], [ %53, %49 ], !dbg !4669
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !4726
  ret i32 %64, !dbg !4727
}

; Function Attrs: noimplicitfloat
declare !dbg !4728 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4731 dso_local i32 @Port_TerrainImpact(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_TerrainStruggleContact(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !4734 {
  %3 = alloca %struct.StgGroundOut, align 16, !DIAssignID !4744
    #dbg_assign(i1 poison, !4743, !DIExpression(), !4744, ptr %3, !DIExpression(), !4745)
    #dbg_value(ptr %0, !4738, !DIExpression(), !4745)
    #dbg_value(ptr %1, !4739, !DIExpression(), !4745)
  %4 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !4746
    #dbg_value(ptr addrspace(271) %4, !4740, !DIExpression(), !4745)
  %5 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !4747
    #dbg_value(ptr addrspace(271) %5, !4742, !DIExpression(), !4745)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !4748
  %6 = tail call i32 @Port_TerrainEnabled() #9, !dbg !4749
  %7 = icmp eq i32 %6, 0, !dbg !4751
  br i1 %7, label %45, label %8, !dbg !4752

8:                                                ; preds = %2
  %9 = load float, ptr addrspace(271) %5, align 16, !dbg !4753
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !4754
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !4754
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !4755
  %13 = load float, ptr addrspace(271) %12, align 8, !dbg !4755
  %14 = call fastcc i32 @td_probe_event(i32 noundef -1, float noundef %9, float noundef %11, float noundef %13, ptr noundef %3) #10, !dbg !4756
  %15 = icmp eq i32 %14, 0, !dbg !4757
  br i1 %15, label %45, label %16, !dbg !4758

16:                                               ; preds = %8
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4759
  %18 = load float, ptr %17, align 4, !dbg !4759
  %19 = load float, ptr addrspace(271) %10, align 4, !dbg !4760
  %20 = fsub float %18, %19, !dbg !4761
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !4762
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !4762
  %23 = fcmp ogt float %20, %22, !dbg !4763
  br i1 %23, label %45, label %24, !dbg !4764

24:                                               ; preds = %16
  %25 = load float, ptr addrspace(271) %5, align 16, !dbg !4765
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !4766
  store float %25, ptr addrspace(271) %26, align 4, !dbg !4767
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !4768
  store float %25, ptr addrspace(271) %27, align 4, !dbg !4769
  %28 = load float, ptr addrspace(271) %12, align 8, !dbg !4770
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !4771
  store float %28, ptr addrspace(271) %29, align 4, !dbg !4772
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !4773
  store float %28, ptr addrspace(271) %30, align 4, !dbg !4774
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !4775
  store float %18, ptr addrspace(271) %31, align 4, !dbg !4776
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !4777
  %33 = load float, ptr %32, align 16, !dbg !4778
  %34 = fneg float %33, !dbg !4779
  %35 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !4780
  %36 = load float, ptr %35, align 4, !dbg !4780
  %37 = fdiv float %34, %36, !dbg !4781
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 44, !dbg !4782
  store float %37, ptr addrspace(271) %38, align 4, !dbg !4783
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !4784
  %40 = load float, ptr %39, align 8, !dbg !4784
  %41 = fneg float %40, !dbg !4785
  %42 = fdiv float %41, %36, !dbg !4786
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !4787
  store float %42, ptr addrspace(271) %43, align 4, !dbg !4788
  %44 = call i32 @Port_TerrainAdd(ptr noundef %0) #9, !dbg !4789
  br label %45, !dbg !4790

45:                                               ; preds = %2, %8, %16, %24
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !4790
  ret void, !dbg !4791
}

; Function Attrs: noimplicitfloat
declare !dbg !4792 dso_local i32 @Port_TerrainAdd(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4793 dso_local void @Port_BeamLog(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4796 dso_local i32 @BtlCharApi_GetCostume(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4797 dso_local i32 @BtlCharApi_GetChara(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4798 dso_local i64 @Port_CharaPowerValue(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4801 dso_local float @Port_logf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4802 dso_local i32 @BtlStage_GetWaterLevel(ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #7

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nounwind }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!227, !228, !229, !230, !231, !232, !233}
!llvm.ident = !{!234}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gPortBodyTouch", scope: !2, file: !213, line: 705, type: !226, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !210, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/eft_det_a.c", directory: "/src")
!4 = !{!5, !8, !10, !12, !13, !15, !78, !193, !194, !202, !203, !204, !205, !208, !11, !19, !14, !209, !18}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !6, line: 19, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !9)
!9 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !11)
!11 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !14)
!14 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DISubroutineType(types: !17)
!17 = !{!18, !20}
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !19)
!19 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetShape", file: !22, line: 107, baseType: !23)
!22 = !DIFile(filename: "include/battle/eft_det_a.h", directory: "/src")
!23 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetShape", file: !22, line: 88, size: 2304, elements: !24)
!24 = !{!25, !26, !27, !28, !30, !31, !35, !50, !51, !58, !59, !66, !67, !68, !69, !70, !71, !72}
!25 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !23, file: !22, line: 89, baseType: !18, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !23, file: !22, line: 90, baseType: !10, size: 32, offset: 32)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !23, file: !22, line: 91, baseType: !10, size: 32, offset: 64)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !23, file: !22, line: 92, baseType: !29, size: 32, offset: 96)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !23, file: !22, line: 93, baseType: !29, size: 32, offset: 128)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !23, file: !22, line: 94, baseType: !32, size: 96, offset: 160)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 96, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 3)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "hitPos", scope: !23, file: !22, line: 95, baseType: !36, size: 128, align: 128, offset: 256)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetVec", file: !22, line: 36, baseType: !37)
!37 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftDetVec", file: !22, line: 28, size: 128, align: 128, elements: !38)
!38 = !{!39, !46}
!39 = !DIDerivedType(tag: DW_TAG_member, scope: !37, file: !22, line: 29, baseType: !40, size: 128)
!40 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !37, file: !22, line: 29, size: 128, elements: !41)
!41 = !{!42, !43, !44, !45}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !40, file: !22, line: 30, baseType: !10, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !40, file: !22, line: 31, baseType: !10, size: 32, offset: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !40, file: !22, line: 32, baseType: !10, size: 32, offset: 64)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !40, file: !22, line: 33, baseType: !10, size: 32, offset: 96)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !37, file: !22, line: 35, baseType: !47, size: 128)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 128, elements: !48)
!48 = !{!49}
!49 = !DISubrange(count: 4)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "contact", scope: !23, file: !22, line: 96, baseType: !36, size: 128, align: 128, offset: 384)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "tri", scope: !23, file: !22, line: 97, baseType: !52, size: 512, offset: 512)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetTri", file: !22, line: 68, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetTri", file: !22, line: 65, size: 512, elements: !54)
!54 = !{!55, !57}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !53, file: !22, line: 66, baseType: !56, size: 384, align: 128)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 384, align: 128, elements: !33)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "nrm", scope: !53, file: !22, line: 67, baseType: !36, size: 128, align: 128, offset: 384)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "zone", scope: !23, file: !22, line: 98, baseType: !18, size: 32, offset: 1024)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "bounds", scope: !23, file: !22, line: 99, baseType: !60, size: 192, offset: 1056)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetBox", file: !22, line: 62, baseType: !61)
!61 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetBox", file: !22, line: 59, size: 192, elements: !62)
!62 = !{!63, !65}
!63 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !61, file: !22, line: 60, baseType: !64, size: 96)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 96, elements: !33)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !61, file: !22, line: 61, baseType: !64, size: 96, offset: 96)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !23, file: !22, line: 100, baseType: !18, size: 32, offset: 1248)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "delta", scope: !23, file: !22, line: 101, baseType: !36, size: 128, align: 128, offset: 1280)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !23, file: !22, line: 102, baseType: !36, size: 128, align: 128, offset: 1408)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !23, file: !22, line: 103, baseType: !10, size: 32, offset: 1536)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "stageDist", scope: !23, file: !22, line: 104, baseType: !10, size: 32, offset: 1568)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "hitFlags", scope: !23, file: !22, line: 105, baseType: !18, size: 32, offset: 1600)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unkCC", scope: !23, file: !22, line: 106, baseType: !73, size: 672, offset: 1632)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 672, elements: !76)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !75)
!75 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!76 = !{!77}
!77 = !DISubrange(count: 84)
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 32)
!79 = !DISubroutineType(types: !80)
!80 = !{!18, !81, !20}
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 64)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetObj", file: !22, line: 257, baseType: !83)
!83 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetObj", file: !22, line: 238, size: 45952, elements: !84)
!84 = !{!85, !89, !90, !94, !98, !99, !103, !104, !108, !111, !115, !130, !134, !141, !142, !143, !144, !148}
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !83, file: !22, line: 239, baseType: !86, size: 128)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 128, elements: !87)
!87 = !{!88}
!88 = !DISubrange(count: 16)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !83, file: !22, line: 240, baseType: !18, size: 32, offset: 128)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !83, file: !22, line: 241, baseType: !91, size: 18912, offset: 160)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 18912, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 2364)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk950", scope: !83, file: !22, line: 242, baseType: !95, size: 256, offset: 19072)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 256, elements: !96)
!96 = !{!97}
!97 = !DISubrange(count: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !83, file: !22, line: 243, baseType: !36, size: 128, align: 128, offset: 19328)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unk980", scope: !83, file: !22, line: 244, baseType: !100, size: 1312, offset: 19456)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 1312, elements: !101)
!101 = !{!102}
!102 = !DISubrange(count: 164)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "area", scope: !83, file: !22, line: 245, baseType: !18, size: 32, offset: 20768)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "unkA28", scope: !83, file: !22, line: 246, baseType: !105, size: 5160, offset: 20800)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 5160, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 645)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAD", scope: !83, file: !22, line: 247, baseType: !109, size: 8, offset: 25960)
!109 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !6, line: 13, baseType: !110)
!110 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAE", scope: !83, file: !22, line: 248, baseType: !112, size: 5392, offset: 25968)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 5392, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 674)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !83, file: !22, line: 249, baseType: !116, size: 32, offset: 31360)
!116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 32)
!117 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetPart", file: !22, line: 207, baseType: !118)
!118 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetPart", file: !22, line: 202, size: 3712, elements: !119)
!119 = !{!120, !121, !125, !126}
!120 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !118, file: !22, line: 203, baseType: !18, size: 32)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !118, file: !22, line: 204, baseType: !122, size: 224, offset: 32)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 224, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 28)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !118, file: !22, line: 205, baseType: !95, size: 256, offset: 256)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "vol", scope: !118, file: !22, line: 206, baseType: !127, size: 3200, offset: 512)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 3200, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 400)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unkF54", scope: !83, file: !22, line: 250, baseType: !131, size: 608, offset: 31392)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 608, elements: !132)
!132 = !{!133}
!133 = !DISubrange(count: 76)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "bodyPos", scope: !83, file: !22, line: 251, baseType: !135, size: 32, offset: 32000)
!135 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !136, size: 32)
!136 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetBodyPos", file: !22, line: 229, baseType: !137)
!137 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetBodyPos", file: !22, line: 226, size: 64, elements: !138)
!138 = !{!139, !140}
!139 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !137, file: !22, line: 227, baseType: !10, size: 32)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !137, file: !22, line: 228, baseType: !10, size: 32, offset: 32)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "unkFA4", scope: !83, file: !22, line: 252, baseType: !122, size: 224, offset: 32032)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !83, file: !22, line: 253, baseType: !60, size: 192, offset: 32256)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "hitBox", scope: !83, file: !22, line: 254, baseType: !60, size: 192, offset: 32448)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF0", scope: !83, file: !22, line: 255, baseType: !145, size: 13184, offset: 32640)
!145 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 13184, elements: !146)
!146 = !{!147}
!147 = !DISubrange(count: 1648)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !83, file: !22, line: 256, baseType: !149, size: 32, offset: 45824)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 32)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetObjWork", file: !22, line: 223, baseType: !151)
!151 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetObjWork", file: !22, line: 210, size: 853504, elements: !152)
!152 = !{!153, !157, !158, !162, !172, !173, !174, !178, !188, !191, !192}
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !151, file: !22, line: 211, baseType: !154, size: 786688)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 786688, elements: !155)
!155 = !{!156}
!156 = !DISubrange(count: 98336)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "hitFlags", scope: !151, file: !22, line: 212, baseType: !18, size: 32, offset: 786688)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "unk18024", scope: !151, file: !22, line: 214, baseType: !159, size: 96, offset: 786720)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 96, elements: !160)
!160 = !{!161}
!161 = !DISubrange(count: 12)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "ground", scope: !151, file: !22, line: 215, baseType: !163, size: 384, offset: 786816)
!163 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgGroundOut", file: !22, line: 193, baseType: !164)
!164 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgGroundOut", file: !22, line: 186, size: 384, elements: !165)
!165 = !{!166, !167, !168, !169, !170, !171}
!166 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !164, file: !22, line: 187, baseType: !10, size: 32)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !164, file: !22, line: 188, baseType: !10, size: 32, offset: 32)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !164, file: !22, line: 189, baseType: !10, size: 32, offset: 64)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !164, file: !22, line: 190, baseType: !10, size: 32, offset: 96)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "nrm", scope: !164, file: !22, line: 191, baseType: !36, size: 128, align: 128, offset: 128)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !164, file: !22, line: 192, baseType: !18, size: 32, offset: 256)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "unk18060", scope: !151, file: !22, line: 216, baseType: !95, size: 256, offset: 787200)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "atkBounds", scope: !151, file: !22, line: 217, baseType: !60, size: 192, offset: 787456)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unk18098", scope: !151, file: !22, line: 218, baseType: !175, size: 64, offset: 787648)
!175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 64, elements: !176)
!176 = !{!177}
!177 = !DISubrange(count: 8)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "atkSphere", scope: !151, file: !22, line: 219, baseType: !179, size: 4864, offset: 787712)
!179 = !DICompositeType(tag: DW_TAG_array_type, baseType: !180, size: 4864, elements: !186)
!180 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetSphere", file: !22, line: 48, baseType: !181)
!181 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetSphere", file: !22, line: 44, size: 256, elements: !182)
!182 = !{!183, !184, !185}
!183 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !181, file: !22, line: 45, baseType: !36, size: 128, align: 128)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !181, file: !22, line: 46, baseType: !10, size: 32, offset: 128)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !181, file: !22, line: 47, baseType: !64, size: 96, offset: 160)
!186 = !{!187}
!187 = !DISubrange(count: 19)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "atkVol", scope: !151, file: !22, line: 220, baseType: !189, size: 60800, offset: 792576)
!189 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 60800, elements: !190)
!190 = !{!187, !129}
!191 = !DIDerivedType(tag: DW_TAG_member, name: "atkSphereCount", scope: !151, file: !22, line: 221, baseType: !18, size: 32, offset: 853376)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "atkVolCount", scope: !151, file: !22, line: 222, baseType: !18, size: 32, offset: 853408)
!193 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !180, size: 32)
!194 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !195, size: 32)
!195 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetCapsule", file: !22, line: 56, baseType: !196)
!196 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetCapsule", file: !22, line: 51, size: 384, elements: !197)
!197 = !{!198, !199, !200, !201}
!198 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !196, file: !22, line: 52, baseType: !36, size: 128, align: 128)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !196, file: !22, line: 53, baseType: !36, size: 128, align: 128, offset: 128)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !196, file: !22, line: 54, baseType: !10, size: 32, offset: 256)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !196, file: !22, line: 55, baseType: !64, size: 96, offset: 288)
!202 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 32)
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 32)
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !206, size: 32)
!206 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !207)
!207 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !109, size: 32)
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 64)
!210 = !{!0, !211, !214, !216}
!211 = !DIGlobalVariableExpression(var: !212, expr: !DIExpression())
!212 = distinct !DIGlobalVariable(name: "sPortShotPass", scope: !2, file: !213, line: 1017, type: !13, isLocal: true, isDefinition: true)
!213 = !DIFile(filename: "src/battle/eft_det_a.c", directory: "/src")
!214 = !DIGlobalVariableExpression(var: !215, expr: !DIExpression())
!215 = distinct !DIGlobalVariable(name: "sPortShotNext", scope: !2, file: !213, line: 1017, type: !13, isLocal: true, isDefinition: true)
!216 = !DIGlobalVariableExpression(var: !217, expr: !DIExpression())
!217 = distinct !DIGlobalVariable(name: "sPortShotMemo", scope: !2, file: !213, line: 1016, type: !218, isLocal: true, isDefinition: true)
!218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !219, size: 19456, elements: !96)
!219 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !213, line: 1011, size: 608, elements: !220)
!220 = !{!221, !222, !223, !225}
!221 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !219, file: !213, line: 1012, baseType: !29, size: 32)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !219, file: !213, line: 1013, baseType: !13, size: 32, offset: 32)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "at", scope: !219, file: !213, line: 1014, baseType: !224, size: 512, offset: 64)
!224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 512, elements: !87)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !219, file: !213, line: 1015, baseType: !13, size: 32, offset: 576)
!226 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 1024, elements: !96)
!227 = !{i32 7, !"Dwarf Version", i32 4}
!228 = !{i32 2, !"Debug Info Version", i32 3}
!229 = !{i32 1, !"wchar_size", i32 2}
!230 = !{i32 8, !"PIC Level", i32 2}
!231 = !{i32 7, !"uwtable", i32 2}
!232 = !{i32 1, !"MaxTLSAlign", i32 65536}
!233 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!234 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!235 = distinct !DISubprogram(name: "EftTexSet_Load8", scope: !213, file: !213, line: 177, type: !236, scopeLine: 177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !252, keyInstructions: true)
!236 = !DISubroutineType(types: !237)
!237 = !{null, !238, !251}
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !239, size: 64)
!239 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTexSet8", file: !22, line: 269, baseType: !240)
!240 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTexSet8", file: !22, line: 266, size: 1088, elements: !241)
!241 = !{!242, !250}
!242 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !240, file: !22, line: 267, baseType: !243, size: 1024)
!243 = !DICompositeType(tag: DW_TAG_array_type, baseType: !244, size: 1024, elements: !176)
!244 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTexSetEntry", file: !22, line: 264, baseType: !245)
!245 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTexSetEntry", file: !22, line: 260, size: 128, elements: !246)
!246 = !{!247, !248, !249}
!247 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !245, file: !22, line: 261, baseType: !8, size: 64)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "image", scope: !245, file: !22, line: 262, baseType: !29, size: 32, offset: 64)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !245, file: !22, line: 263, baseType: !18, size: 32, offset: 96)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !240, file: !22, line: 268, baseType: !18, size: 32, offset: 1024)
!251 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!252 = !{!253, !254, !255, !273, !274}
!253 = !DILocalVariable(name: "set", arg: 1, scope: !235, file: !213, line: 177, type: !238)
!254 = !DILocalVariable(name: "pack", arg: 2, scope: !235, file: !213, line: 177, type: !251)
!255 = !DILocalVariable(name: "hdr", scope: !235, file: !213, line: 178, type: !256)
!256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !257, size: 32)
!257 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTexPack", file: !22, line: 293, baseType: !258)
!258 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTexPack", file: !22, line: 289, size: 160, elements: !259)
!259 = !{!260, !261, !262}
!260 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !258, file: !22, line: 290, baseType: !18, size: 32)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !258, file: !22, line: 291, baseType: !32, size: 96, offset: 32)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "images", scope: !258, file: !22, line: 292, baseType: !263, size: 32, offset: 128)
!263 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !264, size: 32)
!264 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTexPackImage", file: !22, line: 286, baseType: !265)
!265 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTexPackImage", file: !22, line: 282, size: 512, elements: !266)
!266 = !{!267, !271, !272}
!267 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !265, file: !22, line: 283, baseType: !268, size: 384)
!268 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 384, elements: !269)
!269 = !{!270}
!270 = !DISubrange(count: 48)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !265, file: !22, line: 284, baseType: !8, size: 64, offset: 384)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !265, file: !22, line: 285, baseType: !175, size: 64, offset: 448)
!273 = !DILocalVariable(name: "count", scope: !235, file: !213, line: 179, type: !18)
!274 = !DILocalVariable(name: "i", scope: !235, file: !213, line: 180, type: !18)
!275 = distinct !DIAssignID()
!276 = !DILocation(line: 0, scope: !235)
!277 = !DILocation(line: 178, column: 5, scope: !235)
!278 = !DILocation(line: 182, column: 5, scope: !235)
!279 = !DILocation(line: 183, column: 5, scope: !235)
!280 = !DILocation(line: 184, column: 13, scope: !235)
!281 = !DILocation(line: 184, column: 18, scope: !235, atomGroup: 1, atomRank: 2)
!282 = !DILocation(line: 185, column: 10, scope: !235)
!283 = !DILocation(line: 185, column: 16, scope: !235, atomGroup: 2, atomRank: 1)
!284 = !DILocation(line: 186, column: 5, scope: !235)
!285 = !DILocation(line: 187, column: 26, scope: !286)
!286 = distinct !DILexicalBlock(scope: !235, file: !213, line: 187, column: 5)
!287 = !DILocation(line: 187, column: 19, scope: !286, atomGroup: 161, atomRank: 1)
!288 = !DILocation(line: 187, column: 5, scope: !235, atomGroup: 162, atomRank: 1)
!289 = !DILocation(line: 188, column: 35, scope: !290)
!290 = distinct !DILexicalBlock(scope: !286, file: !213, line: 187, column: 38)
!291 = !DILocation(line: 188, column: 30, scope: !290, atomGroup: 6, atomRank: 2)
!292 = !DILocation(line: 188, column: 9, scope: !290)
!293 = !DILocation(line: 188, column: 21, scope: !290)
!294 = !DILocation(line: 188, column: 27, scope: !290, atomGroup: 6, atomRank: 1)
!295 = !DILocation(line: 189, column: 33, scope: !290)
!296 = !DILocation(line: 189, column: 28, scope: !290)
!297 = !DILocation(line: 189, column: 43, scope: !290)
!298 = !DILocation(line: 189, column: 43, scope: !290, atomGroup: 7, atomRank: 2)
!299 = !DILocation(line: 189, column: 26, scope: !290, atomGroup: 7, atomRank: 1)
!300 = !DILocation(line: 187, column: 34, scope: !286, atomGroup: 8, atomRank: 2)
!301 = !DILocation(line: 187, column: 19, scope: !286, atomGroup: 4, atomRank: 1)
!302 = !DILocation(line: 187, column: 5, scope: !235, atomGroup: 5, atomRank: 1)
!303 = distinct !{!303, !304, !305}
!304 = !DILocation(line: 187, column: 5, scope: !235)
!305 = !DILocation(line: 190, column: 5, scope: !235)
!306 = !DILocation(line: 191, column: 1, scope: !235)
!307 = !DILocation(line: 191, column: 1, scope: !235, atomGroup: 10, atomRank: 1)
!308 = !DISubprogram(name: "memset", scope: !213, file: !213, line: 27, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!309 = !DISubroutineType(types: !310)
!310 = !{!251, !251, !18, !13}
!311 = !DISubprogram(name: "Res_RelocateOffsets", scope: !213, file: !213, line: 32, type: !312, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!312 = !DISubroutineType(types: !313)
!313 = !{null, !251, !251, !251}
!314 = !DISubprogram(name: "EftTexSet_CheckCount", scope: !213, file: !213, line: 39, type: !315, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!315 = !DISubroutineType(types: !316)
!316 = !{null, !18, !18}
!317 = distinct !DISubprogram(name: "EftTexSet_Load16", scope: !213, file: !213, line: 194, type: !318, scopeLine: 194, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !327, keyInstructions: true)
!318 = !DISubroutineType(types: !319)
!319 = !{null, !320, !251}
!320 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !321, size: 64)
!321 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTexSet16", file: !22, line: 274, baseType: !322)
!322 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTexSet16", file: !22, line: 271, size: 2112, elements: !323)
!323 = !{!324, !326}
!324 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !322, file: !22, line: 272, baseType: !325, size: 2048)
!325 = !DICompositeType(tag: DW_TAG_array_type, baseType: !244, size: 2048, elements: !87)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !322, file: !22, line: 273, baseType: !18, size: 32, offset: 2048)
!327 = !{!328, !329, !330, !331, !332}
!328 = !DILocalVariable(name: "set", arg: 1, scope: !317, file: !213, line: 194, type: !320)
!329 = !DILocalVariable(name: "pack", arg: 2, scope: !317, file: !213, line: 194, type: !251)
!330 = !DILocalVariable(name: "hdr", scope: !317, file: !213, line: 195, type: !256)
!331 = !DILocalVariable(name: "count", scope: !317, file: !213, line: 196, type: !18)
!332 = !DILocalVariable(name: "i", scope: !317, file: !213, line: 197, type: !18)
!333 = distinct !DIAssignID()
!334 = !DILocation(line: 0, scope: !317)
!335 = !DILocation(line: 195, column: 5, scope: !317)
!336 = !DILocation(line: 199, column: 5, scope: !317)
!337 = !DILocation(line: 200, column: 5, scope: !317)
!338 = !DILocation(line: 201, column: 13, scope: !317)
!339 = !DILocation(line: 201, column: 18, scope: !317, atomGroup: 1, atomRank: 2)
!340 = !DILocation(line: 202, column: 10, scope: !317)
!341 = !DILocation(line: 202, column: 16, scope: !317, atomGroup: 2, atomRank: 1)
!342 = !DILocation(line: 203, column: 5, scope: !317)
!343 = !DILocation(line: 204, column: 26, scope: !344)
!344 = distinct !DILexicalBlock(scope: !317, file: !213, line: 204, column: 5)
!345 = !DILocation(line: 204, column: 19, scope: !344, atomGroup: 163, atomRank: 1)
!346 = !DILocation(line: 204, column: 5, scope: !317, atomGroup: 164, atomRank: 1)
!347 = !DILocation(line: 205, column: 35, scope: !348)
!348 = distinct !DILexicalBlock(scope: !344, file: !213, line: 204, column: 38)
!349 = !DILocation(line: 205, column: 30, scope: !348, atomGroup: 6, atomRank: 2)
!350 = !DILocation(line: 205, column: 9, scope: !348)
!351 = !DILocation(line: 205, column: 21, scope: !348)
!352 = !DILocation(line: 205, column: 27, scope: !348, atomGroup: 6, atomRank: 1)
!353 = !DILocation(line: 206, column: 33, scope: !348)
!354 = !DILocation(line: 206, column: 28, scope: !348)
!355 = !DILocation(line: 206, column: 43, scope: !348)
!356 = !DILocation(line: 206, column: 43, scope: !348, atomGroup: 7, atomRank: 2)
!357 = !DILocation(line: 206, column: 26, scope: !348, atomGroup: 7, atomRank: 1)
!358 = !DILocation(line: 204, column: 34, scope: !344, atomGroup: 8, atomRank: 2)
!359 = !DILocation(line: 204, column: 19, scope: !344, atomGroup: 4, atomRank: 1)
!360 = !DILocation(line: 204, column: 5, scope: !317, atomGroup: 5, atomRank: 1)
!361 = distinct !{!361, !362, !363}
!362 = !DILocation(line: 204, column: 5, scope: !317)
!363 = !DILocation(line: 207, column: 5, scope: !317)
!364 = !DILocation(line: 208, column: 1, scope: !317)
!365 = !DILocation(line: 208, column: 1, scope: !317, atomGroup: 10, atomRank: 1)
!366 = distinct !DISubprogram(name: "EftTexSet_Load34", scope: !213, file: !213, line: 211, type: !367, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !378, keyInstructions: true)
!367 = !DISubroutineType(types: !368)
!368 = !{null, !369, !251}
!369 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !370, size: 64)
!370 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTexSet34", file: !22, line: 279, baseType: !371)
!371 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTexSet34", file: !22, line: 276, size: 4416, elements: !372)
!372 = !{!373, !377}
!373 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !371, file: !22, line: 277, baseType: !374, size: 4352)
!374 = !DICompositeType(tag: DW_TAG_array_type, baseType: !244, size: 4352, elements: !375)
!375 = !{!376}
!376 = !DISubrange(count: 34)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !371, file: !22, line: 278, baseType: !18, size: 32, offset: 4352)
!378 = !{!379, !380, !381, !382, !383}
!379 = !DILocalVariable(name: "set", arg: 1, scope: !366, file: !213, line: 211, type: !369)
!380 = !DILocalVariable(name: "pack", arg: 2, scope: !366, file: !213, line: 211, type: !251)
!381 = !DILocalVariable(name: "hdr", scope: !366, file: !213, line: 212, type: !256)
!382 = !DILocalVariable(name: "count", scope: !366, file: !213, line: 213, type: !18)
!383 = !DILocalVariable(name: "i", scope: !366, file: !213, line: 214, type: !18)
!384 = distinct !DIAssignID()
!385 = !DILocation(line: 0, scope: !366)
!386 = !DILocation(line: 212, column: 5, scope: !366)
!387 = !DILocation(line: 216, column: 5, scope: !366)
!388 = !DILocation(line: 217, column: 5, scope: !366)
!389 = !DILocation(line: 218, column: 13, scope: !366)
!390 = !DILocation(line: 218, column: 18, scope: !366, atomGroup: 1, atomRank: 2)
!391 = !DILocation(line: 219, column: 10, scope: !366)
!392 = !DILocation(line: 219, column: 16, scope: !366, atomGroup: 2, atomRank: 1)
!393 = !DILocation(line: 220, column: 5, scope: !366)
!394 = !DILocation(line: 221, column: 26, scope: !395)
!395 = distinct !DILexicalBlock(scope: !366, file: !213, line: 221, column: 5)
!396 = !DILocation(line: 221, column: 19, scope: !395, atomGroup: 165, atomRank: 1)
!397 = !DILocation(line: 221, column: 5, scope: !366, atomGroup: 166, atomRank: 1)
!398 = !DILocation(line: 222, column: 35, scope: !399)
!399 = distinct !DILexicalBlock(scope: !395, file: !213, line: 221, column: 38)
!400 = !DILocation(line: 222, column: 30, scope: !399, atomGroup: 6, atomRank: 2)
!401 = !DILocation(line: 222, column: 9, scope: !399)
!402 = !DILocation(line: 222, column: 21, scope: !399)
!403 = !DILocation(line: 222, column: 27, scope: !399, atomGroup: 6, atomRank: 1)
!404 = !DILocation(line: 223, column: 33, scope: !399)
!405 = !DILocation(line: 223, column: 28, scope: !399)
!406 = !DILocation(line: 223, column: 43, scope: !399)
!407 = !DILocation(line: 223, column: 43, scope: !399, atomGroup: 7, atomRank: 2)
!408 = !DILocation(line: 223, column: 26, scope: !399, atomGroup: 7, atomRank: 1)
!409 = !DILocation(line: 221, column: 34, scope: !395, atomGroup: 8, atomRank: 2)
!410 = !DILocation(line: 221, column: 19, scope: !395, atomGroup: 4, atomRank: 1)
!411 = !DILocation(line: 221, column: 5, scope: !366, atomGroup: 5, atomRank: 1)
!412 = distinct !{!412, !413, !414}
!413 = !DILocation(line: 221, column: 5, scope: !366)
!414 = !DILocation(line: 224, column: 5, scope: !366)
!415 = !DILocation(line: 225, column: 1, scope: !366)
!416 = !DILocation(line: 225, column: 1, scope: !366, atomGroup: 10, atomRank: 1)
!417 = distinct !DISubprogram(name: "EftVram_GetUsed", scope: !213, file: !213, line: 228, type: !418, scopeLine: 228, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!418 = !DISubroutineType(types: !419)
!419 = !{!18}
!420 = !DILocation(line: 229, column: 9, scope: !421)
!421 = distinct !DILexicalBlock(scope: !417, file: !213, line: 229, column: 9)
!422 = !DILocation(line: 229, column: 18, scope: !421, atomGroup: 1, atomRank: 2)
!423 = !DILocation(line: 229, column: 18, scope: !421, atomGroup: 1, atomRank: 1)
!424 = !DILocation(line: 232, column: 22, scope: !417)
!425 = !DILocation(line: 232, column: 27, scope: !417, atomGroup: 3, atomRank: 2)
!426 = !DILocation(line: 232, column: 5, scope: !417, atomGroup: 3, atomRank: 1)
!427 = !DILocation(line: 0, scope: !417)
!428 = !DILocation(line: 233, column: 1, scope: !417, atomGroup: 4, atomRank: 1)
!429 = distinct !DISubprogram(name: "EftVram_GetCapacity", scope: !213, file: !213, line: 236, type: !418, scopeLine: 236, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!430 = !DILocation(line: 237, column: 5, scope: !429, atomGroup: 1, atomRank: 1)
!431 = distinct !DISubprogram(name: "EftVram_Upload", scope: !213, file: !213, line: 243, type: !432, scopeLine: 243, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !456, keyInstructions: true)
!432 = !DISubroutineType(types: !433)
!433 = !{null, !434, !18, !18}
!434 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !435, size: 64)
!435 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVramTex", file: !22, line: 311, baseType: !436)
!436 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVramTex", file: !22, line: 308, size: 96, elements: !437)
!437 = !{!438, !439}
!438 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !436, file: !22, line: 309, baseType: !175, size: 64)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "img", scope: !436, file: !22, line: 310, baseType: !440, size: 32, offset: 64)
!440 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !441, size: 32)
!441 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVramImage", file: !22, line: 306, baseType: !442)
!442 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVramImage", file: !22, line: 296, size: 512, elements: !443)
!443 = !{!444, !445, !446, !447, !448, !449, !450, !454, !455}
!444 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !442, file: !22, line: 297, baseType: !175, size: 64)
!445 = !DIDerivedType(tag: DW_TAG_member, name: "imageSize", scope: !442, file: !22, line: 298, baseType: !18, size: 32, offset: 64)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "clutSize", scope: !442, file: !22, line: 299, baseType: !18, size: 32, offset: 96)
!447 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !442, file: !22, line: 300, baseType: !175, size: 64, offset: 128)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "imageWidth", scope: !442, file: !22, line: 301, baseType: !13, size: 32, offset: 192)
!449 = !DIDerivedType(tag: DW_TAG_member, name: "clutWidth", scope: !442, file: !22, line: 302, baseType: !13, size: 32, offset: 224)
!450 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !442, file: !22, line: 303, baseType: !451, size: 192, offset: 256)
!451 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 192, elements: !452)
!452 = !{!453}
!453 = !DISubrange(count: 24)
!454 = !DIDerivedType(tag: DW_TAG_member, name: "image", scope: !442, file: !22, line: 304, baseType: !29, size: 32, offset: 448)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !442, file: !22, line: 305, baseType: !29, size: 32, offset: 480)
!456 = !{!457, !458, !459, !460, !462}
!457 = !DILocalVariable(name: "tex", arg: 1, scope: !431, file: !213, line: 243, type: !434)
!458 = !DILocalVariable(name: "imageBlock", arg: 2, scope: !431, file: !213, line: 243, type: !18)
!459 = !DILocalVariable(name: "clutBlock", arg: 3, scope: !431, file: !213, line: 243, type: !18)
!460 = !DILocalVariable(name: "pkt", scope: !431, file: !213, line: 244, type: !461)
!461 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 384, elements: !160)
!462 = !DILocalVariable(name: "img", scope: !431, file: !213, line: 248, type: !440)
!463 = distinct !DIAssignID()
!464 = !DILocation(line: 0, scope: !431)
!465 = !DILocation(line: 244, column: 5, scope: !431)
!466 = !DILocation(line: 244, column: 9, scope: !431, atomGroup: 1, atomRank: 1)
!467 = distinct !DIAssignID()
!468 = distinct !DIAssignID()
!469 = !DILocation(line: 244, column: 9, scope: !431)
!470 = distinct !DIAssignID()
!471 = distinct !DIAssignID()
!472 = distinct !DIAssignID()
!473 = distinct !DIAssignID()
!474 = distinct !DIAssignID()
!475 = !DILocation(line: 248, column: 46, scope: !431)
!476 = !DILocation(line: 248, column: 46, scope: !431, atomGroup: 2, atomRank: 2)
!477 = !DILocation(line: 256, column: 13, scope: !478, atomGroup: 3, atomRank: 2)
!478 = distinct !DILexicalBlock(scope: !431, file: !213, line: 256, column: 9)
!479 = !DILocation(line: 256, column: 13, scope: !478, atomGroup: 3, atomRank: 1)
!480 = !DILocation(line: 260, column: 20, scope: !481, atomGroup: 5, atomRank: 2)
!481 = distinct !DILexicalBlock(scope: !431, file: !213, line: 260, column: 9)
!482 = !DILocation(line: 260, column: 25, scope: !481, atomGroup: 5, atomRank: 1)
!483 = !DILocation(line: 260, column: 33, scope: !481)
!484 = !DILocation(line: 260, column: 43, scope: !481, atomGroup: 6, atomRank: 2)
!485 = !DILocation(line: 260, column: 25, scope: !481, atomGroup: 6, atomRank: 1)
!486 = !DILocation(line: 261, column: 59, scope: !487)
!487 = distinct !DILexicalBlock(scope: !481, file: !213, line: 260, column: 49)
!488 = distinct !DIAssignID()
!489 = !DILocation(line: 262, column: 59, scope: !487)
!490 = !DILocation(line: 262, column: 79, scope: !487, atomGroup: 8, atomRank: 3)
!491 = !DILocation(line: 262, column: 9, scope: !487)
!492 = !DILocation(line: 262, column: 16, scope: !487, atomGroup: 8, atomRank: 1)
!493 = distinct !DIAssignID()
!494 = !DILocation(line: 263, column: 9, scope: !487)
!495 = !DILocation(line: 264, column: 25, scope: !487)
!496 = !DILocation(line: 264, column: 20, scope: !487)
!497 = !DILocation(line: 264, column: 37, scope: !487)
!498 = !DILocation(line: 264, column: 9, scope: !487)
!499 = !DILocation(line: 265, column: 5, scope: !487)
!500 = !DILocation(line: 266, column: 19, scope: !501, atomGroup: 9, atomRank: 2)
!501 = distinct !DILexicalBlock(scope: !431, file: !213, line: 266, column: 9)
!502 = !DILocation(line: 266, column: 24, scope: !501, atomGroup: 9, atomRank: 1)
!503 = !DILocation(line: 266, column: 32, scope: !501)
!504 = !DILocation(line: 266, column: 41, scope: !501, atomGroup: 10, atomRank: 2)
!505 = !DILocation(line: 266, column: 24, scope: !501, atomGroup: 10, atomRank: 1)
!506 = !DILocation(line: 267, column: 58, scope: !507)
!507 = distinct !DILexicalBlock(scope: !501, file: !213, line: 266, column: 47)
!508 = !DILocation(line: 267, column: 9, scope: !507)
!509 = !DILocation(line: 267, column: 16, scope: !507, atomGroup: 11, atomRank: 1)
!510 = distinct !DIAssignID()
!511 = !DILocation(line: 268, column: 58, scope: !507)
!512 = !DILocation(line: 268, column: 77, scope: !507, atomGroup: 12, atomRank: 3)
!513 = !DILocation(line: 268, column: 9, scope: !507)
!514 = !DILocation(line: 268, column: 16, scope: !507, atomGroup: 12, atomRank: 1)
!515 = distinct !DIAssignID()
!516 = !DILocation(line: 269, column: 9, scope: !507)
!517 = !DILocation(line: 270, column: 25, scope: !507)
!518 = !DILocation(line: 270, column: 20, scope: !507)
!519 = !DILocation(line: 270, column: 36, scope: !507)
!520 = !DILocation(line: 270, column: 9, scope: !507)
!521 = !DILocation(line: 271, column: 5, scope: !507)
!522 = !DILocation(line: 272, column: 1, scope: !431)
!523 = !DILocation(line: 272, column: 1, scope: !431, atomGroup: 13, atomRank: 1)
!524 = !DISubprogram(name: "Dma_AddData", scope: !213, file: !213, line: 33, type: !525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!525 = !DISubroutineType(types: !526)
!526 = !{null, !251, !18}
!527 = !DISubprogram(name: "Dma_AddRef", scope: !213, file: !213, line: 34, type: !525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!528 = distinct !DISubprogram(name: "EftVolleyAim_Lerp", scope: !213, file: !213, line: 275, type: !529, scopeLine: 275, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !531, keyInstructions: true)
!529 = !DISubroutineType(types: !530)
!530 = !{!10, !10, !10, !10}
!531 = !{!532, !533, !534}
!532 = !DILocalVariable(name: "a", arg: 1, scope: !528, file: !213, line: 275, type: !10)
!533 = !DILocalVariable(name: "b", arg: 2, scope: !528, file: !213, line: 275, type: !10)
!534 = !DILocalVariable(name: "t", arg: 3, scope: !528, file: !213, line: 275, type: !10)
!535 = !DILocation(line: 0, scope: !528)
!536 = !DILocation(line: 276, column: 19, scope: !528)
!537 = !DILocation(line: 276, column: 24, scope: !528)
!538 = !DILocation(line: 276, column: 14, scope: !528, atomGroup: 1, atomRank: 2)
!539 = !DILocation(line: 276, column: 5, scope: !528, atomGroup: 1, atomRank: 1)
!540 = distinct !DISubprogram(name: "EftVolleyAim_GetFighterDistSq", scope: !213, file: !213, line: 280, type: !541, scopeLine: 280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !543, keyInstructions: true)
!541 = !DISubroutineType(types: !542)
!542 = !{!10}
!543 = !{!544, !545, !546}
!544 = !DILocalVariable(name: "a", scope: !540, file: !213, line: 281, type: !36)
!545 = !DILocalVariable(name: "b", scope: !540, file: !213, line: 282, type: !36)
!546 = !DILocalVariable(name: "d", scope: !540, file: !213, line: 283, type: !36)
!547 = distinct !DIAssignID()
!548 = !DILocation(line: 0, scope: !540)
!549 = distinct !DIAssignID()
!550 = distinct !DIAssignID()
!551 = !DILocation(line: 281, column: 5, scope: !540)
!552 = !DILocation(line: 282, column: 5, scope: !540)
!553 = !DILocation(line: 283, column: 5, scope: !540)
!554 = !DILocation(line: 285, column: 5, scope: !540)
!555 = !DILocation(line: 286, column: 5, scope: !540)
!556 = !DILocation(line: 287, column: 5, scope: !540)
!557 = !DILocation(line: 288, column: 12, scope: !540, atomGroup: 2, atomRank: 2)
!558 = !DILocation(line: 289, column: 1, scope: !540)
!559 = !DILocation(line: 288, column: 5, scope: !540, atomGroup: 2, atomRank: 1)
!560 = !DISubprogram(name: "BtlCharApi_GetBasePos", scope: !213, file: !213, line: 71, type: !561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!561 = !DISubroutineType(types: !562)
!562 = !{null, !18, !563}
!563 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64)
!564 = !DISubprogram(name: "Vec4_Sub", scope: !213, file: !213, line: 44, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!565 = !DISubroutineType(types: !566)
!566 = !{null, !563, !563, !563}
!567 = !DISubprogram(name: "Vec3_Dot", scope: !213, file: !213, line: 51, type: !568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!568 = !DISubroutineType(types: !569)
!569 = !{!10, !563, !563}
!570 = distinct !DISubprogram(name: "EftVolleyAim_GetToOpponent", scope: !213, file: !213, line: 292, type: !561, scopeLine: 292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !571, keyInstructions: true)
!571 = !{!572, !573, !574, !575, !576, !578}
!572 = !DILocalVariable(name: "objId", arg: 1, scope: !570, file: !213, line: 292, type: !18)
!573 = !DILocalVariable(name: "out", arg: 2, scope: !570, file: !213, line: 292, type: !563)
!574 = !DILocalVariable(name: "a", scope: !570, file: !213, line: 293, type: !36)
!575 = !DILocalVariable(name: "b", scope: !570, file: !213, line: 294, type: !36)
!576 = !DILocalVariable(name: "__r2l1", scope: !577, file: !213, line: 296, type: !563)
!577 = distinct !DILexicalBlock(scope: !570, file: !213, line: 296, column: 6)
!578 = !DILocalVariable(name: "__r2l2", scope: !577, file: !213, line: 296, type: !18)
!579 = distinct !DIAssignID()
!580 = !DILocation(line: 0, scope: !570)
!581 = distinct !DIAssignID()
!582 = !DILocation(line: 293, column: 5, scope: !570)
!583 = !DILocation(line: 294, column: 5, scope: !570)
!584 = !DILocation(line: 0, scope: !577)
!585 = !DILocation(line: 296, column: 57, scope: !577, atomGroup: 2, atomRank: 2)
!586 = !DILocation(line: 296, column: 94, scope: !577)
!587 = !DILocation(line: 297, column: 5, scope: !570)
!588 = !DILocation(line: 298, column: 5, scope: !570)
!589 = !DILocation(line: 299, column: 1, scope: !570)
!590 = !DILocation(line: 299, column: 1, scope: !570, atomGroup: 3, atomRank: 1)
!591 = !DISubprogram(name: "BtlCharApi_GetOpponentObjId", scope: !213, file: !213, line: 70, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!592 = !DISubroutineType(types: !593)
!593 = !{!18, !18}
!594 = distinct !DISubprogram(name: "EftVolleyAim_GetNodeSide", scope: !213, file: !213, line: 302, type: !592, scopeLine: 302, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !595, keyInstructions: true)
!595 = !{!596, !597}
!596 = !DILocalVariable(name: "node", arg: 1, scope: !594, file: !213, line: 302, type: !18)
!597 = !DILocalVariable(name: "side", scope: !594, file: !213, line: 303, type: !18)
!598 = !DILocation(line: 0, scope: !594)
!599 = !DILocation(line: 305, column: 5, scope: !594, atomGroup: 2, atomRank: 1)
!600 = !DILocation(line: 340, column: 5, scope: !594, atomGroup: 8, atomRank: 1)
!601 = distinct !DISubprogram(name: "EftVolleyAim_InitShot", scope: !213, file: !213, line: 344, type: !602, scopeLine: 345, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !613, keyInstructions: true)
!602 = !DISubroutineType(types: !603)
!603 = !{null, !18, !604, !18, !18, !18, !18, !10, !10}
!604 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !605, size: 64)
!605 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVolleyAimShot", file: !22, line: 328, baseType: !606)
!606 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVolleyAimShot", file: !22, line: 322, size: 384, elements: !607)
!607 = !{!608, !609, !610, !611, !612}
!608 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !606, file: !22, line: 323, baseType: !36, size: 128, align: 128)
!609 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !606, file: !22, line: 324, baseType: !36, size: 128, align: 128, offset: 128)
!610 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !606, file: !22, line: 325, baseType: !18, size: 32, offset: 256)
!611 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !606, file: !22, line: 326, baseType: !10, size: 32, offset: 288)
!612 = !DIDerivedType(tag: DW_TAG_member, name: "maxTurn", scope: !606, file: !22, line: 327, baseType: !10, size: 32, offset: 320)
!613 = !{!614, !615, !616, !617, !618, !619, !620, !621, !622, !623, !625, !626, !627, !628, !629, !630}
!614 = !DILocalVariable(name: "objId", arg: 1, scope: !601, file: !213, line: 344, type: !18)
!615 = !DILocalVariable(name: "shot", arg: 2, scope: !601, file: !213, line: 344, type: !604)
!616 = !DILocalVariable(name: "kind", arg: 3, scope: !601, file: !213, line: 344, type: !18)
!617 = !DILocalVariable(name: "side", arg: 4, scope: !601, file: !213, line: 344, type: !18)
!618 = !DILocalVariable(name: "index", arg: 5, scope: !601, file: !213, line: 344, type: !18)
!619 = !DILocalVariable(name: "count", arg: 6, scope: !601, file: !213, line: 344, type: !18)
!620 = !DILocalVariable(name: "speed", arg: 7, scope: !601, file: !213, line: 344, type: !10)
!621 = !DILocalVariable(name: "maxTurn", arg: 8, scope: !601, file: !213, line: 345, type: !10)
!622 = !DILocalVariable(name: "script", scope: !601, file: !213, line: 346, type: !18)
!623 = !DILocalVariable(name: "__r2l3", scope: !624, file: !213, line: 346, type: !18)
!624 = distinct !DILexicalBlock(scope: !601, file: !213, line: 346, column: 19)
!625 = !DILocalVariable(name: "__r2l4", scope: !624, file: !213, line: 346, type: !18)
!626 = !DILocalVariable(name: "__r2l5", scope: !624, file: !213, line: 346, type: !18)
!627 = !DILocalVariable(name: "__r2l6", scope: !624, file: !213, line: 346, type: !18)
!628 = !DILocalVariable(name: "__r2l7", scope: !624, file: !213, line: 346, type: !18)
!629 = !DILocalVariable(name: "__r2l8", scope: !624, file: !213, line: 346, type: !563)
!630 = !DILocalVariable(name: "__r2l9", scope: !624, file: !213, line: 346, type: !18)
!631 = !DILocation(line: 0, scope: !601)
!632 = !DILocation(line: 0, scope: !624)
!633 = !DILocation(line: 346, column: 132, scope: !624, atomGroup: 5, atomRank: 2)
!634 = !DILocation(line: 346, column: 221, scope: !624, atomGroup: 7, atomRank: 2)
!635 = !DILocation(line: 346, column: 257, scope: !624, atomGroup: 1, atomRank: 2)
!636 = !DILocation(line: 348, column: 11, scope: !601)
!637 = !DILocation(line: 348, column: 17, scope: !601, atomGroup: 9, atomRank: 1)
!638 = !DILocation(line: 349, column: 11, scope: !601)
!639 = !DILocation(line: 349, column: 19, scope: !601, atomGroup: 10, atomRank: 1)
!640 = !DILocation(line: 350, column: 11, scope: !601)
!641 = !DILocation(line: 350, column: 18, scope: !601, atomGroup: 11, atomRank: 1)
!642 = !DILocation(line: 351, column: 1, scope: !601, atomGroup: 12, atomRank: 1)
!643 = !DISubprogram(name: "BtlCharApi_IsLockedOn", scope: !213, file: !213, line: 76, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!644 = distinct !DISubprogram(name: "EftVolleyAim_Spread", scope: !213, file: !213, line: 355, type: !645, scopeLine: 355, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !647, keyInstructions: true)
!645 = !DISubroutineType(types: !646)
!646 = !{!18, !18, !563, !18, !18, !18, !18, !18}
!647 = !{!648, !649, !650, !651, !652, !653, !654, !655, !661, !662, !663, !664, !665, !666, !667, !668, !669, !670, !671, !672, !674, !675}
!648 = !DILocalVariable(name: "objId", arg: 1, scope: !644, file: !213, line: 355, type: !18)
!649 = !DILocalVariable(name: "dir", arg: 2, scope: !644, file: !213, line: 355, type: !563)
!650 = !DILocalVariable(name: "kind", arg: 3, scope: !644, file: !213, line: 355, type: !18)
!651 = !DILocalVariable(name: "lockedOn", arg: 4, scope: !644, file: !213, line: 355, type: !18)
!652 = !DILocalVariable(name: "side", arg: 5, scope: !644, file: !213, line: 355, type: !18)
!653 = !DILocalVariable(name: "index", arg: 6, scope: !644, file: !213, line: 355, type: !18)
!654 = !DILocalVariable(name: "count", arg: 7, scope: !644, file: !213, line: 355, type: !18)
!655 = !DILocalVariable(name: "m", scope: !644, file: !213, line: 356, type: !656)
!656 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetMtx", file: !22, line: 41, baseType: !657)
!657 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetMtx", file: !22, line: 39, size: 512, elements: !658)
!658 = !{!659}
!659 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !657, file: !22, line: 40, baseType: !660, size: 512, align: 128)
!660 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 512, align: 128, elements: !48)
!661 = !DILocalVariable(name: "jitV", scope: !644, file: !213, line: 357, type: !10)
!662 = !DILocalVariable(name: "jitH", scope: !644, file: !213, line: 358, type: !10)
!663 = !DILocalVariable(name: "script", scope: !644, file: !213, line: 359, type: !18)
!664 = !DILocalVariable(name: "distSq", scope: !644, file: !213, line: 360, type: !10)
!665 = !DILocalVariable(name: "sprH", scope: !644, file: !213, line: 361, type: !10)
!666 = !DILocalVariable(name: "sprV", scope: !644, file: !213, line: 362, type: !10)
!667 = !DILocalVariable(name: "yaw", scope: !644, file: !213, line: 363, type: !10)
!668 = !DILocalVariable(name: "pitch", scope: !644, file: !213, line: 364, type: !10)
!669 = !DILocalVariable(name: "a", scope: !644, file: !213, line: 365, type: !10)
!670 = !DILocalVariable(name: "t", scope: !644, file: !213, line: 366, type: !10)
!671 = !DILocalVariable(name: "half", scope: !644, file: !213, line: 367, type: !18)
!672 = !DILocalVariable(name: "fwd", scope: !673, file: !213, line: 508, type: !36)
!673 = distinct !DILexicalBlock(scope: !644, file: !213, line: 507, column: 5)
!674 = !DILocalVariable(name: "rx", scope: !673, file: !213, line: 510, type: !10)
!675 = !DILocalVariable(name: "ry", scope: !673, file: !213, line: 511, type: !10)
!676 = distinct !DIAssignID()
!677 = !DILocation(line: 0, scope: !540, inlinedAt: !678)
!678 = distinct !DILocation(line: 360, column: 18, scope: !644)
!679 = distinct !DIAssignID()
!680 = distinct !DIAssignID()
!681 = distinct !DIAssignID()
!682 = !DILocation(line: 0, scope: !644)
!683 = distinct !DIAssignID()
!684 = !DILocation(line: 0, scope: !673)
!685 = !DILocation(line: 356, column: 5, scope: !644)
!686 = !DILocation(line: 281, column: 5, scope: !540, inlinedAt: !678)
!687 = !DILocation(line: 282, column: 5, scope: !540, inlinedAt: !678)
!688 = !DILocation(line: 283, column: 5, scope: !540, inlinedAt: !678)
!689 = !DILocation(line: 285, column: 5, scope: !540, inlinedAt: !678)
!690 = !DILocation(line: 286, column: 5, scope: !540, inlinedAt: !678)
!691 = !DILocation(line: 287, column: 5, scope: !540, inlinedAt: !678)
!692 = !DILocation(line: 288, column: 12, scope: !540, inlinedAt: !678, atomGroup: 2, atomRank: 2)
!693 = !DILocation(line: 289, column: 1, scope: !540, inlinedAt: !678)
!694 = !DILocation(line: 369, column: 14, scope: !695, atomGroup: 7, atomRank: 1)
!695 = distinct !DILexicalBlock(scope: !644, file: !213, line: 369, column: 9)
!696 = !DILocation(line: 388, column: 22, scope: !697, atomGroup: 25, atomRank: 2)
!697 = distinct !DILexicalBlock(scope: !698, file: !213, line: 388, column: 16)
!698 = distinct !DILexicalBlock(scope: !699, file: !213, line: 383, column: 16)
!699 = distinct !DILexicalBlock(scope: !700, file: !213, line: 378, column: 16)
!700 = distinct !DILexicalBlock(scope: !701, file: !213, line: 375, column: 16)
!701 = distinct !DILexicalBlock(scope: !644, file: !213, line: 372, column: 9)
!702 = !DILocation(line: 388, column: 22, scope: !697, atomGroup: 25, atomRank: 1)
!703 = !DILocation(line: 391, column: 23, scope: !704, atomGroup: 28, atomRank: 2)
!704 = distinct !DILexicalBlock(scope: !697, file: !213, line: 391, column: 16)
!705 = !DILocation(line: 391, column: 23, scope: !704, atomGroup: 28, atomRank: 1)
!706 = !DILocation(line: 392, column: 27, scope: !707, atomGroup: 29, atomRank: 2)
!707 = distinct !DILexicalBlock(scope: !708, file: !213, line: 392, column: 13)
!708 = distinct !DILexicalBlock(scope: !704, file: !213, line: 391, column: 39)
!709 = !DILocation(line: 392, column: 27, scope: !707, atomGroup: 29, atomRank: 1)
!710 = !DILocation(line: 393, column: 73, scope: !711)
!711 = distinct !DILexicalBlock(scope: !707, file: !213, line: 392, column: 37)
!712 = !DILocation(line: 393, column: 90, scope: !711)
!713 = !DILocation(line: 0, scope: !528, inlinedAt: !714)
!714 = distinct !DILocation(line: 393, column: 17, scope: !711)
!715 = !DILocation(line: 276, column: 24, scope: !528, inlinedAt: !714)
!716 = !DILocation(line: 276, column: 14, scope: !528, inlinedAt: !714, atomGroup: 1, atomRank: 2)
!717 = !DILocation(line: 394, column: 9, scope: !711)
!718 = !DILocation(line: 0, scope: !707)
!719 = !DILocation(line: 397, column: 14, scope: !708, atomGroup: 32, atomRank: 2)
!720 = !DILocation(line: 398, column: 14, scope: !708, atomGroup: 33, atomRank: 2)
!721 = !DILocation(line: 399, column: 5, scope: !708)
!722 = !DILocation(line: 400, column: 5, scope: !644, atomGroup: 34, atomRank: 1)
!723 = !DILocation(line: 402, column: 35, scope: !724)
!724 = distinct !DILexicalBlock(scope: !644, file: !213, line: 400, column: 19)
!725 = !DILocation(line: 402, column: 41, scope: !724)
!726 = !DILocation(line: 402, column: 54, scope: !724)
!727 = !DILocation(line: 402, column: 15, scope: !724, atomGroup: 35, atomRank: 2)
!728 = !DILocation(line: 403, column: 43, scope: !724)
!729 = !DILocation(line: 403, column: 56, scope: !724)
!730 = !DILocation(line: 403, column: 17, scope: !724, atomGroup: 36, atomRank: 2)
!731 = !DILocation(line: 404, column: 9, scope: !724, atomGroup: 37, atomRank: 1)
!732 = !DILocation(line: 406, column: 20, scope: !724)
!733 = !DILocation(line: 406, column: 38, scope: !724)
!734 = !DILocation(line: 406, column: 36, scope: !724)
!735 = !DILocation(line: 406, column: 51, scope: !724)
!736 = !DILocation(line: 406, column: 49, scope: !724)
!737 = !DILocation(line: 406, column: 62, scope: !724)
!738 = !DILocation(line: 406, column: 91, scope: !724)
!739 = !DILocation(line: 406, column: 71, scope: !724)
!740 = !DILocation(line: 406, column: 69, scope: !724, atomGroup: 38, atomRank: 2)
!741 = !DILocation(line: 407, column: 44, scope: !724)
!742 = !DILocation(line: 407, column: 52, scope: !724)
!743 = !DILocation(line: 407, column: 75, scope: !724)
!744 = !DILocation(line: 407, column: 83, scope: !724)
!745 = !DILocation(line: 407, column: 17, scope: !724, atomGroup: 39, atomRank: 2)
!746 = !DILocation(line: 408, column: 9, scope: !724, atomGroup: 40, atomRank: 1)
!747 = !DILocation(line: 410, column: 19, scope: !748, atomGroup: 41, atomRank: 2)
!748 = distinct !DILexicalBlock(scope: !724, file: !213, line: 410, column: 13)
!749 = !DILocation(line: 410, column: 19, scope: !748, atomGroup: 41, atomRank: 1)
!750 = !DILocation(line: 411, column: 54, scope: !751)
!751 = distinct !DILexicalBlock(scope: !748, file: !213, line: 410, column: 25)
!752 = !DILocation(line: 411, column: 42, scope: !751)
!753 = !DILocation(line: 411, column: 17, scope: !751, atomGroup: 42, atomRank: 2)
!754 = !DILocation(line: 412, column: 18, scope: !751, atomGroup: 43, atomRank: 2)
!755 = !DILocation(line: 413, column: 18, scope: !751, atomGroup: 44, atomRank: 2)
!756 = !DILocation(line: 414, column: 9, scope: !751)
!757 = !DILocation(line: 415, column: 42, scope: !724)
!758 = !DILocation(line: 415, column: 22, scope: !724)
!759 = !DILocation(line: 415, column: 20, scope: !724, atomGroup: 45, atomRank: 2)
!760 = !DILocation(line: 416, column: 19, scope: !761)
!761 = distinct !DILexicalBlock(scope: !724, file: !213, line: 416, column: 13)
!762 = !DILocation(line: 416, column: 23, scope: !761, atomGroup: 46, atomRank: 2)
!763 = !DILocation(line: 416, column: 23, scope: !761, atomGroup: 46, atomRank: 1)
!764 = !DILocation(line: 419, column: 43, scope: !724)
!765 = !DILocation(line: 419, column: 56, scope: !724)
!766 = !DILocation(line: 419, column: 17, scope: !724, atomGroup: 48, atomRank: 2)
!767 = !DILocation(line: 420, column: 9, scope: !724, atomGroup: 49, atomRank: 1)
!768 = !DILocation(line: 422, column: 13, scope: !724, atomGroup: 50, atomRank: 2)
!769 = !DILocation(line: 423, column: 22, scope: !724)
!770 = !DILocation(line: 423, column: 20, scope: !724)
!771 = !DILocation(line: 423, column: 61, scope: !724)
!772 = !DILocation(line: 423, column: 41, scope: !724)
!773 = !DILocation(line: 423, column: 39, scope: !724, atomGroup: 51, atomRank: 2)
!774 = !DILocation(line: 424, column: 24, scope: !724)
!775 = !DILocation(line: 424, column: 22, scope: !724)
!776 = !DILocation(line: 424, column: 43, scope: !724)
!777 = !DILocation(line: 424, column: 41, scope: !724, atomGroup: 52, atomRank: 2)
!778 = !DILocation(line: 425, column: 9, scope: !724, atomGroup: 53, atomRank: 1)
!779 = !DILocation(line: 427, column: 41, scope: !724)
!780 = !DILocation(line: 427, column: 29, scope: !724)
!781 = !DILocation(line: 427, column: 27, scope: !724, atomGroup: 54, atomRank: 2)
!782 = !DILocation(line: 428, column: 22, scope: !724, atomGroup: 55, atomRank: 2)
!783 = !DILocation(line: 429, column: 19, scope: !784)
!784 = distinct !DILexicalBlock(scope: !724, file: !213, line: 429, column: 13)
!785 = !DILocation(line: 429, column: 23, scope: !784, atomGroup: 56, atomRank: 2)
!786 = !DILocation(line: 0, scope: !784)
!787 = !DILocation(line: 429, column: 23, scope: !784, atomGroup: 56, atomRank: 1)
!788 = !DILocation(line: 430, column: 37, scope: !789, atomGroup: 57, atomRank: 2)
!789 = distinct !DILexicalBlock(scope: !784, file: !213, line: 429, column: 32)
!790 = !DILocation(line: 431, column: 9, scope: !789)
!791 = !DILocation(line: 432, column: 52, scope: !792)
!792 = distinct !DILexicalBlock(scope: !784, file: !213, line: 431, column: 16)
!793 = !DILocation(line: 432, column: 17, scope: !792, atomGroup: 58, atomRank: 2)
!794 = !DILocation(line: 434, column: 22, scope: !724)
!795 = !DILocation(line: 434, column: 20, scope: !724)
!796 = !DILocation(line: 434, column: 61, scope: !724)
!797 = !DILocation(line: 434, column: 41, scope: !724)
!798 = !DILocation(line: 434, column: 39, scope: !724, atomGroup: 59, atomRank: 2)
!799 = !DILocation(line: 435, column: 24, scope: !724)
!800 = !DILocation(line: 435, column: 22, scope: !724)
!801 = !DILocation(line: 435, column: 43, scope: !724)
!802 = !DILocation(line: 435, column: 41, scope: !724, atomGroup: 60, atomRank: 2)
!803 = !DILocation(line: 436, column: 9, scope: !724, atomGroup: 61, atomRank: 1)
!804 = !DILocation(line: 438, column: 41, scope: !724)
!805 = !DILocation(line: 438, column: 29, scope: !724)
!806 = !DILocation(line: 438, column: 27, scope: !724, atomGroup: 62, atomRank: 2)
!807 = !DILocation(line: 439, column: 22, scope: !724, atomGroup: 63, atomRank: 2)
!808 = !DILocation(line: 440, column: 19, scope: !809)
!809 = distinct !DILexicalBlock(scope: !724, file: !213, line: 440, column: 13)
!810 = !DILocation(line: 440, column: 23, scope: !809, atomGroup: 64, atomRank: 2)
!811 = !DILocation(line: 0, scope: !809)
!812 = !DILocation(line: 440, column: 23, scope: !809, atomGroup: 64, atomRank: 1)
!813 = !DILocation(line: 445, column: 22, scope: !724)
!814 = !DILocation(line: 445, column: 20, scope: !724)
!815 = !DILocation(line: 445, column: 61, scope: !724)
!816 = !DILocation(line: 445, column: 41, scope: !724)
!817 = !DILocation(line: 445, column: 39, scope: !724, atomGroup: 67, atomRank: 2)
!818 = !DILocation(line: 446, column: 24, scope: !724)
!819 = !DILocation(line: 446, column: 22, scope: !724)
!820 = !DILocation(line: 446, column: 43, scope: !724)
!821 = !DILocation(line: 446, column: 41, scope: !724, atomGroup: 68, atomRank: 2)
!822 = !DILocation(line: 447, column: 9, scope: !724, atomGroup: 69, atomRank: 1)
!823 = !DILocation(line: 449, column: 41, scope: !724)
!824 = !DILocation(line: 449, column: 29, scope: !724)
!825 = !DILocation(line: 449, column: 27, scope: !724, atomGroup: 70, atomRank: 2)
!826 = !DILocation(line: 450, column: 19, scope: !827)
!827 = distinct !DILexicalBlock(scope: !724, file: !213, line: 450, column: 13)
!828 = !DILocation(line: 450, column: 23, scope: !827, atomGroup: 71, atomRank: 2)
!829 = !DILocation(line: 0, scope: !827)
!830 = !DILocation(line: 450, column: 23, scope: !827, atomGroup: 71, atomRank: 1)
!831 = !DILocation(line: 455, column: 29, scope: !832, atomGroup: 74, atomRank: 2)
!832 = distinct !DILexicalBlock(scope: !724, file: !213, line: 455, column: 13)
!833 = !DILocation(line: 455, column: 29, scope: !832, atomGroup: 74, atomRank: 1)
!834 = !DILocation(line: 459, column: 22, scope: !724)
!835 = !DILocation(line: 459, column: 20, scope: !724)
!836 = !DILocation(line: 459, column: 61, scope: !724)
!837 = !DILocation(line: 459, column: 41, scope: !724)
!838 = !DILocation(line: 459, column: 39, scope: !724, atomGroup: 77, atomRank: 2)
!839 = !DILocation(line: 460, column: 24, scope: !724)
!840 = !DILocation(line: 460, column: 22, scope: !724)
!841 = !DILocation(line: 460, column: 43, scope: !724)
!842 = !DILocation(line: 460, column: 41, scope: !724, atomGroup: 78, atomRank: 2)
!843 = !DILocation(line: 461, column: 9, scope: !724, atomGroup: 79, atomRank: 1)
!844 = !DILocation(line: 465, column: 35, scope: !724)
!845 = !DILocation(line: 465, column: 41, scope: !724)
!846 = !DILocation(line: 465, column: 54, scope: !724)
!847 = !DILocation(line: 465, column: 15, scope: !724, atomGroup: 82, atomRank: 2)
!848 = !DILocation(line: 466, column: 14, scope: !724)
!849 = !DILocation(line: 466, column: 16, scope: !724, atomGroup: 83, atomRank: 1)
!850 = !DILocation(line: 467, column: 9, scope: !724, atomGroup: 84, atomRank: 1)
!851 = !DILocation(line: 471, column: 35, scope: !724)
!852 = !DILocation(line: 471, column: 41, scope: !724)
!853 = !DILocation(line: 471, column: 54, scope: !724)
!854 = !DILocation(line: 471, column: 15, scope: !724, atomGroup: 87, atomRank: 2)
!855 = !DILocation(line: 472, column: 14, scope: !724)
!856 = !DILocation(line: 472, column: 16, scope: !724, atomGroup: 88, atomRank: 1)
!857 = !DILocation(line: 473, column: 9, scope: !724, atomGroup: 89, atomRank: 1)
!858 = !DILocation(line: 475, column: 20, scope: !724, atomGroup: 90, atomRank: 2)
!859 = !DILocation(line: 476, column: 37, scope: !724)
!860 = !DILocation(line: 476, column: 43, scope: !724)
!861 = !DILocation(line: 476, column: 56, scope: !724)
!862 = !DILocation(line: 476, column: 17, scope: !724, atomGroup: 91, atomRank: 2)
!863 = !DILocation(line: 477, column: 19, scope: !864)
!864 = distinct !DILexicalBlock(scope: !724, file: !213, line: 477, column: 13)
!865 = !DILocation(line: 477, column: 19, scope: !864, atomGroup: 92, atomRank: 2)
!866 = !DILocation(line: 477, column: 19, scope: !864, atomGroup: 92, atomRank: 1)
!867 = !DILocation(line: 482, column: 27, scope: !724)
!868 = !DILocation(line: 482, column: 45, scope: !724)
!869 = !DILocation(line: 482, column: 43, scope: !724)
!870 = !DILocation(line: 482, column: 58, scope: !724)
!871 = !DILocation(line: 482, column: 56, scope: !724)
!872 = !DILocation(line: 482, column: 20, scope: !724)
!873 = !DILocation(line: 482, column: 91, scope: !724)
!874 = !DILocation(line: 482, column: 71, scope: !724)
!875 = !DILocation(line: 482, column: 69, scope: !724, atomGroup: 95, atomRank: 2)
!876 = !DILocation(line: 483, column: 44, scope: !724)
!877 = !DILocation(line: 483, column: 52, scope: !724)
!878 = !DILocation(line: 483, column: 75, scope: !724)
!879 = !DILocation(line: 483, column: 83, scope: !724)
!880 = !DILocation(line: 483, column: 17, scope: !724, atomGroup: 96, atomRank: 2)
!881 = !DILocation(line: 484, column: 9, scope: !724, atomGroup: 97, atomRank: 1)
!882 = !DILocation(line: 486, column: 19, scope: !883, atomGroup: 98, atomRank: 2)
!883 = distinct !DILexicalBlock(scope: !724, file: !213, line: 486, column: 13)
!884 = !DILocation(line: 486, column: 19, scope: !883, atomGroup: 98, atomRank: 1)
!885 = !DILocation(line: 488, column: 26, scope: !886)
!886 = distinct !DILexicalBlock(scope: !883, file: !213, line: 488, column: 20)
!887 = !DILocation(line: 488, column: 26, scope: !886, atomGroup: 100, atomRank: 2)
!888 = !DILocation(line: 0, scope: !886)
!889 = !DILocation(line: 488, column: 26, scope: !886, atomGroup: 100, atomRank: 1)
!890 = !DILocation(line: 489, column: 31, scope: !891)
!891 = distinct !DILexicalBlock(scope: !886, file: !213, line: 488, column: 31)
!892 = !DILocation(line: 489, column: 19, scope: !891)
!893 = !DILocation(line: 489, column: 36, scope: !891)
!894 = !DILocation(line: 489, column: 43, scope: !891)
!895 = !DILocation(line: 489, column: 50, scope: !891, atomGroup: 101, atomRank: 2)
!896 = !DILocation(line: 490, column: 9, scope: !891)
!897 = !DILocation(line: 491, column: 33, scope: !898)
!898 = distinct !DILexicalBlock(scope: !886, file: !213, line: 490, column: 16)
!899 = !DILocation(line: 491, column: 21, scope: !898)
!900 = !DILocation(line: 491, column: 38, scope: !898)
!901 = !DILocation(line: 491, column: 45, scope: !898)
!902 = !DILocation(line: 491, column: 52, scope: !898)
!903 = !DILocation(line: 491, column: 19, scope: !898, atomGroup: 102, atomRank: 2)
!904 = !DILocation(line: 0, scope: !883)
!905 = !DILocation(line: 493, column: 37, scope: !724)
!906 = !DILocation(line: 493, column: 43, scope: !724)
!907 = !DILocation(line: 493, column: 56, scope: !724)
!908 = !DILocation(line: 493, column: 17, scope: !724, atomGroup: 103, atomRank: 2)
!909 = !DILocation(line: 494, column: 9, scope: !724, atomGroup: 104, atomRank: 1)
!910 = !DILocation(line: 501, column: 13, scope: !911)
!911 = distinct !DILexicalBlock(scope: !912, file: !213, line: 501, column: 13)
!912 = distinct !DILexicalBlock(scope: !913, file: !213, line: 500, column: 36)
!913 = distinct !DILexicalBlock(scope: !644, file: !213, line: 500, column: 9)
!914 = !DILocation(line: 501, column: 43, scope: !911, atomGroup: 110, atomRank: 2)
!915 = !DILocation(line: 501, column: 43, scope: !911, atomGroup: 110, atomRank: 1)
!916 = !DILocation(line: 508, column: 9, scope: !673)
!917 = !DILocation(line: 508, column: 19, scope: !673, atomGroup: 113, atomRank: 1)
!918 = distinct !DIAssignID()
!919 = !DILocation(line: 513, column: 9, scope: !673)
!920 = !DILocation(line: 514, column: 31, scope: !673)
!921 = !DILocation(line: 514, column: 25, scope: !673)
!922 = !DILocation(line: 514, column: 14, scope: !673, atomGroup: 114, atomRank: 2)
!923 = !DILocation(line: 515, column: 31, scope: !673)
!924 = !DILocation(line: 515, column: 39, scope: !673)
!925 = !DILocation(line: 515, column: 14, scope: !673, atomGroup: 115, atomRank: 2)
!926 = !DILocation(line: 516, column: 35, scope: !673)
!927 = !DILocation(line: 516, column: 14, scope: !673, atomGroup: 116, atomRank: 2)
!928 = !DILocation(line: 517, column: 35, scope: !673)
!929 = !DILocation(line: 517, column: 14, scope: !673, atomGroup: 117, atomRank: 2)
!930 = !DILocation(line: 518, column: 9, scope: !673)
!931 = !DILocation(line: 519, column: 9, scope: !673)
!932 = !DILocation(line: 520, column: 9, scope: !673)
!933 = !DILocation(line: 521, column: 9, scope: !673)
!934 = !DILocation(line: 522, column: 5, scope: !644)
!935 = !DILocation(line: 523, column: 5, scope: !644, atomGroup: 118, atomRank: 1)
!936 = !DILocation(line: 524, column: 1, scope: !644)
!937 = !DILocation(line: 524, column: 1, scope: !644, atomGroup: 119, atomRank: 1)
!938 = !DISubprogram(name: "BtlScene_RandRangeF", scope: !213, file: !213, line: 67, type: !939, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!939 = !DISubroutineType(types: !940)
!940 = !{!10, !10, !10}
!941 = !DISubprogram(name: "Port_powf", scope: !213, file: !213, line: 29, type: !942, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!942 = !DISubroutineType(types: !943)
!943 = !{!11, !10, !10}
!944 = !DISubprogram(name: "Mathf_SinFast", scope: !213, file: !213, line: 61, type: !945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!945 = !DISubroutineType(types: !946)
!946 = !{!10, !10}
!947 = !DISubprogram(name: "Mathf_CosFast", scope: !213, file: !213, line: 62, type: !945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!948 = !DISubprogram(name: "EftMath_WrapAngle", scope: !213, file: !213, line: 65, type: !945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!949 = !DISubprogram(name: "BtlCharApi_GetAltitude", scope: !213, file: !213, line: 73, type: !950, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!950 = !DISubroutineType(types: !951)
!951 = !{!10, !18}
!952 = !DISubprogram(name: "Vec3_Clamp", scope: !213, file: !213, line: 57, type: !953, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!953 = !DISubroutineType(types: !954)
!954 = !{null, !563, !563, !10, !10}
!955 = !DISubprogram(name: "Mathf_Asin", scope: !213, file: !213, line: 63, type: !945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!956 = !DISubprogram(name: "Port_atan2f", scope: !213, file: !213, line: 30, type: !942, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!957 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !213, file: !213, line: 52, type: !958, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!958 = !DISubroutineType(types: !959)
!959 = !{null, !960}
!960 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !656, size: 64)
!961 = !DISubprogram(name: "Mtx_RotateX", scope: !213, file: !213, line: 54, type: !962, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!962 = !DISubroutineType(types: !963)
!963 = !{null, !960, !960, !10}
!964 = !DISubprogram(name: "Mtx_RotateY", scope: !213, file: !213, line: 55, type: !962, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!965 = !DISubprogram(name: "Mtx_MulVec4", scope: !213, file: !213, line: 53, type: !966, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!966 = !DISubroutineType(types: !967)
!967 = !{null, !563, !960, !563}
!968 = distinct !DISubprogram(name: "EftVolleyAim_Steer", scope: !213, file: !213, line: 528, type: !969, scopeLine: 528, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !971, keyInstructions: true)
!969 = !DISubroutineType(types: !970)
!970 = !{null, !604, !18, !563, !18}
!971 = !{!972, !973, !974, !975, !976, !977, !978, !979, !980, !981, !982, !983, !984}
!972 = !DILocalVariable(name: "shot", arg: 1, scope: !968, file: !213, line: 528, type: !604)
!973 = !DILocalVariable(name: "objId", arg: 2, scope: !968, file: !213, line: 528, type: !18)
!974 = !DILocalVariable(name: "offset", arg: 3, scope: !968, file: !213, line: 528, type: !563)
!975 = !DILocalVariable(name: "frontOnly", arg: 4, scope: !968, file: !213, line: 528, type: !18)
!976 = !DILocalVariable(name: "target", scope: !968, file: !213, line: 529, type: !36)
!977 = !DILocalVariable(name: "move", scope: !968, file: !213, line: 530, type: !36)
!978 = !DILocalVariable(name: "d", scope: !968, file: !213, line: 531, type: !36)
!979 = !DILocalVariable(name: "axis", scope: !968, file: !213, line: 532, type: !36)
!980 = !DILocalVariable(name: "step", scope: !968, file: !213, line: 533, type: !36)
!981 = !DILocalVariable(name: "opp", scope: !968, file: !213, line: 534, type: !18)
!982 = !DILocalVariable(name: "t", scope: !968, file: !213, line: 535, type: !10)
!983 = !DILocalVariable(name: "dot", scope: !968, file: !213, line: 536, type: !10)
!984 = !DILocalVariable(name: "c", scope: !968, file: !213, line: 537, type: !10)
!985 = distinct !DIAssignID()
!986 = !DILocation(line: 0, scope: !968)
!987 = distinct !DIAssignID()
!988 = distinct !DIAssignID()
!989 = distinct !DIAssignID()
!990 = distinct !DIAssignID()
!991 = !DILocation(line: 529, column: 5, scope: !968)
!992 = !DILocation(line: 530, column: 5, scope: !968)
!993 = !DILocation(line: 531, column: 5, scope: !968)
!994 = !DILocation(line: 532, column: 5, scope: !968)
!995 = !DILocation(line: 533, column: 5, scope: !968)
!996 = !DILocation(line: 534, column: 15, scope: !968, atomGroup: 1, atomRank: 2)
!997 = !DILocation(line: 540, column: 157, scope: !998)
!998 = distinct !DILexicalBlock(scope: !968, file: !213, line: 540, column: 5)
!999 = !DILocation(line: 540, column: 61, scope: !998)
!1000 = !DILocation(line: 542, column: 13, scope: !1001, atomGroup: 2, atomRank: 2)
!1001 = distinct !DILexicalBlock(scope: !968, file: !213, line: 542, column: 9)
!1002 = !DILocation(line: 542, column: 13, scope: !1001, atomGroup: 2, atomRank: 1)
!1003 = !DILocation(line: 545, column: 5, scope: !968)
!1004 = !DILocation(line: 546, column: 16, scope: !1005, atomGroup: 4, atomRank: 2)
!1005 = distinct !DILexicalBlock(scope: !968, file: !213, line: 546, column: 9)
!1006 = !DILocation(line: 546, column: 16, scope: !1005, atomGroup: 4, atomRank: 1)
!1007 = !DILocation(line: 547, column: 9, scope: !1008)
!1008 = distinct !DILexicalBlock(scope: !1005, file: !213, line: 546, column: 22)
!1009 = !DILocation(line: 548, column: 5, scope: !1008)
!1010 = !DILocation(line: 549, column: 5, scope: !968)
!1011 = !DILocation(line: 550, column: 20, scope: !968)
!1012 = !DILocation(line: 550, column: 9, scope: !968)
!1013 = !DILocation(line: 550, column: 46, scope: !968)
!1014 = !DILocation(line: 550, column: 38, scope: !968, atomGroup: 5, atomRank: 2)
!1015 = !DILocation(line: 551, column: 23, scope: !1016, atomGroup: 6, atomRank: 2)
!1016 = distinct !DILexicalBlock(scope: !968, file: !213, line: 551, column: 9)
!1017 = !DILocation(line: 551, column: 23, scope: !1016, atomGroup: 6, atomRank: 1)
!1018 = !DILocation(line: 554, column: 5, scope: !968)
!1019 = !DILocation(line: 555, column: 32, scope: !968)
!1020 = !DILocation(line: 555, column: 5, scope: !968)
!1021 = !DILocation(line: 556, column: 5, scope: !968)
!1022 = !DILocation(line: 557, column: 5, scope: !968)
!1023 = !DILocation(line: 558, column: 5, scope: !968)
!1024 = !DILocation(line: 559, column: 5, scope: !968)
!1025 = !DILocation(line: 560, column: 11, scope: !968, atomGroup: 8, atomRank: 2)
!1026 = !DILocation(line: 561, column: 19, scope: !1027, atomGroup: 9, atomRank: 2)
!1027 = distinct !DILexicalBlock(scope: !968, file: !213, line: 561, column: 9)
!1028 = !DILocation(line: 561, column: 24, scope: !1027, atomGroup: 9, atomRank: 1)
!1029 = !DILocation(line: 561, column: 38, scope: !1027, atomGroup: 10, atomRank: 2)
!1030 = !DILocation(line: 561, column: 43, scope: !1027, atomGroup: 10, atomRank: 1)
!1031 = !DILocation(line: 562, column: 17, scope: !1032, atomGroup: 12, atomRank: 2)
!1032 = distinct !DILexicalBlock(scope: !1033, file: !213, line: 562, column: 13)
!1033 = distinct !DILexicalBlock(scope: !1027, file: !213, line: 561, column: 61)
!1034 = !DILocation(line: 562, column: 17, scope: !1032, atomGroup: 12, atomRank: 1)
!1035 = !DILocation(line: 569, column: 13, scope: !1033, atomGroup: 17, atomRank: 2)
!1036 = !DILocation(line: 570, column: 19, scope: !1037)
!1037 = distinct !DILexicalBlock(scope: !1033, file: !213, line: 570, column: 13)
!1038 = !DILocation(line: 570, column: 27, scope: !1037, atomGroup: 18, atomRank: 2)
!1039 = !DILocation(line: 570, column: 27, scope: !1037, atomGroup: 18, atomRank: 1)
!1040 = !DILocation(line: 573, column: 9, scope: !1033)
!1041 = !DILocation(line: 574, column: 9, scope: !1033)
!1042 = !DILocation(line: 575, column: 9, scope: !1033)
!1043 = !DILocation(line: 576, column: 9, scope: !1033)
!1044 = !DILocation(line: 577, column: 5, scope: !1033)
!1045 = !DILocation(line: 578, column: 41, scope: !968)
!1046 = !DILocation(line: 578, column: 5, scope: !968)
!1047 = !DILocation(line: 579, column: 5, scope: !968)
!1048 = !DILocation(line: 580, column: 15, scope: !968)
!1049 = !DILocation(line: 580, column: 17, scope: !968, atomGroup: 20, atomRank: 1)
!1050 = !DILocation(line: 581, column: 1, scope: !968)
!1051 = !DILocation(line: 581, column: 1, scope: !968, atomGroup: 21, atomRank: 1)
!1052 = !DISubprogram(name: "Port_StoryShotSteer", scope: !213, file: !213, line: 540, type: !1053, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1053 = !DISubroutineType(types: !1054)
!1054 = !{null, !19, !1055, !1055}
!1055 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!1056 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !213, file: !213, line: 74, type: !1057, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1057 = !DISubroutineType(types: !1058)
!1058 = !{null, !18, !18, !563}
!1059 = !DISubprogram(name: "Vec3_Add", scope: !213, file: !213, line: 46, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1060 = !DISubprogram(name: "Port_sqrtf", scope: !213, file: !213, line: 28, type: !1061, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1061 = !DISubroutineType(types: !1062)
!1062 = !{!11, !10}
!1063 = !DISubprogram(name: "BtlCharApi_GetFrameMove", scope: !213, file: !213, line: 72, type: !561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1064 = !DISubprogram(name: "Vec4_Scale", scope: !213, file: !213, line: 45, type: !1065, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1065 = !DISubroutineType(types: !1066)
!1066 = !{null, !563, !563, !10}
!1067 = !DISubprogram(name: "Vec4_Add", scope: !213, file: !213, line: 43, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1068 = !DISubprogram(name: "Vec3_Normalize", scope: !213, file: !213, line: 49, type: !1069, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1069 = !DISubroutineType(types: !1070)
!1070 = !{null, !563, !563}
!1071 = !DISubprogram(name: "Mathf_Acos", scope: !213, file: !213, line: 64, type: !945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1072 = !DISubprogram(name: "Vec3_Cross", scope: !213, file: !213, line: 50, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1073 = !DISubprogram(name: "Vec3_RotateAxis", scope: !213, file: !213, line: 60, type: !1074, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1074 = !DISubroutineType(types: !1075)
!1075 = !{null, !563, !563, !563, !10}
!1076 = distinct !DISubprogram(name: "EftVolleyAim_Update", scope: !213, file: !213, line: 585, type: !1077, scopeLine: 586, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1079, keyInstructions: true)
!1077 = !DISubroutineType(types: !1078)
!1078 = !{null, !18, !604, !563, !18, !10, !10, !10}
!1079 = !{!1080, !1081, !1082, !1083, !1084, !1085, !1086, !1087, !1088, !1098, !1099, !1100, !1101, !1102, !1103, !1104}
!1080 = !DILocalVariable(name: "objId", arg: 1, scope: !1076, file: !213, line: 585, type: !18)
!1081 = !DILocalVariable(name: "shot", arg: 2, scope: !1076, file: !213, line: 585, type: !604)
!1082 = !DILocalVariable(name: "offset", arg: 3, scope: !1076, file: !213, line: 585, type: !563)
!1083 = !DILocalVariable(name: "exact", arg: 4, scope: !1076, file: !213, line: 585, type: !18)
!1084 = !DILocalVariable(name: "time", arg: 5, scope: !1076, file: !213, line: 585, type: !10)
!1085 = !DILocalVariable(name: "speed", arg: 6, scope: !1076, file: !213, line: 585, type: !10)
!1086 = !DILocalVariable(name: "maxTurn", arg: 7, scope: !1076, file: !213, line: 586, type: !10)
!1087 = !DILocalVariable(name: "tmp", scope: !1076, file: !213, line: 587, type: !36)
!1088 = !DILocalVariable(name: "p", scope: !1076, file: !213, line: 588, type: !1089)
!1089 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1090, size: 32)
!1090 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVolleyAimStep", file: !22, line: 337, baseType: !1091)
!1091 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVolleyAimStep", file: !22, line: 331, size: 64, elements: !1092)
!1092 = !{!1093, !1094, !1095, !1096, !1097}
!1093 = !DIDerivedType(tag: DW_TAG_member, name: "op", scope: !1091, file: !22, line: 332, baseType: !18, size: 32)
!1094 = !DIDerivedType(tag: DW_TAG_member, name: "t0", scope: !1091, file: !22, line: 333, baseType: !74, size: 8, offset: 32)
!1095 = !DIDerivedType(tag: DW_TAG_member, name: "t1", scope: !1091, file: !22, line: 334, baseType: !74, size: 8, offset: 40)
!1096 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !1091, file: !22, line: 335, baseType: !74, size: 8, offset: 48)
!1097 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !1091, file: !22, line: 336, baseType: !74, size: 8, offset: 56)
!1098 = !DILocalVariable(name: "frontOnly", scope: !1076, file: !213, line: 589, type: !18)
!1099 = !DILocalVariable(name: "lenSq", scope: !1076, file: !213, line: 590, type: !10)
!1100 = !DILocalVariable(name: "scale", scope: !1076, file: !213, line: 591, type: !10)
!1101 = !DILocalVariable(name: "r", scope: !1076, file: !213, line: 592, type: !10)
!1102 = !DILocalVariable(name: "t", scope: !1076, file: !213, line: 593, type: !10)
!1103 = !DILocalVariable(name: "a", scope: !1076, file: !213, line: 594, type: !10)
!1104 = !DILocalVariable(name: "b", scope: !1076, file: !213, line: 595, type: !10)
!1105 = distinct !DIAssignID()
!1106 = !DILocation(line: 0, scope: !570, inlinedAt: !1107)
!1107 = distinct !DILocation(line: 648, column: 21, scope: !1108)
!1108 = distinct !DILexicalBlock(scope: !1109, file: !213, line: 603, column: 32)
!1109 = distinct !DILexicalBlock(scope: !1110, file: !213, line: 602, column: 59)
!1110 = distinct !DILexicalBlock(scope: !1111, file: !213, line: 602, column: 17)
!1111 = distinct !DILexicalBlock(scope: !1112, file: !213, line: 601, column: 33)
!1112 = distinct !DILexicalBlock(scope: !1113, file: !213, line: 601, column: 9)
!1113 = distinct !DILexicalBlock(scope: !1114, file: !213, line: 600, column: 17)
!1114 = distinct !DILexicalBlock(scope: !1076, file: !213, line: 600, column: 9)
!1115 = distinct !DIAssignID()
!1116 = distinct !DIAssignID()
!1117 = !DILocation(line: 0, scope: !570, inlinedAt: !1118)
!1118 = distinct !DILocation(line: 642, column: 21, scope: !1108)
!1119 = distinct !DIAssignID()
!1120 = distinct !DIAssignID()
!1121 = !DILocation(line: 0, scope: !570, inlinedAt: !1122)
!1122 = distinct !DILocation(line: 630, column: 25, scope: !1123)
!1123 = distinct !DILexicalBlock(scope: !1124, file: !213, line: 629, column: 28)
!1124 = distinct !DILexicalBlock(scope: !1125, file: !213, line: 626, column: 32)
!1125 = distinct !DILexicalBlock(scope: !1108, file: !213, line: 623, column: 25)
!1126 = distinct !DIAssignID()
!1127 = distinct !DIAssignID()
!1128 = !DILocation(line: 0, scope: !1076)
!1129 = !DILocation(line: 587, column: 5, scope: !1076)
!1130 = !DILocation(line: 597, column: 20, scope: !1131)
!1131 = distinct !DILexicalBlock(scope: !1076, file: !213, line: 597, column: 9)
!1132 = !DILocation(line: 597, column: 27, scope: !1131, atomGroup: 3, atomRank: 2)
!1133 = !DILocation(line: 597, column: 27, scope: !1131, atomGroup: 3, atomRank: 1)
!1134 = !DILocation(line: 598, column: 13, scope: !1135)
!1135 = distinct !DILexicalBlock(scope: !1131, file: !213, line: 597, column: 32)
!1136 = !DILocation(line: 598, column: 13, scope: !1135, atomGroup: 4, atomRank: 2)
!1137 = !DILocation(line: 600, column: 11, scope: !1114, atomGroup: 5, atomRank: 2)
!1138 = !DILocation(line: 600, column: 11, scope: !1114, atomGroup: 5, atomRank: 1)
!1139 = !DILocation(line: 601, column: 19, scope: !1112)
!1140 = !DILocation(line: 601, column: 22, scope: !1112, atomGroup: 169, atomRank: 1)
!1141 = !DILocation(line: 601, column: 9, scope: !1113, atomGroup: 170, atomRank: 1)
!1142 = !DILocation(line: 602, column: 25, scope: !1110)
!1143 = !DILocation(line: 602, column: 17, scope: !1110)
!1144 = !DILocation(line: 602, column: 28, scope: !1110, atomGroup: 8, atomRank: 2)
!1145 = !DILocation(line: 602, column: 36, scope: !1110, atomGroup: 8, atomRank: 1)
!1146 = !DILocation(line: 602, column: 55, scope: !1110)
!1147 = !DILocation(line: 602, column: 47, scope: !1110)
!1148 = !DILocation(line: 602, column: 44, scope: !1110, atomGroup: 9, atomRank: 2)
!1149 = !DILocation(line: 602, column: 36, scope: !1110, atomGroup: 9, atomRank: 1)
!1150 = !DILocation(line: 603, column: 17, scope: !1109, atomGroup: 10, atomRank: 1)
!1151 = !DILocation(line: 605, column: 43, scope: !1108)
!1152 = !DILocation(line: 605, column: 35, scope: !1108)
!1153 = !DILocation(line: 605, column: 33, scope: !1108)
!1154 = !DILocation(line: 605, column: 46, scope: !1108, atomGroup: 11, atomRank: 2)
!1155 = !DILocation(line: 606, column: 43, scope: !1108)
!1156 = !DILocation(line: 606, column: 35, scope: !1108)
!1157 = !DILocation(line: 606, column: 33, scope: !1108)
!1158 = !DILocation(line: 606, column: 46, scope: !1108, atomGroup: 12, atomRank: 2)
!1159 = !DILocation(line: 608, column: 30, scope: !1160, atomGroup: 14, atomRank: 2)
!1160 = distinct !DILexicalBlock(scope: !1108, file: !213, line: 608, column: 25)
!1161 = !DILocation(line: 608, column: 30, scope: !1160, atomGroup: 14, atomRank: 1)
!1162 = !DILocation(line: 609, column: 35, scope: !1163)
!1163 = distinct !DILexicalBlock(scope: !1160, file: !213, line: 608, column: 45)
!1164 = !DILocation(line: 609, column: 57, scope: !1163)
!1165 = !DILocation(line: 609, column: 65, scope: !1163)
!1166 = !DILocation(line: 609, column: 63, scope: !1163)
!1167 = !DILocation(line: 609, column: 51, scope: !1163)
!1168 = !DILocation(line: 609, column: 49, scope: !1163, atomGroup: 15, atomRank: 2)
!1169 = !DILocation(line: 610, column: 21, scope: !1163)
!1170 = !DILocation(line: 0, scope: !1108)
!1171 = !DILocation(line: 0, scope: !528, inlinedAt: !1172)
!1172 = distinct !DILocation(line: 611, column: 37, scope: !1108)
!1173 = !DILocation(line: 276, column: 19, scope: !528, inlinedAt: !1172)
!1174 = !DILocation(line: 276, column: 24, scope: !528, inlinedAt: !1172)
!1175 = !DILocation(line: 276, column: 14, scope: !528, inlinedAt: !1172, atomGroup: 1, atomRank: 2)
!1176 = !DILocation(line: 611, column: 35, scope: !1108, atomGroup: 16, atomRank: 1)
!1177 = !DILocation(line: 612, column: 21, scope: !1108, atomGroup: 17, atomRank: 1)
!1178 = !DILocation(line: 614, column: 41, scope: !1108)
!1179 = !DILocation(line: 614, column: 33, scope: !1108)
!1180 = !DILocation(line: 614, column: 31, scope: !1108)
!1181 = !DILocation(line: 614, column: 44, scope: !1108, atomGroup: 18, atomRank: 2)
!1182 = !DILocation(line: 615, column: 41, scope: !1108)
!1183 = !DILocation(line: 615, column: 33, scope: !1108)
!1184 = !DILocation(line: 615, column: 31, scope: !1108)
!1185 = !DILocation(line: 615, column: 44, scope: !1108, atomGroup: 19, atomRank: 2)
!1186 = !DILocation(line: 617, column: 30, scope: !1187, atomGroup: 21, atomRank: 2)
!1187 = distinct !DILexicalBlock(scope: !1108, file: !213, line: 617, column: 25)
!1188 = !DILocation(line: 617, column: 30, scope: !1187, atomGroup: 21, atomRank: 1)
!1189 = !DILocation(line: 618, column: 35, scope: !1190)
!1190 = distinct !DILexicalBlock(scope: !1187, file: !213, line: 617, column: 45)
!1191 = !DILocation(line: 618, column: 57, scope: !1190)
!1192 = !DILocation(line: 618, column: 65, scope: !1190)
!1193 = !DILocation(line: 618, column: 63, scope: !1190)
!1194 = !DILocation(line: 618, column: 51, scope: !1190)
!1195 = !DILocation(line: 618, column: 49, scope: !1190, atomGroup: 22, atomRank: 2)
!1196 = !DILocation(line: 619, column: 21, scope: !1190)
!1197 = !DILocation(line: 0, scope: !528, inlinedAt: !1198)
!1198 = distinct !DILocation(line: 620, column: 35, scope: !1108)
!1199 = !DILocation(line: 276, column: 19, scope: !528, inlinedAt: !1198)
!1200 = !DILocation(line: 276, column: 24, scope: !528, inlinedAt: !1198)
!1201 = !DILocation(line: 276, column: 14, scope: !528, inlinedAt: !1198, atomGroup: 1, atomRank: 2)
!1202 = !DILocation(line: 620, column: 33, scope: !1108, atomGroup: 23, atomRank: 1)
!1203 = !DILocation(line: 621, column: 21, scope: !1108, atomGroup: 24, atomRank: 1)
!1204 = !DILocation(line: 623, column: 50, scope: !1125)
!1205 = !DILocation(line: 623, column: 47, scope: !1125)
!1206 = !DILocation(line: 623, column: 25, scope: !1125)
!1207 = !DILocation(line: 623, column: 54, scope: !1125, atomGroup: 25, atomRank: 2)
!1208 = !DILocation(line: 623, column: 59, scope: !1125, atomGroup: 25, atomRank: 1)
!1209 = !DILocation(line: 624, column: 25, scope: !1210)
!1210 = distinct !DILexicalBlock(scope: !1125, file: !213, line: 623, column: 69)
!1211 = !DILocation(line: 625, column: 37, scope: !1210)
!1212 = !DILocation(line: 625, column: 29, scope: !1210)
!1213 = !DILocation(line: 625, column: 40, scope: !1210, atomGroup: 27, atomRank: 2)
!1214 = !DILocation(line: 626, column: 21, scope: !1210)
!1215 = !DILocation(line: 626, column: 57, scope: !1124)
!1216 = !DILocation(line: 626, column: 60, scope: !1124)
!1217 = !DILocation(line: 626, column: 32, scope: !1124)
!1218 = !DILocation(line: 626, column: 66, scope: !1124, atomGroup: 28, atomRank: 2)
!1219 = !DILocation(line: 626, column: 66, scope: !1124, atomGroup: 28, atomRank: 1)
!1220 = !DILocation(line: 627, column: 25, scope: !1221)
!1221 = distinct !DILexicalBlock(scope: !1124, file: !213, line: 626, column: 72)
!1222 = !DILocation(line: 628, column: 37, scope: !1221)
!1223 = !DILocation(line: 628, column: 29, scope: !1221)
!1224 = !DILocation(line: 628, column: 40, scope: !1221, atomGroup: 29, atomRank: 2)
!1225 = !DILocation(line: 629, column: 21, scope: !1221)
!1226 = !DILocation(line: 293, column: 5, scope: !570, inlinedAt: !1122)
!1227 = !DILocation(line: 294, column: 5, scope: !570, inlinedAt: !1122)
!1228 = !DILocation(line: 0, scope: !577, inlinedAt: !1122)
!1229 = !DILocation(line: 296, column: 57, scope: !577, inlinedAt: !1122, atomGroup: 2, atomRank: 2)
!1230 = !DILocation(line: 296, column: 94, scope: !577, inlinedAt: !1122)
!1231 = !DILocation(line: 297, column: 5, scope: !570, inlinedAt: !1122)
!1232 = !DILocation(line: 298, column: 5, scope: !570, inlinedAt: !1122)
!1233 = !DILocation(line: 299, column: 1, scope: !570, inlinedAt: !1122)
!1234 = !DILocation(line: 631, column: 33, scope: !1123, atomGroup: 30, atomRank: 2)
!1235 = !DILocation(line: 632, column: 51, scope: !1123)
!1236 = !DILocation(line: 632, column: 48, scope: !1123)
!1237 = !DILocation(line: 632, column: 54, scope: !1123)
!1238 = !DILocation(line: 632, column: 42, scope: !1123)
!1239 = !DILocation(line: 632, column: 40, scope: !1123, atomGroup: 32, atomRank: 2)
!1240 = !DILocation(line: 632, column: 34, scope: !1123, atomGroup: 32, atomRank: 1)
!1241 = !DILocation(line: 632, column: 65, scope: !1123)
!1242 = !DILocation(line: 632, column: 34, scope: !1123)
!1243 = !DILocation(line: 632, column: 85, scope: !1123)
!1244 = !DILocation(line: 632, column: 97, scope: !1123, atomGroup: 31, atomRank: 2)
!1245 = !DILocation(line: 633, column: 25, scope: !1123)
!1246 = !DILocation(line: 634, column: 25, scope: !1123)
!1247 = !DILocation(line: 635, column: 37, scope: !1123, atomGroup: 33, atomRank: 3)
!1248 = !DILocation(line: 635, column: 29, scope: !1123, atomGroup: 33, atomRank: 2)
!1249 = !DILocation(line: 0, scope: !1125)
!1250 = !DILocation(line: 637, column: 54, scope: !1108)
!1251 = !DILocation(line: 637, column: 34, scope: !1108)
!1252 = !DILocation(line: 637, column: 31, scope: !1108)
!1253 = !DILocation(line: 637, column: 31, scope: !1108, atomGroup: 34, atomRank: 2)
!1254 = !DILocation(line: 637, column: 31, scope: !1108, atomGroup: 34, atomRank: 1)
!1255 = !DILocation(line: 638, column: 31, scope: !1108, atomGroup: 35, atomRank: 1)
!1256 = !DILocation(line: 639, column: 34, scope: !1108)
!1257 = !DILocation(line: 639, column: 31, scope: !1108)
!1258 = !DILocation(line: 639, column: 31, scope: !1108, atomGroup: 36, atomRank: 2)
!1259 = !DILocation(line: 639, column: 31, scope: !1108, atomGroup: 36, atomRank: 1)
!1260 = !DILocation(line: 640, column: 21, scope: !1108, atomGroup: 37, atomRank: 1)
!1261 = !DILocation(line: 293, column: 5, scope: !570, inlinedAt: !1118)
!1262 = !DILocation(line: 294, column: 5, scope: !570, inlinedAt: !1118)
!1263 = !DILocation(line: 0, scope: !577, inlinedAt: !1118)
!1264 = !DILocation(line: 296, column: 57, scope: !577, inlinedAt: !1118, atomGroup: 2, atomRank: 2)
!1265 = !DILocation(line: 296, column: 94, scope: !577, inlinedAt: !1118)
!1266 = !DILocation(line: 297, column: 5, scope: !570, inlinedAt: !1118)
!1267 = !DILocation(line: 298, column: 5, scope: !570, inlinedAt: !1118)
!1268 = !DILocation(line: 299, column: 1, scope: !570, inlinedAt: !1118)
!1269 = !DILocation(line: 643, column: 31, scope: !1108, atomGroup: 38, atomRank: 1)
!1270 = !DILocation(line: 644, column: 21, scope: !1108)
!1271 = !DILocation(line: 645, column: 21, scope: !1108)
!1272 = !DILocation(line: 646, column: 21, scope: !1108, atomGroup: 39, atomRank: 1)
!1273 = !DILocation(line: 293, column: 5, scope: !570, inlinedAt: !1107)
!1274 = !DILocation(line: 294, column: 5, scope: !570, inlinedAt: !1107)
!1275 = !DILocation(line: 0, scope: !577, inlinedAt: !1107)
!1276 = !DILocation(line: 296, column: 57, scope: !577, inlinedAt: !1107, atomGroup: 2, atomRank: 2)
!1277 = !DILocation(line: 296, column: 94, scope: !577, inlinedAt: !1107)
!1278 = !DILocation(line: 297, column: 5, scope: !570, inlinedAt: !1107)
!1279 = !DILocation(line: 298, column: 5, scope: !570, inlinedAt: !1107)
!1280 = !DILocation(line: 299, column: 1, scope: !570, inlinedAt: !1107)
!1281 = !DILocation(line: 649, column: 31, scope: !1108, atomGroup: 40, atomRank: 1)
!1282 = !DILocation(line: 650, column: 21, scope: !1108)
!1283 = !DILocation(line: 651, column: 21, scope: !1108)
!1284 = !DILocation(line: 652, column: 21, scope: !1108)
!1285 = !DILocation(line: 653, column: 27, scope: !1108, atomGroup: 41, atomRank: 1)
!1286 = distinct !DIAssignID()
!1287 = !DILocation(line: 654, column: 21, scope: !1108)
!1288 = !DILocation(line: 655, column: 21, scope: !1108)
!1289 = !DILocation(line: 656, column: 31, scope: !1108)
!1290 = !DILocation(line: 656, column: 31, scope: !1108, atomGroup: 42, atomRank: 2)
!1291 = !DILocation(line: 656, column: 31, scope: !1108, atomGroup: 42, atomRank: 1)
!1292 = !DILocation(line: 657, column: 21, scope: !1108, atomGroup: 43, atomRank: 1)
!1293 = !DILocation(line: 659, column: 28, scope: !1294)
!1294 = distinct !DILexicalBlock(scope: !1108, file: !213, line: 659, column: 25)
!1295 = !DILocation(line: 659, column: 31, scope: !1294, atomGroup: 44, atomRank: 2)
!1296 = !DILocation(line: 659, column: 31, scope: !1294, atomGroup: 44, atomRank: 1)
!1297 = !DILocation(line: 601, column: 29, scope: !1112, atomGroup: 47, atomRank: 2)
!1298 = !DILocation(line: 601, column: 22, scope: !1112, atomGroup: 6, atomRank: 1)
!1299 = !DILocation(line: 601, column: 9, scope: !1113, atomGroup: 7, atomRank: 1)
!1300 = distinct !{!1300, !1301, !1302}
!1301 = !DILocation(line: 601, column: 9, scope: !1113)
!1302 = !DILocation(line: 665, column: 9, scope: !1113)
!1303 = !DILocation(line: 589, column: 9, scope: !1076, atomGroup: 2, atomRank: 1)
!1304 = !DILocation(line: 667, column: 5, scope: !1076)
!1305 = !DILocation(line: 668, column: 1, scope: !1076)
!1306 = !DILocation(line: 668, column: 1, scope: !1076, atomGroup: 49, atomRank: 1)
!1307 = !DISubprogram(name: "BtlScene_RandRange", scope: !213, file: !213, line: 68, type: !1308, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1308 = !DISubroutineType(types: !1309)
!1309 = !{!18, !18, !18}
!1310 = !DISubprogram(name: "Vec4_Set", scope: !213, file: !213, line: 41, type: !1311, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1311 = !DISubroutineType(types: !1312)
!1312 = !{null, !563, !10, !10, !10, !10}
!1313 = !DISubprogram(name: "Vec3_LengthSq", scope: !213, file: !213, line: 58, type: !1314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1314 = !DISubroutineType(types: !1315)
!1315 = !{!10, !563}
!1316 = !DISubprogram(name: "Vec3_Scale", scope: !213, file: !213, line: 48, type: !1065, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1317 = distinct !DISubprogram(name: "BtlBodyHit_TestVolumes", scope: !213, file: !213, line: 671, type: !1318, scopeLine: 671, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1322, keyInstructions: true)
!1318 = !DISubroutineType(types: !1319)
!1319 = !{!18, !1320, !1321}
!1320 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 64)
!1321 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !116, size: 64)
!1322 = !{!1323, !1324, !1325, !1326, !1327, !1328, !1329}
!1323 = !DILocalVariable(name: "work", arg: 1, scope: !1317, file: !213, line: 671, type: !1320)
!1324 = !DILocalVariable(name: "body", arg: 2, scope: !1317, file: !213, line: 671, type: !1321)
!1325 = !DILocalVariable(name: "out0", scope: !1317, file: !213, line: 672, type: !36)
!1326 = !DILocalVariable(name: "out1", scope: !1317, file: !213, line: 673, type: !36)
!1327 = !DILocalVariable(name: "t", scope: !1317, file: !213, line: 674, type: !10)
!1328 = !DILocalVariable(name: "part", scope: !1317, file: !213, line: 675, type: !116)
!1329 = !DILocalVariable(name: "i", scope: !1317, file: !213, line: 676, type: !18)
!1330 = distinct !DIAssignID()
!1331 = !DILocation(line: 0, scope: !1317)
!1332 = distinct !DIAssignID()
!1333 = distinct !DIAssignID()
!1334 = !DILocation(line: 672, column: 5, scope: !1317)
!1335 = !DILocation(line: 673, column: 5, scope: !1317)
!1336 = !DILocation(line: 674, column: 5, scope: !1317)
!1337 = !DILocation(line: 678, column: 27, scope: !1338)
!1338 = distinct !DILexicalBlock(scope: !1317, file: !213, line: 678, column: 5)
!1339 = !DILocation(line: 678, column: 19, scope: !1338, atomGroup: 171, atomRank: 1)
!1340 = !DILocation(line: 678, column: 5, scope: !1317, atomGroup: 172, atomRank: 1)
!1341 = !DILocation(line: 686, column: 27, scope: !1342)
!1342 = distinct !DILexicalBlock(scope: !1317, file: !213, line: 686, column: 5)
!1343 = !DILocation(line: 686, column: 19, scope: !1342, atomGroup: 173, atomRank: 1)
!1344 = !DILocation(line: 686, column: 5, scope: !1317, atomGroup: 174, atomRank: 1)
!1345 = !DILocation(line: 679, column: 16, scope: !1346, atomGroup: 4, atomRank: 2)
!1346 = distinct !DILexicalBlock(scope: !1338, file: !213, line: 678, column: 48)
!1347 = !DILocation(line: 680, column: 9, scope: !1346)
!1348 = !DILocation(line: 0, scope: !1346)
!1349 = !DILocation(line: 681, column: 65, scope: !1350)
!1350 = distinct !DILexicalBlock(scope: !1351, file: !213, line: 681, column: 17)
!1351 = distinct !DILexicalBlock(scope: !1346, file: !213, line: 680, column: 12)
!1352 = !DILocation(line: 681, column: 59, scope: !1350)
!1353 = !DILocation(line: 681, column: 17, scope: !1350)
!1354 = !DILocation(line: 681, column: 17, scope: !1350, atomGroup: 5, atomRank: 2)
!1355 = !DILocation(line: 681, column: 17, scope: !1350, atomGroup: 5, atomRank: 1)
!1356 = !DILocation(line: 684, column: 25, scope: !1346, atomGroup: 7, atomRank: 2)
!1357 = !DILocation(line: 684, column: 30, scope: !1346)
!1358 = !DILocation(line: 684, column: 36, scope: !1346)
!1359 = !DILocation(line: 684, column: 18, scope: !1346)
!1360 = !DILocation(line: 684, column: 9, scope: !1351, atomGroup: 9, atomRank: 1)
!1361 = distinct !{!1361, !1347, !1362}
!1362 = !DILocation(line: 684, column: 40, scope: !1346)
!1363 = !DILocation(line: 678, column: 44, scope: !1338, atomGroup: 10, atomRank: 2)
!1364 = !DILocation(line: 678, column: 19, scope: !1338, atomGroup: 2, atomRank: 1)
!1365 = !DILocation(line: 678, column: 5, scope: !1317, atomGroup: 3, atomRank: 1)
!1366 = distinct !{!1366, !1367, !1368}
!1367 = !DILocation(line: 678, column: 5, scope: !1317)
!1368 = !DILocation(line: 685, column: 5, scope: !1317)
!1369 = !DILocation(line: 687, column: 16, scope: !1370, atomGroup: 15, atomRank: 2)
!1370 = distinct !DILexicalBlock(scope: !1342, file: !213, line: 686, column: 45)
!1371 = !DILocation(line: 688, column: 9, scope: !1370)
!1372 = !DILocation(line: 0, scope: !1370)
!1373 = !DILocation(line: 689, column: 56, scope: !1374)
!1374 = distinct !DILexicalBlock(scope: !1375, file: !213, line: 689, column: 17)
!1375 = distinct !DILexicalBlock(scope: !1370, file: !213, line: 688, column: 12)
!1376 = !DILocation(line: 689, column: 50, scope: !1374)
!1377 = !DILocation(line: 689, column: 17, scope: !1374)
!1378 = !DILocation(line: 689, column: 17, scope: !1374, atomGroup: 16, atomRank: 2)
!1379 = !DILocation(line: 689, column: 17, scope: !1374, atomGroup: 16, atomRank: 1)
!1380 = !DILocation(line: 692, column: 25, scope: !1370, atomGroup: 18, atomRank: 2)
!1381 = !DILocation(line: 692, column: 30, scope: !1370)
!1382 = !DILocation(line: 692, column: 36, scope: !1370)
!1383 = !DILocation(line: 692, column: 18, scope: !1370)
!1384 = !DILocation(line: 692, column: 9, scope: !1375, atomGroup: 20, atomRank: 1)
!1385 = distinct !{!1385, !1371, !1386}
!1386 = !DILocation(line: 692, column: 40, scope: !1370)
!1387 = !DILocation(line: 686, column: 41, scope: !1342, atomGroup: 21, atomRank: 2)
!1388 = !DILocation(line: 686, column: 19, scope: !1342, atomGroup: 13, atomRank: 1)
!1389 = !DILocation(line: 686, column: 5, scope: !1317, atomGroup: 14, atomRank: 1)
!1390 = distinct !{!1390, !1391, !1392}
!1391 = !DILocation(line: 686, column: 5, scope: !1317)
!1392 = !DILocation(line: 693, column: 5, scope: !1317)
!1393 = !DILocation(line: 695, column: 1, scope: !1317)
!1394 = !DILocation(line: 695, column: 1, scope: !1317, atomGroup: 24, atomRank: 1)
!1395 = !DISubprogram(name: "ColSphere_ContactObb", scope: !213, file: !213, line: 144, type: !1396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1396 = !DISubroutineType(types: !1397)
!1397 = !{!18, !1398, !251, !563, !563, !1399}
!1398 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !180, size: 64)
!1399 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!1400 = !DISubprogram(name: "ColObb_Overlaps", scope: !213, file: !213, line: 136, type: !1401, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1401 = !DISubroutineType(types: !1402)
!1402 = !{!18, !251, !251}
!1403 = distinct !DISubprogram(name: "BtlBodyHit_Test", scope: !213, file: !213, line: 709, type: !1404, scopeLine: 709, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1406, keyInstructions: true)
!1404 = !DISubroutineType(types: !1405)
!1405 = !{!18, !81, !81}
!1406 = !{!1407, !1408, !1409, !1410, !1411}
!1407 = !DILocalVariable(name: "atk", arg: 1, scope: !1403, file: !213, line: 709, type: !81)
!1408 = !DILocalVariable(name: "def", arg: 2, scope: !1403, file: !213, line: 709, type: !81)
!1409 = !DILocalVariable(name: "work", scope: !1403, file: !213, line: 710, type: !149)
!1410 = !DILocalVariable(name: "defWork", scope: !1403, file: !213, line: 711, type: !149)
!1411 = !DILocalVariable(name: "body", scope: !1403, file: !213, line: 712, type: !1412)
!1412 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !116, size: 32)
!1413 = !DILocation(line: 0, scope: !1403)
!1414 = !DILocation(line: 714, column: 14, scope: !1415)
!1415 = distinct !DILexicalBlock(scope: !1403, file: !213, line: 714, column: 9)
!1416 = !DILocation(line: 714, column: 21, scope: !1415, atomGroup: 1, atomRank: 2)
!1417 = !DILocation(line: 714, column: 21, scope: !1415, atomGroup: 1, atomRank: 1)
!1418 = !DILocation(line: 717, column: 17, scope: !1403)
!1419 = !DILocation(line: 717, column: 17, scope: !1403, atomGroup: 3, atomRank: 2)
!1420 = !DILocation(line: 718, column: 20, scope: !1403)
!1421 = !DILocation(line: 718, column: 20, scope: !1403, atomGroup: 4, atomRank: 2)
!1422 = !DILocation(line: 719, column: 14, scope: !1423, atomGroup: 5, atomRank: 2)
!1423 = distinct !DILexicalBlock(scope: !1403, file: !213, line: 719, column: 9)
!1424 = !DILocation(line: 719, column: 14, scope: !1423, atomGroup: 5, atomRank: 1)
!1425 = !DILocation(line: 725, column: 18, scope: !1403, atomGroup: 9, atomRank: 3)
!1426 = !DILocation(line: 725, column: 12, scope: !1403, atomGroup: 9, atomRank: 2)
!1427 = !DILocation(line: 726, column: 14, scope: !1428, atomGroup: 10, atomRank: 2)
!1428 = distinct !DILexicalBlock(scope: !1403, file: !213, line: 726, column: 9)
!1429 = !DILocation(line: 726, column: 14, scope: !1428, atomGroup: 10, atomRank: 1)
!1430 = !DILocation(line: 729, column: 33, scope: !1431)
!1431 = distinct !DILexicalBlock(scope: !1403, file: !213, line: 729, column: 9)
!1432 = !DILocation(line: 729, column: 26, scope: !1431)
!1433 = !DILocation(line: 729, column: 50, scope: !1431)
!1434 = !DILocation(line: 729, column: 10, scope: !1431)
!1435 = !DILocation(line: 729, column: 10, scope: !1431, atomGroup: 12, atomRank: 2)
!1436 = !DILocation(line: 729, column: 9, scope: !1431, atomGroup: 12, atomRank: 1)
!1437 = !DILocation(line: 732, column: 33, scope: !1438)
!1438 = distinct !DILexicalBlock(scope: !1403, file: !213, line: 732, column: 9)
!1439 = !DILocation(line: 732, column: 10, scope: !1438)
!1440 = !DILocation(line: 732, column: 10, scope: !1438, atomGroup: 14, atomRank: 2)
!1441 = !DILocation(line: 732, column: 9, scope: !1438, atomGroup: 14, atomRank: 1)
!1442 = !DILocation(line: 736, column: 35, scope: !1443)
!1443 = distinct !DILexicalBlock(scope: !1403, file: !213, line: 736, column: 9)
!1444 = !DILocalVariable(name: "id", arg: 1, scope: !1445, file: !1446, line: 6, type: !19)
!1445 = distinct !DISubprogram(name: "Port_BodyObjectValid", scope: !1446, file: !1446, line: 6, type: !1447, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1449, keyInstructions: true)
!1446 = !DIFile(filename: "port/include/port_body_contacts.h", directory: "/src")
!1447 = !DISubroutineType(types: !1448)
!1448 = !{!19, !19}
!1449 = !{!1444}
!1450 = !DILocation(line: 0, scope: !1445, inlinedAt: !1451)
!1451 = distinct !DILocation(line: 736, column: 9, scope: !1443)
!1452 = !DILocation(line: 6, column: 67, scope: !1445, inlinedAt: !1451, atomGroup: 1, atomRank: 3)
!1453 = !DILocation(line: 736, column: 39, scope: !1443, atomGroup: 16, atomRank: 1)
!1454 = !DILocation(line: 736, column: 68, scope: !1443)
!1455 = !DILocation(line: 0, scope: !1445, inlinedAt: !1456)
!1456 = distinct !DILocation(line: 736, column: 42, scope: !1443)
!1457 = !DILocation(line: 6, column: 67, scope: !1445, inlinedAt: !1456, atomGroup: 1, atomRank: 3)
!1458 = !DILocation(line: 736, column: 39, scope: !1443, atomGroup: 17, atomRank: 1)
!1459 = !DILocalVariable(name: "id", arg: 1, scope: !1460, file: !1446, line: 7, type: !19)
!1460 = distinct !DISubprogram(name: "Port_BodyObjectBit", scope: !1446, file: !1446, line: 7, type: !1461, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1463, keyInstructions: true)
!1461 = !DISubroutineType(types: !1462)
!1462 = !{!14, !19}
!1463 = !{!1459}
!1464 = !DILocation(line: 0, scope: !1460, inlinedAt: !1465)
!1465 = distinct !DILocation(line: 737, column: 36, scope: !1466)
!1466 = distinct !DILexicalBlock(scope: !1443, file: !213, line: 736, column: 73)
!1467 = !DILocation(line: 0, scope: !1445, inlinedAt: !1468)
!1468 = distinct !DILocation(line: 7, column: 62, scope: !1460, inlinedAt: !1465)
!1469 = !DILocation(line: 7, column: 62, scope: !1460, inlinedAt: !1465, atomGroup: 2, atomRank: 1)
!1470 = !DILocation(line: 737, column: 9, scope: !1466)
!1471 = !DILocation(line: 737, column: 33, scope: !1466)
!1472 = !DILocation(line: 737, column: 33, scope: !1466, atomGroup: 18, atomRank: 2)
!1473 = !DILocation(line: 737, column: 33, scope: !1466, atomGroup: 18, atomRank: 1)
!1474 = !DILocation(line: 738, column: 5, scope: !1466)
!1475 = !DILocation(line: 739, column: 36, scope: !1403)
!1476 = !DILocation(line: 739, column: 39, scope: !1403)
!1477 = !DILocation(line: 739, column: 26, scope: !1403)
!1478 = !DILocation(line: 739, column: 11, scope: !1403)
!1479 = !DILocation(line: 739, column: 20, scope: !1403)
!1480 = !DILocation(line: 739, column: 20, scope: !1403, atomGroup: 19, atomRank: 2)
!1481 = !DILocation(line: 739, column: 20, scope: !1403, atomGroup: 19, atomRank: 1)
!1482 = !DILocation(line: 740, column: 19, scope: !1483)
!1483 = distinct !DILexicalBlock(scope: !1403, file: !213, line: 740, column: 9)
!1484 = !DILocation(line: 740, column: 22, scope: !1483, atomGroup: 20, atomRank: 2)
!1485 = !DILocation(line: 740, column: 22, scope: !1483, atomGroup: 20, atomRank: 1)
!1486 = !DILocation(line: 741, column: 33, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1483, file: !213, line: 740, column: 27)
!1488 = !DILocation(line: 741, column: 18, scope: !1487)
!1489 = !DILocation(line: 741, column: 27, scope: !1487)
!1490 = !DILocation(line: 741, column: 27, scope: !1487, atomGroup: 21, atomRank: 2)
!1491 = !DILocation(line: 741, column: 27, scope: !1487, atomGroup: 21, atomRank: 1)
!1492 = !DILocation(line: 742, column: 5, scope: !1487)
!1493 = !DILocation(line: 748, column: 1, scope: !1403, atomGroup: 23, atomRank: 1)
!1494 = !DISubprogram(name: "ColBox_Overlaps", scope: !213, file: !213, line: 135, type: !1495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1495 = !DISubroutineType(types: !1496)
!1496 = !{!18, !1497, !1497}
!1497 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!1498 = distinct !DISubprogram(name: "BtlBodyHit_Update", scope: !213, file: !213, line: 751, type: !1499, scopeLine: 751, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1501, keyInstructions: true)
!1499 = !DISubroutineType(types: !1500)
!1500 = !{null}
!1501 = !{!1502, !1504, !1506, !1507, !1509, !1510, !1512, !1513, !1516, !1520, !1521, !1523}
!1502 = !DILocalVariable(name: "a", scope: !1498, file: !213, line: 752, type: !1503)
!1503 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 32)
!1504 = !DILocalVariable(name: "__r2l10", scope: !1505, file: !213, line: 755, type: !81)
!1505 = distinct !DILexicalBlock(scope: !1498, file: !213, line: 755, column: 6)
!1506 = !DILocalVariable(name: "__r2l11", scope: !1505, file: !213, line: 755, type: !1503)
!1507 = !DILocalVariable(name: "__r2l12", scope: !1508, file: !213, line: 757, type: !81)
!1508 = distinct !DILexicalBlock(scope: !1498, file: !213, line: 757, column: 6)
!1509 = !DILocalVariable(name: "__r2l13", scope: !1508, file: !213, line: 757, type: !1503)
!1510 = !DILocalVariable(name: "n", scope: !1511, file: !213, line: 766, type: !18)
!1511 = distinct !DILexicalBlock(scope: !1498, file: !213, line: 759, column: 5)
!1512 = !DILocalVariable(name: "k", scope: !1511, file: !213, line: 766, type: !18)
!1513 = !DILocalVariable(name: "extra", scope: !1514, file: !213, line: 769, type: !18)
!1514 = distinct !DILexicalBlock(scope: !1515, file: !213, line: 768, column: 50)
!1515 = distinct !DILexicalBlock(scope: !1511, file: !213, line: 768, column: 9)
!1516 = !DILocalVariable(name: "__r2l14", scope: !1517, file: !213, line: 773, type: !81)
!1517 = distinct !DILexicalBlock(scope: !1518, file: !213, line: 773, column: 18)
!1518 = distinct !DILexicalBlock(scope: !1519, file: !213, line: 771, column: 51)
!1519 = distinct !DILexicalBlock(scope: !1514, file: !213, line: 771, column: 13)
!1520 = !DILocalVariable(name: "__r2l15", scope: !1517, file: !213, line: 773, type: !1503)
!1521 = !DILocalVariable(name: "__r2l16", scope: !1522, file: !213, line: 775, type: !81)
!1522 = distinct !DILexicalBlock(scope: !1518, file: !213, line: 775, column: 18)
!1523 = !DILocalVariable(name: "__r2l17", scope: !1522, file: !213, line: 775, type: !1503)
!1524 = !DILocation(line: 754, column: 20, scope: !1498)
!1525 = !DILocation(line: 754, column: 9, scope: !1498, atomGroup: 1, atomRank: 3)
!1526 = !DILocation(line: 0, scope: !1498)
!1527 = !DILocation(line: 755, column: 42, scope: !1505)
!1528 = !DILocation(line: 755, column: 31, scope: !1505, atomGroup: 2, atomRank: 2)
!1529 = !DILocation(line: 0, scope: !1505)
!1530 = !DILocation(line: 755, column: 95, scope: !1505)
!1531 = !DILocation(line: 756, column: 20, scope: !1498)
!1532 = !DILocation(line: 756, column: 9, scope: !1498, atomGroup: 4, atomRank: 3)
!1533 = !DILocation(line: 757, column: 42, scope: !1508)
!1534 = !DILocation(line: 757, column: 31, scope: !1508, atomGroup: 5, atomRank: 2)
!1535 = !DILocation(line: 0, scope: !1508)
!1536 = !DILocation(line: 757, column: 95, scope: !1508)
!1537 = !DILocation(line: 0, scope: !1511)
!1538 = !DILocation(line: 768, column: 25, scope: !1515)
!1539 = !DILocation(line: 768, column: 23, scope: !1515, atomGroup: 177, atomRank: 1)
!1540 = !DILocation(line: 768, column: 9, scope: !1511, atomGroup: 178, atomRank: 1)
!1541 = !DILocation(line: 769, column: 25, scope: !1514, atomGroup: 10, atomRank: 2)
!1542 = !DILocation(line: 0, scope: !1514)
!1543 = !DILocation(line: 771, column: 13, scope: !1514, atomGroup: 176, atomRank: 1)
!1544 = !DILocation(line: 772, column: 32, scope: !1518)
!1545 = !DILocation(line: 772, column: 21, scope: !1518, atomGroup: 14, atomRank: 3)
!1546 = !DILocation(line: 773, column: 43, scope: !1517, atomGroup: 15, atomRank: 2)
!1547 = !DILocation(line: 0, scope: !1517)
!1548 = !DILocation(line: 773, column: 90, scope: !1517)
!1549 = !DILocation(line: 774, column: 21, scope: !1518, atomGroup: 17, atomRank: 3)
!1550 = !DILocation(line: 775, column: 54, scope: !1522)
!1551 = !DILocation(line: 775, column: 43, scope: !1522, atomGroup: 18, atomRank: 2)
!1552 = !DILocation(line: 0, scope: !1522)
!1553 = !DILocation(line: 775, column: 105, scope: !1522)
!1554 = !DILocation(line: 771, column: 47, scope: !1519, atomGroup: 20, atomRank: 2)
!1555 = !DILocation(line: 771, column: 27, scope: !1519, atomGroup: 12, atomRank: 2)
!1556 = !DILocation(line: 771, column: 13, scope: !1514, atomGroup: 13, atomRank: 1)
!1557 = distinct !{!1557, !1558, !1559}
!1558 = !DILocation(line: 771, column: 13, scope: !1514)
!1559 = !DILocation(line: 776, column: 13, scope: !1514)
!1560 = !DILocation(line: 768, column: 46, scope: !1515, atomGroup: 22, atomRank: 2)
!1561 = !DILocation(line: 768, column: 23, scope: !1515, atomGroup: 8, atomRank: 1)
!1562 = !DILocation(line: 768, column: 9, scope: !1511, atomGroup: 9, atomRank: 1)
!1563 = distinct !{!1563, !1564, !1565}
!1564 = !DILocation(line: 768, column: 9, scope: !1511)
!1565 = !DILocation(line: 777, column: 9, scope: !1511)
!1566 = !DILocation(line: 780, column: 1, scope: !1498, atomGroup: 24, atomRank: 1)
!1567 = !DISubprogram(name: "BtlObj_Get", scope: !213, file: !213, line: 82, type: !1568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1568 = !DISubroutineType(types: !1569)
!1569 = !{!81, !18}
!1570 = !DISubprogram(name: "BattleSide_GetObjId", scope: !213, file: !213, line: 81, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1571 = !DISubprogram(name: "BtlChar_GetCount", scope: !213, file: !213, line: 765, type: !418, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1572 = !DISubprogram(name: "Port_FighterObjId", scope: !213, file: !213, line: 764, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1573 = distinct !DISubprogram(name: "EftDet_PrepareSpheres", scope: !213, file: !213, line: 783, type: !16, scopeLine: 783, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1574, keyInstructions: true)
!1574 = !{!1575, !1576, !1577, !1578}
!1575 = !DILocalVariable(name: "shape", arg: 1, scope: !1573, file: !213, line: 783, type: !20)
!1576 = !DILocalVariable(name: "cap", scope: !1573, file: !213, line: 784, type: !195)
!1577 = !DILocalVariable(name: "a", scope: !1573, file: !213, line: 785, type: !193)
!1578 = !DILocalVariable(name: "b", scope: !1573, file: !213, line: 786, type: !193)
!1579 = distinct !DIAssignID()
!1580 = !DILocation(line: 0, scope: !1573)
!1581 = !DILocation(line: 784, column: 5, scope: !1573)
!1582 = !DILocation(line: 785, column: 46, scope: !1573)
!1583 = !DILocation(line: 785, column: 46, scope: !1573, atomGroup: 1, atomRank: 2)
!1584 = !DILocation(line: 786, column: 46, scope: !1573)
!1585 = !DILocation(line: 786, column: 46, scope: !1573, atomGroup: 2, atomRank: 2)
!1586 = !DILocation(line: 788, column: 26, scope: !1573)
!1587 = !DILocation(line: 788, column: 29, scope: !1573)
!1588 = !DILocation(line: 788, column: 35, scope: !1573)
!1589 = !DILocation(line: 788, column: 5, scope: !1573)
!1590 = !DILocation(line: 789, column: 33, scope: !1573)
!1591 = !DILocation(line: 789, column: 5, scope: !1573)
!1592 = !DILocation(line: 790, column: 22, scope: !1573)
!1593 = !DILocation(line: 790, column: 5, scope: !1573)
!1594 = !DILocation(line: 791, column: 28, scope: !1573)
!1595 = !DILocation(line: 791, column: 5, scope: !1573)
!1596 = !DILocation(line: 792, column: 48, scope: !1573)
!1597 = !DILocation(line: 792, column: 19, scope: !1573, atomGroup: 3, atomRank: 2)
!1598 = !DILocation(line: 792, column: 17, scope: !1573, atomGroup: 3, atomRank: 1)
!1599 = !DILocation(line: 794, column: 1, scope: !1573)
!1600 = !DILocation(line: 793, column: 5, scope: !1573, atomGroup: 5, atomRank: 1)
!1601 = !DISubprogram(name: "ColCapsule_Set", scope: !213, file: !213, line: 149, type: !1602, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1602 = !DISubroutineType(types: !1603)
!1603 = !{null, !1604, !251, !251, !10}
!1604 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !195, size: 64)
!1605 = !DISubprogram(name: "ColBounds_OfCapsule", scope: !213, file: !213, line: 148, type: !1606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1606 = !DISubroutineType(types: !1607)
!1607 = !{null, !1497, !251}
!1608 = !DISubprogram(name: "Vec3_Sub", scope: !213, file: !213, line: 47, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1609 = !DISubprogram(name: "BtlStage_FindZoneNear", scope: !213, file: !213, line: 154, type: !1610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1610 = !DISubroutineType(types: !1611)
!1611 = !{!18, !18, !251}
!1612 = distinct !DISubprogram(name: "EftDet_PrepareCapsule", scope: !213, file: !213, line: 797, type: !16, scopeLine: 797, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1613, keyInstructions: true)
!1613 = !{!1614, !1615, !1616}
!1614 = !DILocalVariable(name: "shape", arg: 1, scope: !1612, file: !213, line: 797, type: !20)
!1615 = !DILocalVariable(name: "a", scope: !1612, file: !213, line: 798, type: !194)
!1616 = !DILocalVariable(name: "end", scope: !1612, file: !213, line: 799, type: !1617)
!1617 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!1618 = !DILocation(line: 0, scope: !1612)
!1619 = !DILocation(line: 798, column: 47, scope: !1612)
!1620 = !DILocation(line: 798, column: 47, scope: !1612, atomGroup: 1, atomRank: 2)
!1621 = !DILocation(line: 799, column: 42, scope: !1612, atomGroup: 2, atomRank: 2)
!1622 = !DILocation(line: 801, column: 33, scope: !1612)
!1623 = !DILocation(line: 801, column: 41, scope: !1612)
!1624 = !DILocation(line: 801, column: 5, scope: !1612)
!1625 = !DILocation(line: 802, column: 22, scope: !1612)
!1626 = !DILocation(line: 802, column: 29, scope: !1612)
!1627 = !DILocation(line: 802, column: 5, scope: !1612)
!1628 = !DILocation(line: 803, column: 28, scope: !1612)
!1629 = !DILocation(line: 803, column: 5, scope: !1612)
!1630 = !DILocation(line: 804, column: 48, scope: !1612)
!1631 = !DILocation(line: 804, column: 19, scope: !1612, atomGroup: 3, atomRank: 2)
!1632 = !DILocation(line: 804, column: 17, scope: !1612, atomGroup: 3, atomRank: 1)
!1633 = !DILocation(line: 805, column: 5, scope: !1612, atomGroup: 5, atomRank: 1)
!1634 = distinct !DISubprogram(name: "EftDet_PrepareNone", scope: !213, file: !213, line: 809, type: !16, scopeLine: 809, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1635, keyInstructions: true)
!1635 = !{!1636}
!1636 = !DILocalVariable(name: "shape", arg: 1, scope: !1634, file: !213, line: 809, type: !20)
!1637 = !DILocation(line: 0, scope: !1634)
!1638 = !DILocation(line: 810, column: 5, scope: !1634, atomGroup: 1, atomRank: 1)
!1639 = distinct !DISubprogram(name: "EftDet_PrepareAll", scope: !213, file: !213, line: 814, type: !1499, scopeLine: 814, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1640, keyInstructions: true)
!1640 = !{!1641, !1645, !1690}
!1641 = !DILocalVariable(name: "prepare", scope: !1639, file: !213, line: 815, type: !1642)
!1642 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 224, elements: !1643)
!1643 = !{!1644}
!1644 = !DISubrange(count: 7)
!1645 = !DILocalVariable(name: "list", scope: !1639, file: !213, line: 819, type: !1646)
!1646 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1647, size: 32)
!1647 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetList", file: !22, line: 144, baseType: !1648)
!1648 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetList", file: !22, line: 141, size: 204928, elements: !1649)
!1649 = !{!1650, !1689}
!1650 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !1648, file: !22, line: 142, baseType: !1651, size: 204800)
!1651 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1652, size: 204800, elements: !1687)
!1652 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetRec", file: !22, line: 139, baseType: !1653)
!1653 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetRec", file: !22, line: 123, size: 3200, elements: !1654)
!1654 = !{!1655, !1656, !1657, !1658, !1659, !1660, !1661, !1662, !1663, !1664, !1665, !1666, !1684, !1685, !1686}
!1655 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1653, file: !22, line: 124, baseType: !18, size: 32)
!1656 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1653, file: !22, line: 125, baseType: !18, size: 32, offset: 32)
!1657 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !1653, file: !22, line: 126, baseType: !18, size: 32, offset: 64)
!1658 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !1653, file: !22, line: 127, baseType: !18, size: 32, offset: 96)
!1659 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1653, file: !22, line: 128, baseType: !36, size: 128, align: 128, offset: 128)
!1660 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1653, file: !22, line: 129, baseType: !36, size: 128, align: 128, offset: 256)
!1661 = !DIDerivedType(tag: DW_TAG_member, name: "prevPos", scope: !1653, file: !22, line: 130, baseType: !36, size: 128, align: 128, offset: 384)
!1662 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !1653, file: !22, line: 131, baseType: !36, size: 128, align: 128, offset: 512)
!1663 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1653, file: !22, line: 132, baseType: !18, size: 32, offset: 640)
!1664 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !1653, file: !22, line: 133, baseType: !32, size: 96, offset: 672)
!1665 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !1653, file: !22, line: 134, baseType: !29, size: 32, offset: 768)
!1666 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !1653, file: !22, line: 135, baseType: !1667, size: 32, offset: 800)
!1667 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1668, size: 32)
!1668 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetSrc", file: !22, line: 120, baseType: !1669)
!1669 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetSrc", file: !22, line: 117, size: 320, elements: !1670)
!1670 = !{!1671, !1675}
!1671 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1669, file: !22, line: 118, baseType: !1672, size: 288)
!1672 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 288, elements: !1673)
!1673 = !{!1674}
!1674 = !DISubrange(count: 36)
!1675 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !1669, file: !22, line: 119, baseType: !1676, size: 32, offset: 288)
!1676 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1677, size: 32)
!1677 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetDef", file: !22, line: 114, baseType: !1678)
!1678 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetDef", file: !22, line: 110, size: 48, elements: !1679)
!1679 = !{!1680, !1682, !1683}
!1680 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1678, file: !22, line: 111, baseType: !1681, size: 32)
!1681 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 32, elements: !48)
!1682 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !1678, file: !22, line: 112, baseType: !109, size: 8, offset: 32)
!1683 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !1678, file: !22, line: 113, baseType: !109, size: 8, offset: 40)
!1684 = !DIDerivedType(tag: DW_TAG_member, name: "atk", scope: !1653, file: !22, line: 136, baseType: !29, size: 32, offset: 832)
!1685 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !1653, file: !22, line: 137, baseType: !18, size: 32, offset: 864)
!1686 = !DIDerivedType(tag: DW_TAG_member, name: "shape", scope: !1653, file: !22, line: 138, baseType: !21, size: 2304, offset: 896)
!1687 = !{!1688}
!1688 = !DISubrange(count: 64)
!1689 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1648, file: !22, line: 143, baseType: !18, size: 32, offset: 204800)
!1690 = !DILocalVariable(name: "i", scope: !1639, file: !213, line: 820, type: !18)
!1691 = !DILocation(line: 822, column: 12, scope: !1639, atomGroup: 2, atomRank: 3)
!1692 = !DILocation(line: 822, column: 12, scope: !1639, atomGroup: 2, atomRank: 2)
!1693 = !DILocation(line: 0, scope: !1639)
!1694 = !DILocation(line: 823, column: 27, scope: !1695)
!1695 = distinct !DILexicalBlock(scope: !1639, file: !213, line: 823, column: 5)
!1696 = !DILocation(line: 823, column: 19, scope: !1695, atomGroup: 179, atomRank: 1)
!1697 = !DILocation(line: 823, column: 5, scope: !1639, atomGroup: 180, atomRank: 1)
!1698 = !DILocation(line: 824, column: 9, scope: !1699)
!1699 = distinct !DILexicalBlock(scope: !1695, file: !213, line: 823, column: 39)
!1700 = !DILocation(line: 824, column: 22, scope: !1699)
!1701 = !DILocation(line: 824, column: 28, scope: !1699)
!1702 = !DILocation(line: 824, column: 37, scope: !1699, atomGroup: 6, atomRank: 1)
!1703 = !DILocation(line: 825, column: 28, scope: !1699)
!1704 = !DILocation(line: 825, column: 38, scope: !1699, atomGroup: 7, atomRank: 1)
!1705 = !DILocation(line: 826, column: 28, scope: !1699)
!1706 = !DILocation(line: 826, column: 33, scope: !1699, atomGroup: 8, atomRank: 1)
!1707 = !DILocation(line: 827, column: 89, scope: !1699)
!1708 = !DILocation(line: 827, column: 62, scope: !1699)
!1709 = !DILocation(line: 827, column: 97, scope: !1699)
!1710 = !DILocation(line: 827, column: 9, scope: !1699)
!1711 = !DILocation(line: 823, column: 35, scope: !1695, atomGroup: 9, atomRank: 2)
!1712 = !DILocation(line: 823, column: 19, scope: !1695, atomGroup: 4, atomRank: 1)
!1713 = !DILocation(line: 823, column: 5, scope: !1639, atomGroup: 5, atomRank: 1)
!1714 = distinct !{!1714, !1715, !1716}
!1715 = !DILocation(line: 823, column: 5, scope: !1639)
!1716 = !DILocation(line: 828, column: 5, scope: !1639)
!1717 = !DILocation(line: 829, column: 1, scope: !1639, atomGroup: 11, atomRank: 1)
!1718 = !DISubprogram(name: "EftHit_GetList", scope: !213, file: !213, line: 93, type: !1719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1719 = !DISubroutineType(types: !1720)
!1720 = !{!1721}
!1721 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1647, size: 64)
!1722 = distinct !DISubprogram(name: "EftDet_Update", scope: !213, file: !213, line: 832, type: !1499, scopeLine: 832, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1723 = !DILocation(line: 833, column: 9, scope: !1724)
!1724 = distinct !DILexicalBlock(scope: !1722, file: !213, line: 833, column: 9)
!1725 = !DILocation(line: 833, column: 27, scope: !1724)
!1726 = !DILocation(line: 833, column: 33, scope: !1724)
!1727 = !DILocation(line: 833, column: 33, scope: !1724, atomGroup: 1, atomRank: 2)
!1728 = !DILocation(line: 833, column: 33, scope: !1724, atomGroup: 1, atomRank: 1)
!1729 = !DILocation(line: 822, column: 12, scope: !1639, inlinedAt: !1730, atomGroup: 2, atomRank: 3)
!1730 = distinct !DILocation(line: 836, column: 5, scope: !1722)
!1731 = !DILocation(line: 822, column: 12, scope: !1639, inlinedAt: !1730, atomGroup: 2, atomRank: 2)
!1732 = !DILocation(line: 0, scope: !1639, inlinedAt: !1730)
!1733 = !DILocation(line: 823, column: 27, scope: !1695, inlinedAt: !1730)
!1734 = !DILocation(line: 823, column: 19, scope: !1695, inlinedAt: !1730, atomGroup: 179, atomRank: 1)
!1735 = !DILocation(line: 823, column: 5, scope: !1639, inlinedAt: !1730, atomGroup: 180, atomRank: 1)
!1736 = !DILocation(line: 824, column: 9, scope: !1699, inlinedAt: !1730)
!1737 = !DILocation(line: 824, column: 22, scope: !1699, inlinedAt: !1730)
!1738 = !DILocation(line: 824, column: 28, scope: !1699, inlinedAt: !1730)
!1739 = !DILocation(line: 824, column: 37, scope: !1699, inlinedAt: !1730, atomGroup: 6, atomRank: 1)
!1740 = !DILocation(line: 825, column: 28, scope: !1699, inlinedAt: !1730)
!1741 = !DILocation(line: 825, column: 38, scope: !1699, inlinedAt: !1730, atomGroup: 7, atomRank: 1)
!1742 = !DILocation(line: 826, column: 28, scope: !1699, inlinedAt: !1730)
!1743 = !DILocation(line: 826, column: 33, scope: !1699, inlinedAt: !1730, atomGroup: 8, atomRank: 1)
!1744 = !DILocation(line: 827, column: 89, scope: !1699, inlinedAt: !1730)
!1745 = !DILocation(line: 827, column: 62, scope: !1699, inlinedAt: !1730)
!1746 = !DILocation(line: 827, column: 97, scope: !1699, inlinedAt: !1730)
!1747 = !DILocation(line: 827, column: 9, scope: !1699, inlinedAt: !1730)
!1748 = !DILocation(line: 823, column: 35, scope: !1695, inlinedAt: !1730, atomGroup: 9, atomRank: 2)
!1749 = !DILocation(line: 823, column: 19, scope: !1695, inlinedAt: !1730, atomGroup: 4, atomRank: 1)
!1750 = !DILocation(line: 823, column: 5, scope: !1639, inlinedAt: !1730, atomGroup: 5, atomRank: 1)
!1751 = distinct !{!1751, !1752, !1753}
!1752 = !DILocation(line: 823, column: 5, scope: !1639, inlinedAt: !1730)
!1753 = !DILocation(line: 828, column: 5, scope: !1639, inlinedAt: !1730)
!1754 = !DILocation(line: 837, column: 5, scope: !1722)
!1755 = !DILocation(line: 838, column: 5, scope: !1722)
!1756 = !DILocation(line: 839, column: 5, scope: !1722)
!1757 = !DILocation(line: 840, column: 1, scope: !1722)
!1758 = !DILocation(line: 840, column: 1, scope: !1722, atomGroup: 3, atomRank: 1)
!1759 = !DISubprogram(name: "Battle_GetWork", scope: !213, file: !213, line: 90, type: !1760, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1760 = !DISubroutineType(types: !1761)
!1761 = !{!1762}
!1762 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1763, size: 64)
!1763 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetBattle", file: !213, line: 89, baseType: !1764)
!1764 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetBattle", file: !213, line: 86, size: 53184, elements: !1765)
!1765 = !{!1766, !1770}
!1766 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1764, file: !213, line: 87, baseType: !1767, size: 53120)
!1767 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 53120, elements: !1768)
!1768 = !{!1769}
!1769 = !DISubrange(count: 6640)
!1770 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1764, file: !213, line: 88, baseType: !8, size: 64, offset: 53120)
!1771 = distinct !DISubprogram(name: "EftDet_ClashPass", scope: !213, file: !213, line: 1339, type: !1499, scopeLine: 1339, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1772, keyInstructions: true)
!1772 = !{!1773, !1774, !1775, !1776, !1783}
!1773 = !DILocalVariable(name: "list", scope: !1771, file: !213, line: 1340, type: !1646)
!1774 = !DILocalVariable(name: "i", scope: !1771, file: !213, line: 1341, type: !18)
!1775 = !DILocalVariable(name: "j", scope: !1771, file: !213, line: 1342, type: !18)
!1776 = !DILocalVariable(name: "hit", scope: !1777, file: !213, line: 1348, type: !18)
!1777 = distinct !DILexicalBlock(scope: !1778, file: !213, line: 1347, column: 47)
!1778 = distinct !DILexicalBlock(scope: !1779, file: !213, line: 1347, column: 13)
!1779 = distinct !DILexicalBlock(scope: !1780, file: !213, line: 1346, column: 46)
!1780 = distinct !DILexicalBlock(scope: !1781, file: !213, line: 1346, column: 13)
!1781 = distinct !DILexicalBlock(scope: !1782, file: !213, line: 1345, column: 43)
!1782 = distinct !DILexicalBlock(scope: !1771, file: !213, line: 1345, column: 5)
!1783 = !DILocalVariable(name: "result", scope: !1777, file: !213, line: 1349, type: !18)
!1784 = !DILocation(line: 1344, column: 12, scope: !1771, atomGroup: 1, atomRank: 3)
!1785 = !DILocation(line: 1344, column: 12, scope: !1771, atomGroup: 1, atomRank: 2)
!1786 = !DILocation(line: 0, scope: !1771)
!1787 = !DILocation(line: 1345, column: 27, scope: !1782)
!1788 = !DILocation(line: 1345, column: 19, scope: !1782, atomGroup: 190, atomRank: 1)
!1789 = !DILocation(line: 1345, column: 5, scope: !1771, atomGroup: 191, atomRank: 1)
!1790 = !DILocation(line: 1346, column: 28, scope: !1780)
!1791 = !DILocation(line: 1346, column: 27, scope: !1780)
!1792 = !DILocation(line: 1346, column: 13, scope: !1780)
!1793 = !DILocation(line: 1346, column: 13, scope: !1780, atomGroup: 5, atomRank: 2)
!1794 = !DILocation(line: 1346, column: 13, scope: !1780, atomGroup: 5, atomRank: 1)
!1795 = !DILocation(line: 1347, column: 13, scope: !1779, atomGroup: 189, atomRank: 1)
!1796 = !DILocation(line: 0, scope: !1777)
!1797 = !DILocation(line: 1351, column: 34, scope: !1798)
!1798 = distinct !DILexicalBlock(scope: !1777, file: !213, line: 1351, column: 21)
!1799 = !DILocation(line: 1351, column: 43, scope: !1798)
!1800 = !DILocation(line: 1351, column: 56, scope: !1798)
!1801 = !DILocation(line: 1351, column: 40, scope: !1798, atomGroup: 10, atomRank: 2)
!1802 = !DILocation(line: 1351, column: 40, scope: !1798, atomGroup: 10, atomRank: 1)
!1803 = !DILocation(line: 1352, column: 39, scope: !1804)
!1804 = distinct !DILexicalBlock(scope: !1805, file: !213, line: 1352, column: 25)
!1805 = distinct !DILexicalBlock(scope: !1798, file: !213, line: 1351, column: 63)
!1806 = !DILocation(line: 1352, column: 25, scope: !1804)
!1807 = !DILocation(line: 1352, column: 25, scope: !1804, atomGroup: 11, atomRank: 2)
!1808 = !DILocation(line: 1352, column: 25, scope: !1804, atomGroup: 11, atomRank: 1)
!1809 = !DILocation(line: 1360, column: 33, scope: !1810)
!1810 = distinct !DILexicalBlock(scope: !1811, file: !213, line: 1360, column: 33)
!1811 = distinct !DILexicalBlock(scope: !1812, file: !213, line: 1354, column: 25)
!1812 = distinct !DILexicalBlock(scope: !1804, file: !213, line: 1352, column: 58)
!1813 = !DILocation(line: 1360, column: 52, scope: !1810, atomGroup: 12, atomRank: 2)
!1814 = !DILocation(line: 1360, column: 56, scope: !1810, atomGroup: 12, atomRank: 1)
!1815 = !DILocation(line: 1360, column: 77, scope: !1810)
!1816 = !DILocation(line: 1360, column: 90, scope: !1810)
!1817 = !DILocation(line: 1360, column: 83, scope: !1810, atomGroup: 13, atomRank: 2)
!1818 = !DILocation(line: 1360, column: 109, scope: !1810, atomGroup: 13, atomRank: 1)
!1819 = !DILocation(line: 1361, column: 51, scope: !1810)
!1820 = !DILocation(line: 1361, column: 64, scope: !1810)
!1821 = !DILocation(line: 1361, column: 57, scope: !1810, atomGroup: 14, atomRank: 2)
!1822 = !DILocation(line: 1361, column: 83, scope: !1810, atomGroup: 14, atomRank: 1)
!1823 = !DILocation(line: 1362, column: 60, scope: !1810)
!1824 = !DILocation(line: 1362, column: 80, scope: !1810)
!1825 = !DILocation(line: 1362, column: 34, scope: !1810)
!1826 = !DILocation(line: 1362, column: 34, scope: !1810, atomGroup: 15, atomRank: 2)
!1827 = !DILocation(line: 1361, column: 83, scope: !1810, atomGroup: 15, atomRank: 1)
!1828 = !DILocation(line: 1367, column: 48, scope: !1829)
!1829 = distinct !DILexicalBlock(scope: !1812, file: !213, line: 1367, column: 29)
!1830 = !DILocation(line: 1367, column: 58, scope: !1829, atomGroup: 17, atomRank: 1)
!1831 = !DILocation(line: 1367, column: 74, scope: !1829)
!1832 = !DILocation(line: 1367, column: 80, scope: !1829)
!1833 = !DILocation(line: 1367, column: 58, scope: !1829, atomGroup: 18, atomRank: 1)
!1834 = !DILocation(line: 1368, column: 78, scope: !1835)
!1835 = distinct !DILexicalBlock(scope: !1836, file: !213, line: 1368, column: 33)
!1836 = distinct !DILexicalBlock(scope: !1829, file: !213, line: 1367, column: 91)
!1837 = !DILocation(line: 1368, column: 33, scope: !1835)
!1838 = !DILocation(line: 1368, column: 33, scope: !1835, atomGroup: 19, atomRank: 2)
!1839 = !DILocation(line: 1385, column: 34, scope: !1812, atomGroup: 186, atomRank: 2)
!1840 = !DILocation(line: 1386, column: 29, scope: !1841, atomGroup: 187, atomRank: 1)
!1841 = distinct !DILexicalBlock(scope: !1812, file: !213, line: 1386, column: 29)
!1842 = !DILocation(line: 1371, column: 81, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1829, file: !213, line: 1371, column: 36)
!1844 = !DILocation(line: 1371, column: 87, scope: !1843)
!1845 = !DILocation(line: 1371, column: 65, scope: !1843, atomGroup: 22, atomRank: 1)
!1846 = !DILocation(line: 1372, column: 78, scope: !1847)
!1847 = distinct !DILexicalBlock(scope: !1848, file: !213, line: 1372, column: 33)
!1848 = distinct !DILexicalBlock(scope: !1843, file: !213, line: 1371, column: 98)
!1849 = !DILocation(line: 1372, column: 33, scope: !1847)
!1850 = !DILocation(line: 1372, column: 33, scope: !1847, atomGroup: 23, atomRank: 2)
!1851 = !DILocation(line: 1385, column: 34, scope: !1812, atomGroup: 182, atomRank: 2)
!1852 = !DILocation(line: 1386, column: 29, scope: !1841, atomGroup: 183, atomRank: 1)
!1853 = !DILocation(line: 1378, column: 82, scope: !1854)
!1854 = distinct !DILexicalBlock(scope: !1855, file: !213, line: 1378, column: 37)
!1855 = distinct !DILexicalBlock(scope: !1856, file: !213, line: 1377, column: 63)
!1856 = distinct !DILexicalBlock(scope: !1857, file: !213, line: 1377, column: 33)
!1857 = distinct !DILexicalBlock(scope: !1858, file: !213, line: 1376, column: 100)
!1858 = distinct !DILexicalBlock(scope: !1843, file: !213, line: 1375, column: 36)
!1859 = !DILocation(line: 1378, column: 37, scope: !1854)
!1860 = !DILocation(line: 1378, column: 37, scope: !1854, atomGroup: 30, atomRank: 2)
!1861 = !DILocation(line: 1385, column: 34, scope: !1812, atomGroup: 184, atomRank: 2)
!1862 = !DILocation(line: 1386, column: 29, scope: !1841, atomGroup: 185, atomRank: 1)
!1863 = !DILocation(line: 1381, column: 64, scope: !1864)
!1864 = distinct !DILexicalBlock(scope: !1856, file: !213, line: 1381, column: 40)
!1865 = !DILocation(line: 1381, column: 40, scope: !1864)
!1866 = !DILocation(line: 1381, column: 40, scope: !1864, atomGroup: 32, atomRank: 2)
!1867 = !DILocation(line: 1385, column: 34, scope: !1812, atomGroup: 34, atomRank: 2)
!1868 = !DILocation(line: 1386, column: 29, scope: !1841, atomGroup: 35, atomRank: 1)
!1869 = !DILocation(line: 1387, column: 57, scope: !1870)
!1870 = distinct !DILexicalBlock(scope: !1841, file: !213, line: 1386, column: 34)
!1871 = !DILocation(line: 1387, column: 57, scope: !1870, atomGroup: 36, atomRank: 2)
!1872 = !DILocation(line: 1387, column: 57, scope: !1870, atomGroup: 36, atomRank: 1)
!1873 = !DILocation(line: 1388, column: 40, scope: !1874)
!1874 = distinct !DILexicalBlock(scope: !1870, file: !213, line: 1388, column: 33)
!1875 = !DILocation(line: 1388, column: 40, scope: !1874, atomGroup: 37, atomRank: 2)
!1876 = !DILocation(line: 1388, column: 40, scope: !1874, atomGroup: 37, atomRank: 1)
!1877 = !DILocation(line: 1389, column: 34, scope: !1878)
!1878 = distinct !DILexicalBlock(scope: !1874, file: !213, line: 1388, column: 45)
!1879 = !DILocation(line: 1390, column: 29, scope: !1878)
!1880 = !DILocation(line: 1391, column: 40, scope: !1881)
!1881 = distinct !DILexicalBlock(scope: !1870, file: !213, line: 1391, column: 33)
!1882 = !DILocation(line: 1391, column: 40, scope: !1881, atomGroup: 38, atomRank: 2)
!1883 = !DILocation(line: 1391, column: 40, scope: !1881, atomGroup: 38, atomRank: 1)
!1884 = !DILocation(line: 1392, column: 78, scope: !1885)
!1885 = distinct !DILexicalBlock(scope: !1881, file: !213, line: 1391, column: 45)
!1886 = !DILocation(line: 1392, column: 34, scope: !1885)
!1887 = !DILocation(line: 1393, column: 29, scope: !1885)
!1888 = !DILocation(line: 1394, column: 40, scope: !1889)
!1889 = distinct !DILexicalBlock(scope: !1870, file: !213, line: 1394, column: 33)
!1890 = !DILocation(line: 1394, column: 40, scope: !1889, atomGroup: 39, atomRank: 2)
!1891 = !DILocation(line: 1394, column: 40, scope: !1889, atomGroup: 39, atomRank: 1)
!1892 = !DILocation(line: 1395, column: 76, scope: !1893)
!1893 = distinct !DILexicalBlock(scope: !1894, file: !213, line: 1395, column: 37)
!1894 = distinct !DILexicalBlock(scope: !1889, file: !213, line: 1394, column: 45)
!1895 = !DILocation(line: 1395, column: 37, scope: !1893)
!1896 = !DILocation(line: 1395, column: 37, scope: !1893, atomGroup: 40, atomRank: 2)
!1897 = !DILocation(line: 1395, column: 37, scope: !1893, atomGroup: 40, atomRank: 1)
!1898 = !DILocation(line: 1396, column: 38, scope: !1899)
!1899 = distinct !DILexicalBlock(scope: !1893, file: !213, line: 1395, column: 84)
!1900 = !DILocation(line: 1397, column: 82, scope: !1899)
!1901 = !DILocation(line: 1397, column: 38, scope: !1899)
!1902 = !DILocation(line: 1398, column: 33, scope: !1899)
!1903 = !DILocation(line: 1398, column: 44, scope: !1904)
!1904 = distinct !DILexicalBlock(scope: !1893, file: !213, line: 1398, column: 44)
!1905 = !DILocation(line: 1398, column: 62, scope: !1904, atomGroup: 41, atomRank: 2)
!1906 = !DILocation(line: 1398, column: 62, scope: !1904, atomGroup: 41, atomRank: 1)
!1907 = !DILocation(line: 1399, column: 38, scope: !1908)
!1908 = distinct !DILexicalBlock(scope: !1904, file: !213, line: 1398, column: 68)
!1909 = !DILocation(line: 1400, column: 82, scope: !1908)
!1910 = !DILocation(line: 1400, column: 38, scope: !1908)
!1911 = !DILocation(line: 1401, column: 33, scope: !1908)
!1912 = !DILocation(line: 1409, column: 41, scope: !1913)
!1913 = distinct !DILexicalBlock(scope: !1914, file: !213, line: 1409, column: 41)
!1914 = distinct !DILexicalBlock(scope: !1904, file: !213, line: 1401, column: 40)
!1915 = !DILocation(line: 1409, column: 60, scope: !1913, atomGroup: 42, atomRank: 2)
!1916 = !DILocation(line: 1409, column: 60, scope: !1913, atomGroup: 42, atomRank: 1)
!1917 = !DILocation(line: 1410, column: 73, scope: !1918)
!1918 = distinct !DILexicalBlock(scope: !1919, file: !213, line: 1410, column: 45)
!1919 = distinct !DILexicalBlock(scope: !1913, file: !213, line: 1409, column: 65)
!1920 = !DILocation(line: 1410, column: 93, scope: !1918)
!1921 = !DILocation(line: 1410, column: 45, scope: !1918)
!1922 = !DILocation(line: 1410, column: 45, scope: !1918, atomGroup: 43, atomRank: 2)
!1923 = !DILocation(line: 1410, column: 45, scope: !1918, atomGroup: 43, atomRank: 1)
!1924 = !DILocation(line: 1411, column: 83, scope: !1925)
!1925 = distinct !DILexicalBlock(scope: !1918, file: !213, line: 1410, column: 101)
!1926 = !DILocation(line: 1411, column: 45, scope: !1925)
!1927 = !DILocation(line: 1412, column: 83, scope: !1925)
!1928 = !DILocation(line: 1412, column: 45, scope: !1925)
!1929 = !DILocation(line: 1413, column: 50, scope: !1930)
!1930 = distinct !DILexicalBlock(scope: !1925, file: !213, line: 1413, column: 49)
!1931 = !DILocation(line: 1413, column: 50, scope: !1930, atomGroup: 44, atomRank: 2)
!1932 = !DILocation(line: 1413, column: 49, scope: !1930, atomGroup: 44, atomRank: 1)
!1933 = !DILocation(line: 1414, column: 50, scope: !1934)
!1934 = distinct !DILexicalBlock(scope: !1930, file: !213, line: 1413, column: 74)
!1935 = !DILocation(line: 1415, column: 98, scope: !1934)
!1936 = !DILocation(line: 1415, column: 50, scope: !1934)
!1937 = !DILocation(line: 1416, column: 49, scope: !1934)
!1938 = !DILocation(line: 1417, column: 45, scope: !1934)
!1939 = !DILocation(line: 1421, column: 37, scope: !1940)
!1940 = distinct !DILexicalBlock(scope: !1913, file: !213, line: 1419, column: 44)
!1941 = !DILocation(line: 1422, column: 37, scope: !1940)
!1942 = !DILocation(line: 1423, column: 42, scope: !1943)
!1943 = distinct !DILexicalBlock(scope: !1940, file: !213, line: 1423, column: 41)
!1944 = !DILocation(line: 1423, column: 42, scope: !1943, atomGroup: 45, atomRank: 2)
!1945 = !DILocation(line: 1423, column: 41, scope: !1943, atomGroup: 45, atomRank: 1)
!1946 = !DILocation(line: 1424, column: 42, scope: !1947)
!1947 = distinct !DILexicalBlock(scope: !1943, file: !213, line: 1423, column: 66)
!1948 = !DILocation(line: 1425, column: 90, scope: !1947)
!1949 = !DILocation(line: 1425, column: 42, scope: !1947)
!1950 = !DILocation(line: 1426, column: 41, scope: !1947)
!1951 = !DILocation(line: 1427, column: 37, scope: !1947)
!1952 = !DILocation(line: 1385, column: 34, scope: !1812, atomGroup: 160, atomRank: 2)
!1953 = !DILocation(line: 1347, column: 43, scope: !1778, atomGroup: 46, atomRank: 2)
!1954 = !DILocation(line: 1347, column: 35, scope: !1778)
!1955 = !DILocation(line: 1347, column: 27, scope: !1778, atomGroup: 7, atomRank: 1)
!1956 = !DILocation(line: 1347, column: 13, scope: !1779, atomGroup: 8, atomRank: 1)
!1957 = distinct !{!1957, !1958, !1959}
!1958 = !DILocation(line: 1347, column: 13, scope: !1779)
!1959 = !DILocation(line: 1436, column: 13, scope: !1779)
!1960 = !DILocation(line: 1345, column: 39, scope: !1782, atomGroup: 48, atomRank: 2)
!1961 = !DILocation(line: 1345, column: 33, scope: !1782)
!1962 = !DILocation(line: 1345, column: 19, scope: !1782, atomGroup: 3, atomRank: 1)
!1963 = !DILocation(line: 1345, column: 5, scope: !1771, atomGroup: 4, atomRank: 1)
!1964 = distinct !{!1964, !1965, !1966}
!1965 = !DILocation(line: 1345, column: 5, scope: !1771)
!1966 = !DILocation(line: 1438, column: 5, scope: !1771)
!1967 = !DILocation(line: 1439, column: 1, scope: !1771, atomGroup: 50, atomRank: 1)
!1968 = distinct !DISubprogram(name: "EftDet_StagePass", scope: !213, file: !213, line: 1563, type: !1499, scopeLine: 1563, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1969, keyInstructions: true)
!1969 = !{!1970, !1971, !1973, !1974, !1979}
!1970 = !DILocalVariable(name: "list", scope: !1968, file: !213, line: 1564, type: !1646)
!1971 = !DILocalVariable(name: "rec", scope: !1968, file: !213, line: 1565, type: !1972)
!1972 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1652, size: 32)
!1973 = !DILocalVariable(name: "i", scope: !1968, file: !213, line: 1566, type: !18)
!1974 = !DILocalVariable(name: "objectsOnly", scope: !1975, file: !213, line: 1576, type: !18)
!1975 = distinct !DILexicalBlock(scope: !1976, file: !213, line: 1575, column: 36)
!1976 = distinct !DILexicalBlock(scope: !1977, file: !213, line: 1575, column: 13)
!1977 = distinct !DILexicalBlock(scope: !1978, file: !213, line: 1569, column: 39)
!1978 = distinct !DILexicalBlock(scope: !1968, file: !213, line: 1569, column: 5)
!1979 = !DILocalVariable(name: "def", scope: !1980, file: !213, line: 1579, type: !1676)
!1980 = distinct !DILexicalBlock(scope: !1981, file: !213, line: 1578, column: 32)
!1981 = distinct !DILexicalBlock(scope: !1975, file: !213, line: 1578, column: 17)
!1982 = !DILocation(line: 1568, column: 12, scope: !1968, atomGroup: 1, atomRank: 3)
!1983 = !DILocation(line: 1568, column: 12, scope: !1968, atomGroup: 1, atomRank: 2)
!1984 = !DILocation(line: 0, scope: !1968)
!1985 = !DILocation(line: 1569, column: 27, scope: !1978)
!1986 = !DILocation(line: 1569, column: 19, scope: !1978, atomGroup: 203, atomRank: 1)
!1987 = !DILocation(line: 1569, column: 5, scope: !1968, atomGroup: 204, atomRank: 1)
!1988 = !DILocation(line: 1570, column: 16, scope: !1977, atomGroup: 5, atomRank: 2)
!1989 = !DILocation(line: 1573, column: 43, scope: !1990)
!1990 = distinct !DILexicalBlock(scope: !1991, file: !213, line: 1573, column: 13)
!1991 = distinct !DILexicalBlock(scope: !1977, file: !213, line: 1572, column: 9)
!1992 = !DILocation(line: 1573, column: 13, scope: !1990)
!1993 = !DILocation(line: 1573, column: 49, scope: !1990, atomGroup: 6, atomRank: 2)
!1994 = !DILocation(line: 1573, column: 49, scope: !1990, atomGroup: 6, atomRank: 1)
!1995 = !DILocation(line: 1575, column: 27, scope: !1976)
!1996 = !DILocation(line: 1575, column: 13, scope: !1976)
!1997 = !DILocation(line: 1575, column: 13, scope: !1976, atomGroup: 8, atomRank: 2)
!1998 = !DILocation(line: 1575, column: 13, scope: !1976, atomGroup: 8, atomRank: 1)
!1999 = !DILocation(line: 0, scope: !1975)
!2000 = !DILocation(line: 1578, column: 22, scope: !1981)
!2001 = !DILocation(line: 1578, column: 26, scope: !1981, atomGroup: 10, atomRank: 2)
!2002 = !DILocation(line: 1578, column: 26, scope: !1981, atomGroup: 10, atomRank: 1)
!2003 = !DILocation(line: 1579, column: 60, scope: !1980)
!2004 = !DILocation(line: 1579, column: 60, scope: !1980, atomGroup: 11, atomRank: 2)
!2005 = !DILocation(line: 0, scope: !1980)
!2006 = !DILocation(line: 1581, column: 26, scope: !2007)
!2007 = distinct !DILexicalBlock(scope: !1980, file: !213, line: 1581, column: 21)
!2008 = !DILocation(line: 1581, column: 30, scope: !2007, atomGroup: 12, atomRank: 2)
!2009 = !DILocation(line: 0, scope: !2007)
!2010 = !DILocation(line: 1581, column: 30, scope: !2007, atomGroup: 12, atomRank: 1)
!2011 = !DILocation(line: 1582, column: 35, scope: !2012, atomGroup: 13, atomRank: 2)
!2012 = distinct !DILexicalBlock(scope: !2013, file: !213, line: 1582, column: 25)
!2013 = distinct !DILexicalBlock(scope: !2007, file: !213, line: 1581, column: 36)
!2014 = !DILocation(line: 1582, column: 35, scope: !2012, atomGroup: 13, atomRank: 1)
!2015 = !DILocation(line: 1586, column: 45, scope: !2016, atomGroup: 15, atomRank: 3)
!2016 = distinct !DILexicalBlock(scope: !2007, file: !213, line: 1585, column: 24)
!2017 = !DILocation(line: 1589, column: 40, scope: !2018)
!2018 = distinct !DILexicalBlock(scope: !1975, file: !213, line: 1589, column: 17)
!2019 = !DILocation(line: 1589, column: 34, scope: !2018)
!2020 = !DILocation(line: 1589, column: 52, scope: !2018)
!2021 = !DILocation(line: 1589, column: 57, scope: !2018)
!2022 = !DILocation(line: 1589, column: 17, scope: !2018)
!2023 = !DILocation(line: 1589, column: 17, scope: !2018, atomGroup: 16, atomRank: 2)
!2024 = !DILocation(line: 1589, column: 17, scope: !2018, atomGroup: 16, atomRank: 1)
!2025 = !DILocation(line: 1592, column: 63, scope: !2026)
!2026 = distinct !DILexicalBlock(scope: !2027, file: !213, line: 1591, column: 17)
!2027 = distinct !DILexicalBlock(scope: !2018, file: !213, line: 1589, column: 77)
!2028 = !DILocation(line: 1592, column: 51, scope: !2026)
!2029 = !DILocation(line: 1592, column: 18, scope: !2026)
!2030 = !DILocation(line: 1594, column: 21, scope: !2031)
!2031 = distinct !DILexicalBlock(scope: !2027, file: !213, line: 1594, column: 21)
!2032 = !DILocation(line: 1594, column: 21, scope: !2031, atomGroup: 17, atomRank: 2)
!2033 = !DILocation(line: 1594, column: 21, scope: !2031, atomGroup: 17, atomRank: 1)
!2034 = !DILocation(line: 1595, column: 22, scope: !2035)
!2035 = distinct !DILexicalBlock(scope: !2031, file: !213, line: 1594, column: 49)
!2036 = !DILocation(line: 1596, column: 59, scope: !2035)
!2037 = !DILocation(line: 1596, column: 47, scope: !2035)
!2038 = !DILocation(line: 1596, column: 21, scope: !2035)
!2039 = !DILocation(line: 1597, column: 21, scope: !2035)
!2040 = !DILocation(line: 1598, column: 30, scope: !2041)
!2041 = distinct !DILexicalBlock(scope: !2035, file: !213, line: 1598, column: 25)
!2042 = !DILocation(line: 1598, column: 35, scope: !2041, atomGroup: 18, atomRank: 2)
!2043 = !DILocation(line: 1598, column: 35, scope: !2041, atomGroup: 18, atomRank: 1)
!2044 = !DILocation(line: 1599, column: 56, scope: !2045)
!2045 = distinct !DILexicalBlock(scope: !2041, file: !213, line: 1598, column: 41)
!2046 = !DILocation(line: 1599, column: 50, scope: !2045)
!2047 = !DILocation(line: 1599, column: 25, scope: !2045)
!2048 = !DILocation(line: 1600, column: 25, scope: !2045)
!2049 = !DILocation(line: 1601, column: 21, scope: !2045)
!2050 = !DILocation(line: 1569, column: 35, scope: !1978, atomGroup: 19, atomRank: 2)
!2051 = !DILocation(line: 1569, column: 19, scope: !1978, atomGroup: 3, atomRank: 1)
!2052 = !DILocation(line: 1569, column: 5, scope: !1968, atomGroup: 4, atomRank: 1)
!2053 = distinct !{!2053, !2054, !2055}
!2054 = !DILocation(line: 1569, column: 5, scope: !1968)
!2055 = !DILocation(line: 1605, column: 5, scope: !1968)
!2056 = !DILocation(line: 1606, column: 1, scope: !1968, atomGroup: 21, atomRank: 1)
!2057 = distinct !DISubprogram(name: "EftDet_FighterPass", scope: !213, file: !213, line: 1080, type: !1499, scopeLine: 1080, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2058, keyInstructions: true)
!2058 = !{!2059, !2061, !2062, !2063, !2064, !2069, !2070, !2071, !2075, !2076, !2077, !2085, !2086}
!2059 = !DILocalVariable(name: "test", scope: !2057, file: !213, line: 1081, type: !2060)
!2060 = !DICompositeType(tag: DW_TAG_array_type, baseType: !78, size: 224, elements: !1643)
!2061 = !DILocalVariable(name: "list", scope: !2057, file: !213, line: 1085, type: !1646)
!2062 = !DILocalVariable(name: "rec", scope: !2057, file: !213, line: 1086, type: !1972)
!2063 = !DILocalVariable(name: "i", scope: !2057, file: !213, line: 1087, type: !18)
!2064 = !DILocalVariable(name: "target", scope: !2065, file: !213, line: 1106, type: !18)
!2065 = distinct !DILexicalBlock(scope: !2066, file: !213, line: 1105, column: 36)
!2066 = distinct !DILexicalBlock(scope: !2067, file: !213, line: 1105, column: 13)
!2067 = distinct !DILexicalBlock(scope: !2068, file: !213, line: 1093, column: 39)
!2068 = distinct !DILexicalBlock(scope: !2057, file: !213, line: 1093, column: 5)
!2069 = !DILocalVariable(name: "ok", scope: !2065, file: !213, line: 1107, type: !18)
!2070 = !DILocalVariable(name: "obj", scope: !2065, file: !213, line: 1108, type: !1503)
!2071 = !DILocalVariable(name: "owner", scope: !2072, file: !213, line: 1129, type: !18)
!2072 = distinct !DILexicalBlock(scope: !2073, file: !213, line: 1125, column: 101)
!2073 = distinct !DILexicalBlock(scope: !2074, file: !213, line: 1125, column: 21)
!2074 = distinct !DILexicalBlock(scope: !2065, file: !213, line: 1116, column: 13)
!2075 = !DILocalVariable(name: "who", scope: !2072, file: !213, line: 1130, type: !18)
!2076 = !DILocalVariable(name: "k", scope: !2072, file: !213, line: 1131, type: !18)
!2077 = !DILocalVariable(name: "__r2l20", scope: !2078, file: !213, line: 1138, type: !2084)
!2078 = distinct !DILexicalBlock(scope: !2079, file: !213, line: 1138, column: 34)
!2079 = distinct !DILexicalBlock(scope: !2080, file: !213, line: 1137, column: 33)
!2080 = distinct !DILexicalBlock(scope: !2081, file: !213, line: 1136, column: 66)
!2081 = distinct !DILexicalBlock(scope: !2082, file: !213, line: 1136, column: 25)
!2082 = distinct !DILexicalBlock(scope: !2083, file: !213, line: 1135, column: 127)
!2083 = distinct !DILexicalBlock(scope: !2072, file: !213, line: 1135, column: 25)
!2084 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!2085 = !DILocalVariable(name: "__r2l21", scope: !2078, file: !213, line: 1138, type: !81)
!2086 = !DILocalVariable(name: "redirected", scope: !2087, file: !213, line: 1176, type: !19)
!2087 = distinct !DILexicalBlock(scope: !2088, file: !213, line: 1175, column: 21)
!2088 = distinct !DILexicalBlock(scope: !2089, file: !213, line: 1159, column: 25)
!2089 = distinct !DILexicalBlock(scope: !2090, file: !213, line: 1159, column: 21)
!2090 = distinct !DILexicalBlock(scope: !2091, file: !213, line: 1153, column: 118)
!2091 = distinct !DILexicalBlock(scope: !2065, file: !213, line: 1153, column: 17)
!2092 = !DILocation(line: 1089, column: 12, scope: !2057, atomGroup: 2, atomRank: 3)
!2093 = !DILocation(line: 1089, column: 12, scope: !2057, atomGroup: 2, atomRank: 2)
!2094 = !DILocation(line: 0, scope: !2057)
!2095 = !DILocation(line: 1091, column: 18, scope: !2057)
!2096 = !DILocation(line: 1091, column: 18, scope: !2057, atomGroup: 3, atomRank: 2)
!2097 = !DILocation(line: 1091, column: 18, scope: !2057, atomGroup: 3, atomRank: 1)
!2098 = !DILocation(line: 1093, column: 27, scope: !2068)
!2099 = !DILocation(line: 1093, column: 19, scope: !2068, atomGroup: 212, atomRank: 1)
!2100 = !DILocation(line: 1093, column: 5, scope: !2057, atomGroup: 213, atomRank: 1)
!2101 = !DILocation(line: 1094, column: 16, scope: !2067, atomGroup: 7, atomRank: 2)
!2102 = !DILocation(line: 1098, column: 39, scope: !2103)
!2103 = distinct !DILexicalBlock(scope: !2067, file: !213, line: 1096, column: 9)
!2104 = !DILocation(line: 1098, column: 52, scope: !2103)
!2105 = !DILocation(line: 1098, column: 58, scope: !2103)
!2106 = !DILocation(line: 1098, column: 47, scope: !2103)
!2107 = !DILocation(line: 1098, column: 92, scope: !2103)
!2108 = !DILocation(line: 1098, column: 74, scope: !2103)
!2109 = !DILocation(line: 1098, column: 72, scope: !2103)
!2110 = !DILocation(line: 1098, column: 100, scope: !2103)
!2111 = !DILocation(line: 1099, column: 35, scope: !2103)
!2112 = !DILocation(line: 1099, column: 62, scope: !2103)
!2113 = !DILocation(line: 1099, column: 60, scope: !2103)
!2114 = !DILocation(line: 1099, column: 88, scope: !2103)
!2115 = !DILocation(line: 1100, column: 35, scope: !2103)
!2116 = !DILocation(line: 1100, column: 62, scope: !2103)
!2117 = !DILocation(line: 1100, column: 60, scope: !2103)
!2118 = !DILocation(line: 1100, column: 88, scope: !2103)
!2119 = !DILocation(line: 1098, column: 13, scope: !2103)
!2120 = !DILocation(line: 1102, column: 47, scope: !2121)
!2121 = distinct !DILexicalBlock(scope: !2122, file: !213, line: 1102, column: 17)
!2122 = distinct !DILexicalBlock(scope: !2103, file: !213, line: 1101, column: 13)
!2123 = !DILocation(line: 1102, column: 17, scope: !2121)
!2124 = !DILocation(line: 1102, column: 17, scope: !2121, atomGroup: 8, atomRank: 2)
!2125 = !DILocation(line: 1102, column: 17, scope: !2121, atomGroup: 8, atomRank: 1)
!2126 = !DILocation(line: 1105, column: 27, scope: !2066)
!2127 = !DILocation(line: 1105, column: 13, scope: !2066)
!2128 = !DILocation(line: 1105, column: 13, scope: !2066, atomGroup: 10, atomRank: 2)
!2129 = !DILocation(line: 1105, column: 13, scope: !2066, atomGroup: 10, atomRank: 1)
!2130 = !DILocation(line: 1106, column: 39, scope: !2065)
!2131 = !DILocation(line: 1106, column: 45, scope: !2065, atomGroup: 11, atomRank: 2)
!2132 = !DILocation(line: 0, scope: !2065)
!2133 = !DILocation(line: 1110, column: 24, scope: !2134, atomGroup: 12, atomRank: 2)
!2134 = distinct !DILexicalBlock(scope: !2065, file: !213, line: 1110, column: 17)
!2135 = !DILocation(line: 0, scope: !2134)
!2136 = !DILocation(line: 1125, column: 21, scope: !2073)
!2137 = !DILocation(line: 1125, column: 42, scope: !2073, atomGroup: 15, atomRank: 2)
!2138 = !DILocation(line: 1125, column: 47, scope: !2073, atomGroup: 15, atomRank: 1)
!2139 = !DILocation(line: 1125, column: 68, scope: !2073)
!2140 = !DILocation(line: 1125, column: 81, scope: !2073)
!2141 = !DILocation(line: 1125, column: 74, scope: !2073, atomGroup: 16, atomRank: 2)
!2142 = !DILocation(line: 1125, column: 47, scope: !2073, atomGroup: 16, atomRank: 1)
!2143 = !DILocation(line: 1129, column: 46, scope: !2072, atomGroup: 17, atomRank: 2)
!2144 = !DILocation(line: 0, scope: !2072)
!2145 = !DILocation(line: 1130, column: 31, scope: !2072)
!2146 = !DILocation(line: 1130, column: 31, scope: !2072, atomGroup: 18, atomRank: 2)
!2147 = !DILocation(line: 1133, column: 30, scope: !2072, atomGroup: 19, atomRank: 2)
!2148 = !DILocation(line: 1134, column: 27, scope: !2072, atomGroup: 20, atomRank: 3)
!2149 = !DILocation(line: 1135, column: 100, scope: !2083)
!2150 = !DILocation(line: 1135, column: 76, scope: !2083)
!2151 = !DILocation(line: 1135, column: 113, scope: !2083)
!2152 = !DILocation(line: 1135, column: 26, scope: !2083)
!2153 = !DILocation(line: 1135, column: 26, scope: !2083, atomGroup: 21, atomRank: 2)
!2154 = !DILocation(line: 1135, column: 25, scope: !2083, atomGroup: 21, atomRank: 1)
!2155 = !DILocation(line: 1136, column: 41, scope: !2081)
!2156 = !DILocation(line: 1136, column: 39, scope: !2081, atomGroup: 210, atomRank: 1)
!2157 = !DILocation(line: 1136, column: 25, scope: !2082, atomGroup: 211, atomRank: 1)
!2158 = !DILocation(line: 1137, column: 35, scope: !2079, atomGroup: 25, atomRank: 2)
!2159 = !DILocation(line: 1137, column: 42, scope: !2079, atomGroup: 25, atomRank: 1)
!2160 = !DILocation(line: 1137, column: 45, scope: !2079)
!2161 = !DILocation(line: 1137, column: 45, scope: !2079, atomGroup: 26, atomRank: 2)
!2162 = !DILocation(line: 1137, column: 68, scope: !2079, atomGroup: 26, atomRank: 1)
!2163 = !DILocation(line: 0, scope: !2078)
!2164 = !DILocation(line: 1138, column: 107, scope: !2078)
!2165 = !DILocation(line: 1138, column: 96, scope: !2078, atomGroup: 28, atomRank: 2)
!2166 = !DILocation(line: 1138, column: 205, scope: !2078)
!2167 = !DILocation(line: 1138, column: 181, scope: !2078)
!2168 = !DILocation(line: 1138, column: 131, scope: !2078)
!2169 = !DILocation(line: 1138, column: 33, scope: !2079, atomGroup: 29, atomRank: 2)
!2170 = !DILocation(line: 1137, column: 68, scope: !2079, atomGroup: 29, atomRank: 1)
!2171 = !DILocation(line: 1139, column: 42, scope: !2172, atomGroup: 30, atomRank: 2)
!2172 = distinct !DILexicalBlock(scope: !2079, file: !213, line: 1138, column: 236)
!2173 = !DILocation(line: 1140, column: 39, scope: !2172, atomGroup: 31, atomRank: 3)
!2174 = !DILocation(line: 1141, column: 33, scope: !2172, atomGroup: 32, atomRank: 1)
!2175 = !DILocation(line: 1136, column: 62, scope: !2081, atomGroup: 33, atomRank: 2)
!2176 = !DILocation(line: 1136, column: 39, scope: !2081, atomGroup: 23, atomRank: 1)
!2177 = !DILocation(line: 1136, column: 25, scope: !2082, atomGroup: 24, atomRank: 1)
!2178 = distinct !{!2178, !2179, !2180}
!2179 = !DILocation(line: 1136, column: 25, scope: !2082)
!2180 = !DILocation(line: 1143, column: 25, scope: !2082)
!2181 = !DILocation(line: 1147, column: 38, scope: !2182)
!2182 = distinct !DILexicalBlock(scope: !2072, file: !213, line: 1147, column: 25)
!2183 = !DILocation(line: 1147, column: 43, scope: !2182, atomGroup: 35, atomRank: 2)
!2184 = !DILocation(line: 1147, column: 43, scope: !2182, atomGroup: 35, atomRank: 1)
!2185 = !DILocation(line: 1148, column: 87, scope: !2186)
!2186 = distinct !DILexicalBlock(scope: !2187, file: !213, line: 1148, column: 28)
!2187 = distinct !DILexicalBlock(scope: !2182, file: !213, line: 1147, column: 49)
!2188 = !DILocation(line: 1148, column: 63, scope: !2186)
!2189 = !DILocalVariable(name: "rec", arg: 1, scope: !2190, file: !213, line: 1038, type: !2193)
!2190 = distinct !DISubprogram(name: "Port_ShotExtraVictims", scope: !213, file: !213, line: 1038, type: !2191, scopeLine: 1038, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2194, keyInstructions: true)
!2191 = !DISubroutineType(types: !2192)
!2192 = !{!19, !2193, !18, !209, !19}
!2193 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1652, size: 64)
!2194 = !{!2189, !2195, !2196, !2197, !2198, !2199, !2200, !2201, !2202, !2203, !2206, !2209, !2210}
!2195 = !DILocalVariable(name: "primary", arg: 2, scope: !2190, file: !213, line: 1038, type: !18)
!2196 = !DILocalVariable(name: "test", arg: 3, scope: !2190, file: !213, line: 1038, type: !209)
!2197 = !DILocalVariable(name: "index", arg: 4, scope: !2190, file: !213, line: 1038, type: !19)
!2198 = !DILocalVariable(name: "owner", scope: !2190, file: !213, line: 1043, type: !18)
!2199 = !DILocalVariable(name: "k", scope: !2190, file: !213, line: 1043, type: !18)
!2200 = !DILocalVariable(name: "m", scope: !2190, file: !213, line: 1043, type: !18)
!2201 = !DILocalVariable(name: "multi", scope: !2190, file: !213, line: 1044, type: !18)
!2202 = !DILocalVariable(name: "interval", scope: !2190, file: !213, line: 1045, type: !18)
!2203 = !DILocalVariable(name: "obj", scope: !2204, file: !213, line: 1048, type: !18)
!2204 = distinct !DILexicalBlock(scope: !2205, file: !213, line: 1047, column: 56)
!2205 = distinct !DILexicalBlock(scope: !2190, file: !213, line: 1047, column: 5)
!2206 = !DILocalVariable(name: "__r2l18", scope: !2207, file: !213, line: 1050, type: !20)
!2207 = distinct !DILexicalBlock(scope: !2208, file: !213, line: 1050, column: 60)
!2208 = distinct !DILexicalBlock(scope: !2204, file: !213, line: 1050, column: 13)
!2209 = !DILocalVariable(name: "__r2l19", scope: !2207, file: !213, line: 1050, type: !81)
!2210 = !DILocalVariable(name: "redirected", scope: !2211, file: !213, line: 1070, type: !19)
!2211 = distinct !DILexicalBlock(scope: !2204, file: !213, line: 1069, column: 9)
!2212 = !DILocation(line: 0, scope: !2190, inlinedAt: !2213)
!2213 = distinct !DILocation(line: 1148, column: 28, scope: !2186)
!2214 = !DILocation(line: 1043, column: 22, scope: !2190, inlinedAt: !2213, atomGroup: 1, atomRank: 2)
!2215 = !DILocation(line: 1043, column: 55, scope: !2190, inlinedAt: !2213)
!2216 = !DILocalVariable(name: "task", arg: 1, scope: !2217, file: !213, line: 1019, type: !251)
!2217 = distinct !DISubprogram(name: "Port_ShotMemo", scope: !213, file: !213, line: 1019, type: !2218, scopeLine: 1019, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2220, keyInstructions: true)
!2218 = !DISubroutineType(types: !2219)
!2219 = !{!18, !251}
!2220 = !{!2216, !2221}
!2221 = !DILocalVariable(name: "m", scope: !2217, file: !213, line: 1020, type: !18)
!2222 = !DILocation(line: 0, scope: !2217, inlinedAt: !2223)
!2223 = distinct !DILocation(line: 1043, column: 36, scope: !2190, inlinedAt: !2213)
!2224 = !DILocation(line: 1022, column: 5, scope: !2217, inlinedAt: !2223, atomGroup: 206, atomRank: 1)
!2225 = !DILocation(line: 1023, column: 13, scope: !2226, inlinedAt: !2223)
!2226 = distinct !DILexicalBlock(scope: !2227, file: !213, line: 1023, column: 13)
!2227 = distinct !DILexicalBlock(scope: !2228, file: !213, line: 1022, column: 30)
!2228 = distinct !DILexicalBlock(scope: !2217, file: !213, line: 1022, column: 5)
!2229 = !DILocation(line: 1023, column: 30, scope: !2226, inlinedAt: !2223)
!2230 = !DILocation(line: 1023, column: 35, scope: !2226, inlinedAt: !2223, atomGroup: 4, atomRank: 2)
!2231 = !DILocation(line: 1023, column: 35, scope: !2226, inlinedAt: !2223, atomGroup: 4, atomRank: 1)
!2232 = !DILocation(line: 1024, column: 17, scope: !2233, inlinedAt: !2223)
!2233 = distinct !DILexicalBlock(scope: !2234, file: !213, line: 1024, column: 17)
!2234 = distinct !DILexicalBlock(scope: !2226, file: !213, line: 1023, column: 44)
!2235 = !DILocation(line: 1024, column: 50, scope: !2233, inlinedAt: !2223)
!2236 = !DILocation(line: 1024, column: 31, scope: !2233, inlinedAt: !2223)
!2237 = !DILocation(line: 1024, column: 55, scope: !2233, inlinedAt: !2223, atomGroup: 5, atomRank: 2)
!2238 = !DILocation(line: 1024, column: 55, scope: !2233, inlinedAt: !2223, atomGroup: 5, atomRank: 1)
!2239 = !DILocation(line: 1025, column: 34, scope: !2240, inlinedAt: !2223)
!2240 = distinct !DILexicalBlock(scope: !2233, file: !213, line: 1024, column: 61)
!2241 = !DILocation(line: 1025, column: 38, scope: !2240, inlinedAt: !2223, atomGroup: 6, atomRank: 1)
!2242 = !DILocation(line: 1026, column: 13, scope: !2240, inlinedAt: !2223)
!2243 = !DILocation(line: 1027, column: 35, scope: !2234, inlinedAt: !2223, atomGroup: 7, atomRank: 1)
!2244 = !DILocation(line: 1028, column: 13, scope: !2234, inlinedAt: !2223, atomGroup: 8, atomRank: 1)
!2245 = !DILocation(line: 1022, column: 26, scope: !2228, inlinedAt: !2223, atomGroup: 9, atomRank: 2)
!2246 = !DILocation(line: 1023, column: 35, scope: !2226, inlinedAt: !2223, atomGroup: 214, atomRank: 2)
!2247 = !DILocation(line: 1023, column: 35, scope: !2226, inlinedAt: !2223, atomGroup: 214, atomRank: 1)
!2248 = !DILocation(line: 1022, column: 26, scope: !2228, inlinedAt: !2223, atomGroup: 215, atomRank: 2)
!2249 = !DILocation(line: 1023, column: 35, scope: !2226, inlinedAt: !2223, atomGroup: 218, atomRank: 2)
!2250 = !DILocation(line: 1023, column: 35, scope: !2226, inlinedAt: !2223, atomGroup: 218, atomRank: 1)
!2251 = !DILocation(line: 1022, column: 26, scope: !2228, inlinedAt: !2223, atomGroup: 219, atomRank: 2)
!2252 = !DILocation(line: 1023, column: 35, scope: !2226, inlinedAt: !2223, atomGroup: 222, atomRank: 2)
!2253 = !DILocation(line: 1023, column: 35, scope: !2226, inlinedAt: !2223, atomGroup: 222, atomRank: 1)
!2254 = !DILocation(line: 1022, column: 26, scope: !2228, inlinedAt: !2223, atomGroup: 223, atomRank: 2)
!2255 = !DILocation(line: 1022, column: 19, scope: !2228, inlinedAt: !2223, atomGroup: 224, atomRank: 1)
!2256 = !DILocation(line: 1022, column: 5, scope: !2217, inlinedAt: !2223, atomGroup: 225, atomRank: 1)
!2257 = distinct !{!2257, !2258, !2259}
!2258 = !DILocation(line: 1022, column: 5, scope: !2217, inlinedAt: !2223)
!2259 = !DILocation(line: 1030, column: 5, scope: !2217, inlinedAt: !2223)
!2260 = !DILocation(line: 1031, column: 28, scope: !2217, inlinedAt: !2223)
!2261 = !DILocation(line: 1031, column: 28, scope: !2217, inlinedAt: !2223, atomGroup: 12, atomRank: 2)
!2262 = !DILocation(line: 1031, column: 28, scope: !2217, inlinedAt: !2223, atomGroup: 12, atomRank: 1)
!2263 = !DILocation(line: 1031, column: 31, scope: !2217, inlinedAt: !2223, atomGroup: 11, atomRank: 2)
!2264 = !DILocation(line: 1032, column: 13, scope: !2217, inlinedAt: !2223)
!2265 = !DILocation(line: 1032, column: 5, scope: !2217, inlinedAt: !2223)
!2266 = !DILocation(line: 1033, column: 27, scope: !2217, inlinedAt: !2223, atomGroup: 13, atomRank: 1)
!2267 = !DILocation(line: 1034, column: 29, scope: !2217, inlinedAt: !2223, atomGroup: 14, atomRank: 2)
!2268 = !DILocation(line: 1034, column: 22, scope: !2217, inlinedAt: !2223)
!2269 = !DILocation(line: 1034, column: 27, scope: !2217, inlinedAt: !2223, atomGroup: 14, atomRank: 1)
!2270 = !DILocation(line: 1035, column: 5, scope: !2217, inlinedAt: !2223, atomGroup: 15, atomRank: 1)
!2271 = !DILocation(line: 1044, column: 17, scope: !2190, inlinedAt: !2213, atomGroup: 3, atomRank: 2)
!2272 = !DILocation(line: 1045, column: 20, scope: !2190, inlinedAt: !2213)
!2273 = !DILocation(line: 1045, column: 43, scope: !2190, inlinedAt: !2213, atomGroup: 5, atomRank: 2)
!2274 = !DILocation(line: 1045, column: 20, scope: !2190, inlinedAt: !2213, atomGroup: 5, atomRank: 1)
!2275 = !DILocation(line: 1045, column: 49, scope: !2190, inlinedAt: !2213)
!2276 = !DILocation(line: 1045, column: 20, scope: !2190, inlinedAt: !2213, atomGroup: 4, atomRank: 2)
!2277 = !DILocation(line: 1047, column: 21, scope: !2205, inlinedAt: !2213)
!2278 = !DILocation(line: 1047, column: 19, scope: !2205, inlinedAt: !2213, atomGroup: 207, atomRank: 2)
!2279 = !DILocation(line: 1047, column: 5, scope: !2190, inlinedAt: !2213, atomGroup: 208, atomRank: 1)
!2280 = !DILocation(line: 1048, column: 19, scope: !2204, inlinedAt: !2213, atomGroup: 9, atomRank: 2)
!2281 = !DILocation(line: 0, scope: !2204, inlinedAt: !2213)
!2282 = !DILocation(line: 1050, column: 17, scope: !2208, inlinedAt: !2213, atomGroup: 10, atomRank: 2)
!2283 = !DILocation(line: 1050, column: 28, scope: !2208, inlinedAt: !2213, atomGroup: 10, atomRank: 1)
!2284 = !DILocation(line: 1050, column: 32, scope: !2208, inlinedAt: !2213)
!2285 = !DILocation(line: 1050, column: 32, scope: !2208, inlinedAt: !2213, atomGroup: 11, atomRank: 2)
!2286 = !DILocation(line: 1050, column: 55, scope: !2208, inlinedAt: !2213, atomGroup: 11, atomRank: 1)
!2287 = !DILocation(line: 0, scope: !2207, inlinedAt: !2213)
!2288 = !DILocation(line: 1050, column: 122, scope: !2207, inlinedAt: !2213, atomGroup: 13, atomRank: 2)
!2289 = !DILocation(line: 1050, column: 140, scope: !2207, inlinedAt: !2213)
!2290 = !DILocation(line: 1050, column: 59, scope: !2208, inlinedAt: !2213, atomGroup: 14, atomRank: 2)
!2291 = !DILocation(line: 1050, column: 55, scope: !2208, inlinedAt: !2213, atomGroup: 14, atomRank: 1)
!2292 = !DILocation(line: 1053, column: 25, scope: !2293, inlinedAt: !2213)
!2293 = distinct !DILexicalBlock(scope: !2204, file: !213, line: 1053, column: 13)
!2294 = !DILocation(line: 1053, column: 34, scope: !2293, inlinedAt: !2213)
!2295 = !DILocation(line: 1053, column: 34, scope: !2293, inlinedAt: !2213, atomGroup: 16, atomRank: 2)
!2296 = !DILocation(line: 1053, column: 39, scope: !2293, inlinedAt: !2213, atomGroup: 16, atomRank: 1)
!2297 = !DILocation(line: 1053, column: 53, scope: !2293, inlinedAt: !2213)
!2298 = !DILocation(line: 1053, column: 72, scope: !2293, inlinedAt: !2213)
!2299 = !DILocation(line: 1053, column: 58, scope: !2293, inlinedAt: !2213, atomGroup: 17, atomRank: 2)
!2300 = !DILocation(line: 1053, column: 39, scope: !2293, inlinedAt: !2213, atomGroup: 17, atomRank: 1)
!2301 = !DILocation(line: 1056, column: 31, scope: !2302, inlinedAt: !2213)
!2302 = distinct !DILexicalBlock(scope: !2204, file: !213, line: 1056, column: 13)
!2303 = !DILocation(line: 1056, column: 41, scope: !2302, inlinedAt: !2213)
!2304 = !DILocation(line: 1056, column: 35, scope: !2302, inlinedAt: !2213)
!2305 = !DILocation(line: 1056, column: 35, scope: !2302, inlinedAt: !2213, atomGroup: 19, atomRank: 2)
!2306 = !DILocation(line: 1056, column: 48, scope: !2302, inlinedAt: !2213, atomGroup: 19, atomRank: 1)
!2307 = !DILocation(line: 1060, column: 34, scope: !2204, inlinedAt: !2213, atomGroup: 24, atomRank: 2)
!2308 = !DILocation(line: 1056, column: 59, scope: !2302, inlinedAt: !2213, atomGroup: 20, atomRank: 1)
!2309 = !DILocation(line: 1056, column: 62, scope: !2302, inlinedAt: !2213)
!2310 = !DILocation(line: 1056, column: 78, scope: !2302, inlinedAt: !2213)
!2311 = !DILocation(line: 1056, column: 76, scope: !2302, inlinedAt: !2213)
!2312 = !DILocation(line: 1056, column: 101, scope: !2302, inlinedAt: !2213, atomGroup: 21, atomRank: 2)
!2313 = !DILocation(line: 1056, column: 48, scope: !2302, inlinedAt: !2213, atomGroup: 21, atomRank: 1)
!2314 = !DILocation(line: 1059, column: 30, scope: !2204, inlinedAt: !2213, atomGroup: 23, atomRank: 2)
!2315 = !DILocation(line: 1059, column: 30, scope: !2204, inlinedAt: !2213, atomGroup: 23, atomRank: 1)
!2316 = !DILocation(line: 1060, column: 9, scope: !2204, inlinedAt: !2213)
!2317 = !DILocation(line: 1060, column: 32, scope: !2204, inlinedAt: !2213, atomGroup: 24, atomRank: 1)
!2318 = !DILocation(line: 1063, column: 13, scope: !2319, inlinedAt: !2213)
!2319 = distinct !DILexicalBlock(scope: !2204, file: !213, line: 1061, column: 9)
!2320 = !DILocation(line: 1065, column: 9, scope: !2204, inlinedAt: !2213)
!2321 = !DILocation(line: 1066, column: 13, scope: !2322, inlinedAt: !2213)
!2322 = distinct !DILexicalBlock(scope: !2204, file: !213, line: 1066, column: 13)
!2323 = !DILocation(line: 1066, column: 13, scope: !2322, inlinedAt: !2213, atomGroup: 25, atomRank: 2)
!2324 = !DILocation(line: 1066, column: 13, scope: !2322, inlinedAt: !2213, atomGroup: 25, atomRank: 1)
!2325 = !DILocation(line: 1070, column: 46, scope: !2211, inlinedAt: !2213)
!2326 = !DILocation(line: 1070, column: 41, scope: !2211, inlinedAt: !2213)
!2327 = !DILocation(line: 1070, column: 25, scope: !2211, inlinedAt: !2213, atomGroup: 27, atomRank: 2)
!2328 = !DILocation(line: 0, scope: !2211, inlinedAt: !2213)
!2329 = !DILocation(line: 1071, column: 13, scope: !2330, inlinedAt: !2213, atomGroup: 28, atomRank: 2)
!2330 = distinct !DILexicalBlock(scope: !2211, file: !213, line: 1071, column: 13)
!2331 = !DILocation(line: 1071, column: 13, scope: !2330, inlinedAt: !2213, atomGroup: 28, atomRank: 1)
!2332 = !DILocation(line: 1072, column: 14, scope: !2333, inlinedAt: !2213)
!2333 = distinct !DILexicalBlock(scope: !2204, file: !213, line: 1072, column: 13)
!2334 = !DILocation(line: 1072, column: 14, scope: !2333, inlinedAt: !2213, atomGroup: 30, atomRank: 2)
!2335 = !DILocation(line: 1072, column: 13, scope: !2333, inlinedAt: !2213, atomGroup: 30, atomRank: 1)
!2336 = !DILocation(line: 1073, column: 13, scope: !2337, inlinedAt: !2213)
!2337 = distinct !DILexicalBlock(scope: !2333, file: !213, line: 1072, column: 42)
!2338 = !DILocation(line: 1074, column: 9, scope: !2337, inlinedAt: !2213)
!2339 = !DILocation(line: 1047, column: 52, scope: !2205, inlinedAt: !2213, atomGroup: 31, atomRank: 2)
!2340 = !DILocation(line: 1047, column: 19, scope: !2205, inlinedAt: !2213, atomGroup: 7, atomRank: 2)
!2341 = !DILocation(line: 1047, column: 40, scope: !2205, inlinedAt: !2213, atomGroup: 7, atomRank: 1)
!2342 = !DILocation(line: 1047, column: 5, scope: !2190, inlinedAt: !2213, atomGroup: 8, atomRank: 1)
!2343 = distinct !{!2343, !2344, !2345}
!2344 = !DILocation(line: 1047, column: 5, scope: !2190, inlinedAt: !2213)
!2345 = !DILocation(line: 1075, column: 5, scope: !2190, inlinedAt: !2213)
!2346 = !DILocation(line: 1071, column: 62, scope: !2347, inlinedAt: !2213)
!2347 = distinct !DILexicalBlock(scope: !2330, file: !213, line: 1071, column: 24)
!2348 = !DILocation(line: 1071, column: 52, scope: !2347, inlinedAt: !2213)
!2349 = !DILocation(line: 1071, column: 26, scope: !2347, inlinedAt: !2213)
!2350 = !DILocation(line: 1148, column: 28, scope: !2186, atomGroup: 36, atomRank: 1)
!2351 = !DILocation(line: 1153, column: 91, scope: !2091)
!2352 = !DILocation(line: 1153, column: 67, scope: !2091)
!2353 = !DILocation(line: 1153, column: 104, scope: !2091)
!2354 = !DILocation(line: 1153, column: 17, scope: !2091)
!2355 = !DILocation(line: 1153, column: 17, scope: !2091, atomGroup: 38, atomRank: 2)
!2356 = !DILocation(line: 1153, column: 17, scope: !2091, atomGroup: 38, atomRank: 1)
!2357 = !DILocation(line: 1155, column: 42, scope: !2358)
!2358 = distinct !DILexicalBlock(scope: !2090, file: !213, line: 1155, column: 21)
!2359 = !DILocation(line: 1155, column: 51, scope: !2358)
!2360 = !DILocation(line: 1155, column: 51, scope: !2358, atomGroup: 40, atomRank: 2)
!2361 = !DILocation(line: 1155, column: 56, scope: !2358, atomGroup: 40, atomRank: 1)
!2362 = !DILocation(line: 1156, column: 40, scope: !2358)
!2363 = !DILocation(line: 1156, column: 66, scope: !2358)
!2364 = !DILocation(line: 1156, column: 45, scope: !2358, atomGroup: 41, atomRank: 2)
!2365 = !DILocation(line: 1155, column: 56, scope: !2358, atomGroup: 41, atomRank: 1)
!2366 = !DILocation(line: 1160, column: 49, scope: !2088, atomGroup: 44, atomRank: 2)
!2367 = !DILocation(line: 1160, column: 49, scope: !2088, atomGroup: 44, atomRank: 1)
!2368 = !DILocation(line: 1161, column: 21, scope: !2088)
!2369 = !DILocation(line: 1166, column: 29, scope: !2370)
!2370 = distinct !DILexicalBlock(scope: !2371, file: !213, line: 1166, column: 29)
!2371 = distinct !DILexicalBlock(scope: !2088, file: !213, line: 1163, column: 21)
!2372 = !DILocation(line: 1166, column: 50, scope: !2370, atomGroup: 45, atomRank: 2)
!2373 = !DILocation(line: 1166, column: 50, scope: !2370, atomGroup: 45, atomRank: 1)
!2374 = !DILocation(line: 1167, column: 57, scope: !2375)
!2375 = distinct !DILexicalBlock(scope: !2370, file: !213, line: 1166, column: 56)
!2376 = !DILocation(line: 1167, column: 29, scope: !2375)
!2377 = !DILocation(line: 1168, column: 25, scope: !2375)
!2378 = !DILocation(line: 1171, column: 25, scope: !2379)
!2379 = distinct !DILexicalBlock(scope: !2088, file: !213, line: 1171, column: 25)
!2380 = !DILocation(line: 1171, column: 25, scope: !2379, atomGroup: 46, atomRank: 2)
!2381 = !DILocation(line: 1171, column: 25, scope: !2379, atomGroup: 46, atomRank: 1)
!2382 = !DILocation(line: 1176, column: 58, scope: !2087)
!2383 = !DILocation(line: 1176, column: 53, scope: !2087)
!2384 = !DILocation(line: 1176, column: 86, scope: !2087)
!2385 = !DILocation(line: 1176, column: 74, scope: !2087)
!2386 = !DILocation(line: 1176, column: 37, scope: !2087, atomGroup: 48, atomRank: 2)
!2387 = !DILocation(line: 0, scope: !2087)
!2388 = !DILocation(line: 1177, column: 25, scope: !2389, atomGroup: 49, atomRank: 2)
!2389 = distinct !DILexicalBlock(scope: !2087, file: !213, line: 1177, column: 25)
!2390 = !DILocation(line: 1177, column: 25, scope: !2389, atomGroup: 49, atomRank: 1)
!2391 = !DILocation(line: 1177, column: 70, scope: !2392)
!2392 = distinct !DILexicalBlock(scope: !2389, file: !213, line: 1177, column: 36)
!2393 = !DILocation(line: 1177, column: 60, scope: !2392)
!2394 = !DILocation(line: 1177, column: 38, scope: !2392)
!2395 = !DILocation(line: 1179, column: 25, scope: !2396)
!2396 = distinct !DILexicalBlock(scope: !2088, file: !213, line: 1179, column: 25)
!2397 = !DILocation(line: 1179, column: 25, scope: !2396, atomGroup: 51, atomRank: 2)
!2398 = !DILocation(line: 1179, column: 25, scope: !2396, atomGroup: 51, atomRank: 1)
!2399 = !DILocation(line: 1180, column: 26, scope: !2400)
!2400 = distinct !DILexicalBlock(scope: !2396, file: !213, line: 1179, column: 58)
!2401 = !DILocation(line: 1181, column: 21, scope: !2400)
!2402 = !DILocation(line: 1181, column: 32, scope: !2403)
!2403 = distinct !DILexicalBlock(scope: !2396, file: !213, line: 1181, column: 32)
!2404 = !DILocation(line: 1181, column: 32, scope: !2403, atomGroup: 52, atomRank: 2)
!2405 = !DILocation(line: 1181, column: 32, scope: !2403, atomGroup: 52, atomRank: 1)
!2406 = !DILocation(line: 1182, column: 26, scope: !2407)
!2407 = distinct !DILexicalBlock(scope: !2403, file: !213, line: 1181, column: 65)
!2408 = !DILocation(line: 1183, column: 21, scope: !2407)
!2409 = !DILocation(line: 1183, column: 32, scope: !2410)
!2410 = distinct !DILexicalBlock(scope: !2403, file: !213, line: 1183, column: 32)
!2411 = !DILocation(line: 1183, column: 32, scope: !2410, atomGroup: 53, atomRank: 2)
!2412 = !DILocation(line: 1183, column: 32, scope: !2410, atomGroup: 53, atomRank: 1)
!2413 = !DILocation(line: 1184, column: 26, scope: !2414)
!2414 = distinct !DILexicalBlock(scope: !2410, file: !213, line: 1183, column: 64)
!2415 = !DILocation(line: 1185, column: 21, scope: !2414)
!2416 = !DILocation(line: 1185, column: 32, scope: !2417)
!2417 = distinct !DILexicalBlock(scope: !2410, file: !213, line: 1185, column: 32)
!2418 = !DILocation(line: 1185, column: 32, scope: !2417, atomGroup: 54, atomRank: 2)
!2419 = !DILocation(line: 1185, column: 32, scope: !2417, atomGroup: 54, atomRank: 1)
!2420 = !DILocation(line: 1186, column: 25, scope: !2421)
!2421 = distinct !DILexicalBlock(scope: !2417, file: !213, line: 1185, column: 56)
!2422 = !DILocation(line: 1187, column: 21, scope: !2421)
!2423 = !DILocation(line: 1188, column: 25, scope: !2424)
!2424 = distinct !DILexicalBlock(scope: !2417, file: !213, line: 1187, column: 28)
!2425 = !DILocation(line: 1093, column: 35, scope: !2068, atomGroup: 55, atomRank: 2)
!2426 = !DILocation(line: 1093, column: 19, scope: !2068, atomGroup: 5, atomRank: 1)
!2427 = !DILocation(line: 1093, column: 5, scope: !2057, atomGroup: 6, atomRank: 1)
!2428 = distinct !{!2428, !2429, !2430}
!2429 = !DILocation(line: 1093, column: 5, scope: !2057)
!2430 = !DILocation(line: 1193, column: 5, scope: !2057)
!2431 = !DILocation(line: 1194, column: 1, scope: !2057, atomGroup: 57, atomRank: 1)
!2432 = distinct !DISubprogram(name: "EftDet_SpheresVsFighter", scope: !213, file: !213, line: 844, type: !79, scopeLine: 844, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2433, keyInstructions: true)
!2433 = !{!2434, !2435, !2436, !2437, !2438, !2439, !2440, !2441}
!2434 = !DILocalVariable(name: "obj", arg: 1, scope: !2432, file: !213, line: 844, type: !81)
!2435 = !DILocalVariable(name: "shape", arg: 2, scope: !2432, file: !213, line: 844, type: !20)
!2436 = !DILocalVariable(name: "t", scope: !2432, file: !213, line: 845, type: !10)
!2437 = !DILocalVariable(name: "body", scope: !2432, file: !213, line: 846, type: !1412)
!2438 = !DILocalVariable(name: "hits", scope: !2432, file: !213, line: 847, type: !18)
!2439 = !DILocalVariable(name: "best", scope: !2432, file: !213, line: 848, type: !10)
!2440 = !DILocalVariable(name: "b", scope: !2432, file: !213, line: 849, type: !193)
!2441 = !DILocalVariable(name: "part", scope: !2432, file: !213, line: 850, type: !116)
!2442 = distinct !DIAssignID()
!2443 = !DILocation(line: 0, scope: !2432)
!2444 = !DILocation(line: 845, column: 5, scope: !2432)
!2445 = !DILocation(line: 849, column: 46, scope: !2432)
!2446 = !DILocation(line: 849, column: 46, scope: !2432, atomGroup: 4, atomRank: 2)
!2447 = !DILocation(line: 852, column: 34, scope: !2448)
!2448 = distinct !DILexicalBlock(scope: !2432, file: !213, line: 852, column: 9)
!2449 = !DILocation(line: 852, column: 48, scope: !2448)
!2450 = !DILocation(line: 852, column: 10, scope: !2448)
!2451 = !DILocation(line: 852, column: 10, scope: !2448, atomGroup: 5, atomRank: 2)
!2452 = !DILocation(line: 852, column: 9, scope: !2448, atomGroup: 5, atomRank: 1)
!2453 = !DILocation(line: 846, column: 63, scope: !2432, atomGroup: 1, atomRank: 3)
!2454 = !DILocation(line: 846, column: 57, scope: !2432, atomGroup: 1, atomRank: 2)
!2455 = !DILocation(line: 855, column: 17, scope: !2432, atomGroup: 7, atomRank: 2)
!2456 = !DILocation(line: 855, column: 10, scope: !2432)
!2457 = !DILocation(line: 847, column: 9, scope: !2432, atomGroup: 2, atomRank: 1)
!2458 = !DILocation(line: 848, column: 9, scope: !2432, atomGroup: 3, atomRank: 1)
!2459 = !DILocation(line: 855, scope: !2432, atomGroup: 7, atomRank: 1)
!2460 = !DILocation(line: 856, column: 44, scope: !2461)
!2461 = distinct !DILexicalBlock(scope: !2462, file: !213, line: 856, column: 13)
!2462 = distinct !DILexicalBlock(scope: !2463, file: !213, line: 855, column: 33)
!2463 = distinct !DILexicalBlock(scope: !2432, file: !213, line: 855, column: 5)
!2464 = !DILocation(line: 856, column: 38, scope: !2461)
!2465 = !DILocation(line: 856, column: 13, scope: !2461)
!2466 = !DILocation(line: 856, column: 13, scope: !2461, atomGroup: 8, atomRank: 2)
!2467 = !DILocation(line: 856, column: 13, scope: !2461, atomGroup: 8, atomRank: 1)
!2468 = !DILocation(line: 857, column: 17, scope: !2469)
!2469 = distinct !DILexicalBlock(scope: !2470, file: !213, line: 857, column: 17)
!2470 = distinct !DILexicalBlock(scope: !2461, file: !213, line: 856, column: 82)
!2471 = !DILocation(line: 857, column: 19, scope: !2469, atomGroup: 9, atomRank: 2)
!2472 = !DILocation(line: 857, column: 36, scope: !2469, atomGroup: 9, atomRank: 1)
!2473 = !DILocation(line: 858, column: 21, scope: !2474)
!2474 = distinct !DILexicalBlock(scope: !2475, file: !213, line: 858, column: 21)
!2475 = distinct !DILexicalBlock(scope: !2469, file: !213, line: 857, column: 59)
!2476 = !DILocation(line: 858, column: 21, scope: !2474, atomGroup: 11, atomRank: 2)
!2477 = !DILocation(line: 858, column: 21, scope: !2474, atomGroup: 11, atomRank: 1)
!2478 = !DILocation(line: 859, column: 21, scope: !2479)
!2479 = distinct !DILexicalBlock(scope: !2474, file: !213, line: 858, column: 57)
!2480 = !DILocation(line: 860, column: 21, scope: !2479)
!2481 = !DILocation(line: 861, column: 25, scope: !2479, atomGroup: 12, atomRank: 2)
!2482 = !DILocation(line: 862, column: 21, scope: !2479, atomGroup: 13, atomRank: 1)
!2483 = !DILocation(line: 864, column: 26, scope: !2484, atomGroup: 14, atomRank: 2)
!2484 = distinct !DILexicalBlock(scope: !2469, file: !213, line: 864, column: 24)
!2485 = !DILocation(line: 864, column: 26, scope: !2484, atomGroup: 14, atomRank: 1)
!2486 = !DILocation(line: 865, column: 21, scope: !2487, atomGroup: 15, atomRank: 2)
!2487 = distinct !DILexicalBlock(scope: !2484, file: !213, line: 864, column: 34)
!2488 = !DILocation(line: 866, column: 42, scope: !2487)
!2489 = !DILocation(line: 866, column: 63, scope: !2487)
!2490 = !DILocation(line: 866, column: 48, scope: !2487)
!2491 = !DILocation(line: 866, column: 44, scope: !2487, atomGroup: 16, atomRank: 2)
!2492 = !DILocation(line: 866, column: 33, scope: !2487, atomGroup: 16, atomRank: 1)
!2493 = !DILocation(line: 867, column: 42, scope: !2487)
!2494 = !DILocation(line: 867, column: 63, scope: !2487)
!2495 = !DILocation(line: 867, column: 48, scope: !2487)
!2496 = !DILocation(line: 867, column: 44, scope: !2487, atomGroup: 17, atomRank: 2)
!2497 = !DILocation(line: 867, column: 33, scope: !2487, atomGroup: 17, atomRank: 1)
!2498 = !DILocation(line: 868, column: 42, scope: !2487)
!2499 = !DILocation(line: 868, column: 63, scope: !2487)
!2500 = !DILocation(line: 868, column: 48, scope: !2487)
!2501 = !DILocation(line: 868, column: 44, scope: !2487, atomGroup: 18, atomRank: 2)
!2502 = !DILocation(line: 868, column: 33, scope: !2487, atomGroup: 18, atomRank: 1)
!2503 = !DILocation(line: 869, column: 33, scope: !2487, atomGroup: 19, atomRank: 1)
!2504 = !DILocation(line: 870, column: 57, scope: !2487)
!2505 = !DILocation(line: 870, column: 77, scope: !2487)
!2506 = !DILocation(line: 870, column: 64, scope: !2487)
!2507 = !DILocation(line: 870, column: 52, scope: !2487, atomGroup: 20, atomRank: 2)
!2508 = !DILocation(line: 870, column: 34, scope: !2487, atomGroup: 20, atomRank: 1)
!2509 = !DILocation(line: 871, column: 57, scope: !2487)
!2510 = !DILocation(line: 871, column: 77, scope: !2487)
!2511 = !DILocation(line: 871, column: 64, scope: !2487)
!2512 = !DILocation(line: 871, column: 52, scope: !2487, atomGroup: 21, atomRank: 2)
!2513 = !DILocation(line: 871, column: 34, scope: !2487, atomGroup: 21, atomRank: 1)
!2514 = !DILocation(line: 872, column: 57, scope: !2487)
!2515 = !DILocation(line: 872, column: 77, scope: !2487)
!2516 = !DILocation(line: 872, column: 64, scope: !2487)
!2517 = !DILocation(line: 872, column: 52, scope: !2487, atomGroup: 22, atomRank: 2)
!2518 = !DILocation(line: 872, column: 34, scope: !2487, atomGroup: 22, atomRank: 1)
!2519 = !DILocation(line: 874, column: 13, scope: !2487)
!2520 = !DILocation(line: 876, column: 19, scope: !2521)
!2521 = distinct !DILexicalBlock(scope: !2462, file: !213, line: 876, column: 13)
!2522 = !DILocation(line: 876, column: 25, scope: !2521)
!2523 = !DILocation(line: 876, column: 25, scope: !2521, atomGroup: 24, atomRank: 2)
!2524 = !DILocation(line: 855, column: 29, scope: !2463, atomGroup: 26, atomRank: 2)
!2525 = !DILocation(line: 876, column: 25, scope: !2521, atomGroup: 24, atomRank: 1)
!2526 = distinct !{!2526, !2527, !2528}
!2527 = !DILocation(line: 855, column: 5, scope: !2432)
!2528 = !DILocation(line: 879, column: 5, scope: !2432)
!2529 = !DILocation(line: 880, column: 14, scope: !2530, atomGroup: 28, atomRank: 2)
!2530 = distinct !DILexicalBlock(scope: !2432, file: !213, line: 880, column: 9)
!2531 = !DILocation(line: 880, column: 14, scope: !2530, atomGroup: 28, atomRank: 1)
!2532 = !DILocation(line: 881, column: 23, scope: !2533, atomGroup: 29, atomRank: 2)
!2533 = distinct !DILexicalBlock(scope: !2530, file: !213, line: 880, column: 20)
!2534 = !DILocation(line: 881, column: 16, scope: !2533)
!2535 = !DILocation(line: 881, column: 21, scope: !2533, atomGroup: 29, atomRank: 1)
!2536 = !DILocation(line: 882, column: 9, scope: !2533, atomGroup: 30, atomRank: 1)
!2537 = !DILocation(line: 885, column: 1, scope: !2432)
!2538 = !DILocation(line: 885, column: 1, scope: !2432, atomGroup: 32, atomRank: 1)
!2539 = !DISubprogram(name: "ColSphere_SweepSphere", scope: !213, file: !213, line: 146, type: !1396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2540 = !DISubprogram(name: "ColSphere_TestSphere", scope: !213, file: !213, line: 145, type: !2541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2541 = !DISubroutineType(types: !2542)
!2542 = !{!18, !1398, !251}
!2543 = !DISubprogram(name: "Vec4_Copy", scope: !213, file: !213, line: 42, type: !1069, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2544 = !DISubprogram(name: "Vec3_Dist", scope: !213, file: !213, line: 59, type: !2545, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2545 = !DISubroutineType(types: !2546)
!2546 = !{!10, !251, !563}
!2547 = distinct !DISubprogram(name: "EftDet_CapsuleVsFighter", scope: !213, file: !213, line: 888, type: !79, scopeLine: 888, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2548, keyInstructions: true)
!2548 = !{!2549, !2550, !2551, !2552, !2553, !2554, !2555, !2556, !2557}
!2549 = !DILocalVariable(name: "obj", arg: 1, scope: !2547, file: !213, line: 888, type: !81)
!2550 = !DILocalVariable(name: "shape", arg: 2, scope: !2547, file: !213, line: 888, type: !20)
!2551 = !DILocalVariable(name: "sphere", scope: !2547, file: !213, line: 889, type: !180)
!2552 = !DILocalVariable(name: "t", scope: !2547, file: !213, line: 890, type: !10)
!2553 = !DILocalVariable(name: "body", scope: !2547, file: !213, line: 891, type: !1412)
!2554 = !DILocalVariable(name: "hits", scope: !2547, file: !213, line: 892, type: !18)
!2555 = !DILocalVariable(name: "best", scope: !2547, file: !213, line: 893, type: !10)
!2556 = !DILocalVariable(name: "a", scope: !2547, file: !213, line: 894, type: !194)
!2557 = !DILocalVariable(name: "part", scope: !2547, file: !213, line: 895, type: !116)
!2558 = distinct !DIAssignID()
!2559 = !DILocation(line: 0, scope: !2547)
!2560 = distinct !DIAssignID()
!2561 = !DILocation(line: 889, column: 5, scope: !2547)
!2562 = !DILocation(line: 890, column: 5, scope: !2547)
!2563 = !DILocation(line: 894, column: 47, scope: !2547)
!2564 = !DILocation(line: 894, column: 47, scope: !2547, atomGroup: 4, atomRank: 2)
!2565 = !DILocation(line: 897, column: 34, scope: !2566)
!2566 = distinct !DILexicalBlock(scope: !2547, file: !213, line: 897, column: 9)
!2567 = !DILocation(line: 897, column: 48, scope: !2566)
!2568 = !DILocation(line: 897, column: 10, scope: !2566)
!2569 = !DILocation(line: 897, column: 10, scope: !2566, atomGroup: 5, atomRank: 2)
!2570 = !DILocation(line: 897, column: 9, scope: !2566, atomGroup: 5, atomRank: 1)
!2571 = !DILocation(line: 891, column: 63, scope: !2547, atomGroup: 1, atomRank: 3)
!2572 = !DILocation(line: 891, column: 57, scope: !2547, atomGroup: 1, atomRank: 2)
!2573 = !DILocation(line: 900, column: 28, scope: !2547)
!2574 = !DILocation(line: 900, column: 34, scope: !2547)
!2575 = !DILocation(line: 900, column: 5, scope: !2547)
!2576 = !DILocation(line: 901, column: 17, scope: !2547, atomGroup: 7, atomRank: 2)
!2577 = !DILocation(line: 901, column: 10, scope: !2547)
!2578 = !DILocation(line: 892, column: 9, scope: !2547, atomGroup: 2, atomRank: 1)
!2579 = !DILocation(line: 893, column: 9, scope: !2547, atomGroup: 3, atomRank: 1)
!2580 = !DILocation(line: 901, scope: !2547, atomGroup: 7, atomRank: 1)
!2581 = !DILocation(line: 902, column: 50, scope: !2582)
!2582 = distinct !DILexicalBlock(scope: !2583, file: !213, line: 902, column: 13)
!2583 = distinct !DILexicalBlock(scope: !2584, file: !213, line: 901, column: 33)
!2584 = distinct !DILexicalBlock(scope: !2547, file: !213, line: 901, column: 5)
!2585 = !DILocation(line: 902, column: 44, scope: !2582)
!2586 = !DILocation(line: 902, column: 13, scope: !2582)
!2587 = !DILocation(line: 902, column: 13, scope: !2582, atomGroup: 8, atomRank: 2)
!2588 = !DILocation(line: 902, column: 13, scope: !2582, atomGroup: 8, atomRank: 1)
!2589 = !DILocation(line: 903, column: 17, scope: !2590)
!2590 = distinct !DILexicalBlock(scope: !2591, file: !213, line: 903, column: 17)
!2591 = distinct !DILexicalBlock(scope: !2582, file: !213, line: 902, column: 88)
!2592 = !DILocation(line: 903, column: 19, scope: !2590, atomGroup: 9, atomRank: 2)
!2593 = !DILocation(line: 903, column: 36, scope: !2590, atomGroup: 9, atomRank: 1)
!2594 = !DILocation(line: 904, column: 21, scope: !2595)
!2595 = distinct !DILexicalBlock(scope: !2596, file: !213, line: 904, column: 21)
!2596 = distinct !DILexicalBlock(scope: !2590, file: !213, line: 903, column: 59)
!2597 = !DILocation(line: 904, column: 21, scope: !2595, atomGroup: 11, atomRank: 2)
!2598 = !DILocation(line: 904, column: 21, scope: !2595, atomGroup: 11, atomRank: 1)
!2599 = !DILocation(line: 905, column: 25, scope: !2600, atomGroup: 12, atomRank: 2)
!2600 = distinct !DILexicalBlock(scope: !2595, file: !213, line: 904, column: 63)
!2601 = !DILocation(line: 906, column: 21, scope: !2600)
!2602 = !DILocation(line: 907, column: 21, scope: !2600)
!2603 = !DILocation(line: 908, column: 21, scope: !2600, atomGroup: 13, atomRank: 1)
!2604 = !DILocation(line: 910, column: 26, scope: !2605, atomGroup: 14, atomRank: 2)
!2605 = distinct !DILexicalBlock(scope: !2590, file: !213, line: 910, column: 24)
!2606 = !DILocation(line: 910, column: 26, scope: !2605, atomGroup: 14, atomRank: 1)
!2607 = !DILocation(line: 911, column: 21, scope: !2608, atomGroup: 15, atomRank: 2)
!2608 = distinct !DILexicalBlock(scope: !2605, file: !213, line: 910, column: 34)
!2609 = !DILocation(line: 912, column: 46, scope: !2608)
!2610 = !DILocation(line: 912, column: 67, scope: !2608)
!2611 = !DILocation(line: 912, column: 52, scope: !2608)
!2612 = !DILocation(line: 912, column: 48, scope: !2608, atomGroup: 16, atomRank: 2)
!2613 = !DILocation(line: 912, column: 33, scope: !2608, atomGroup: 16, atomRank: 1)
!2614 = !DILocation(line: 913, column: 46, scope: !2608)
!2615 = !DILocation(line: 913, column: 67, scope: !2608)
!2616 = !DILocation(line: 913, column: 52, scope: !2608)
!2617 = !DILocation(line: 913, column: 48, scope: !2608, atomGroup: 17, atomRank: 2)
!2618 = !DILocation(line: 913, column: 33, scope: !2608, atomGroup: 17, atomRank: 1)
!2619 = !DILocation(line: 914, column: 46, scope: !2608)
!2620 = !DILocation(line: 914, column: 67, scope: !2608)
!2621 = !DILocation(line: 914, column: 52, scope: !2608)
!2622 = !DILocation(line: 914, column: 48, scope: !2608, atomGroup: 18, atomRank: 2)
!2623 = !DILocation(line: 914, column: 33, scope: !2608, atomGroup: 18, atomRank: 1)
!2624 = !DILocation(line: 915, column: 33, scope: !2608, atomGroup: 19, atomRank: 1)
!2625 = !DILocation(line: 916, column: 61, scope: !2608)
!2626 = !DILocation(line: 916, column: 81, scope: !2608)
!2627 = !DILocation(line: 916, column: 68, scope: !2608)
!2628 = !DILocation(line: 916, column: 52, scope: !2608, atomGroup: 20, atomRank: 2)
!2629 = !DILocation(line: 916, column: 34, scope: !2608, atomGroup: 20, atomRank: 1)
!2630 = !DILocation(line: 917, column: 81, scope: !2608)
!2631 = !DILocation(line: 917, column: 68, scope: !2608)
!2632 = !DILocation(line: 917, column: 52, scope: !2608, atomGroup: 21, atomRank: 2)
!2633 = !DILocation(line: 917, column: 34, scope: !2608, atomGroup: 21, atomRank: 1)
!2634 = !DILocation(line: 918, column: 81, scope: !2608)
!2635 = !DILocation(line: 918, column: 68, scope: !2608)
!2636 = !DILocation(line: 918, column: 52, scope: !2608, atomGroup: 22, atomRank: 2)
!2637 = !DILocation(line: 918, column: 34, scope: !2608, atomGroup: 22, atomRank: 1)
!2638 = !DILocation(line: 919, column: 34, scope: !2608, atomGroup: 23, atomRank: 1)
!2639 = !DILocation(line: 921, column: 13, scope: !2608)
!2640 = !DILocation(line: 923, column: 19, scope: !2641)
!2641 = distinct !DILexicalBlock(scope: !2583, file: !213, line: 923, column: 13)
!2642 = !DILocation(line: 923, column: 25, scope: !2641)
!2643 = !DILocation(line: 923, column: 25, scope: !2641, atomGroup: 25, atomRank: 2)
!2644 = !DILocation(line: 901, column: 29, scope: !2584, atomGroup: 27, atomRank: 2)
!2645 = !DILocation(line: 923, column: 25, scope: !2641, atomGroup: 25, atomRank: 1)
!2646 = distinct !{!2646, !2647, !2648}
!2647 = !DILocation(line: 901, column: 5, scope: !2547)
!2648 = !DILocation(line: 926, column: 5, scope: !2547)
!2649 = !DILocation(line: 927, column: 14, scope: !2650, atomGroup: 29, atomRank: 2)
!2650 = distinct !DILexicalBlock(scope: !2547, file: !213, line: 927, column: 9)
!2651 = !DILocation(line: 927, column: 14, scope: !2650, atomGroup: 29, atomRank: 1)
!2652 = !DILocation(line: 928, column: 23, scope: !2653, atomGroup: 30, atomRank: 2)
!2653 = distinct !DILexicalBlock(scope: !2650, file: !213, line: 927, column: 20)
!2654 = !DILocation(line: 928, column: 16, scope: !2653)
!2655 = !DILocation(line: 928, column: 21, scope: !2653, atomGroup: 30, atomRank: 1)
!2656 = !DILocation(line: 929, column: 9, scope: !2653, atomGroup: 31, atomRank: 1)
!2657 = !DILocation(line: 932, column: 1, scope: !2547)
!2658 = !DILocation(line: 932, column: 1, scope: !2547, atomGroup: 33, atomRank: 1)
!2659 = !DISubprogram(name: "ColSphere_Set", scope: !213, file: !213, line: 151, type: !2660, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2660 = !DISubroutineType(types: !2661)
!2661 = !{null, !1398, !251, !10}
!2662 = distinct !DISubprogram(name: "EftDet_NoneVsFighter", scope: !213, file: !213, line: 935, type: !79, scopeLine: 935, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2663, keyInstructions: true)
!2663 = !{!2664, !2665}
!2664 = !DILocalVariable(name: "obj", arg: 1, scope: !2662, file: !213, line: 935, type: !81)
!2665 = !DILocalVariable(name: "shape", arg: 2, scope: !2662, file: !213, line: 935, type: !20)
!2666 = !DILocation(line: 0, scope: !2662)
!2667 = !DILocation(line: 936, column: 5, scope: !2662, atomGroup: 1, atomRank: 1)
!2668 = distinct !DISubprogram(name: "EftDet_HitFighter", scope: !213, file: !213, line: 940, type: !2669, scopeLine: 940, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2671, keyInstructions: true)
!2669 = !DISubroutineType(types: !2670)
!2670 = !{null, !2193, !18, !18}
!2671 = !{!2672, !2673, !2674}
!2672 = !DILocalVariable(name: "rec", arg: 1, scope: !2668, file: !213, line: 940, type: !2193)
!2673 = !DILocalVariable(name: "target", arg: 2, scope: !2668, file: !213, line: 940, type: !18)
!2674 = !DILocalVariable(name: "idx", arg: 3, scope: !2668, file: !213, line: 940, type: !18)
!2675 = !DILocation(line: 0, scope: !2668)
!2676 = !DILocation(line: 941, column: 9, scope: !2677)
!2677 = distinct !DILexicalBlock(scope: !2668, file: !213, line: 941, column: 9)
!2678 = !DILocation(line: 941, column: 9, scope: !2677, atomGroup: 1, atomRank: 2)
!2679 = !DILocation(line: 941, column: 9, scope: !2677, atomGroup: 1, atomRank: 1)
!2680 = !DILocation(line: 942, column: 13, scope: !2681)
!2681 = distinct !DILexicalBlock(scope: !2682, file: !213, line: 942, column: 13)
!2682 = distinct !DILexicalBlock(scope: !2677, file: !213, line: 941, column: 40)
!2683 = !DILocation(line: 942, column: 13, scope: !2681, atomGroup: 2, atomRank: 2)
!2684 = !DILocation(line: 942, column: 13, scope: !2681, atomGroup: 2, atomRank: 1)
!2685 = !DILocation(line: 943, column: 52, scope: !2686)
!2686 = distinct !DILexicalBlock(scope: !2681, file: !213, line: 942, column: 38)
!2687 = !DILocation(line: 943, column: 14, scope: !2686)
!2688 = !DILocation(line: 944, column: 9, scope: !2686)
!2689 = !DILocation(line: 945, column: 16, scope: !2690)
!2690 = distinct !DILexicalBlock(scope: !2677, file: !213, line: 945, column: 16)
!2691 = !DILocation(line: 945, column: 16, scope: !2690, atomGroup: 3, atomRank: 2)
!2692 = !DILocation(line: 945, column: 16, scope: !2690, atomGroup: 3, atomRank: 1)
!2693 = !DILocation(line: 946, column: 13, scope: !2694)
!2694 = distinct !DILexicalBlock(scope: !2695, file: !213, line: 946, column: 13)
!2695 = distinct !DILexicalBlock(scope: !2690, file: !213, line: 945, column: 42)
!2696 = !DILocation(line: 946, column: 13, scope: !2694, atomGroup: 4, atomRank: 2)
!2697 = !DILocation(line: 946, column: 13, scope: !2694, atomGroup: 4, atomRank: 1)
!2698 = !DILocation(line: 947, column: 52, scope: !2699)
!2699 = distinct !DILexicalBlock(scope: !2694, file: !213, line: 946, column: 38)
!2700 = !DILocation(line: 947, column: 14, scope: !2699)
!2701 = !DILocation(line: 948, column: 9, scope: !2699)
!2702 = !DILocation(line: 950, column: 1, scope: !2668, atomGroup: 5, atomRank: 1)
!2703 = !DISubprogram(name: "BtlColl_TryGuard", scope: !213, file: !213, line: 121, type: !2704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2704 = !DISubroutineType(types: !2705)
!2705 = !{!18, !18, !2193}
!2706 = !DISubprogram(name: "EftHit_RearmImpact", scope: !213, file: !213, line: 102, type: !2707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2707 = !DISubroutineType(types: !2708)
!2708 = !{!18, !2193}
!2709 = !DISubprogram(name: "EftHit_SetTaskFlag", scope: !213, file: !213, line: 95, type: !2710, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2710 = !DISubroutineType(types: !2711)
!2711 = !{null, !13, !18, !36}
!2712 = !DISubprogram(name: "BtlColl_Hit", scope: !213, file: !213, line: 122, type: !2704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2713 = distinct !DISubprogram(name: "EftDet_HitFighterMulti", scope: !213, file: !213, line: 957, type: !2714, scopeLine: 957, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2716, keyInstructions: true)
!2714 = !DISubroutineType(types: !2715)
!2715 = !{!18, !2193, !18, !18}
!2716 = !{!2717, !2718, !2719, !2720, !2721, !2722, !2723}
!2717 = !DILocalVariable(name: "rec", arg: 1, scope: !2713, file: !213, line: 957, type: !2193)
!2718 = !DILocalVariable(name: "target", arg: 2, scope: !2713, file: !213, line: 957, type: !18)
!2719 = !DILocalVariable(name: "idx", arg: 3, scope: !2713, file: !213, line: 957, type: !18)
!2720 = !DILocalVariable(name: "interval", scope: !2713, file: !213, line: 958, type: !18)
!2721 = !DILocalVariable(name: "maxHits", scope: !2713, file: !213, line: 959, type: !18)
!2722 = !DILocalVariable(name: "frames", scope: !2713, file: !213, line: 960, type: !18)
!2723 = !DILocalVariable(name: "hits", scope: !2713, file: !213, line: 961, type: !18)
!2724 = !DILocation(line: 0, scope: !2713)
!2725 = !DILocation(line: 963, column: 5, scope: !2713)
!2726 = !DILocation(line: 964, column: 16, scope: !2713, atomGroup: 1, atomRank: 2)
!2727 = !DILocation(line: 965, column: 15, scope: !2713, atomGroup: 2, atomRank: 2)
!2728 = !DILocation(line: 966, column: 14, scope: !2713, atomGroup: 3, atomRank: 2)
!2729 = !DILocation(line: 967, column: 12, scope: !2713, atomGroup: 4, atomRank: 2)
!2730 = !DILocation(line: 968, column: 17, scope: !2731, atomGroup: 5, atomRank: 2)
!2731 = distinct !DILexicalBlock(scope: !2713, file: !213, line: 968, column: 9)
!2732 = !DILocation(line: 968, column: 17, scope: !2731, atomGroup: 5, atomRank: 1)
!2733 = !DILocation(line: 969, column: 55, scope: !2734)
!2734 = distinct !DILexicalBlock(scope: !2731, file: !213, line: 968, column: 25)
!2735 = !DILocation(line: 969, column: 17, scope: !2734)
!2736 = !DILocation(line: 969, column: 17, scope: !2734, atomGroup: 6, atomRank: 1)
!2737 = !DILocation(line: 969, column: 9, scope: !2734, atomGroup: 6, atomRank: 1)
!2738 = !DILocation(line: 971, column: 14, scope: !2739, atomGroup: 7, atomRank: 2)
!2739 = distinct !DILexicalBlock(scope: !2713, file: !213, line: 971, column: 9)
!2740 = !DILocation(line: 971, column: 18, scope: !2739, atomGroup: 7, atomRank: 1)
!2741 = !DILocation(line: 972, column: 14, scope: !2742)
!2742 = distinct !DILexicalBlock(scope: !2743, file: !213, line: 972, column: 13)
!2743 = distinct !DILexicalBlock(scope: !2739, file: !213, line: 971, column: 40)
!2744 = !DILocation(line: 972, column: 14, scope: !2742, atomGroup: 9, atomRank: 2)
!2745 = !DILocation(line: 972, column: 13, scope: !2742, atomGroup: 9, atomRank: 1)
!2746 = !DILocation(line: 973, column: 57, scope: !2747)
!2747 = distinct !DILexicalBlock(scope: !2742, file: !213, line: 972, column: 40)
!2748 = !DILocation(line: 973, column: 14, scope: !2747)
!2749 = !DILocation(line: 974, column: 9, scope: !2747)
!2750 = !DILocation(line: 975, column: 16, scope: !2751)
!2751 = distinct !DILexicalBlock(scope: !2739, file: !213, line: 975, column: 16)
!2752 = !DILocation(line: 975, column: 16, scope: !2751, atomGroup: 10, atomRank: 2)
!2753 = !DILocation(line: 975, column: 16, scope: !2751, atomGroup: 10, atomRank: 1)
!2754 = !DILocation(line: 976, column: 9, scope: !2755)
!2755 = distinct !DILexicalBlock(scope: !2751, file: !213, line: 975, column: 47)
!2756 = !DILocation(line: 977, column: 9, scope: !2755)
!2757 = !DILocation(line: 978, column: 14, scope: !2758)
!2758 = distinct !DILexicalBlock(scope: !2755, file: !213, line: 978, column: 13)
!2759 = !DILocation(line: 978, column: 14, scope: !2758, atomGroup: 11, atomRank: 2)
!2760 = !DILocation(line: 978, column: 13, scope: !2758, atomGroup: 11, atomRank: 1)
!2761 = !DILocation(line: 979, column: 57, scope: !2762)
!2762 = distinct !DILexicalBlock(scope: !2758, file: !213, line: 978, column: 40)
!2763 = !DILocation(line: 979, column: 14, scope: !2762)
!2764 = !DILocation(line: 980, column: 9, scope: !2762)
!2765 = !DILocation(line: 981, column: 13, scope: !2766)
!2766 = distinct !DILexicalBlock(scope: !2755, file: !213, line: 981, column: 13)
!2767 = !DILocation(line: 981, column: 13, scope: !2766, atomGroup: 12, atomRank: 2)
!2768 = !DILocation(line: 981, column: 13, scope: !2766, atomGroup: 12, atomRank: 1)
!2769 = !DILocation(line: 982, column: 52, scope: !2770)
!2770 = distinct !DILexicalBlock(scope: !2766, file: !213, line: 981, column: 38)
!2771 = !DILocation(line: 982, column: 14, scope: !2770)
!2772 = !DILocation(line: 983, column: 9, scope: !2770)
!2773 = !DILocation(line: 984, column: 16, scope: !2774)
!2774 = distinct !DILexicalBlock(scope: !2751, file: !213, line: 984, column: 16)
!2775 = !DILocation(line: 984, column: 16, scope: !2774, atomGroup: 13, atomRank: 2)
!2776 = !DILocation(line: 984, column: 16, scope: !2774, atomGroup: 13, atomRank: 1)
!2777 = !DILocation(line: 985, column: 9, scope: !2778)
!2778 = distinct !DILexicalBlock(scope: !2774, file: !213, line: 984, column: 42)
!2779 = !DILocation(line: 986, column: 9, scope: !2778)
!2780 = !DILocation(line: 987, column: 14, scope: !2781)
!2781 = distinct !DILexicalBlock(scope: !2778, file: !213, line: 987, column: 13)
!2782 = !DILocation(line: 987, column: 14, scope: !2781, atomGroup: 14, atomRank: 2)
!2783 = !DILocation(line: 987, column: 13, scope: !2781, atomGroup: 14, atomRank: 1)
!2784 = !DILocation(line: 988, column: 57, scope: !2785)
!2785 = distinct !DILexicalBlock(scope: !2781, file: !213, line: 987, column: 40)
!2786 = !DILocation(line: 988, column: 14, scope: !2785)
!2787 = !DILocation(line: 989, column: 9, scope: !2785)
!2788 = !DILocation(line: 990, column: 13, scope: !2789)
!2789 = distinct !DILexicalBlock(scope: !2778, file: !213, line: 990, column: 13)
!2790 = !DILocation(line: 990, column: 13, scope: !2789, atomGroup: 15, atomRank: 2)
!2791 = !DILocation(line: 990, column: 13, scope: !2789, atomGroup: 15, atomRank: 1)
!2792 = !DILocation(line: 991, column: 52, scope: !2793)
!2793 = distinct !DILexicalBlock(scope: !2789, file: !213, line: 990, column: 38)
!2794 = !DILocation(line: 991, column: 14, scope: !2793)
!2795 = !DILocation(line: 992, column: 9, scope: !2793)
!2796 = !DILocation(line: 994, column: 1, scope: !2713, atomGroup: 16, atomRank: 1)
!2797 = !DISubprogram(name: "EftHit_IncCountA", scope: !213, file: !213, line: 109, type: !2798, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2798 = !DISubroutineType(types: !2799)
!2799 = !{null, !2193}
!2800 = !DISubprogram(name: "EftHit_GetDefUnkB", scope: !213, file: !213, line: 108, type: !2707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2801 = !DISubprogram(name: "EftHit_GetMaxHits", scope: !213, file: !213, line: 107, type: !2707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2802 = !DISubprogram(name: "EftHit_GetCountA", scope: !213, file: !213, line: 111, type: !2707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2803 = !DISubprogram(name: "EftHit_GetHitCount", scope: !213, file: !213, line: 106, type: !2707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2804 = !DISubprogram(name: "EftHit_HasDefFlag20", scope: !213, file: !213, line: 112, type: !2707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2805 = !DISubprogram(name: "EftHit_IncHitCount", scope: !213, file: !213, line: 105, type: !2798, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2806 = !DISubprogram(name: "EftHit_SetCountA", scope: !213, file: !213, line: 110, type: !2807, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2807 = !DISubroutineType(types: !2808)
!2808 = !{null, !2193, !18}
!2809 = !DISubprogram(name: "Port_StoryShotReport", scope: !213, file: !213, line: 1097, type: !2810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2810 = !DISubroutineType(types: !2811)
!2811 = !{null, !18, !10, !10, !10}
!2812 = !DISubprogram(name: "Port_StorySpiritBallPass", scope: !213, file: !213, line: 1101, type: !1447, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2813 = !DISubprogram(name: "EftHit_CanHit", scope: !213, file: !213, line: 100, type: !2814, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2814 = !DISubroutineType(types: !2815)
!2815 = !{!18, !2193, !18}
!2816 = !DISubprogram(name: "Port_IsEnemy", scope: !213, file: !213, line: 1123, type: !1308, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2817 = !DISubprogram(name: "EftHit_MarkLastHit", scope: !213, file: !213, line: 113, type: !2798, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2818 = !DISubprogram(name: "Port_TargetHit", scope: !213, file: !213, line: 1164, type: !315, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2819 = !DISubprogram(name: "BtlColl_TryDodge", scope: !213, file: !213, line: 117, type: !2704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2820 = !DISubprogram(name: "Port_BigBeamTry", scope: !213, file: !213, line: 1175, type: !2821, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2821 = !DISubroutineType(types: !2822)
!2822 = !{!19, !251, !19, !251, !2823}
!2823 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2824, size: 64)
!2824 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!2825 = !DISubprogram(name: "BtlColl_TryDeflect", scope: !213, file: !213, line: 118, type: !2704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2826 = !DISubprogram(name: "BtlColl_TryReflect", scope: !213, file: !213, line: 119, type: !2704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2827 = !DISubprogram(name: "BtlColl_TryAbsorb", scope: !213, file: !213, line: 120, type: !2704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2828 = !DISubprogram(name: "EftHit_IsMultiHit", scope: !213, file: !213, line: 104, type: !2707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2829 = distinct !DISubprogram(name: "EftDet_SpheresVsSpheres", scope: !213, file: !213, line: 1197, type: !2830, scopeLine: 1197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2832, keyInstructions: true)
!2830 = !DISubroutineType(types: !2831)
!2831 = !{!18, !20, !20}
!2832 = !{!2833, !2834, !2835, !2836, !2837, !2838}
!2833 = !DILocalVariable(name: "a", arg: 1, scope: !2829, file: !213, line: 1197, type: !20)
!2834 = !DILocalVariable(name: "b", arg: 2, scope: !2829, file: !213, line: 1197, type: !20)
!2835 = !DILocalVariable(name: "nrm", scope: !2829, file: !213, line: 1198, type: !36)
!2836 = !DILocalVariable(name: "t", scope: !2829, file: !213, line: 1199, type: !10)
!2837 = !DILocalVariable(name: "sa", scope: !2829, file: !213, line: 1200, type: !193)
!2838 = !DILocalVariable(name: "sb", scope: !2829, file: !213, line: 1201, type: !193)
!2839 = distinct !DIAssignID()
!2840 = !DILocation(line: 0, scope: !2829)
!2841 = distinct !DIAssignID()
!2842 = !DILocation(line: 1198, column: 5, scope: !2829)
!2843 = !DILocation(line: 1199, column: 5, scope: !2829)
!2844 = !DILocation(line: 1200, column: 43, scope: !2829)
!2845 = !DILocation(line: 1200, column: 43, scope: !2829, atomGroup: 1, atomRank: 2)
!2846 = !DILocation(line: 1201, column: 43, scope: !2829)
!2847 = !DILocation(line: 1201, column: 43, scope: !2829, atomGroup: 2, atomRank: 2)
!2848 = !DILocation(line: 1203, column: 30, scope: !2849)
!2849 = distinct !DILexicalBlock(scope: !2829, file: !213, line: 1203, column: 9)
!2850 = !DILocation(line: 1203, column: 42, scope: !2849)
!2851 = !DILocation(line: 1203, column: 10, scope: !2849)
!2852 = !DILocation(line: 1203, column: 10, scope: !2849, atomGroup: 3, atomRank: 2)
!2853 = !DILocation(line: 1203, column: 9, scope: !2849, atomGroup: 3, atomRank: 1)
!2854 = !DILocation(line: 1206, column: 31, scope: !2855)
!2855 = distinct !DILexicalBlock(scope: !2829, file: !213, line: 1206, column: 9)
!2856 = !DILocation(line: 1206, column: 35, scope: !2855)
!2857 = !DILocation(line: 1206, column: 43, scope: !2855)
!2858 = !DILocation(line: 1206, column: 54, scope: !2855)
!2859 = !DILocation(line: 1206, column: 9, scope: !2855)
!2860 = !DILocation(line: 1206, column: 9, scope: !2855, atomGroup: 5, atomRank: 2)
!2861 = !DILocation(line: 1206, column: 9, scope: !2855, atomGroup: 5, atomRank: 1)
!2862 = !DILocation(line: 1207, column: 13, scope: !2863)
!2863 = distinct !DILexicalBlock(scope: !2864, file: !213, line: 1207, column: 13)
!2864 = distinct !DILexicalBlock(scope: !2855, file: !213, line: 1206, column: 66)
!2865 = !DILocation(line: 1207, column: 15, scope: !2863, atomGroup: 6, atomRank: 2)
!2866 = !DILocation(line: 1207, column: 32, scope: !2863, atomGroup: 6, atomRank: 1)
!2867 = !DILocation(line: 1208, column: 54, scope: !2868)
!2868 = distinct !DILexicalBlock(scope: !2869, file: !213, line: 1208, column: 17)
!2869 = distinct !DILexicalBlock(scope: !2863, file: !213, line: 1207, column: 55)
!2870 = !DILocation(line: 1208, column: 66, scope: !2868)
!2871 = !DILocation(line: 1208, column: 17, scope: !2868)
!2872 = !DILocation(line: 1208, column: 17, scope: !2868, atomGroup: 8, atomRank: 2)
!2873 = !DILocation(line: 1208, column: 17, scope: !2868, atomGroup: 8, atomRank: 1)
!2874 = !DILocation(line: 1209, column: 42, scope: !2875)
!2875 = distinct !DILexicalBlock(scope: !2868, file: !213, line: 1208, column: 81)
!2876 = !DILocation(line: 1209, column: 50, scope: !2875)
!2877 = !DILocation(line: 1209, column: 58, scope: !2875)
!2878 = !DILocation(line: 1209, column: 52, scope: !2875)
!2879 = !DILocation(line: 1209, column: 44, scope: !2875, atomGroup: 9, atomRank: 2)
!2880 = !DILocation(line: 1209, column: 20, scope: !2875)
!2881 = !DILocation(line: 1209, column: 30, scope: !2875, atomGroup: 9, atomRank: 1)
!2882 = !DILocation(line: 1210, column: 42, scope: !2875)
!2883 = !DILocation(line: 1210, column: 50, scope: !2875)
!2884 = !DILocation(line: 1210, column: 58, scope: !2875)
!2885 = !DILocation(line: 1210, column: 52, scope: !2875)
!2886 = !DILocation(line: 1210, column: 44, scope: !2875, atomGroup: 10, atomRank: 2)
!2887 = !DILocation(line: 1210, column: 28, scope: !2875)
!2888 = !DILocation(line: 1210, column: 30, scope: !2875, atomGroup: 10, atomRank: 1)
!2889 = !DILocation(line: 1211, column: 42, scope: !2875)
!2890 = !DILocation(line: 1211, column: 50, scope: !2875)
!2891 = !DILocation(line: 1211, column: 58, scope: !2875)
!2892 = !DILocation(line: 1211, column: 52, scope: !2875)
!2893 = !DILocation(line: 1211, column: 44, scope: !2875, atomGroup: 11, atomRank: 2)
!2894 = !DILocation(line: 1211, column: 28, scope: !2875)
!2895 = !DILocation(line: 1211, column: 30, scope: !2875, atomGroup: 11, atomRank: 1)
!2896 = !DILocation(line: 1212, column: 28, scope: !2875)
!2897 = !DILocation(line: 1212, column: 30, scope: !2875, atomGroup: 12, atomRank: 1)
!2898 = !DILocation(line: 1213, column: 31, scope: !2875)
!2899 = !DILocation(line: 1213, column: 17, scope: !2875)
!2900 = !DILocation(line: 1214, column: 17, scope: !2875, atomGroup: 13, atomRank: 1)
!2901 = !DILocation(line: 1217, column: 35, scope: !2902)
!2902 = distinct !DILexicalBlock(scope: !2863, file: !213, line: 1216, column: 16)
!2903 = !DILocation(line: 1217, column: 52, scope: !2902)
!2904 = !DILocation(line: 1217, column: 41, scope: !2902)
!2905 = !DILocation(line: 1217, column: 37, scope: !2902, atomGroup: 14, atomRank: 2)
!2906 = !DILocation(line: 1217, column: 16, scope: !2902)
!2907 = !DILocation(line: 1217, column: 25, scope: !2902, atomGroup: 14, atomRank: 1)
!2908 = !DILocation(line: 1218, column: 35, scope: !2902)
!2909 = !DILocation(line: 1218, column: 52, scope: !2902)
!2910 = !DILocation(line: 1218, column: 41, scope: !2902)
!2911 = !DILocation(line: 1218, column: 37, scope: !2902, atomGroup: 15, atomRank: 2)
!2912 = !DILocation(line: 1218, column: 23, scope: !2902)
!2913 = !DILocation(line: 1218, column: 25, scope: !2902, atomGroup: 15, atomRank: 1)
!2914 = !DILocation(line: 1219, column: 35, scope: !2902)
!2915 = !DILocation(line: 1219, column: 52, scope: !2902)
!2916 = !DILocation(line: 1219, column: 41, scope: !2902)
!2917 = !DILocation(line: 1219, column: 37, scope: !2902, atomGroup: 16, atomRank: 2)
!2918 = !DILocation(line: 1219, column: 23, scope: !2902)
!2919 = !DILocation(line: 1219, column: 25, scope: !2902, atomGroup: 16, atomRank: 1)
!2920 = !DILocation(line: 1220, column: 23, scope: !2902)
!2921 = !DILocation(line: 1220, column: 25, scope: !2902, atomGroup: 17, atomRank: 1)
!2922 = !DILocation(line: 1221, column: 46, scope: !2902)
!2923 = !DILocation(line: 1221, column: 58, scope: !2902)
!2924 = !DILocation(line: 1221, column: 62, scope: !2902)
!2925 = !DILocation(line: 1221, column: 53, scope: !2902)
!2926 = !DILocation(line: 1221, column: 40, scope: !2902, atomGroup: 18, atomRank: 2)
!2927 = !DILocation(line: 1221, column: 16, scope: !2902)
!2928 = !DILocation(line: 1221, column: 26, scope: !2902, atomGroup: 18, atomRank: 1)
!2929 = !DILocation(line: 1222, column: 46, scope: !2902)
!2930 = !DILocation(line: 1222, column: 62, scope: !2902)
!2931 = !DILocation(line: 1222, column: 53, scope: !2902)
!2932 = !DILocation(line: 1222, column: 40, scope: !2902, atomGroup: 19, atomRank: 2)
!2933 = !DILocation(line: 1222, column: 24, scope: !2902)
!2934 = !DILocation(line: 1222, column: 26, scope: !2902, atomGroup: 19, atomRank: 1)
!2935 = !DILocation(line: 1223, column: 46, scope: !2902)
!2936 = !DILocation(line: 1223, column: 62, scope: !2902)
!2937 = !DILocation(line: 1223, column: 53, scope: !2902)
!2938 = !DILocation(line: 1223, column: 40, scope: !2902, atomGroup: 20, atomRank: 2)
!2939 = !DILocation(line: 1223, column: 24, scope: !2902)
!2940 = !DILocation(line: 1223, column: 26, scope: !2902, atomGroup: 20, atomRank: 1)
!2941 = !DILocation(line: 1224, column: 24, scope: !2902)
!2942 = !DILocation(line: 1224, column: 26, scope: !2902, atomGroup: 21, atomRank: 1)
!2943 = !DILocation(line: 1225, column: 35, scope: !2902)
!2944 = !DILocation(line: 1225, column: 52, scope: !2902)
!2945 = !DILocation(line: 1225, column: 41, scope: !2902)
!2946 = !DILocation(line: 1225, column: 37, scope: !2902, atomGroup: 22, atomRank: 2)
!2947 = !DILocation(line: 1225, column: 16, scope: !2902)
!2948 = !DILocation(line: 1225, column: 25, scope: !2902, atomGroup: 22, atomRank: 1)
!2949 = !DILocation(line: 1226, column: 35, scope: !2902)
!2950 = !DILocation(line: 1226, column: 52, scope: !2902)
!2951 = !DILocation(line: 1226, column: 41, scope: !2902)
!2952 = !DILocation(line: 1226, column: 37, scope: !2902, atomGroup: 23, atomRank: 2)
!2953 = !DILocation(line: 1226, column: 23, scope: !2902)
!2954 = !DILocation(line: 1226, column: 25, scope: !2902, atomGroup: 23, atomRank: 1)
!2955 = !DILocation(line: 1227, column: 35, scope: !2902)
!2956 = !DILocation(line: 1227, column: 52, scope: !2902)
!2957 = !DILocation(line: 1227, column: 41, scope: !2902)
!2958 = !DILocation(line: 1227, column: 37, scope: !2902, atomGroup: 24, atomRank: 2)
!2959 = !DILocation(line: 1227, column: 23, scope: !2902)
!2960 = !DILocation(line: 1227, column: 25, scope: !2902, atomGroup: 24, atomRank: 1)
!2961 = !DILocation(line: 1228, column: 23, scope: !2902)
!2962 = !DILocation(line: 1228, column: 25, scope: !2902, atomGroup: 25, atomRank: 1)
!2963 = !DILocation(line: 1229, column: 46, scope: !2902)
!2964 = !DILocation(line: 1229, column: 58, scope: !2902)
!2965 = !DILocation(line: 1229, column: 62, scope: !2902)
!2966 = !DILocation(line: 1229, column: 53, scope: !2902)
!2967 = !DILocation(line: 1229, column: 40, scope: !2902, atomGroup: 26, atomRank: 2)
!2968 = !DILocation(line: 1229, column: 16, scope: !2902)
!2969 = !DILocation(line: 1229, column: 26, scope: !2902, atomGroup: 26, atomRank: 1)
!2970 = !DILocation(line: 1230, column: 46, scope: !2902)
!2971 = !DILocation(line: 1230, column: 62, scope: !2902)
!2972 = !DILocation(line: 1230, column: 53, scope: !2902)
!2973 = !DILocation(line: 1230, column: 40, scope: !2902, atomGroup: 27, atomRank: 2)
!2974 = !DILocation(line: 1230, column: 24, scope: !2902)
!2975 = !DILocation(line: 1230, column: 26, scope: !2902, atomGroup: 27, atomRank: 1)
!2976 = !DILocation(line: 1231, column: 46, scope: !2902)
!2977 = !DILocation(line: 1231, column: 62, scope: !2902)
!2978 = !DILocation(line: 1231, column: 53, scope: !2902)
!2979 = !DILocation(line: 1231, column: 40, scope: !2902, atomGroup: 28, atomRank: 2)
!2980 = !DILocation(line: 1231, column: 24, scope: !2902)
!2981 = !DILocation(line: 1231, column: 26, scope: !2902, atomGroup: 28, atomRank: 1)
!2982 = !DILocation(line: 1232, column: 24, scope: !2902)
!2983 = !DILocation(line: 1232, column: 26, scope: !2902, atomGroup: 29, atomRank: 1)
!2984 = !DILocation(line: 1233, column: 13, scope: !2902, atomGroup: 30, atomRank: 1)
!2985 = !DILocation(line: 1237, column: 1, scope: !2829)
!2986 = !DILocation(line: 1237, column: 1, scope: !2829, atomGroup: 32, atomRank: 1)
!2987 = !DISubprogram(name: "ColSphere_SeparateSphere", scope: !213, file: !213, line: 147, type: !2988, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2988 = !DISubroutineType(types: !2989)
!2989 = !{!18, !1398, !1398, !563, !563, !563}
!2990 = distinct !DISubprogram(name: "EftDet_CapsuleVsCapsule", scope: !213, file: !213, line: 1240, type: !2830, scopeLine: 1240, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2991, keyInstructions: true)
!2991 = !{!2992, !2993, !2994, !2995, !2996, !2997, !2998, !2999}
!2992 = !DILocalVariable(name: "a", arg: 1, scope: !2990, file: !213, line: 1240, type: !20)
!2993 = !DILocalVariable(name: "b", arg: 2, scope: !2990, file: !213, line: 1240, type: !20)
!2994 = !DILocalVariable(name: "sa", scope: !2990, file: !213, line: 1241, type: !180)
!2995 = !DILocalVariable(name: "sb", scope: !2990, file: !213, line: 1242, type: !180)
!2996 = !DILocalVariable(name: "nrm", scope: !2990, file: !213, line: 1243, type: !36)
!2997 = !DILocalVariable(name: "t", scope: !2990, file: !213, line: 1244, type: !10)
!2998 = !DILocalVariable(name: "ca", scope: !2990, file: !213, line: 1245, type: !194)
!2999 = !DILocalVariable(name: "cb", scope: !2990, file: !213, line: 1246, type: !194)
!3000 = distinct !DIAssignID()
!3001 = !DILocation(line: 0, scope: !2990)
!3002 = distinct !DIAssignID()
!3003 = distinct !DIAssignID()
!3004 = distinct !DIAssignID()
!3005 = !DILocation(line: 1241, column: 5, scope: !2990)
!3006 = !DILocation(line: 1242, column: 5, scope: !2990)
!3007 = !DILocation(line: 1243, column: 5, scope: !2990)
!3008 = !DILocation(line: 1244, column: 5, scope: !2990)
!3009 = !DILocation(line: 1245, column: 44, scope: !2990)
!3010 = !DILocation(line: 1245, column: 44, scope: !2990, atomGroup: 1, atomRank: 2)
!3011 = !DILocation(line: 1246, column: 44, scope: !2990)
!3012 = !DILocation(line: 1246, column: 44, scope: !2990, atomGroup: 2, atomRank: 2)
!3013 = !DILocation(line: 1248, column: 24, scope: !2990)
!3014 = !DILocation(line: 1248, column: 32, scope: !2990)
!3015 = !DILocation(line: 1248, column: 5, scope: !2990)
!3016 = !DILocation(line: 1249, column: 24, scope: !2990)
!3017 = !DILocation(line: 1249, column: 32, scope: !2990)
!3018 = !DILocation(line: 1249, column: 5, scope: !2990)
!3019 = !DILocation(line: 1250, column: 30, scope: !3020)
!3020 = distinct !DILexicalBlock(scope: !2990, file: !213, line: 1250, column: 9)
!3021 = !DILocation(line: 1250, column: 42, scope: !3020)
!3022 = !DILocation(line: 1250, column: 10, scope: !3020)
!3023 = !DILocation(line: 1250, column: 10, scope: !3020, atomGroup: 3, atomRank: 2)
!3024 = !DILocation(line: 1250, column: 9, scope: !3020, atomGroup: 3, atomRank: 1)
!3025 = !DILocation(line: 1253, column: 45, scope: !3026)
!3026 = distinct !DILexicalBlock(scope: !2990, file: !213, line: 1253, column: 9)
!3027 = !DILocation(line: 1253, column: 56, scope: !3026)
!3028 = !DILocation(line: 1253, column: 9, scope: !3026)
!3029 = !DILocation(line: 1253, column: 9, scope: !3026, atomGroup: 5, atomRank: 2)
!3030 = !DILocation(line: 1253, column: 9, scope: !3026, atomGroup: 5, atomRank: 1)
!3031 = !DILocation(line: 1254, column: 13, scope: !3032)
!3032 = distinct !DILexicalBlock(scope: !3033, file: !213, line: 1254, column: 13)
!3033 = distinct !DILexicalBlock(scope: !3026, file: !213, line: 1253, column: 68)
!3034 = !DILocation(line: 1254, column: 15, scope: !3032, atomGroup: 6, atomRank: 2)
!3035 = !DILocation(line: 1254, column: 32, scope: !3032, atomGroup: 6, atomRank: 1)
!3036 = !DILocation(line: 1255, column: 56, scope: !3037)
!3037 = distinct !DILexicalBlock(scope: !3038, file: !213, line: 1255, column: 17)
!3038 = distinct !DILexicalBlock(scope: !3032, file: !213, line: 1254, column: 55)
!3039 = !DILocation(line: 1255, column: 68, scope: !3037)
!3040 = !DILocation(line: 1255, column: 17, scope: !3037)
!3041 = !DILocation(line: 1255, column: 17, scope: !3037, atomGroup: 8, atomRank: 2)
!3042 = !DILocation(line: 1255, column: 17, scope: !3037, atomGroup: 8, atomRank: 1)
!3043 = !DILocation(line: 1256, column: 42, scope: !3044)
!3044 = distinct !DILexicalBlock(scope: !3037, file: !213, line: 1255, column: 83)
!3045 = !DILocation(line: 1256, column: 50, scope: !3044)
!3046 = !DILocation(line: 1256, column: 57, scope: !3044)
!3047 = !DILocation(line: 1256, column: 52, scope: !3044)
!3048 = !DILocation(line: 1256, column: 44, scope: !3044, atomGroup: 9, atomRank: 2)
!3049 = !DILocation(line: 1256, column: 20, scope: !3044)
!3050 = !DILocation(line: 1256, column: 30, scope: !3044, atomGroup: 9, atomRank: 1)
!3051 = !DILocation(line: 1257, column: 42, scope: !3044)
!3052 = !DILocation(line: 1257, column: 50, scope: !3044)
!3053 = !DILocation(line: 1257, column: 52, scope: !3044)
!3054 = !DILocation(line: 1257, column: 44, scope: !3044, atomGroup: 10, atomRank: 2)
!3055 = !DILocation(line: 1257, column: 28, scope: !3044)
!3056 = !DILocation(line: 1257, column: 30, scope: !3044, atomGroup: 10, atomRank: 1)
!3057 = !DILocation(line: 1258, column: 42, scope: !3044)
!3058 = !DILocation(line: 1258, column: 50, scope: !3044)
!3059 = !DILocation(line: 1258, column: 52, scope: !3044)
!3060 = !DILocation(line: 1258, column: 44, scope: !3044, atomGroup: 11, atomRank: 2)
!3061 = !DILocation(line: 1258, column: 28, scope: !3044)
!3062 = !DILocation(line: 1258, column: 30, scope: !3044, atomGroup: 11, atomRank: 1)
!3063 = !DILocation(line: 1259, column: 28, scope: !3044)
!3064 = !DILocation(line: 1259, column: 30, scope: !3044, atomGroup: 12, atomRank: 1)
!3065 = !DILocation(line: 1260, column: 31, scope: !3044)
!3066 = !DILocation(line: 1260, column: 17, scope: !3044)
!3067 = !DILocation(line: 1261, column: 17, scope: !3044, atomGroup: 13, atomRank: 1)
!3068 = !DILocation(line: 1264, column: 34, scope: !3069)
!3069 = distinct !DILexicalBlock(scope: !3032, file: !213, line: 1263, column: 16)
!3070 = !DILocation(line: 1264, column: 51, scope: !3069)
!3071 = !DILocation(line: 1264, column: 40, scope: !3069)
!3072 = !DILocation(line: 1264, column: 36, scope: !3069, atomGroup: 14, atomRank: 2)
!3073 = !DILocation(line: 1264, column: 16, scope: !3069)
!3074 = !DILocation(line: 1264, column: 25, scope: !3069, atomGroup: 14, atomRank: 1)
!3075 = !DILocation(line: 1265, column: 34, scope: !3069)
!3076 = !DILocation(line: 1265, column: 51, scope: !3069)
!3077 = !DILocation(line: 1265, column: 40, scope: !3069)
!3078 = !DILocation(line: 1265, column: 36, scope: !3069, atomGroup: 15, atomRank: 2)
!3079 = !DILocation(line: 1265, column: 23, scope: !3069)
!3080 = !DILocation(line: 1265, column: 25, scope: !3069, atomGroup: 15, atomRank: 1)
!3081 = !DILocation(line: 1266, column: 34, scope: !3069)
!3082 = !DILocation(line: 1266, column: 51, scope: !3069)
!3083 = !DILocation(line: 1266, column: 40, scope: !3069)
!3084 = !DILocation(line: 1266, column: 36, scope: !3069, atomGroup: 16, atomRank: 2)
!3085 = !DILocation(line: 1266, column: 23, scope: !3069)
!3086 = !DILocation(line: 1266, column: 25, scope: !3069, atomGroup: 16, atomRank: 1)
!3087 = !DILocation(line: 1267, column: 23, scope: !3069)
!3088 = !DILocation(line: 1267, column: 25, scope: !3069, atomGroup: 17, atomRank: 1)
!3089 = !DILocation(line: 1268, column: 45, scope: !3069)
!3090 = !DILocation(line: 1268, column: 57, scope: !3069)
!3091 = !DILocation(line: 1268, column: 61, scope: !3069)
!3092 = !DILocation(line: 1268, column: 52, scope: !3069)
!3093 = !DILocation(line: 1268, column: 40, scope: !3069, atomGroup: 18, atomRank: 2)
!3094 = !DILocation(line: 1268, column: 16, scope: !3069)
!3095 = !DILocation(line: 1268, column: 26, scope: !3069, atomGroup: 18, atomRank: 1)
!3096 = !DILocation(line: 1269, column: 61, scope: !3069)
!3097 = !DILocation(line: 1269, column: 52, scope: !3069)
!3098 = !DILocation(line: 1269, column: 40, scope: !3069, atomGroup: 19, atomRank: 2)
!3099 = !DILocation(line: 1269, column: 24, scope: !3069)
!3100 = !DILocation(line: 1269, column: 26, scope: !3069, atomGroup: 19, atomRank: 1)
!3101 = !DILocation(line: 1270, column: 61, scope: !3069)
!3102 = !DILocation(line: 1270, column: 52, scope: !3069)
!3103 = !DILocation(line: 1270, column: 40, scope: !3069, atomGroup: 20, atomRank: 2)
!3104 = !DILocation(line: 1270, column: 24, scope: !3069)
!3105 = !DILocation(line: 1270, column: 26, scope: !3069, atomGroup: 20, atomRank: 1)
!3106 = !DILocation(line: 1271, column: 24, scope: !3069)
!3107 = !DILocation(line: 1271, column: 26, scope: !3069, atomGroup: 21, atomRank: 1)
!3108 = !DILocation(line: 1272, column: 34, scope: !3069)
!3109 = !DILocation(line: 1272, column: 51, scope: !3069)
!3110 = !DILocation(line: 1272, column: 40, scope: !3069)
!3111 = !DILocation(line: 1272, column: 36, scope: !3069, atomGroup: 22, atomRank: 2)
!3112 = !DILocation(line: 1272, column: 16, scope: !3069)
!3113 = !DILocation(line: 1272, column: 25, scope: !3069, atomGroup: 22, atomRank: 1)
!3114 = !DILocation(line: 1273, column: 34, scope: !3069)
!3115 = !DILocation(line: 1273, column: 51, scope: !3069)
!3116 = !DILocation(line: 1273, column: 40, scope: !3069)
!3117 = !DILocation(line: 1273, column: 36, scope: !3069, atomGroup: 23, atomRank: 2)
!3118 = !DILocation(line: 1273, column: 23, scope: !3069)
!3119 = !DILocation(line: 1273, column: 25, scope: !3069, atomGroup: 23, atomRank: 1)
!3120 = !DILocation(line: 1274, column: 34, scope: !3069)
!3121 = !DILocation(line: 1274, column: 51, scope: !3069)
!3122 = !DILocation(line: 1274, column: 40, scope: !3069)
!3123 = !DILocation(line: 1274, column: 36, scope: !3069, atomGroup: 24, atomRank: 2)
!3124 = !DILocation(line: 1274, column: 23, scope: !3069)
!3125 = !DILocation(line: 1274, column: 25, scope: !3069, atomGroup: 24, atomRank: 1)
!3126 = !DILocation(line: 1275, column: 23, scope: !3069)
!3127 = !DILocation(line: 1275, column: 25, scope: !3069, atomGroup: 25, atomRank: 1)
!3128 = !DILocation(line: 1276, column: 45, scope: !3069)
!3129 = !DILocation(line: 1276, column: 57, scope: !3069)
!3130 = !DILocation(line: 1276, column: 61, scope: !3069)
!3131 = !DILocation(line: 1276, column: 52, scope: !3069)
!3132 = !DILocation(line: 1276, column: 40, scope: !3069, atomGroup: 26, atomRank: 2)
!3133 = !DILocation(line: 1276, column: 16, scope: !3069)
!3134 = !DILocation(line: 1276, column: 26, scope: !3069, atomGroup: 26, atomRank: 1)
!3135 = !DILocation(line: 1277, column: 61, scope: !3069)
!3136 = !DILocation(line: 1277, column: 52, scope: !3069)
!3137 = !DILocation(line: 1277, column: 40, scope: !3069, atomGroup: 27, atomRank: 2)
!3138 = !DILocation(line: 1277, column: 24, scope: !3069)
!3139 = !DILocation(line: 1277, column: 26, scope: !3069, atomGroup: 27, atomRank: 1)
!3140 = !DILocation(line: 1278, column: 61, scope: !3069)
!3141 = !DILocation(line: 1278, column: 52, scope: !3069)
!3142 = !DILocation(line: 1278, column: 40, scope: !3069, atomGroup: 28, atomRank: 2)
!3143 = !DILocation(line: 1278, column: 24, scope: !3069)
!3144 = !DILocation(line: 1278, column: 26, scope: !3069, atomGroup: 28, atomRank: 1)
!3145 = !DILocation(line: 1279, column: 24, scope: !3069)
!3146 = !DILocation(line: 1279, column: 26, scope: !3069, atomGroup: 29, atomRank: 1)
!3147 = !DILocation(line: 1280, column: 13, scope: !3069, atomGroup: 30, atomRank: 1)
!3148 = !DILocation(line: 1284, column: 1, scope: !2990)
!3149 = !DILocation(line: 1284, column: 1, scope: !2990, atomGroup: 32, atomRank: 1)
!3150 = distinct !DISubprogram(name: "EftDet_CapsuleVsSpheres", scope: !213, file: !213, line: 1287, type: !2830, scopeLine: 1287, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3151, keyInstructions: true)
!3151 = !{!3152, !3153, !3154, !3155, !3156, !3157, !3158}
!3152 = !DILocalVariable(name: "a", arg: 1, scope: !3150, file: !213, line: 1287, type: !20)
!3153 = !DILocalVariable(name: "b", arg: 2, scope: !3150, file: !213, line: 1287, type: !20)
!3154 = !DILocalVariable(name: "sa", scope: !3150, file: !213, line: 1288, type: !180)
!3155 = !DILocalVariable(name: "nrm", scope: !3150, file: !213, line: 1289, type: !36)
!3156 = !DILocalVariable(name: "t", scope: !3150, file: !213, line: 1290, type: !10)
!3157 = !DILocalVariable(name: "ca", scope: !3150, file: !213, line: 1291, type: !194)
!3158 = !DILocalVariable(name: "sb", scope: !3150, file: !213, line: 1292, type: !193)
!3159 = distinct !DIAssignID()
!3160 = !DILocation(line: 0, scope: !3150)
!3161 = distinct !DIAssignID()
!3162 = distinct !DIAssignID()
!3163 = !DILocation(line: 1288, column: 5, scope: !3150)
!3164 = !DILocation(line: 1289, column: 5, scope: !3150)
!3165 = !DILocation(line: 1290, column: 5, scope: !3150)
!3166 = !DILocation(line: 1291, column: 44, scope: !3150)
!3167 = !DILocation(line: 1291, column: 44, scope: !3150, atomGroup: 1, atomRank: 2)
!3168 = !DILocation(line: 1292, column: 43, scope: !3150)
!3169 = !DILocation(line: 1292, column: 43, scope: !3150, atomGroup: 2, atomRank: 2)
!3170 = !DILocation(line: 1294, column: 24, scope: !3150)
!3171 = !DILocation(line: 1294, column: 32, scope: !3150)
!3172 = !DILocation(line: 1294, column: 5, scope: !3150)
!3173 = !DILocation(line: 1295, column: 30, scope: !3174)
!3174 = distinct !DILexicalBlock(scope: !3150, file: !213, line: 1295, column: 9)
!3175 = !DILocation(line: 1295, column: 42, scope: !3174)
!3176 = !DILocation(line: 1295, column: 10, scope: !3174)
!3177 = !DILocation(line: 1295, column: 10, scope: !3174, atomGroup: 3, atomRank: 2)
!3178 = !DILocation(line: 1295, column: 9, scope: !3174, atomGroup: 3, atomRank: 1)
!3179 = !DILocation(line: 1298, column: 36, scope: !3180)
!3180 = distinct !DILexicalBlock(scope: !3150, file: !213, line: 1298, column: 9)
!3181 = !DILocation(line: 1298, column: 44, scope: !3180)
!3182 = !DILocation(line: 1298, column: 55, scope: !3180)
!3183 = !DILocation(line: 1298, column: 9, scope: !3180)
!3184 = !DILocation(line: 1298, column: 9, scope: !3180, atomGroup: 5, atomRank: 2)
!3185 = !DILocation(line: 1298, column: 9, scope: !3180, atomGroup: 5, atomRank: 1)
!3186 = !DILocation(line: 1299, column: 13, scope: !3187)
!3187 = distinct !DILexicalBlock(scope: !3188, file: !213, line: 1299, column: 13)
!3188 = distinct !DILexicalBlock(scope: !3180, file: !213, line: 1298, column: 67)
!3189 = !DILocation(line: 1299, column: 15, scope: !3187, atomGroup: 6, atomRank: 2)
!3190 = !DILocation(line: 1299, column: 32, scope: !3187, atomGroup: 6, atomRank: 1)
!3191 = !DILocation(line: 1300, column: 55, scope: !3192)
!3192 = distinct !DILexicalBlock(scope: !3193, file: !213, line: 1300, column: 17)
!3193 = distinct !DILexicalBlock(scope: !3187, file: !213, line: 1299, column: 55)
!3194 = !DILocation(line: 1300, column: 67, scope: !3192)
!3195 = !DILocation(line: 1300, column: 17, scope: !3192)
!3196 = !DILocation(line: 1300, column: 17, scope: !3192, atomGroup: 8, atomRank: 2)
!3197 = !DILocation(line: 1300, column: 17, scope: !3192, atomGroup: 8, atomRank: 1)
!3198 = !DILocation(line: 1301, column: 42, scope: !3199)
!3199 = distinct !DILexicalBlock(scope: !3192, file: !213, line: 1300, column: 82)
!3200 = !DILocation(line: 1301, column: 50, scope: !3199)
!3201 = !DILocation(line: 1301, column: 57, scope: !3199)
!3202 = !DILocation(line: 1301, column: 52, scope: !3199)
!3203 = !DILocation(line: 1301, column: 44, scope: !3199, atomGroup: 9, atomRank: 2)
!3204 = !DILocation(line: 1301, column: 20, scope: !3199)
!3205 = !DILocation(line: 1301, column: 30, scope: !3199, atomGroup: 9, atomRank: 1)
!3206 = !DILocation(line: 1302, column: 42, scope: !3199)
!3207 = !DILocation(line: 1302, column: 50, scope: !3199)
!3208 = !DILocation(line: 1302, column: 52, scope: !3199)
!3209 = !DILocation(line: 1302, column: 44, scope: !3199, atomGroup: 10, atomRank: 2)
!3210 = !DILocation(line: 1302, column: 28, scope: !3199)
!3211 = !DILocation(line: 1302, column: 30, scope: !3199, atomGroup: 10, atomRank: 1)
!3212 = !DILocation(line: 1303, column: 42, scope: !3199)
!3213 = !DILocation(line: 1303, column: 50, scope: !3199)
!3214 = !DILocation(line: 1303, column: 52, scope: !3199)
!3215 = !DILocation(line: 1303, column: 44, scope: !3199, atomGroup: 11, atomRank: 2)
!3216 = !DILocation(line: 1303, column: 28, scope: !3199)
!3217 = !DILocation(line: 1303, column: 30, scope: !3199, atomGroup: 11, atomRank: 1)
!3218 = !DILocation(line: 1304, column: 28, scope: !3199)
!3219 = !DILocation(line: 1304, column: 30, scope: !3199, atomGroup: 12, atomRank: 1)
!3220 = !DILocation(line: 1305, column: 31, scope: !3199)
!3221 = !DILocation(line: 1305, column: 17, scope: !3199)
!3222 = !DILocation(line: 1306, column: 17, scope: !3199, atomGroup: 13, atomRank: 1)
!3223 = !DILocation(line: 1309, column: 34, scope: !3224)
!3224 = distinct !DILexicalBlock(scope: !3187, file: !213, line: 1308, column: 16)
!3225 = !DILocation(line: 1309, column: 51, scope: !3224)
!3226 = !DILocation(line: 1309, column: 40, scope: !3224)
!3227 = !DILocation(line: 1309, column: 36, scope: !3224, atomGroup: 14, atomRank: 2)
!3228 = !DILocation(line: 1309, column: 16, scope: !3224)
!3229 = !DILocation(line: 1309, column: 25, scope: !3224, atomGroup: 14, atomRank: 1)
!3230 = !DILocation(line: 1310, column: 34, scope: !3224)
!3231 = !DILocation(line: 1310, column: 51, scope: !3224)
!3232 = !DILocation(line: 1310, column: 40, scope: !3224)
!3233 = !DILocation(line: 1310, column: 36, scope: !3224, atomGroup: 15, atomRank: 2)
!3234 = !DILocation(line: 1310, column: 23, scope: !3224)
!3235 = !DILocation(line: 1310, column: 25, scope: !3224, atomGroup: 15, atomRank: 1)
!3236 = !DILocation(line: 1311, column: 34, scope: !3224)
!3237 = !DILocation(line: 1311, column: 51, scope: !3224)
!3238 = !DILocation(line: 1311, column: 40, scope: !3224)
!3239 = !DILocation(line: 1311, column: 36, scope: !3224, atomGroup: 16, atomRank: 2)
!3240 = !DILocation(line: 1311, column: 23, scope: !3224)
!3241 = !DILocation(line: 1311, column: 25, scope: !3224, atomGroup: 16, atomRank: 1)
!3242 = !DILocation(line: 1312, column: 23, scope: !3224)
!3243 = !DILocation(line: 1312, column: 25, scope: !3224, atomGroup: 17, atomRank: 1)
!3244 = !DILocation(line: 1313, column: 45, scope: !3224)
!3245 = !DILocation(line: 1313, column: 57, scope: !3224)
!3246 = !DILocation(line: 1313, column: 61, scope: !3224)
!3247 = !DILocation(line: 1313, column: 52, scope: !3224)
!3248 = !DILocation(line: 1313, column: 40, scope: !3224, atomGroup: 18, atomRank: 2)
!3249 = !DILocation(line: 1313, column: 16, scope: !3224)
!3250 = !DILocation(line: 1313, column: 26, scope: !3224, atomGroup: 18, atomRank: 1)
!3251 = !DILocation(line: 1314, column: 61, scope: !3224)
!3252 = !DILocation(line: 1314, column: 52, scope: !3224)
!3253 = !DILocation(line: 1314, column: 40, scope: !3224, atomGroup: 19, atomRank: 2)
!3254 = !DILocation(line: 1314, column: 24, scope: !3224)
!3255 = !DILocation(line: 1314, column: 26, scope: !3224, atomGroup: 19, atomRank: 1)
!3256 = !DILocation(line: 1315, column: 61, scope: !3224)
!3257 = !DILocation(line: 1315, column: 52, scope: !3224)
!3258 = !DILocation(line: 1315, column: 40, scope: !3224, atomGroup: 20, atomRank: 2)
!3259 = !DILocation(line: 1315, column: 24, scope: !3224)
!3260 = !DILocation(line: 1315, column: 26, scope: !3224, atomGroup: 20, atomRank: 1)
!3261 = !DILocation(line: 1316, column: 24, scope: !3224)
!3262 = !DILocation(line: 1316, column: 26, scope: !3224, atomGroup: 21, atomRank: 1)
!3263 = !DILocation(line: 1317, column: 35, scope: !3224)
!3264 = !DILocation(line: 1317, column: 52, scope: !3224)
!3265 = !DILocation(line: 1317, column: 41, scope: !3224)
!3266 = !DILocation(line: 1317, column: 37, scope: !3224, atomGroup: 22, atomRank: 2)
!3267 = !DILocation(line: 1317, column: 16, scope: !3224)
!3268 = !DILocation(line: 1317, column: 25, scope: !3224, atomGroup: 22, atomRank: 1)
!3269 = !DILocation(line: 1318, column: 35, scope: !3224)
!3270 = !DILocation(line: 1318, column: 52, scope: !3224)
!3271 = !DILocation(line: 1318, column: 41, scope: !3224)
!3272 = !DILocation(line: 1318, column: 37, scope: !3224, atomGroup: 23, atomRank: 2)
!3273 = !DILocation(line: 1318, column: 23, scope: !3224)
!3274 = !DILocation(line: 1318, column: 25, scope: !3224, atomGroup: 23, atomRank: 1)
!3275 = !DILocation(line: 1319, column: 35, scope: !3224)
!3276 = !DILocation(line: 1319, column: 52, scope: !3224)
!3277 = !DILocation(line: 1319, column: 41, scope: !3224)
!3278 = !DILocation(line: 1319, column: 37, scope: !3224, atomGroup: 24, atomRank: 2)
!3279 = !DILocation(line: 1319, column: 23, scope: !3224)
!3280 = !DILocation(line: 1319, column: 25, scope: !3224, atomGroup: 24, atomRank: 1)
!3281 = !DILocation(line: 1320, column: 23, scope: !3224)
!3282 = !DILocation(line: 1320, column: 25, scope: !3224, atomGroup: 25, atomRank: 1)
!3283 = !DILocation(line: 1321, column: 46, scope: !3224)
!3284 = !DILocation(line: 1321, column: 58, scope: !3224)
!3285 = !DILocation(line: 1321, column: 62, scope: !3224)
!3286 = !DILocation(line: 1321, column: 53, scope: !3224)
!3287 = !DILocation(line: 1321, column: 40, scope: !3224, atomGroup: 26, atomRank: 2)
!3288 = !DILocation(line: 1321, column: 16, scope: !3224)
!3289 = !DILocation(line: 1321, column: 26, scope: !3224, atomGroup: 26, atomRank: 1)
!3290 = !DILocation(line: 1322, column: 46, scope: !3224)
!3291 = !DILocation(line: 1322, column: 62, scope: !3224)
!3292 = !DILocation(line: 1322, column: 53, scope: !3224)
!3293 = !DILocation(line: 1322, column: 40, scope: !3224, atomGroup: 27, atomRank: 2)
!3294 = !DILocation(line: 1322, column: 24, scope: !3224)
!3295 = !DILocation(line: 1322, column: 26, scope: !3224, atomGroup: 27, atomRank: 1)
!3296 = !DILocation(line: 1323, column: 46, scope: !3224)
!3297 = !DILocation(line: 1323, column: 62, scope: !3224)
!3298 = !DILocation(line: 1323, column: 53, scope: !3224)
!3299 = !DILocation(line: 1323, column: 40, scope: !3224, atomGroup: 28, atomRank: 2)
!3300 = !DILocation(line: 1323, column: 24, scope: !3224)
!3301 = !DILocation(line: 1323, column: 26, scope: !3224, atomGroup: 28, atomRank: 1)
!3302 = !DILocation(line: 1324, column: 24, scope: !3224)
!3303 = !DILocation(line: 1324, column: 26, scope: !3224, atomGroup: 29, atomRank: 1)
!3304 = !DILocation(line: 1325, column: 13, scope: !3224, atomGroup: 30, atomRank: 1)
!3305 = !DILocation(line: 1329, column: 1, scope: !3150)
!3306 = !DILocation(line: 1329, column: 1, scope: !3150, atomGroup: 32, atomRank: 1)
!3307 = !DISubprogram(name: "EftHit_Clash", scope: !213, file: !213, line: 103, type: !3308, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3308 = !DISubroutineType(types: !3309)
!3309 = !{!18, !2193, !2193}
!3310 = !DISubprogram(name: "BtlCharApi_IsSightBlocked", scope: !213, file: !213, line: 75, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3311 = !DISubprogram(name: "BtlSeq_GetState", scope: !213, file: !213, line: 80, type: !418, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3312 = !DISubprogram(name: "Port_ClashPair", scope: !213, file: !213, line: 1407, type: !1308, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3313 = !DISubprogram(name: "BtlCharApi_SetHeldFlagAA", scope: !213, file: !213, line: 77, type: !3314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3314 = !DISubroutineType(types: !3315)
!3315 = !{null, !18}
!3316 = !DISubprogram(name: "EftStruggle_IsActive", scope: !213, file: !213, line: 126, type: !418, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3317 = !DISubprogram(name: "EftStruggle_Start", scope: !213, file: !213, line: 127, type: !3318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3318 = !DISubroutineType(types: !3319)
!3319 = !{null, !563, !2193, !2193}
!3320 = distinct !DISubprogram(name: "EftDet_StageCb", scope: !213, file: !213, line: 1443, type: !3321, scopeLine: 1443, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3348, keyInstructions: true)
!3321 = !DISubroutineType(types: !3322)
!3322 = !{!18, !3323, !3329}
!3323 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3324, size: 64)
!3324 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetNode", file: !22, line: 166, baseType: !3325)
!3325 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetNode", file: !22, line: 163, size: 224, elements: !3326)
!3326 = !{!3327, !3328}
!3327 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3325, file: !22, line: 164, baseType: !451, size: 192)
!3328 = !DIDerivedType(tag: DW_TAG_member, name: "poly", scope: !3325, file: !22, line: 165, baseType: !18, size: 32, offset: 192)
!3329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3330, size: 64)
!3330 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetStageCtx", file: !22, line: 160, baseType: !3331)
!3331 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetStageCtx", file: !22, line: 147, size: 1152, elements: !3332)
!3332 = !{!3333, !3337, !3338, !3339, !3340, !3341, !3342, !3343, !3344, !3345, !3346, !3347}
!3333 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3331, file: !22, line: 148, baseType: !3334, size: 256, align: 128)
!3334 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 256, align: 128, elements: !3335)
!3335 = !{!3336}
!3336 = !DISubrange(count: 2)
!3337 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !3331, file: !22, line: 149, baseType: !10, size: 32, offset: 256)
!3338 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !3331, file: !22, line: 150, baseType: !64, size: 96, offset: 288)
!3339 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !3331, file: !22, line: 151, baseType: !3334, size: 256, align: 128, offset: 384)
!3340 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !3331, file: !22, line: 152, baseType: !36, size: 128, align: 128, offset: 640)
!3341 = !DIDerivedType(tag: DW_TAG_member, name: "unk60", scope: !3331, file: !22, line: 153, baseType: !36, size: 128, align: 128, offset: 768)
!3342 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !3331, file: !22, line: 154, baseType: !10, size: 32, offset: 896)
!3343 = !DIDerivedType(tag: DW_TAG_member, name: "unk74", scope: !3331, file: !22, line: 155, baseType: !64, size: 96, offset: 928)
!3344 = !DIDerivedType(tag: DW_TAG_member, name: "shape", scope: !3331, file: !22, line: 156, baseType: !2084, size: 32, offset: 1024)
!3345 = !DIDerivedType(tag: DW_TAG_member, name: "best", scope: !3331, file: !22, line: 157, baseType: !10, size: 32, offset: 1056)
!3346 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !3331, file: !22, line: 158, baseType: !18, size: 32, offset: 1088)
!3347 = !DIDerivedType(tag: DW_TAG_member, name: "unk8C", scope: !3331, file: !22, line: 159, baseType: !18, size: 32, offset: 1120)
!3348 = !{!3349, !3350, !3351, !3352, !3353, !3354}
!3349 = !DILocalVariable(name: "node", arg: 1, scope: !3320, file: !213, line: 1443, type: !3323)
!3350 = !DILocalVariable(name: "ctx", arg: 2, scope: !3320, file: !213, line: 1443, type: !3329)
!3351 = !DILocalVariable(name: "tri", scope: !3320, file: !213, line: 1444, type: !52)
!3352 = !DILocalVariable(name: "hit", scope: !3320, file: !213, line: 1445, type: !36)
!3353 = !DILocalVariable(name: "dist", scope: !3320, file: !213, line: 1446, type: !10)
!3354 = !DILocalVariable(name: "poly", scope: !3320, file: !213, line: 1447, type: !3355)
!3355 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3356, size: 32)
!3356 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetPoly", file: !22, line: 173, baseType: !3357)
!3357 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetPoly", file: !22, line: 169, size: 256, elements: !3358)
!3358 = !{!3359, !3360, !3361}
!3359 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3357, file: !22, line: 170, baseType: !18, size: 32)
!3360 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !3357, file: !22, line: 171, baseType: !32, size: 96, offset: 32)
!3361 = !DIDerivedType(tag: DW_TAG_member, name: "nrm", scope: !3357, file: !22, line: 172, baseType: !36, size: 128, align: 128, offset: 128)
!3362 = distinct !DIAssignID()
!3363 = !DILocation(line: 0, scope: !3320)
!3364 = distinct !DIAssignID()
!3365 = distinct !DIAssignID()
!3366 = !DILocation(line: 1444, column: 5, scope: !3320)
!3367 = !DILocation(line: 1445, column: 5, scope: !3320)
!3368 = !DILocation(line: 1446, column: 5, scope: !3320)
!3369 = !DILocation(line: 1449, column: 5, scope: !3320)
!3370 = !DILocation(line: 1450, column: 9, scope: !3320)
!3371 = !DILocation(line: 1450, column: 11, scope: !3320, atomGroup: 1, atomRank: 1)
!3372 = distinct !DIAssignID()
!3373 = !DILocation(line: 1451, column: 28, scope: !3320)
!3374 = !DILocation(line: 1451, column: 47, scope: !3320)
!3375 = !DILocation(line: 1451, column: 12, scope: !3320, atomGroup: 2, atomRank: 3)
!3376 = !DILocation(line: 1451, column: 12, scope: !3320, atomGroup: 2, atomRank: 2)
!3377 = !DILocation(line: 1452, column: 15, scope: !3378)
!3378 = distinct !DILexicalBlock(scope: !3320, file: !213, line: 1452, column: 9)
!3379 = !DILocation(line: 1452, column: 21, scope: !3378)
!3380 = !DILocation(line: 1452, column: 21, scope: !3378, atomGroup: 3, atomRank: 2)
!3381 = !DILocation(line: 1452, column: 21, scope: !3378, atomGroup: 3, atomRank: 1)
!3382 = !DILocation(line: 1455, column: 26, scope: !3320)
!3383 = !DILocation(line: 1455, column: 57, scope: !3320)
!3384 = !DILocation(line: 1455, column: 68, scope: !3320)
!3385 = !DILocation(line: 1455, column: 5, scope: !3320)
!3386 = !DILocation(line: 1456, column: 20, scope: !3320)
!3387 = !DILocation(line: 1456, column: 32, scope: !3320)
!3388 = !DILocation(line: 1456, column: 25, scope: !3320)
!3389 = !DILocation(line: 1456, column: 5, scope: !3320)
!3390 = !DILocation(line: 1457, column: 9, scope: !3391)
!3391 = distinct !DILexicalBlock(scope: !3320, file: !213, line: 1457, column: 9)
!3392 = !DILocation(line: 1457, column: 9, scope: !3391, atomGroup: 5, atomRank: 2)
!3393 = !DILocation(line: 1457, column: 9, scope: !3391, atomGroup: 5, atomRank: 1)
!3394 = !DILocation(line: 1458, column: 13, scope: !3395)
!3395 = distinct !DILexicalBlock(scope: !3396, file: !213, line: 1458, column: 13)
!3396 = distinct !DILexicalBlock(scope: !3391, file: !213, line: 1457, column: 51)
!3397 = !DILocation(line: 1458, column: 25, scope: !3395)
!3398 = !DILocation(line: 1458, column: 18, scope: !3395, atomGroup: 6, atomRank: 2)
!3399 = !DILocation(line: 1458, column: 18, scope: !3395, atomGroup: 6, atomRank: 1)
!3400 = !DILocation(line: 1459, column: 23, scope: !3401, atomGroup: 7, atomRank: 1)
!3401 = distinct !DILexicalBlock(scope: !3395, file: !213, line: 1458, column: 31)
!3402 = !DILocation(line: 1460, column: 18, scope: !3401)
!3403 = !DILocation(line: 1460, column: 22, scope: !3401, atomGroup: 8, atomRank: 1)
!3404 = !DILocation(line: 1461, column: 29, scope: !3401)
!3405 = !DILocation(line: 1461, column: 36, scope: !3401)
!3406 = !DILocation(line: 1461, column: 23, scope: !3401)
!3407 = !DILocation(line: 1461, column: 13, scope: !3401)
!3408 = !DILocation(line: 1462, column: 18, scope: !3401)
!3409 = !DILocation(line: 1462, column: 25, scope: !3401)
!3410 = !DILocation(line: 1462, column: 31, scope: !3401, atomGroup: 9, atomRank: 1)
!3411 = !DILocation(line: 1463, column: 22, scope: !3412)
!3412 = distinct !DILexicalBlock(scope: !3401, file: !213, line: 1463, column: 17)
!3413 = !DILocation(line: 1463, column: 27, scope: !3412, atomGroup: 10, atomRank: 2)
!3414 = !DILocation(line: 1463, column: 27, scope: !3412, atomGroup: 10, atomRank: 1)
!3415 = !DILocation(line: 1464, column: 33, scope: !3416)
!3416 = distinct !DILexicalBlock(scope: !3412, file: !213, line: 1463, column: 44)
!3417 = !DILocation(line: 1464, column: 40, scope: !3416)
!3418 = !DILocation(line: 1464, column: 27, scope: !3416)
!3419 = !DILocation(line: 1464, column: 17, scope: !3416)
!3420 = !DILocation(line: 1465, column: 13, scope: !3416)
!3421 = !DILocation(line: 1466, column: 45, scope: !3422)
!3422 = distinct !DILexicalBlock(scope: !3412, file: !213, line: 1465, column: 20)
!3423 = !DILocation(line: 1466, column: 57, scope: !3422)
!3424 = !DILocation(line: 1466, column: 66, scope: !3422)
!3425 = !DILocation(line: 1466, column: 59, scope: !3422)
!3426 = !DILocation(line: 1466, column: 47, scope: !3422, atomGroup: 11, atomRank: 2)
!3427 = !DILocation(line: 1466, column: 22, scope: !3422)
!3428 = !DILocation(line: 1466, column: 29, scope: !3422)
!3429 = !DILocation(line: 1466, column: 39, scope: !3422, atomGroup: 11, atomRank: 1)
!3430 = !DILocation(line: 1467, column: 45, scope: !3422)
!3431 = !DILocation(line: 1467, column: 57, scope: !3422)
!3432 = !DILocation(line: 1467, column: 66, scope: !3422)
!3433 = !DILocation(line: 1467, column: 59, scope: !3422)
!3434 = !DILocation(line: 1467, column: 47, scope: !3422, atomGroup: 12, atomRank: 2)
!3435 = !DILocation(line: 1467, column: 22, scope: !3422)
!3436 = !DILocation(line: 1467, column: 37, scope: !3422)
!3437 = !DILocation(line: 1467, column: 39, scope: !3422, atomGroup: 12, atomRank: 1)
!3438 = !DILocation(line: 1468, column: 45, scope: !3422)
!3439 = !DILocation(line: 1468, column: 57, scope: !3422)
!3440 = !DILocation(line: 1468, column: 66, scope: !3422)
!3441 = !DILocation(line: 1468, column: 59, scope: !3422)
!3442 = !DILocation(line: 1468, column: 47, scope: !3422, atomGroup: 13, atomRank: 2)
!3443 = !DILocation(line: 1468, column: 22, scope: !3422)
!3444 = !DILocation(line: 1468, column: 37, scope: !3422)
!3445 = !DILocation(line: 1468, column: 39, scope: !3422, atomGroup: 13, atomRank: 1)
!3446 = !DILocation(line: 1469, column: 22, scope: !3422)
!3447 = !DILocation(line: 1469, column: 37, scope: !3422)
!3448 = !DILocation(line: 1469, column: 39, scope: !3422, atomGroup: 14, atomRank: 1)
!3449 = !DILocation(line: 1476, column: 1, scope: !3320)
!3450 = !DILocation(line: 1476, column: 1, scope: !3320, atomGroup: 18, atomRank: 1)
!3451 = !DISubprogram(name: "ColMesh_GetPoly", scope: !213, file: !213, line: 134, type: !3452, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3452 = !DISubroutineType(types: !3453)
!3453 = !{!3454, !251, !18}
!3454 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3356, size: 64)
!3455 = !DISubprogram(name: "ColMesh_GetPolyVerts", scope: !213, file: !213, line: 133, type: !3456, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3456 = !DISubroutineType(types: !3457)
!3457 = !{null, !251, !3454, !563, !563, !563}
!3458 = !DISubprogram(name: "ColSweep_TestTri", scope: !213, file: !213, line: 140, type: !3459, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3459 = !DISubroutineType(types: !3460)
!3460 = !{!18, !3329, !3461, !563, !1399}
!3461 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!3462 = distinct !DISubprogram(name: "EftDet_TestStage", scope: !213, file: !213, line: 1485, type: !3463, scopeLine: 1485, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3465, keyInstructions: true)
!3463 = !DISubroutineType(types: !3464)
!3464 = !{!18, !20, !18, !18}
!3465 = !{!3466, !3467, !3468, !3469, !3470, !3480, !3481, !3482, !3483}
!3466 = !DILocalVariable(name: "shape", arg: 1, scope: !3462, file: !213, line: 1485, type: !20)
!3467 = !DILocalVariable(name: "isBlast", arg: 2, scope: !3462, file: !213, line: 1485, type: !18)
!3468 = !DILocalVariable(name: "objectsOnly", arg: 3, scope: !3462, file: !213, line: 1485, type: !18)
!3469 = !DILocalVariable(name: "ctx", scope: !3462, file: !213, line: 1486, type: !3330)
!3470 = !DILocalVariable(name: "result", scope: !3462, file: !213, line: 1487, type: !3471)
!3471 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetResult", file: !22, line: 183, baseType: !3472)
!3472 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetResult", file: !22, line: 176, size: 256, elements: !3473)
!3473 = !{!3474, !3475, !3476, !3477, !3478, !3479}
!3474 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !3472, file: !22, line: 177, baseType: !18, size: 32)
!3475 = !DIDerivedType(tag: DW_TAG_member, name: "ground", scope: !3472, file: !22, line: 178, baseType: !18, size: 32, offset: 32)
!3476 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !3472, file: !22, line: 179, baseType: !18, size: 32, offset: 64)
!3477 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !3472, file: !22, line: 180, baseType: !18, size: 32, offset: 96)
!3478 = !DIDerivedType(tag: DW_TAG_member, name: "recMask", scope: !3472, file: !22, line: 181, baseType: !8, size: 64, offset: 128)
!3479 = !DIDerivedType(tag: DW_TAG_member, name: "objMask", scope: !3472, file: !22, line: 182, baseType: !8, size: 64, offset: 192)
!3480 = !DILocalVariable(name: "box", scope: !3462, file: !213, line: 1488, type: !60)
!3481 = !DILocalVariable(name: "cap", scope: !3462, file: !213, line: 1489, type: !195)
!3482 = !DILocalVariable(name: "zone", scope: !3462, file: !213, line: 1490, type: !29)
!3483 = !DILocalVariable(name: "idx", scope: !3462, file: !213, line: 1491, type: !18)
!3484 = distinct !DIAssignID()
!3485 = !DILocation(line: 0, scope: !3462)
!3486 = distinct !DIAssignID()
!3487 = distinct !DIAssignID()
!3488 = distinct !DIAssignID()
!3489 = !DILocation(line: 1486, column: 5, scope: !3462)
!3490 = !DILocation(line: 1487, column: 5, scope: !3462)
!3491 = !DILocation(line: 1488, column: 5, scope: !3462)
!3492 = !DILocation(line: 1489, column: 5, scope: !3462)
!3493 = !DILocation(line: 1493, column: 16, scope: !3494)
!3494 = distinct !DILexicalBlock(scope: !3462, file: !213, line: 1493, column: 9)
!3495 = !DILocation(line: 1493, column: 21, scope: !3494, atomGroup: 1, atomRank: 2)
!3496 = !DILocation(line: 1493, column: 21, scope: !3494, atomGroup: 1, atomRank: 1)
!3497 = !DILocation(line: 1496, column: 5, scope: !3462)
!3498 = !DILocation(line: 1497, column: 17, scope: !3462, atomGroup: 3, atomRank: 2)
!3499 = !DILocation(line: 1497, column: 9, scope: !3462)
!3500 = !DILocation(line: 1497, column: 15, scope: !3462, atomGroup: 3, atomRank: 1)
!3501 = distinct !DIAssignID()
!3502 = !DILocation(line: 1498, column: 20, scope: !3462, atomGroup: 4, atomRank: 2)
!3503 = !DILocation(line: 1498, column: 5, scope: !3462, atomGroup: 4, atomRank: 1)
!3504 = !DILocation(line: 1500, column: 37, scope: !3505)
!3505 = distinct !DILexicalBlock(scope: !3462, file: !213, line: 1498, column: 26)
!3506 = !DILocation(line: 1500, column: 30, scope: !3505)
!3507 = !DILocation(line: 1500, column: 47, scope: !3505)
!3508 = !DILocation(line: 1500, column: 40, scope: !3505)
!3509 = !DILocation(line: 1500, column: 94, scope: !3505)
!3510 = !DILocation(line: 1500, column: 9, scope: !3505)
!3511 = !DILocation(line: 1501, column: 14, scope: !3512, atomGroup: 5, atomRank: 2)
!3512 = distinct !DILexicalBlock(scope: !3505, file: !213, line: 1501, column: 13)
!3513 = !DILocation(line: 1501, column: 13, scope: !3512, atomGroup: 5, atomRank: 1)
!3514 = !DILocation(line: 1504, column: 17, scope: !3515)
!3515 = distinct !DILexicalBlock(scope: !3505, file: !213, line: 1504, column: 13)
!3516 = !DILocation(line: 1502, column: 34, scope: !3517)
!3517 = distinct !DILexicalBlock(scope: !3512, file: !213, line: 1501, column: 27)
!3518 = !DILocation(line: 1502, column: 17, scope: !3517)
!3519 = !DILocation(line: 1502, column: 24, scope: !3517)
!3520 = !DILocation(line: 1502, column: 24, scope: !3517, atomGroup: 6, atomRank: 2)
!3521 = !DILocation(line: 1502, column: 24, scope: !3517, atomGroup: 6, atomRank: 1)
!3522 = distinct !DIAssignID()
!3523 = !DILocation(line: 1503, column: 9, scope: !3517)
!3524 = !DILocation(line: 1504, column: 24, scope: !3515, atomGroup: 7, atomRank: 2)
!3525 = !DILocation(line: 1504, column: 24, scope: !3515, atomGroup: 7, atomRank: 1)
!3526 = !DILocation(line: 1505, column: 24, scope: !3527, atomGroup: 8, atomRank: 1)
!3527 = distinct !DILexicalBlock(scope: !3515, file: !213, line: 1504, column: 41)
!3528 = distinct !DIAssignID()
!3529 = !DILocation(line: 1506, column: 9, scope: !3527)
!3530 = !DILocation(line: 1507, column: 9, scope: !3505)
!3531 = !DILocation(line: 1508, column: 9, scope: !3505)
!3532 = !DILocation(line: 1509, column: 17, scope: !3533)
!3533 = distinct !DILexicalBlock(scope: !3505, file: !213, line: 1509, column: 13)
!3534 = !DILocation(line: 1509, column: 30, scope: !3533)
!3535 = !DILocation(line: 1509, column: 24, scope: !3533, atomGroup: 9, atomRank: 2)
!3536 = !DILocation(line: 0, scope: !3533)
!3537 = !DILocation(line: 1509, column: 24, scope: !3533, atomGroup: 9, atomRank: 1)
!3538 = !DILocation(line: 1510, column: 35, scope: !3539, atomGroup: 10, atomRank: 2)
!3539 = distinct !DILexicalBlock(scope: !3533, file: !213, line: 1509, column: 38)
!3540 = !DILocation(line: 1510, column: 22, scope: !3539, atomGroup: 10, atomRank: 1)
!3541 = distinct !DIAssignID()
!3542 = !DILocation(line: 1511, column: 9, scope: !3539)
!3543 = !DILocation(line: 1512, column: 35, scope: !3544, atomGroup: 11, atomRank: 2)
!3544 = distinct !DILexicalBlock(scope: !3533, file: !213, line: 1511, column: 16)
!3545 = !DILocation(line: 1512, column: 22, scope: !3544, atomGroup: 11, atomRank: 1)
!3546 = distinct !DIAssignID()
!3547 = !DILocation(line: 1516, column: 72, scope: !3505)
!3548 = !DILocation(line: 1516, column: 76, scope: !3505)
!3549 = !DILocation(line: 1516, column: 30, scope: !3505)
!3550 = !DILocation(line: 1516, column: 123, scope: !3505)
!3551 = !DILocation(line: 1516, column: 127, scope: !3505)
!3552 = !DILocation(line: 1516, column: 81, scope: !3505)
!3553 = !DILocation(line: 1517, column: 68, scope: !3505)
!3554 = !DILocation(line: 1516, column: 9, scope: !3505)
!3555 = !DILocation(line: 1518, column: 30, scope: !3505)
!3556 = !DILocation(line: 1518, column: 13, scope: !3505)
!3557 = !DILocation(line: 1518, column: 20, scope: !3505)
!3558 = !DILocation(line: 1518, column: 20, scope: !3505, atomGroup: 13, atomRank: 2)
!3559 = distinct !DIAssignID()
!3560 = !DILocation(line: 1519, column: 24, scope: !3561, atomGroup: 14, atomRank: 2)
!3561 = distinct !DILexicalBlock(scope: !3505, file: !213, line: 1519, column: 13)
!3562 = !DILocation(line: 1519, column: 24, scope: !3561, atomGroup: 14, atomRank: 1)
!3563 = !DILocation(line: 0, scope: !3505)
!3564 = !DILocation(line: 1522, column: 9, scope: !3505)
!3565 = !DILocation(line: 1523, column: 9, scope: !3505)
!3566 = !DILocation(line: 1524, column: 24, scope: !3505)
!3567 = !DILocation(line: 1524, column: 31, scope: !3505, atomGroup: 16, atomRank: 2)
!3568 = !DILocation(line: 1524, column: 13, scope: !3505)
!3569 = !DILocation(line: 1524, column: 18, scope: !3505, atomGroup: 16, atomRank: 1)
!3570 = distinct !DIAssignID()
!3571 = !DILocation(line: 1525, column: 9, scope: !3505, atomGroup: 17, atomRank: 1)
!3572 = !DILocation(line: 1529, column: 36, scope: !3462)
!3573 = !DILocation(line: 1529, column: 12, scope: !3462, atomGroup: 18, atomRank: 3)
!3574 = !DILocation(line: 1530, column: 5, scope: !3462)
!3575 = !DILocation(line: 1531, column: 9, scope: !3576, atomGroup: 19, atomRank: 2)
!3576 = distinct !DILexicalBlock(scope: !3462, file: !213, line: 1531, column: 9)
!3577 = !DILocation(line: 1531, column: 9, scope: !3576, atomGroup: 19, atomRank: 1)
!3578 = !DILocation(line: 1532, column: 9, scope: !3579)
!3579 = distinct !DILexicalBlock(scope: !3576, file: !213, line: 1531, column: 22)
!3580 = !DILocation(line: 1533, column: 5, scope: !3579)
!3581 = !DILocation(line: 1534, column: 10, scope: !3582)
!3582 = distinct !DILexicalBlock(scope: !3462, file: !213, line: 1534, column: 9)
!3583 = !DILocation(line: 1534, column: 10, scope: !3582, atomGroup: 20, atomRank: 2)
!3584 = !DILocation(line: 1534, column: 9, scope: !3582, atomGroup: 20, atomRank: 1)
!3585 = !DILocation(line: 1537, column: 16, scope: !3586)
!3586 = distinct !DILexicalBlock(scope: !3462, file: !213, line: 1537, column: 9)
!3587 = !DILocation(line: 1537, column: 20, scope: !3586, atomGroup: 22, atomRank: 2)
!3588 = !DILocation(line: 1537, column: 20, scope: !3586, atomGroup: 22, atomRank: 1)
!3589 = !DILocation(line: 1538, column: 38, scope: !3590)
!3590 = distinct !DILexicalBlock(scope: !3586, file: !213, line: 1537, column: 26)
!3591 = !DILocation(line: 1538, column: 15, scope: !3590, atomGroup: 23, atomRank: 2)
!3592 = !DILocation(line: 1539, column: 17, scope: !3593, atomGroup: 24, atomRank: 2)
!3593 = distinct !DILexicalBlock(scope: !3590, file: !213, line: 1539, column: 13)
!3594 = !DILocation(line: 1539, column: 17, scope: !3593, atomGroup: 24, atomRank: 1)
!3595 = !DILocation(line: 1540, column: 49, scope: !3596)
!3596 = distinct !DILexicalBlock(scope: !3597, file: !213, line: 1540, column: 17)
!3597 = distinct !DILexicalBlock(scope: !3593, file: !213, line: 1539, column: 23)
!3598 = !DILocation(line: 1540, column: 41, scope: !3596)
!3599 = !DILocation(line: 1540, column: 17, scope: !3596)
!3600 = !DILocation(line: 1540, column: 17, scope: !3596, atomGroup: 25, atomRank: 2)
!3601 = !DILocation(line: 1540, column: 17, scope: !3596, atomGroup: 25, atomRank: 1)
!3602 = !DILocation(line: 1541, column: 51, scope: !3603)
!3603 = distinct !DILexicalBlock(scope: !3596, file: !213, line: 1540, column: 69)
!3604 = !DILocation(line: 1541, column: 17, scope: !3603)
!3605 = !DILocation(line: 1542, column: 17, scope: !3603, atomGroup: 26, atomRank: 1)
!3606 = !DILocation(line: 1546, column: 12, scope: !3462)
!3607 = !DILocation(line: 1546, column: 21, scope: !3462)
!3608 = !DILocation(line: 1546, column: 21, scope: !3462, atomGroup: 27, atomRank: 2)
!3609 = !DILocation(line: 1546, column: 21, scope: !3462, atomGroup: 27, atomRank: 1)
!3610 = !DILocation(line: 1547, column: 20, scope: !3462, atomGroup: 28, atomRank: 2)
!3611 = !DILocation(line: 1547, column: 5, scope: !3462, atomGroup: 28, atomRank: 1)
!3612 = !DILocation(line: 1549, column: 45, scope: !3613)
!3613 = distinct !DILexicalBlock(scope: !3462, file: !213, line: 1547, column: 26)
!3614 = !DILocation(line: 1549, column: 38, scope: !3613)
!3615 = !DILocation(line: 1549, column: 56, scope: !3613)
!3616 = !DILocation(line: 1549, column: 28, scope: !3613, atomGroup: 29, atomRank: 2)
!3617 = !DILocation(line: 1549, column: 16, scope: !3613)
!3618 = !DILocation(line: 1549, column: 26, scope: !3613, atomGroup: 29, atomRank: 1)
!3619 = !DILocation(line: 1550, column: 9, scope: !3613, atomGroup: 30, atomRank: 1)
!3620 = !DILocation(line: 1552, column: 45, scope: !3613)
!3621 = !DILocation(line: 1552, column: 38, scope: !3613)
!3622 = !DILocation(line: 1552, column: 56, scope: !3613)
!3623 = !DILocation(line: 1552, column: 28, scope: !3613, atomGroup: 31, atomRank: 2)
!3624 = !DILocation(line: 1552, column: 16, scope: !3613)
!3625 = !DILocation(line: 1552, column: 26, scope: !3613, atomGroup: 31, atomRank: 1)
!3626 = !DILocation(line: 1553, column: 9, scope: !3613, atomGroup: 32, atomRank: 1)
!3627 = !DILocation(line: 1558, column: 1, scope: !3462)
!3628 = !DILocation(line: 1558, column: 1, scope: !3462, atomGroup: 34, atomRank: 1)
!3629 = !DISubprogram(name: "ColSweep_FromCapsule", scope: !213, file: !213, line: 150, type: !3630, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3630 = !DISubroutineType(types: !3631)
!3631 = !{null, !3329, !1604}
!3632 = !DISubprogram(name: "BtlStage_GetZone", scope: !213, file: !213, line: 155, type: !3633, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3633 = !DISubroutineType(types: !3634)
!3634 = !{!251, !18}
!3635 = !DISubprogram(name: "StgCol_SetModeAll", scope: !213, file: !213, line: 158, type: !1499, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3636 = !DISubprogram(name: "StgCol_SetModeObjects", scope: !213, file: !213, line: 159, type: !1499, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3637 = !DISubprogram(name: "StgCol_QueryZone", scope: !213, file: !213, line: 160, type: !3638, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3638 = !DISubroutineType(types: !3639)
!3639 = !{!18, !3640, !251, !1497, !251, !251}
!3640 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3471, size: 64)
!3641 = !DISubprogram(name: "StgCol_FirstBit", scope: !213, file: !213, line: 161, type: !3642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3642 = !DISubroutineType(types: !3643)
!3643 = !{!18, !8}
!3644 = !DISubprogram(name: "BtlStage_DamageObj", scope: !213, file: !213, line: 157, type: !1308, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3645 = !DISubprogram(name: "BtlStage_DestroyObj", scope: !213, file: !213, line: 156, type: !3646, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3646 = !DISubroutineType(types: !3647)
!3647 = !{!18, !18, !18, !563}
!3648 = !DISubprogram(name: "Port_StoryTechniqueDonor", scope: !213, file: !213, line: 1572, type: !1447, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3649 = distinct !DISubprogram(name: "Port_TerrainTechniqueContact", scope: !213, file: !213, line: 1740, type: !3650, scopeLine: 1740, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3652, keyInstructions: true)
!3650 = !DISubroutineType(types: !3651)
!3651 = !{null, !251, !251, !19}
!3652 = !{!3653, !3654, !3655, !3656, !3657, !3658, !3659, !3660, !3661, !3662, !3663, !3664, !3665, !3666, !3667, !3685, !3688, !3689, !3690, !3691, !3692, !3693, !3694, !3695, !3696, !3697, !3698, !3699, !3700, !3701, !3702, !3703, !3704, !3708, !3709, !3710, !3711, !3712, !3715, !3716, !3718, !3719, !3720, !3723, !3724, !3725, !3726, !3727, !3729, !3732, !3733, !3734}
!3653 = !DILocalVariable(name: "raw", arg: 1, scope: !3649, file: !213, line: 1740, type: !251)
!3654 = !DILocalVariable(name: "point", arg: 2, scope: !3649, file: !213, line: 1740, type: !251)
!3655 = !DILocalVariable(name: "stageHit", arg: 3, scope: !3649, file: !213, line: 1740, type: !19)
!3656 = !DILocalVariable(name: "r", scope: !3649, file: !213, line: 1740, type: !1972)
!3657 = !DILocalVariable(name: "p", scope: !3649, file: !213, line: 1740, type: !1617)
!3658 = !DILocalVariable(name: "d", scope: !3649, file: !213, line: 1740, type: !204)
!3659 = !DILocalVariable(name: "fx", scope: !3649, file: !213, line: 1740, type: !19)
!3660 = !DILocalVariable(name: "kind", scope: !3649, file: !213, line: 1740, type: !19)
!3661 = !DILocalVariable(name: "cls", scope: !3649, file: !213, line: 1740, type: !19)
!3662 = !DILocalVariable(name: "scale", scope: !3649, file: !213, line: 1740, type: !11)
!3663 = !DILocalVariable(name: "powerScale", scope: !3649, file: !213, line: 1740, type: !11)
!3664 = !DILocalVariable(name: "base", scope: !3649, file: !213, line: 1740, type: !11)
!3665 = !DILocalVariable(name: "beamEndY", scope: !3649, file: !213, line: 1740, type: !11)
!3666 = !DILocalVariable(name: "g", scope: !3649, file: !213, line: 1740, type: !163)
!3667 = !DILocalVariable(name: "e", scope: !3649, file: !213, line: 1740, type: !3668)
!3668 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdEvent", file: !3669, line: 28, baseType: !3670)
!3669 = !DIFile(filename: "port/include/mod_terrain_dynamic.h", directory: "/src")
!3670 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !3669, line: 28, size: 416, elements: !3671)
!3671 = !{!3672, !3673, !3674, !3675, !3676, !3677, !3678, !3679, !3680, !3681, !3682, !3683, !3684}
!3672 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !3670, file: !3669, line: 28, baseType: !19, size: 32)
!3673 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !3670, file: !3669, line: 28, baseType: !19, size: 32, offset: 32)
!3674 = !DIDerivedType(tag: DW_TAG_member, name: "fx", scope: !3670, file: !3669, line: 28, baseType: !19, size: 32, offset: 64)
!3675 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !3670, file: !3669, line: 28, baseType: !19, size: 32, offset: 96)
!3676 = !DIDerivedType(tag: DW_TAG_member, name: "ax", scope: !3670, file: !3669, line: 28, baseType: !11, size: 32, offset: 128)
!3677 = !DIDerivedType(tag: DW_TAG_member, name: "ay", scope: !3670, file: !3669, line: 28, baseType: !11, size: 32, offset: 160)
!3678 = !DIDerivedType(tag: DW_TAG_member, name: "az", scope: !3670, file: !3669, line: 28, baseType: !11, size: 32, offset: 192)
!3679 = !DIDerivedType(tag: DW_TAG_member, name: "bx", scope: !3670, file: !3669, line: 28, baseType: !11, size: 32, offset: 224)
!3680 = !DIDerivedType(tag: DW_TAG_member, name: "bz", scope: !3670, file: !3669, line: 28, baseType: !11, size: 32, offset: 256)
!3681 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !3670, file: !3669, line: 28, baseType: !11, size: 32, offset: 288)
!3682 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !3670, file: !3669, line: 28, baseType: !11, size: 32, offset: 320)
!3683 = !DIDerivedType(tag: DW_TAG_member, name: "sx", scope: !3670, file: !3669, line: 28, baseType: !11, size: 32, offset: 352)
!3684 = !DIDerivedType(tag: DW_TAG_member, name: "sz", scope: !3670, file: !3669, line: 28, baseType: !11, size: 32, offset: 384)
!3685 = !DILocalVariable(name: "c", scope: !3686, file: !213, line: 1748, type: !194)
!3686 = distinct !DILexicalBlock(scope: !3687, file: !213, line: 1748, column: 22)
!3687 = distinct !DILexicalBlock(scope: !3649, file: !213, line: 1748, column: 5)
!3688 = !DILocalVariable(name: "dx", scope: !3686, file: !213, line: 1748, type: !11)
!3689 = !DILocalVariable(name: "dz", scope: !3686, file: !213, line: 1748, type: !11)
!3690 = !DILocalVariable(name: "dy", scope: !3686, file: !213, line: 1748, type: !11)
!3691 = !DILocalVariable(name: "length", scope: !3686, file: !213, line: 1748, type: !11)
!3692 = !DILocalVariable(name: "radius", scope: !3686, file: !213, line: 1748, type: !11)
!3693 = !DILocalVariable(name: "i", scope: !3686, file: !213, line: 1748, type: !19)
!3694 = !DILocalVariable(name: "first", scope: !3686, file: !213, line: 1748, type: !19)
!3695 = !DILocalVariable(name: "last", scope: !3686, file: !213, line: 1748, type: !19)
!3696 = !DILocalVariable(name: "run", scope: !3686, file: !213, line: 1748, type: !19)
!3697 = !DILocalVariable(name: "best", scope: !3686, file: !213, line: 1748, type: !19)
!3698 = !DILocalVariable(name: "begin", scope: !3686, file: !213, line: 1748, type: !19)
!3699 = !DILocalVariable(name: "steps", scope: !3686, file: !213, line: 1748, type: !19)
!3700 = !DILocalVariable(name: "ga", scope: !3686, file: !213, line: 1748, type: !163)
!3701 = !DILocalVariable(name: "gb", scope: !3686, file: !213, line: 1748, type: !163)
!3702 = !DILocalVariable(name: "runStart", scope: !3686, file: !213, line: 1748, type: !163)
!3703 = !DILocalVariable(name: "tmp", scope: !3686, file: !213, line: 1748, type: !163)
!3704 = !DILocalVariable(name: "t", scope: !3705, file: !213, line: 1750, type: !11)
!3705 = distinct !DILexicalBlock(scope: !3706, file: !213, line: 1750, column: 38)
!3706 = distinct !DILexicalBlock(scope: !3707, file: !213, line: 1750, column: 17)
!3707 = distinct !DILexicalBlock(scope: !3686, file: !213, line: 1750, column: 6)
!3708 = !DILocalVariable(name: "x", scope: !3705, file: !213, line: 1750, type: !11)
!3709 = !DILocalVariable(name: "y", scope: !3705, file: !213, line: 1750, type: !11)
!3710 = !DILocalVariable(name: "z", scope: !3705, file: !213, line: 1750, type: !11)
!3711 = !DILocalVariable(name: "ok", scope: !3705, file: !213, line: 1750, type: !19)
!3712 = !DILocalVariable(name: "t", scope: !3713, file: !213, line: 1753, type: !11)
!3713 = distinct !DILexicalBlock(scope: !3714, file: !213, line: 1753, column: 26)
!3714 = distinct !DILexicalBlock(scope: !3686, file: !213, line: 1753, column: 6)
!3715 = !DILocalVariable(name: "u", scope: !3713, file: !213, line: 1753, type: !11)
!3716 = !DILocalVariable(name: "lx", scope: !3717, file: !213, line: 1753, type: !11)
!3717 = distinct !DILexicalBlock(scope: !3713, file: !213, line: 1753, column: 195)
!3718 = !DILocalVariable(name: "lz", scope: !3717, file: !213, line: 1753, type: !11)
!3719 = !DILocalVariable(name: "ll", scope: !3717, file: !213, line: 1753, type: !11)
!3720 = !DILocalVariable(name: "sphere", scope: !3721, file: !213, line: 1755, type: !193)
!3721 = distinct !DILexicalBlock(scope: !3722, file: !213, line: 1755, column: 28)
!3722 = distinct !DILexicalBlock(scope: !3687, file: !213, line: 1755, column: 11)
!3723 = !DILocalVariable(name: "physical", scope: !3721, file: !213, line: 1755, type: !11)
!3724 = !DILocalVariable(name: "shapeScale", scope: !3721, file: !213, line: 1755, type: !11)
!3725 = !DILocalVariable(name: "radius", scope: !3721, file: !213, line: 1755, type: !11)
!3726 = !DILocalVariable(name: "clearance", scope: !3721, file: !213, line: 1755, type: !11)
!3727 = !DILocalVariable(name: "__r2l27", scope: !3728, file: !213, line: 1757, type: !11)
!3728 = distinct !DILexicalBlock(scope: !3721, file: !213, line: 1757, column: 11)
!3729 = !DILocalVariable(name: "lx", scope: !3730, file: !213, line: 1761, type: !11)
!3730 = distinct !DILexicalBlock(scope: !3731, file: !213, line: 1761, column: 59)
!3731 = distinct !DILexicalBlock(scope: !3649, file: !213, line: 1761, column: 49)
!3732 = !DILocalVariable(name: "lz", scope: !3730, file: !213, line: 1761, type: !11)
!3733 = !DILocalVariable(name: "ll", scope: !3730, file: !213, line: 1761, type: !11)
!3734 = !DILocalVariable(name: "m", scope: !3730, file: !213, line: 1761, type: !11)
!3735 = distinct !DIAssignID()
!3736 = distinct !DIAssignID()
!3737 = !DILocation(line: 0, scope: !3649)
!3738 = distinct !DIAssignID()
!3739 = distinct !DIAssignID()
!3740 = !DILocation(line: 0, scope: !3686)
!3741 = distinct !DIAssignID()
!3742 = distinct !DIAssignID()
!3743 = !DILocation(line: 1740, column: 97, scope: !3649, atomGroup: 1, atomRank: 2)
!3744 = !DILocation(line: 1740, column: 129, scope: !3649, atomGroup: 2, atomRank: 2)
!3745 = !DILocation(line: 1740, column: 222, scope: !3649)
!3746 = !DILocation(line: 1740, column: 237, scope: !3649)
!3747 = !DILocation(line: 1741, column: 6, scope: !3748)
!3748 = distinct !DILexicalBlock(scope: !3649, file: !213, line: 1741, column: 5)
!3749 = !DILocation(line: 1741, column: 6, scope: !3748, atomGroup: 4, atomRank: 2)
!3750 = !DILocation(line: 1741, column: 27, scope: !3748, atomGroup: 4, atomRank: 1)
!3751 = !DILocation(line: 1741, column: 40, scope: !3748)
!3752 = !DILocation(line: 1741, column: 44, scope: !3748, atomGroup: 7, atomRank: 2)
!3753 = !DILocation(line: 1741, column: 47, scope: !3748, atomGroup: 7, atomRank: 1)
!3754 = !DILocation(line: 1741, column: 53, scope: !3748)
!3755 = !DILocation(line: 1741, column: 50, scope: !3748, atomGroup: 8, atomRank: 2)
!3756 = !DILocation(line: 1741, column: 56, scope: !3748, atomGroup: 8, atomRank: 1)
!3757 = !DILocation(line: 1741, column: 67, scope: !3748)
!3758 = !DILocation(line: 1741, column: 59, scope: !3748, atomGroup: 9, atomRank: 2)
!3759 = !DILocation(line: 1741, column: 70, scope: !3748, atomGroup: 9, atomRank: 1)
!3760 = !DILocation(line: 1741, column: 76, scope: !3748)
!3761 = !DILocation(line: 1741, column: 82, scope: !3748)
!3762 = !DILocation(line: 1741, column: 73, scope: !3748, atomGroup: 10, atomRank: 2)
!3763 = !DILocation(line: 1741, column: 70, scope: !3748, atomGroup: 10, atomRank: 1)
!3764 = !DILocation(line: 1742, column: 51, scope: !3649)
!3765 = !DILocation(line: 1742, column: 51, scope: !3649, atomGroup: 13, atomRank: 3)
!3766 = !DILocation(line: 1742, column: 88, scope: !3649)
!3767 = !DILocation(line: 1742, column: 88, scope: !3649, atomGroup: 14, atomRank: 3)
!3768 = !DILocation(line: 1742, column: 120, scope: !3649)
!3769 = !DILocation(line: 1742, column: 120, scope: !3649, atomGroup: 15, atomRank: 3)
!3770 = !DILocation(line: 1742, column: 154, scope: !3649)
!3771 = !DILocation(line: 1742, column: 154, scope: !3649, atomGroup: 16, atomRank: 2)
!3772 = !DILocation(line: 1742, column: 230, scope: !3649)
!3773 = !DILocalVariable(name: "actor", arg: 1, scope: !3774, file: !213, line: 1727, type: !19)
!3774 = distinct !DISubprogram(name: "td_actor_power_milli", scope: !213, file: !213, line: 1727, type: !1447, scopeLine: 1727, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3775, keyInstructions: true)
!3775 = !{!3773, !3776, !3778}
!3776 = !DILocalVariable(name: "__r2l25", scope: !3777, file: !213, line: 1727, type: !19)
!3777 = distinct !DILexicalBlock(scope: !3774, file: !213, line: 1727, column: 205)
!3778 = !DILocalVariable(name: "__r2l26", scope: !3777, file: !213, line: 1727, type: !19)
!3779 = !DILocation(line: 0, scope: !3774, inlinedAt: !3780)
!3780 = distinct !DILocation(line: 1742, column: 206, scope: !3649)
!3781 = !DILocation(line: 1727, column: 164, scope: !3782, inlinedAt: !3780, atomGroup: 1, atomRank: 1)
!3782 = distinct !DILexicalBlock(scope: !3774, file: !213, line: 1727, column: 157)
!3783 = !DILocation(line: 1727, column: 230, scope: !3777, inlinedAt: !3780, atomGroup: 5, atomRank: 2)
!3784 = !DILocation(line: 0, scope: !3777, inlinedAt: !3780)
!3785 = !DILocation(line: 1727, column: 284, scope: !3777, inlinedAt: !3780, atomGroup: 6, atomRank: 2)
!3786 = !DILocation(line: 1727, column: 313, scope: !3777, inlinedAt: !3780, atomGroup: 4, atomRank: 2)
!3787 = !DILocalVariable(name: "mantissa", scope: !3788, file: !3789, line: 5, type: !3796)
!3788 = distinct !DISubprogram(name: "TP_Milli", scope: !3789, file: !3789, line: 5, type: !3790, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3792, keyInstructions: true)
!3789 = !DIFile(filename: "port/include/mod_terrain_power.h", directory: "/src")
!3790 = !DISubroutineType(types: !3791)
!3791 = !{!19, !7}
!3792 = !{!3793, !3787, !3794, !3795}
!3793 = !DILocalVariable(name: "power", arg: 1, scope: !3788, file: !3789, line: 5, type: !7)
!3794 = !DILocalVariable(name: "decades", scope: !3788, file: !3789, line: 5, type: !19)
!3795 = !DILocalVariable(name: "f", scope: !3788, file: !3789, line: 5, type: !11)
!3796 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !19)
!3797 = !DILocation(line: 0, scope: !3788, inlinedAt: !3798)
!3798 = distinct !DILocation(line: 1727, column: 195, scope: !3774, inlinedAt: !3780)
!3799 = !DILocation(line: 5, column: 38, scope: !3788, inlinedAt: !3798)
!3800 = !DILocation(line: 5, column: 90, scope: !3801, inlinedAt: !3798, atomGroup: 2, atomRank: 2)
!3801 = distinct !DILexicalBlock(scope: !3788, file: !3789, line: 5, column: 85)
!3802 = !DILocation(line: 5, column: 90, scope: !3801, inlinedAt: !3798, atomGroup: 2, atomRank: 1)
!3803 = !DILocation(line: 5, column: 117, scope: !3788, inlinedAt: !3798, atomGroup: 192, atomRank: 1)
!3804 = !DILocation(line: 5, column: 106, scope: !3788, inlinedAt: !3798, atomGroup: 193, atomRank: 1)
!3805 = !DILocation(line: 5, column: 135, scope: !3806, inlinedAt: !3798, atomGroup: 6, atomRank: 2)
!3806 = distinct !DILexicalBlock(scope: !3788, file: !3789, line: 5, column: 129)
!3807 = !DILocation(line: 5, column: 147, scope: !3806, inlinedAt: !3798, atomGroup: 7, atomRank: 2)
!3808 = !DILocation(line: 5, column: 117, scope: !3788, inlinedAt: !3798, atomGroup: 4, atomRank: 1)
!3809 = !DILocation(line: 5, column: 106, scope: !3788, inlinedAt: !3798, atomGroup: 5, atomRank: 1)
!3810 = distinct !{!3810, !3811, !3812}
!3811 = !DILocation(line: 5, column: 106, scope: !3788, inlinedAt: !3798)
!3812 = !DILocation(line: 5, column: 150, scope: !3788, inlinedAt: !3798)
!3813 = !DILocation(line: 5, column: 188, scope: !3788, inlinedAt: !3798)
!3814 = !DILocation(line: 5, column: 160, scope: !3788, inlinedAt: !3798, atomGroup: 8, atomRank: 2)
!3815 = !DILocation(line: 5, scope: !3788, inlinedAt: !3798, atomGroup: 1, atomRank: 1)
!3816 = !DILocation(line: 5, column: 159, scope: !3788, inlinedAt: !3798, atomGroup: 8, atomRank: 1)
!3817 = distinct !DIAssignID()
!3818 = !DILocation(line: 5, column: 220, scope: !3788, inlinedAt: !3798)
!3819 = !DILocation(line: 5, column: 213, scope: !3788, inlinedAt: !3798)
!3820 = !DILocation(line: 5, column: 203, scope: !3788, inlinedAt: !3798)
!3821 = !DILocation(line: 5, column: 229, scope: !3788, inlinedAt: !3798)
!3822 = !DILocation(line: 5, column: 202, scope: !3788, inlinedAt: !3798)
!3823 = !DILocation(line: 5, column: 186, scope: !3788, inlinedAt: !3798, atomGroup: 9, atomRank: 2)
!3824 = !DILocation(line: 5, column: 249, scope: !3825, inlinedAt: !3798, atomGroup: 10, atomRank: 2)
!3825 = distinct !DILexicalBlock(scope: !3788, file: !3789, line: 5, column: 248)
!3826 = !DILocation(line: 5, column: 249, scope: !3825, inlinedAt: !3798, atomGroup: 10, atomRank: 1)
!3827 = !DILocation(line: 5, column: 284, scope: !3828, inlinedAt: !3798, atomGroup: 12, atomRank: 2)
!3828 = distinct !DILexicalBlock(scope: !3788, file: !3789, line: 5, column: 283)
!3829 = !DILocation(line: 5, column: 284, scope: !3828, inlinedAt: !3798, atomGroup: 12, atomRank: 1)
!3830 = !DILocation(line: 5, column: 329, scope: !3788, inlinedAt: !3798)
!3831 = !DILocation(line: 5, column: 343, scope: !3788, inlinedAt: !3798, atomGroup: 14, atomRank: 3)
!3832 = !DILocation(line: 5, column: 322, scope: !3788, inlinedAt: !3798, atomGroup: 14, atomRank: 2)
!3833 = !DILocation(line: 1742, column: 199, scope: !3649)
!3834 = !DILocation(line: 1742, column: 236, scope: !3649, atomGroup: 17, atomRank: 2)
!3835 = !DILocation(line: 5, column: 315, scope: !3788, inlinedAt: !3798, atomGroup: 14, atomRank: 1)
!3836 = !DILocation(line: 5, scope: !3788, inlinedAt: !3798, atomGroup: 3, atomRank: 1)
!3837 = !DILocation(line: 5, column: 359, scope: !3788, inlinedAt: !3798)
!3838 = !DILocation(line: 1727, column: 188, scope: !3774, inlinedAt: !3780, atomGroup: 4, atomRank: 1)
!3839 = !DILocation(line: 1727, scope: !3774, inlinedAt: !3780, atomGroup: 3, atomRank: 1)
!3840 = !DILocation(line: 1743, column: 9, scope: !3841, atomGroup: 18, atomRank: 2)
!3841 = distinct !DILexicalBlock(scope: !3649, file: !213, line: 1743, column: 5)
!3842 = !DILocation(line: 1743, column: 12, scope: !3841, atomGroup: 18, atomRank: 1)
!3843 = !DILocation(line: 1743, column: 28, scope: !3841, atomGroup: 20, atomRank: 2)
!3844 = !DILocation(line: 1743, column: 31, scope: !3841, atomGroup: 20, atomRank: 1)
!3845 = !DILocation(line: 1745, column: 7, scope: !3846, atomGroup: 23, atomRank: 2)
!3846 = distinct !DILexicalBlock(scope: !3649, file: !213, line: 1745, column: 5)
!3847 = !DILocation(line: 1745, column: 9, scope: !3846, atomGroup: 23, atomRank: 1)
!3848 = !DILocation(line: 1745, column: 200, scope: !3846)
!3849 = !DILocation(line: 1745, column: 356, scope: !3846)
!3850 = !DILocation(line: 1745, column: 366, scope: !3846, atomGroup: 24, atomRank: 2)
!3851 = !DILocation(line: 1745, column: 371, scope: !3846, atomGroup: 24, atomRank: 1)
!3852 = !DILocation(line: 1745, column: 386, scope: !3853)
!3853 = distinct !DILexicalBlock(scope: !3846, file: !213, line: 1745, column: 382)
!3854 = !DILocation(line: 1745, column: 386, scope: !3853, atomGroup: 26, atomRank: 3)
!3855 = !DILocation(line: 1745, column: 424, scope: !3853)
!3856 = !DILocation(line: 1745, column: 424, scope: !3853, atomGroup: 27, atomRank: 2)
!3857 = !DILocation(line: 1746, column: 7, scope: !3858, atomGroup: 28, atomRank: 2)
!3858 = distinct !DILexicalBlock(scope: !3649, file: !213, line: 1746, column: 5)
!3859 = !DILocation(line: 1746, column: 9, scope: !3858, atomGroup: 28, atomRank: 1)
!3860 = !DILocation(line: 1746, column: 200, scope: !3858)
!3861 = !DILocation(line: 1746, column: 356, scope: !3858)
!3862 = !DILocation(line: 1746, column: 366, scope: !3858, atomGroup: 29, atomRank: 2)
!3863 = !DILocation(line: 1746, column: 371, scope: !3858, atomGroup: 29, atomRank: 1)
!3864 = !DILocation(line: 1747, column: 9, scope: !3649, atomGroup: 33, atomRank: 2)
!3865 = !DILocation(line: 1747, column: 7, scope: !3649, atomGroup: 33, atomRank: 1)
!3866 = !DILocation(line: 1747, column: 18, scope: !3649, atomGroup: 34, atomRank: 1)
!3867 = !DILocation(line: 1747, column: 28, scope: !3649)
!3868 = !DILocation(line: 1747, column: 55, scope: !3649, atomGroup: 36, atomRank: 2)
!3869 = !DILocation(line: 1747, column: 7, scope: !3649, atomGroup: 32, atomRank: 3)
!3870 = !DILocalVariable(name: "a", arg: 1, scope: !3871, file: !3669, line: 36, type: !11)
!3871 = distinct !DISubprogram(name: "td_clamp", scope: !3669, file: !3669, line: 36, type: !3872, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3874, keyInstructions: true)
!3872 = !DISubroutineType(types: !3873)
!3873 = !{!11, !11, !11, !11}
!3874 = !{!3870, !3875, !3876}
!3875 = !DILocalVariable(name: "l", arg: 2, scope: !3871, file: !3669, line: 36, type: !11)
!3876 = !DILocalVariable(name: "h", arg: 3, scope: !3871, file: !3669, line: 36, type: !11)
!3877 = !DILocation(line: 0, scope: !3871, inlinedAt: !3878)
!3878 = distinct !DILocation(line: 1747, column: 55, scope: !3649)
!3879 = !DILocation(line: 36, column: 56, scope: !3871, inlinedAt: !3878, atomGroup: 2, atomRank: 2)
!3880 = !DILocation(line: 36, column: 55, scope: !3871, inlinedAt: !3878, atomGroup: 2, atomRank: 1)
!3881 = !DILocation(line: 1747, column: 99, scope: !3649)
!3882 = !DILocation(line: 1747, column: 133, scope: !3649, atomGroup: 37, atomRank: 2)
!3883 = !DILocation(line: 1747, column: 124, scope: !3649)
!3884 = !DILocation(line: 1747, column: 129, scope: !3649, atomGroup: 37, atomRank: 1)
!3885 = distinct !DIAssignID()
!3886 = !DILocation(line: 1747, column: 141, scope: !3649)
!3887 = !DILocation(line: 1747, column: 143, scope: !3649, atomGroup: 38, atomRank: 1)
!3888 = distinct !DIAssignID()
!3889 = !DILocation(line: 1748, column: 14, scope: !3687)
!3890 = !DILocation(line: 1748, column: 18, scope: !3687, atomGroup: 39, atomRank: 1)
!3891 = !DILocation(line: 1748, column: 64, scope: !3686, atomGroup: 40, atomRank: 2)
!3892 = !DILocation(line: 1748, column: 78, scope: !3686)
!3893 = !DILocation(line: 1748, column: 82, scope: !3686)
!3894 = !DILocation(line: 1748, column: 93, scope: !3686)
!3895 = !DILocation(line: 1748, column: 83, scope: !3686, atomGroup: 41, atomRank: 2)
!3896 = !DILocation(line: 1748, column: 105, scope: !3686)
!3897 = !DILocation(line: 1748, column: 116, scope: !3686)
!3898 = !DILocation(line: 1748, column: 106, scope: !3686, atomGroup: 42, atomRank: 2)
!3899 = !DILocation(line: 1748, column: 128, scope: !3686)
!3900 = !DILocation(line: 1748, column: 139, scope: !3686)
!3901 = !DILocation(line: 1748, column: 129, scope: !3686, atomGroup: 43, atomRank: 2)
!3902 = !DILocation(line: 1748, column: 161, scope: !3686)
!3903 = !DILocation(line: 1748, column: 167, scope: !3686)
!3904 = !DILocation(line: 1748, column: 164, scope: !3686)
!3905 = !DILocation(line: 1748, column: 148, scope: !3686, atomGroup: 44, atomRank: 2)
!3906 = !DILocation(line: 1748, column: 191, scope: !3686)
!3907 = !DILocation(line: 1748, column: 197, scope: !3686)
!3908 = !DILocation(line: 0, scope: !3871, inlinedAt: !3909)
!3909 = distinct !DILocation(line: 1748, column: 179, scope: !3686)
!3910 = !DILocation(line: 36, column: 56, scope: !3871, inlinedAt: !3909, atomGroup: 2, atomRank: 2)
!3911 = !DILocation(line: 36, column: 55, scope: !3871, inlinedAt: !3909, atomGroup: 2, atomRank: 1)
!3912 = !DILocation(line: 1748, column: 293, scope: !3686)
!3913 = !DILocalVariable(name: "a", arg: 1, scope: !3914, file: !3669, line: 35, type: !11)
!3914 = distinct !DISubprogram(name: "td_max", scope: !3669, file: !3669, line: 35, type: !3915, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3917, keyInstructions: true)
!3915 = !DISubroutineType(types: !3916)
!3916 = !{!11, !11, !11}
!3917 = !{!3913, !3918}
!3918 = !DILocalVariable(name: "b", arg: 2, scope: !3914, file: !3669, line: 35, type: !11)
!3919 = !DILocation(line: 0, scope: !3914, inlinedAt: !3920)
!3920 = distinct !DILocation(line: 1748, column: 280, scope: !3686)
!3921 = !DILocation(line: 1748, column: 324, scope: !3686)
!3922 = !DILocation(line: 1748, column: 337, scope: !3686, atomGroup: 52, atomRank: 1)
!3923 = distinct !DIAssignID()
!3924 = distinct !DIAssignID()
!3925 = !DILocation(line: 1748, column: 351, scope: !3686, atomGroup: 54, atomRank: 1)
!3926 = distinct !DIAssignID()
!3927 = !DILocation(line: 1750, column: 12, scope: !3707, atomGroup: 59, atomRank: 2)
!3928 = !DILocation(line: 1750, column: 12, scope: !3707, atomGroup: 59, atomRank: 1)
!3929 = !DILocation(line: 35, column: 46, scope: !3914, inlinedAt: !3920, atomGroup: 2, atomRank: 2)
!3930 = !DILocation(line: 35, column: 45, scope: !3914, inlinedAt: !3920, atomGroup: 2, atomRank: 1)
!3931 = !DILocation(line: 1748, column: 279, scope: !3686, atomGroup: 51, atomRank: 3)
!3932 = !DILocation(line: 1748, column: 267, scope: !3686, atomGroup: 51, atomRank: 2)
!3933 = !DILocation(line: 1749, column: 11, scope: !3934, atomGroup: 55, atomRank: 1)
!3934 = distinct !DILexicalBlock(scope: !3686, file: !213, line: 1749, column: 6)
!3935 = !DILocation(line: 1749, column: 32, scope: !3936, atomGroup: 57, atomRank: 1)
!3936 = distinct !DILexicalBlock(scope: !3686, file: !213, line: 1749, column: 27)
!3937 = !DILocation(line: 1750, column: 17, scope: !3707, atomGroup: 202, atomRank: 1)
!3938 = !DILocation(line: 1750, column: 47, scope: !3705)
!3939 = !DILocation(line: 1750, column: 55, scope: !3705, atomGroup: 63, atomRank: 2)
!3940 = !DILocation(line: 0, scope: !3705)
!3941 = !DILocation(line: 1750, column: 98, scope: !3705)
!3942 = !DILocation(line: 1750, column: 102, scope: !3705)
!3943 = !DILocation(line: 1750, column: 99, scope: !3705, atomGroup: 65, atomRank: 2)
!3944 = !DILocation(line: 1750, column: 136, scope: !3705)
!3945 = !DILocalVariable(name: "a", arg: 1, scope: !3946, file: !3669, line: 34, type: !11)
!3946 = distinct !DISubprogram(name: "td_min", scope: !3669, file: !3669, line: 34, type: !3915, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3947, keyInstructions: true)
!3947 = !{!3945, !3948}
!3948 = !DILocalVariable(name: "b", arg: 2, scope: !3946, file: !3669, line: 34, type: !11)
!3949 = !DILocation(line: 0, scope: !3946, inlinedAt: !3950)
!3950 = distinct !DILocation(line: 1750, column: 139, scope: !3705)
!3951 = !DILocation(line: 1750, column: 138, scope: !3705, atomGroup: 68, atomRank: 2)
!3952 = !DILocation(line: 1750, column: 170, scope: !3705, atomGroup: 68, atomRank: 1)
!3953 = !DILocation(line: 1750, column: 116, scope: !3705)
!3954 = !DILocation(line: 1750, column: 80, scope: !3705)
!3955 = !DILocation(line: 1750, column: 120, scope: !3705)
!3956 = !DILocation(line: 1750, column: 117, scope: !3705, atomGroup: 66, atomRank: 2)
!3957 = !DILocation(line: 1750, column: 84, scope: !3705)
!3958 = !DILocation(line: 1750, column: 81, scope: !3705, atomGroup: 64, atomRank: 2)
!3959 = !DILocation(line: 1750, column: 196, scope: !3705)
!3960 = !DILocation(line: 1750, column: 172, scope: !3705)
!3961 = !DILocation(line: 1750, column: 172, scope: !3705, atomGroup: 69, atomRank: 2)
!3962 = !DILocation(line: 1750, column: 212, scope: !3705, atomGroup: 69, atomRank: 1)
!3963 = !DILocation(line: 1750, column: 218, scope: !3705)
!3964 = !DILocation(line: 1750, column: 219, scope: !3705)
!3965 = !DILocation(line: 1750, column: 221, scope: !3705, atomGroup: 70, atomRank: 2)
!3966 = !DILocation(line: 1750, column: 225, scope: !3705, atomGroup: 70, atomRank: 1)
!3967 = !DILocation(line: 1751, column: 15, scope: !3968, atomGroup: 72, atomRank: 2)
!3968 = distinct !DILexicalBlock(scope: !3969, file: !213, line: 1751, column: 14)
!3969 = distinct !DILexicalBlock(scope: !3970, file: !213, line: 1751, column: 10)
!3970 = distinct !DILexicalBlock(scope: !3705, file: !213, line: 1751, column: 7)
!3971 = !DILocation(line: 1751, column: 14, scope: !3968, atomGroup: 72, atomRank: 1)
!3972 = !DILocation(line: 1751, column: 37, scope: !3973, atomGroup: 74, atomRank: 1)
!3973 = distinct !DILexicalBlock(scope: !3968, file: !213, line: 1751, column: 19)
!3974 = distinct !DIAssignID()
!3975 = !DILocation(line: 1751, column: 41, scope: !3973)
!3976 = !DILocation(line: 1751, column: 45, scope: !3969, atomGroup: 75, atomRank: 2)
!3977 = !DILocation(line: 1751, column: 54, scope: !3978, atomGroup: 76, atomRank: 2)
!3978 = distinct !DILexicalBlock(scope: !3969, file: !213, line: 1751, column: 51)
!3979 = !DILocation(line: 1751, column: 54, scope: !3978, atomGroup: 76, atomRank: 1)
!3980 = !DILocation(line: 1751, column: 92, scope: !3981, atomGroup: 80, atomRank: 1)
!3981 = distinct !DILexicalBlock(scope: !3978, file: !213, line: 1751, column: 60)
!3982 = distinct !DIAssignID()
!3983 = distinct !DIAssignID()
!3984 = !DILocation(line: 1751, column: 108, scope: !3981)
!3985 = !DILocation(line: 1748, column: 253, scope: !3686, atomGroup: 50, atomRank: 1)
!3986 = !DILocation(line: 1751, scope: !3970, atomGroup: 75, atomRank: 1)
!3987 = !DILocation(line: 1750, column: 35, scope: !3706, atomGroup: 83, atomRank: 2)
!3988 = !DILocation(line: 1750, column: 26, scope: !3706, atomGroup: 61, atomRank: 1)
!3989 = !DILocation(line: 1750, column: 17, scope: !3707, atomGroup: 62, atomRank: 1)
!3990 = distinct !{!3990, !3991, !3992}
!3991 = !DILocation(line: 1750, column: 17, scope: !3707)
!3992 = !DILocation(line: 1752, column: 3, scope: !3707)
!3993 = !DILocation(line: 1753, column: 10, scope: !3714, atomGroup: 85, atomRank: 2)
!3994 = !DILocation(line: 1753, column: 13, scope: !3714, atomGroup: 85, atomRank: 1)
!3995 = !DILocation(line: 1753, column: 49, scope: !3713)
!3996 = !DILocation(line: 1753, column: 61, scope: !3713, atomGroup: 88, atomRank: 2)
!3997 = !DILocation(line: 0, scope: !3713)
!3998 = !DILocation(line: 1753, column: 77, scope: !3713)
!3999 = !DILocation(line: 1753, column: 88, scope: !3713, atomGroup: 89, atomRank: 2)
!4000 = !DILocation(line: 1753, column: 108, scope: !3713, atomGroup: 90, atomRank: 1)
!4001 = distinct !DIAssignID()
!4002 = !DILocation(line: 1753, column: 125, scope: !3713)
!4003 = !DILocation(line: 1753, column: 129, scope: !3713)
!4004 = !DILocation(line: 1753, column: 126, scope: !3713, atomGroup: 91, atomRank: 2)
!4005 = !DILocation(line: 1753, column: 113, scope: !3713)
!4006 = !DILocation(line: 1753, column: 115, scope: !3713, atomGroup: 91, atomRank: 1)
!4007 = distinct !DIAssignID()
!4008 = !DILocation(line: 1753, column: 146, scope: !3713)
!4009 = !DILocation(line: 1753, column: 150, scope: !3713)
!4010 = !DILocation(line: 1753, column: 147, scope: !3713, atomGroup: 92, atomRank: 2)
!4011 = !DILocation(line: 1753, column: 134, scope: !3713)
!4012 = !DILocation(line: 1753, column: 136, scope: !3713, atomGroup: 92, atomRank: 1)
!4013 = distinct !DIAssignID()
!4014 = !DILocation(line: 1753, column: 167, scope: !3713)
!4015 = !DILocation(line: 1753, column: 171, scope: !3713)
!4016 = !DILocation(line: 1753, column: 168, scope: !3713, atomGroup: 93, atomRank: 2)
!4017 = !DILocation(line: 1753, column: 155, scope: !3713)
!4018 = !DILocation(line: 1753, column: 157, scope: !3713, atomGroup: 93, atomRank: 1)
!4019 = distinct !DIAssignID()
!4020 = !DILocation(line: 1753, column: 188, scope: !3713)
!4021 = !DILocation(line: 1753, column: 192, scope: !3713)
!4022 = !DILocation(line: 1753, column: 189, scope: !3713, atomGroup: 94, atomRank: 2)
!4023 = !DILocation(line: 1753, column: 176, scope: !3713)
!4024 = !DILocation(line: 1753, column: 178, scope: !3713, atomGroup: 94, atomRank: 1)
!4025 = distinct !DIAssignID()
!4026 = !DILocation(line: 1753, column: 209, scope: !3717, atomGroup: 95, atomRank: 2)
!4027 = !DILocation(line: 0, scope: !3717)
!4028 = !DILocation(line: 1753, column: 222, scope: !3717, atomGroup: 96, atomRank: 2)
!4029 = !DILocation(line: 1753, column: 244, scope: !3717)
!4030 = !DILocation(line: 1753, column: 250, scope: !3717)
!4031 = !DILocation(line: 1753, column: 247, scope: !3717)
!4032 = !DILocation(line: 1753, column: 231, scope: !3717, atomGroup: 97, atomRank: 2)
!4033 = !DILocation(line: 1753, column: 260, scope: !4034, atomGroup: 98, atomRank: 2)
!4034 = distinct !DILexicalBlock(scope: !3717, file: !213, line: 1753, column: 258)
!4035 = !DILocation(line: 1753, column: 260, scope: !4034, atomGroup: 98, atomRank: 1)
!4036 = !DILocation(line: 1753, column: 274, scope: !4037)
!4037 = distinct !DILexicalBlock(scope: !4034, file: !213, line: 1753, column: 266)
!4038 = !DILocation(line: 1753, column: 279, scope: !4037)
!4039 = !DILocation(line: 1753, column: 284, scope: !4037)
!4040 = !DILocation(line: 1753, column: 276, scope: !4037, atomGroup: 99, atomRank: 2)
!4041 = !DILocation(line: 1753, column: 271, scope: !4037, atomGroup: 99, atomRank: 1)
!4042 = distinct !DIAssignID()
!4043 = !DILocation(line: 1753, column: 295, scope: !4037)
!4044 = !DILocation(line: 1753, column: 300, scope: !4037)
!4045 = !DILocation(line: 1753, column: 305, scope: !4037)
!4046 = !DILocation(line: 1753, column: 297, scope: !4037, atomGroup: 100, atomRank: 2)
!4047 = !DILocation(line: 1753, column: 292, scope: !4037, atomGroup: 100, atomRank: 1)
!4048 = distinct !DIAssignID()
!4049 = !DILocation(line: 1753, column: 332, scope: !4037)
!4050 = !DILocation(line: 1753, column: 338, scope: !4037)
!4051 = !DILocation(line: 1753, column: 343, scope: !4037)
!4052 = !DILocation(line: 1753, column: 322, scope: !4037, atomGroup: 101, atomRank: 2)
!4053 = !DILocation(line: 1753, column: 347, scope: !4037)
!4054 = !DILocation(line: 1753, scope: !3713, atomGroup: 87, atomRank: 1)
!4055 = !DILocation(line: 1753, column: 351, scope: !3713, atomGroup: 102, atomRank: 1)
!4056 = distinct !DIAssignID()
!4057 = distinct !DIAssignID()
!4058 = distinct !DIAssignID()
!4059 = !DILocation(line: 1753, column: 356, scope: !3713)
!4060 = !DILocation(line: 1753, column: 358, scope: !3713, atomGroup: 103, atomRank: 1)
!4061 = distinct !DIAssignID()
!4062 = !DILocation(line: 1753, column: 365, scope: !3713)
!4063 = !DILocation(line: 1753, column: 366, scope: !3713, atomGroup: 104, atomRank: 1)
!4064 = distinct !DIAssignID()
!4065 = !DILocation(line: 0, scope: !3946, inlinedAt: !4066)
!4066 = distinct !DILocation(line: 1753, column: 382, scope: !3713)
!4067 = !DILocation(line: 34, column: 46, scope: !3946, inlinedAt: !4066, atomGroup: 2, atomRank: 2)
!4068 = !DILocation(line: 34, column: 45, scope: !3946, inlinedAt: !4066, atomGroup: 2, atomRank: 1)
!4069 = distinct !DIAssignID()
!4070 = !DILocation(line: 1753, column: 414, scope: !3713)
!4071 = !DILocation(line: 1754, column: 13, scope: !4072, atomGroup: 106, atomRank: 2)
!4072 = distinct !DILexicalBlock(scope: !4073, file: !213, line: 1754, column: 12)
!4073 = distinct !DILexicalBlock(scope: !3714, file: !213, line: 1754, column: 8)
!4074 = !DILocation(line: 1754, column: 21, scope: !4072, atomGroup: 106, atomRank: 1)
!4075 = !DILocation(line: 1754, column: 24, scope: !4072)
!4076 = !DILocation(line: 1754, column: 24, scope: !4072, atomGroup: 107, atomRank: 2)
!4077 = !DILocation(line: 1754, column: 51, scope: !4072, atomGroup: 107, atomRank: 1)
!4078 = !DILocation(line: 1754, column: 55, scope: !4072)
!4079 = !DILocation(line: 1754, column: 60, scope: !4072)
!4080 = !DILocation(line: 1754, column: 56, scope: !4072)
!4081 = !DILocation(line: 1754, column: 66, scope: !4072)
!4082 = !DILocation(line: 1754, column: 72, scope: !4072)
!4083 = !DILocation(line: 1754, column: 61, scope: !4072, atomGroup: 108, atomRank: 2)
!4084 = !DILocation(line: 1754, column: 51, scope: !4072, atomGroup: 108, atomRank: 1)
!4085 = !DILocation(line: 1754, column: 104, scope: !4073, atomGroup: 110, atomRank: 2)
!4086 = !DILocation(line: 1754, column: 98, scope: !4073)
!4087 = !DILocation(line: 1754, column: 100, scope: !4073, atomGroup: 111, atomRank: 1)
!4088 = distinct !DIAssignID()
!4089 = !DILocation(line: 1754, column: 93, scope: !4073)
!4090 = !DILocation(line: 1754, column: 95, scope: !4073, atomGroup: 110, atomRank: 1)
!4091 = distinct !DIAssignID()
!4092 = !DILocation(line: 1754, column: 119, scope: !4073)
!4093 = !DILocation(line: 1754, column: 119, scope: !4073, atomGroup: 112, atomRank: 2)
!4094 = !DILocation(line: 1754, column: 113, scope: !4073)
!4095 = !DILocation(line: 1754, column: 115, scope: !4073, atomGroup: 113, atomRank: 1)
!4096 = distinct !DIAssignID()
!4097 = !DILocation(line: 1754, column: 108, scope: !4073)
!4098 = !DILocation(line: 1754, column: 110, scope: !4073, atomGroup: 112, atomRank: 1)
!4099 = distinct !DIAssignID()
!4100 = !DILocation(line: 1754, column: 123, scope: !4073)
!4101 = !DILocation(line: 1754, column: 125, scope: !4073, atomGroup: 114, atomRank: 1)
!4102 = distinct !DIAssignID()
!4103 = !DILocation(line: 0, scope: !3871, inlinedAt: !4104)
!4104 = distinct !DILocation(line: 1754, column: 134, scope: !4073)
!4105 = !DILocation(line: 36, column: 56, scope: !3871, inlinedAt: !4104, atomGroup: 2, atomRank: 2)
!4106 = !DILocation(line: 36, column: 55, scope: !3871, inlinedAt: !4104, atomGroup: 2, atomRank: 1)
!4107 = !DILocation(line: 1754, column: 132, scope: !4073)
!4108 = !DILocation(line: 1754, column: 133, scope: !4073, atomGroup: 115, atomRank: 1)
!4109 = distinct !DIAssignID()
!4110 = !DILocation(line: 1754, column: 184, scope: !4073, atomGroup: 116, atomRank: 2)
!4111 = !DILocation(line: 0, scope: !3714)
!4112 = !DILocation(line: 1755, column: 2, scope: !3687)
!4113 = !DILocation(line: 1755, column: 74, scope: !3721, atomGroup: 118, atomRank: 2)
!4114 = !DILocation(line: 0, scope: !3721)
!4115 = !DILocation(line: 1755, column: 99, scope: !3721)
!4116 = !DILocation(line: 1755, column: 99, scope: !3721, atomGroup: 119, atomRank: 2)
!4117 = !DILocation(line: 1755, column: 126, scope: !3721)
!4118 = !DILocation(line: 1755, column: 126, scope: !3721, atomGroup: 120, atomRank: 2)
!4119 = !DILocation(line: 1756, column: 204, scope: !4120)
!4120 = distinct !DILexicalBlock(scope: !3721, file: !213, line: 1756, column: 6)
!4121 = !DILocation(line: 1756, column: 369, scope: !4120)
!4122 = !DILocation(line: 1756, column: 379, scope: !4120, atomGroup: 121, atomRank: 2)
!4123 = !DILocation(line: 1756, column: 384, scope: !4120, atomGroup: 121, atomRank: 1)
!4124 = !DILocation(line: 1756, column: 615, scope: !4125)
!4125 = distinct !DILexicalBlock(scope: !3721, file: !213, line: 1756, column: 411)
!4126 = !DILocation(line: 1756, column: 786, scope: !4125)
!4127 = !DILocation(line: 1756, column: 796, scope: !4125, atomGroup: 124, atomRank: 2)
!4128 = !DILocation(line: 1756, column: 801, scope: !4125, atomGroup: 124, atomRank: 1)
!4129 = !DILocation(line: 1757, column: 47, scope: !3728)
!4130 = !DILocation(line: 1757, column: 62, scope: !3728)
!4131 = !DILocation(line: 0, scope: !3914, inlinedAt: !4132)
!4132 = distinct !DILocation(line: 1757, column: 36, scope: !3728)
!4133 = !DILocation(line: 35, column: 46, scope: !3914, inlinedAt: !4132, atomGroup: 2, atomRank: 2)
!4134 = !DILocation(line: 35, column: 45, scope: !3914, inlinedAt: !4132, atomGroup: 2, atomRank: 1)
!4135 = !DILocation(line: 1757, column: 74, scope: !3728, atomGroup: 128, atomRank: 2)
!4136 = !DILocation(line: 0, scope: !3728)
!4137 = !DILocation(line: 0, scope: !3871, inlinedAt: !4138)
!4138 = distinct !DILocation(line: 1757, column: 88, scope: !3728)
!4139 = !DILocation(line: 36, column: 56, scope: !3871, inlinedAt: !4138, atomGroup: 2, atomRank: 2)
!4140 = !DILocation(line: 36, column: 55, scope: !3871, inlinedAt: !4138, atomGroup: 2, atomRank: 1)
!4141 = !DILocation(line: 1758, column: 7, scope: !4142)
!4142 = distinct !DILexicalBlock(scope: !3721, file: !213, line: 1758, column: 6)
!4143 = !DILocation(line: 1758, column: 7, scope: !4142, atomGroup: 129, atomRank: 2)
!4144 = !DILocation(line: 1758, column: 6, scope: !4142, atomGroup: 129, atomRank: 1)
!4145 = !DILocation(line: 1758, column: 70, scope: !3721)
!4146 = !DILocation(line: 1758, column: 75, scope: !3721)
!4147 = !DILocation(line: 1758, column: 71, scope: !3721)
!4148 = !DILocation(line: 0, scope: !3914, inlinedAt: !4149)
!4149 = distinct !DILocation(line: 1758, column: 59, scope: !3721)
!4150 = !DILocation(line: 35, column: 46, scope: !3914, inlinedAt: !4149, atomGroup: 2, atomRank: 2)
!4151 = !DILocation(line: 35, column: 45, scope: !3914, inlinedAt: !4149, atomGroup: 2, atomRank: 1)
!4152 = !DILocation(line: 1758, column: 90, scope: !4153, atomGroup: 132, atomRank: 2)
!4153 = distinct !DILexicalBlock(scope: !3721, file: !213, line: 1758, column: 81)
!4154 = !DILocation(line: 1758, column: 90, scope: !4153, atomGroup: 132, atomRank: 1)
!4155 = !DILocation(line: 1759, column: 16, scope: !3721, atomGroup: 134, atomRank: 2)
!4156 = !DILocation(line: 1759, column: 10, scope: !3721)
!4157 = !DILocation(line: 1759, column: 12, scope: !3721, atomGroup: 135, atomRank: 1)
!4158 = distinct !DIAssignID()
!4159 = !DILocation(line: 1759, column: 5, scope: !3721)
!4160 = !DILocation(line: 1759, column: 7, scope: !3721, atomGroup: 134, atomRank: 1)
!4161 = distinct !DIAssignID()
!4162 = !DILocation(line: 1759, column: 31, scope: !3721)
!4163 = !DILocation(line: 1759, column: 31, scope: !3721, atomGroup: 136, atomRank: 2)
!4164 = !DILocation(line: 1759, column: 25, scope: !3721)
!4165 = !DILocation(line: 1759, column: 27, scope: !3721, atomGroup: 137, atomRank: 1)
!4166 = distinct !DIAssignID()
!4167 = !DILocation(line: 1759, column: 20, scope: !3721)
!4168 = !DILocation(line: 1759, column: 22, scope: !3721, atomGroup: 136, atomRank: 1)
!4169 = distinct !DIAssignID()
!4170 = !DILocation(line: 1759, column: 35, scope: !3721)
!4171 = !DILocation(line: 1759, column: 37, scope: !3721, atomGroup: 138, atomRank: 1)
!4172 = distinct !DIAssignID()
!4173 = !DILocation(line: 1759, column: 63, scope: !3721)
!4174 = !DILocation(line: 1759, column: 80, scope: !3721)
!4175 = !DILocation(line: 1759, column: 70, scope: !3721)
!4176 = !DILocation(line: 1759, column: 46, scope: !3721, atomGroup: 139, atomRank: 2)
!4177 = !DILocation(line: 1759, column: 44, scope: !3721)
!4178 = !DILocation(line: 1759, column: 45, scope: !3721, atomGroup: 139, atomRank: 1)
!4179 = distinct !DIAssignID()
!4180 = !DILocation(line: 1759, column: 118, scope: !3721)
!4181 = !DILocation(line: 1759, column: 133, scope: !3721, atomGroup: 141, atomRank: 2)
!4182 = !DILocation(line: 1759, column: 136, scope: !3721, atomGroup: 141, atomRank: 1)
!4183 = !DILocation(line: 1759, column: 131, scope: !3721)
!4184 = !DILocation(line: 1759, column: 129, scope: !3721)
!4185 = !DILocation(line: 0, scope: !3946, inlinedAt: !4186)
!4186 = distinct !DILocation(line: 1759, column: 100, scope: !3721)
!4187 = !DILocation(line: 34, column: 46, scope: !3946, inlinedAt: !4186, atomGroup: 2, atomRank: 2)
!4188 = !DILocation(line: 34, column: 45, scope: !3946, inlinedAt: !4186, atomGroup: 2, atomRank: 1)
!4189 = !DILocation(line: 1759, column: 94, scope: !3721)
!4190 = !DILocation(line: 1759, column: 99, scope: !3721, atomGroup: 140, atomRank: 1)
!4191 = distinct !DIAssignID()
!4192 = !DILocation(line: 1759, column: 181, scope: !4193, atomGroup: 142, atomRank: 2)
!4193 = distinct !DILexicalBlock(scope: !3721, file: !213, line: 1759, column: 178)
!4194 = !DILocation(line: 0, scope: !3722)
!4195 = !DILocation(line: 1761, column: 10, scope: !3649)
!4196 = !DILocation(line: 1761, column: 14, scope: !3649)
!4197 = !DILocation(line: 1761, column: 7, scope: !3649)
!4198 = !DILocation(line: 1761, column: 22, scope: !3649)
!4199 = !DILocation(line: 1761, column: 15, scope: !3649, atomGroup: 146, atomRank: 2)
!4200 = !DILocation(line: 1761, column: 4, scope: !3649)
!4201 = !DILocation(line: 1761, column: 6, scope: !3649, atomGroup: 146, atomRank: 1)
!4202 = distinct !DIAssignID()
!4203 = !DILocation(line: 1761, column: 36, scope: !3649)
!4204 = !DILocation(line: 1761, column: 29, scope: !3649)
!4205 = !DILocation(line: 1761, column: 37, scope: !3649, atomGroup: 147, atomRank: 2)
!4206 = !DILocation(line: 1761, column: 26, scope: !3649)
!4207 = !DILocation(line: 1761, column: 28, scope: !3649, atomGroup: 147, atomRank: 1)
!4208 = distinct !DIAssignID()
!4209 = !DILocation(line: 1761, column: 51, scope: !3731)
!4210 = !DILocation(line: 1761, column: 55, scope: !3731, atomGroup: 148, atomRank: 2)
!4211 = !DILocation(line: 1761, column: 55, scope: !3731, atomGroup: 148, atomRank: 1)
!4212 = !DILocation(line: 1761, column: 71, scope: !3730)
!4213 = !DILocation(line: 1761, column: 76, scope: !3730)
!4214 = !DILocation(line: 1761, column: 73, scope: !3730, atomGroup: 149, atomRank: 2)
!4215 = !DILocation(line: 0, scope: !3730)
!4216 = !DILocation(line: 1761, column: 84, scope: !3730)
!4217 = !DILocation(line: 1761, column: 89, scope: !3730)
!4218 = !DILocation(line: 1761, column: 86, scope: !3730, atomGroup: 150, atomRank: 2)
!4219 = !DILocation(line: 1761, column: 108, scope: !3730)
!4220 = !DILocation(line: 1761, column: 114, scope: !3730)
!4221 = !DILocation(line: 1761, column: 111, scope: !3730)
!4222 = !DILocation(line: 1761, column: 95, scope: !3730, atomGroup: 151, atomRank: 2)
!4223 = !DILocation(line: 1761, column: 123, scope: !3730, atomGroup: 153, atomRank: 2)
!4224 = !DILocation(line: 1761, column: 121, scope: !3730, atomGroup: 153, atomRank: 1)
!4225 = !DILocation(line: 1761, column: 138, scope: !3730)
!4226 = !DILocation(line: 1761, column: 135, scope: !3730)
!4227 = !DILocation(line: 1761, column: 140, scope: !3730)
!4228 = !DILocation(line: 1761, column: 121, scope: !3730)
!4229 = !DILocation(line: 1761, column: 121, scope: !3730, atomGroup: 152, atomRank: 2)
!4230 = !DILocation(line: 1761, column: 151, scope: !4231, atomGroup: 154, atomRank: 2)
!4231 = distinct !DILexicalBlock(scope: !3730, file: !213, line: 1761, column: 149)
!4232 = !DILocation(line: 1761, column: 154, scope: !4231, atomGroup: 154, atomRank: 1)
!4233 = !DILocation(line: 1761, column: 156, scope: !4231)
!4234 = !DILocation(line: 1761, column: 169, scope: !4231, atomGroup: 155, atomRank: 2)
!4235 = !DILocation(line: 1761, column: 154, scope: !4231, atomGroup: 155, atomRank: 1)
!4236 = !DILocation(line: 1761, column: 198, scope: !3730)
!4237 = !DILocation(line: 1761, column: 201, scope: !3730, atomGroup: 157, atomRank: 2)
!4238 = !DILocation(line: 1761, column: 195, scope: !3730, atomGroup: 157, atomRank: 1)
!4239 = distinct !DIAssignID()
!4240 = !DILocation(line: 1761, column: 211, scope: !3730)
!4241 = !DILocation(line: 1761, column: 214, scope: !3730, atomGroup: 158, atomRank: 2)
!4242 = !DILocation(line: 1761, column: 208, scope: !3730, atomGroup: 158, atomRank: 1)
!4243 = distinct !DIAssignID()
!4244 = !DILocation(line: 1762, column: 2, scope: !3649)
!4245 = !DILocation(line: 1763, column: 1, scope: !3649)
!4246 = !DILocation(line: 1763, column: 1, scope: !3649, atomGroup: 159, atomRank: 1)
!4247 = !DISubprogram(name: "EftHit_IsStoppedByHit", scope: !213, file: !213, line: 101, type: !2707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4248 = !DISubprogram(name: "EftHit_NotifyBlastTask", scope: !213, file: !213, line: 114, type: !4249, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4249 = !DISubroutineType(types: !4250)
!4250 = !{!18, !13, !251}
!4251 = !DISubprogram(name: "BtlColl_PlayContactSound", scope: !213, file: !213, line: 123, type: !2798, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4252 = !DISubprogram(name: "BtlCharApi_ShakeCamsNear", scope: !213, file: !213, line: 78, type: !1311, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4253 = !DISubprogram(name: "BtlCharApi_RumbleNear", scope: !213, file: !213, line: 79, type: !1311, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4254 = distinct !DISubprogram(name: "StgGround_ExtendBoxDown", scope: !213, file: !213, line: 1609, type: !4255, scopeLine: 1609, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4257, keyInstructions: true)
!4255 = !DISubroutineType(types: !4256)
!4256 = !{null, !1497}
!4257 = !{!4258, !4259, !4260}
!4258 = !DILocalVariable(name: "box", arg: 1, scope: !4254, file: !213, line: 1609, type: !1497)
!4259 = !DILocalVariable(name: "center", scope: !4254, file: !213, line: 1610, type: !36)
!4260 = !DILocalVariable(name: "extent", scope: !4254, file: !213, line: 1611, type: !36)
!4261 = distinct !DIAssignID()
!4262 = !DILocation(line: 0, scope: !4254)
!4263 = distinct !DIAssignID()
!4264 = !DILocation(line: 1610, column: 5, scope: !4254)
!4265 = !DILocation(line: 1611, column: 5, scope: !4254)
!4266 = !DILocation(line: 1613, column: 5, scope: !4254)
!4267 = !DILocation(line: 1614, column: 5, scope: !4254)
!4268 = !DILocation(line: 1615, column: 24, scope: !4254)
!4269 = !DILocation(line: 1615, column: 26, scope: !4254)
!4270 = !DILocation(line: 1615, column: 42, scope: !4254)
!4271 = !DILocation(line: 1615, column: 59, scope: !4254, atomGroup: 1, atomRank: 2)
!4272 = !DILocation(line: 1615, column: 14, scope: !4254, atomGroup: 1, atomRank: 1)
!4273 = distinct !DIAssignID()
!4274 = !DILocation(line: 1616, column: 16, scope: !4254)
!4275 = !DILocation(line: 1616, column: 28, scope: !4254, atomGroup: 2, atomRank: 2)
!4276 = !DILocation(line: 1616, column: 12, scope: !4254)
!4277 = !DILocation(line: 1616, column: 14, scope: !4254, atomGroup: 2, atomRank: 1)
!4278 = distinct !DIAssignID()
!4279 = !DILocation(line: 1617, column: 5, scope: !4254)
!4280 = !DILocation(line: 1618, column: 1, scope: !4254)
!4281 = !DILocation(line: 1618, column: 1, scope: !4254, atomGroup: 3, atomRank: 1)
!4282 = !DISubprogram(name: "ColBox_GetCenter", scope: !213, file: !213, line: 131, type: !4283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4283 = !DISubroutineType(types: !4284)
!4284 = !{null, !1497, !563}
!4285 = !DISubprogram(name: "ColBox_GetHalf", scope: !213, file: !213, line: 132, type: !4283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4286 = !DISubprogram(name: "ColBox_SetCenterHalf", scope: !213, file: !213, line: 130, type: !4287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4287 = !DISubroutineType(types: !4288)
!4288 = !{null, !1497, !563, !563}
!4289 = distinct !DISubprogram(name: "StgGround_TestTri", scope: !213, file: !213, line: 1622, type: !4290, scopeLine: 1622, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4293, keyInstructions: true)
!4290 = !DISubroutineType(types: !4291)
!4291 = !{!18, !4292, !3461, !18, !10}
!4292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !163, size: 64)
!4293 = !{!4294, !4295, !4296, !4297, !4298, !4299, !4300, !4301, !4302, !4303, !4304, !4305, !4306, !4307, !4308, !4309}
!4294 = !DILocalVariable(name: "out", arg: 1, scope: !4289, file: !213, line: 1622, type: !4292)
!4295 = !DILocalVariable(name: "tri", arg: 2, scope: !4289, file: !213, line: 1622, type: !3461)
!4296 = !DILocalVariable(name: "flags", arg: 3, scope: !4289, file: !213, line: 1622, type: !18)
!4297 = !DILocalVariable(name: "minY", arg: 4, scope: !4289, file: !213, line: 1622, type: !10)
!4298 = !DILocalVariable(name: "result", scope: !4289, file: !213, line: 1623, type: !18)
!4299 = !DILocalVariable(name: "inside", scope: !4289, file: !213, line: 1624, type: !18)
!4300 = !DILocalVariable(name: "x0", scope: !4289, file: !213, line: 1625, type: !10)
!4301 = !DILocalVariable(name: "z0", scope: !4289, file: !213, line: 1626, type: !10)
!4302 = !DILocalVariable(name: "px", scope: !4289, file: !213, line: 1627, type: !10)
!4303 = !DILocalVariable(name: "pz", scope: !4289, file: !213, line: 1628, type: !10)
!4304 = !DILocalVariable(name: "x2", scope: !4289, file: !213, line: 1629, type: !10)
!4305 = !DILocalVariable(name: "z2", scope: !4289, file: !213, line: 1630, type: !10)
!4306 = !DILocalVariable(name: "y", scope: !4289, file: !213, line: 1631, type: !10)
!4307 = !DILocalVariable(name: "x1", scope: !4289, file: !213, line: 1632, type: !10)
!4308 = !DILocalVariable(name: "z1", scope: !4289, file: !213, line: 1633, type: !10)
!4309 = !DILocalVariable(name: "c", scope: !4289, file: !213, line: 1635, type: !10)
!4310 = !DILocation(line: 0, scope: !4289)
!4311 = !DILocation(line: 1625, column: 24, scope: !4289, atomGroup: 3, atomRank: 2)
!4312 = !DILocation(line: 1626, column: 24, scope: !4289)
!4313 = !DILocation(line: 1626, column: 24, scope: !4289, atomGroup: 4, atomRank: 2)
!4314 = !DILocation(line: 1627, column: 19, scope: !4289, atomGroup: 5, atomRank: 2)
!4315 = !DILocation(line: 1628, column: 19, scope: !4289)
!4316 = !DILocation(line: 1628, column: 19, scope: !4289, atomGroup: 6, atomRank: 2)
!4317 = !DILocation(line: 1629, column: 14, scope: !4289)
!4318 = !DILocation(line: 1629, column: 24, scope: !4289, atomGroup: 7, atomRank: 2)
!4319 = !DILocation(line: 1630, column: 24, scope: !4289)
!4320 = !DILocation(line: 1630, column: 24, scope: !4289, atomGroup: 8, atomRank: 2)
!4321 = !DILocation(line: 1631, column: 19, scope: !4289)
!4322 = !DILocation(line: 1631, column: 23, scope: !4289)
!4323 = !DILocation(line: 1631, column: 36, scope: !4289)
!4324 = !DILocation(line: 1631, column: 38, scope: !4289)
!4325 = !DILocation(line: 1631, column: 25, scope: !4289)
!4326 = !DILocation(line: 1631, column: 54, scope: !4289)
!4327 = !DILocation(line: 1631, column: 56, scope: !4289)
!4328 = !DILocation(line: 1631, column: 43, scope: !4289)
!4329 = !DILocation(line: 1631, column: 73, scope: !4289)
!4330 = !DILocation(line: 1631, column: 62, scope: !4289, atomGroup: 9, atomRank: 2)
!4331 = !DILocation(line: 1632, column: 14, scope: !4289)
!4332 = !DILocation(line: 1632, column: 24, scope: !4289, atomGroup: 10, atomRank: 2)
!4333 = !DILocation(line: 1633, column: 24, scope: !4289)
!4334 = !DILocation(line: 1633, column: 24, scope: !4289, atomGroup: 11, atomRank: 2)
!4335 = !DILocation(line: 1637, column: 13, scope: !4289)
!4336 = !DILocation(line: 1637, column: 25, scope: !4289)
!4337 = !DILocation(line: 1637, column: 19, scope: !4289)
!4338 = !DILocation(line: 1637, column: 37, scope: !4289)
!4339 = !DILocation(line: 1637, column: 49, scope: !4289)
!4340 = !DILocation(line: 1637, column: 43, scope: !4289)
!4341 = !DILocation(line: 1637, column: 31, scope: !4289, atomGroup: 12, atomRank: 2)
!4342 = !DILocation(line: 1638, column: 11, scope: !4343, atomGroup: 13, atomRank: 2)
!4343 = distinct !DILexicalBlock(scope: !4289, file: !213, line: 1638, column: 9)
!4344 = !DILocation(line: 1638, column: 11, scope: !4343, atomGroup: 13, atomRank: 1)
!4345 = !DILocation(line: 1639, column: 17, scope: !4346)
!4346 = distinct !DILexicalBlock(scope: !4343, file: !213, line: 1638, column: 29)
!4347 = !DILocation(line: 1639, column: 29, scope: !4346)
!4348 = !DILocation(line: 1639, column: 23, scope: !4346)
!4349 = !DILocation(line: 1639, column: 41, scope: !4346)
!4350 = !DILocation(line: 1639, column: 53, scope: !4346)
!4351 = !DILocation(line: 1639, column: 47, scope: !4346)
!4352 = !DILocation(line: 1639, column: 35, scope: !4346, atomGroup: 14, atomRank: 2)
!4353 = !DILocation(line: 1640, column: 15, scope: !4354, atomGroup: 15, atomRank: 2)
!4354 = distinct !DILexicalBlock(scope: !4346, file: !213, line: 1640, column: 13)
!4355 = !DILocation(line: 1640, column: 15, scope: !4354, atomGroup: 15, atomRank: 1)
!4356 = !DILocation(line: 1641, column: 21, scope: !4357)
!4357 = distinct !DILexicalBlock(scope: !4354, file: !213, line: 1640, column: 33)
!4358 = !DILocation(line: 1641, column: 33, scope: !4357)
!4359 = !DILocation(line: 1641, column: 27, scope: !4357)
!4360 = !DILocation(line: 1641, column: 45, scope: !4357)
!4361 = !DILocation(line: 1641, column: 57, scope: !4357)
!4362 = !DILocation(line: 1641, column: 51, scope: !4357)
!4363 = !DILocation(line: 1641, column: 39, scope: !4357, atomGroup: 16, atomRank: 2)
!4364 = !DILocation(line: 1642, column: 19, scope: !4365, atomGroup: 17, atomRank: 2)
!4365 = distinct !DILexicalBlock(scope: !4357, file: !213, line: 1642, column: 17)
!4366 = !DILocation(line: 1642, column: 19, scope: !4365, atomGroup: 17, atomRank: 1)
!4367 = !DILocation(line: 1644, column: 13, scope: !4368)
!4368 = distinct !DILexicalBlock(scope: !4365, file: !213, line: 1642, column: 37)
!4369 = !DILocation(line: 1647, column: 14, scope: !4370, atomGroup: 19, atomRank: 2)
!4370 = distinct !DILexicalBlock(scope: !4289, file: !213, line: 1647, column: 9)
!4371 = !DILocation(line: 1647, column: 18, scope: !4370, atomGroup: 19, atomRank: 1)
!4372 = !DILocation(line: 1647, column: 30, scope: !4370)
!4373 = !DILocation(line: 1647, column: 23, scope: !4370, atomGroup: 20, atomRank: 2)
!4374 = !DILocation(line: 1647, column: 32, scope: !4370, atomGroup: 20, atomRank: 1)
!4375 = !DILocation(line: 1648, column: 16, scope: !4376, atomGroup: 22, atomRank: 1)
!4376 = distinct !DILexicalBlock(scope: !4370, file: !213, line: 1647, column: 43)
!4377 = !DILocation(line: 1649, column: 14, scope: !4376)
!4378 = !DILocation(line: 1649, column: 20, scope: !4376, atomGroup: 23, atomRank: 1)
!4379 = !DILocation(line: 1650, column: 25, scope: !4376)
!4380 = !DILocation(line: 1650, column: 9, scope: !4376)
!4381 = !DILocation(line: 1652, column: 5, scope: !4376)
!4382 = !DILocation(line: 1653, column: 5, scope: !4289, atomGroup: 26, atomRank: 1)
!4383 = distinct !DISubprogram(name: "StgGround_Cb", scope: !213, file: !213, line: 1657, type: !4384, scopeLine: 1657, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4393, keyInstructions: true)
!4384 = !DISubroutineType(types: !4385)
!4385 = !{!18, !3323, !4386}
!4386 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4387, size: 64)
!4387 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgGroundCtx", file: !22, line: 199, baseType: !4388)
!4388 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgGroundCtx", file: !22, line: 196, size: 64, elements: !4389)
!4389 = !{!4390, !4392}
!4390 = !DIDerivedType(tag: DW_TAG_member, name: "out", scope: !4388, file: !22, line: 197, baseType: !4391, size: 32)
!4391 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !163, size: 32)
!4392 = !DIDerivedType(tag: DW_TAG_member, name: "minY", scope: !4388, file: !22, line: 198, baseType: !10, size: 32, offset: 32)
!4393 = !{!4394, !4395, !4396, !4397}
!4394 = !DILocalVariable(name: "node", arg: 1, scope: !4383, file: !213, line: 1657, type: !3323)
!4395 = !DILocalVariable(name: "ctx", arg: 2, scope: !4383, file: !213, line: 1657, type: !4386)
!4396 = !DILocalVariable(name: "tri", scope: !4383, file: !213, line: 1658, type: !52)
!4397 = !DILocalVariable(name: "poly", scope: !4383, file: !213, line: 1659, type: !3355)
!4398 = distinct !DIAssignID()
!4399 = !DILocation(line: 0, scope: !4383)
!4400 = !DILocation(line: 1658, column: 5, scope: !4383)
!4401 = !DILocation(line: 1659, column: 56, scope: !4383)
!4402 = !DILocation(line: 1659, column: 75, scope: !4383)
!4403 = !DILocation(line: 1659, column: 40, scope: !4383, atomGroup: 1, atomRank: 3)
!4404 = !DILocation(line: 1659, column: 40, scope: !4383, atomGroup: 1, atomRank: 2)
!4405 = !DILocation(line: 1661, column: 15, scope: !4406)
!4406 = distinct !DILexicalBlock(scope: !4383, file: !213, line: 1661, column: 9)
!4407 = !DILocation(line: 1661, column: 21, scope: !4406)
!4408 = !DILocation(line: 1661, column: 21, scope: !4406, atomGroup: 2, atomRank: 2)
!4409 = !DILocation(line: 1661, column: 21, scope: !4406, atomGroup: 2, atomRank: 1)
!4410 = !DILocation(line: 1664, column: 40, scope: !4411)
!4411 = distinct !DILexicalBlock(scope: !4383, file: !213, line: 1664, column: 9)
!4412 = !DILocation(line: 1664, column: 33, scope: !4411)
!4413 = !DILocation(line: 1664, column: 11, scope: !4411)
!4414 = !DILocation(line: 1664, column: 45, scope: !4411, atomGroup: 4, atomRank: 2)
!4415 = !DILocation(line: 1664, column: 9, scope: !4411, atomGroup: 4, atomRank: 1)
!4416 = !DILocation(line: 1667, column: 26, scope: !4383)
!4417 = !DILocation(line: 1667, column: 57, scope: !4383)
!4418 = !DILocation(line: 1667, column: 68, scope: !4383)
!4419 = !DILocation(line: 1667, column: 5, scope: !4383)
!4420 = !DILocation(line: 1668, column: 20, scope: !4383)
!4421 = !DILocation(line: 1668, column: 5, scope: !4383)
!4422 = !DILocation(line: 1669, column: 35, scope: !4383)
!4423 = !DILocation(line: 1669, column: 30, scope: !4383)
!4424 = !DILocation(line: 1669, column: 52, scope: !4383)
!4425 = !DILocation(line: 1669, column: 64, scope: !4383)
!4426 = !DILocation(line: 1669, column: 12, scope: !4383)
!4427 = !DILocation(line: 1669, column: 5, scope: !4383, atomGroup: 6, atomRank: 1)
!4428 = !DILocation(line: 1670, column: 1, scope: !4383)
!4429 = !DILocation(line: 1670, column: 1, scope: !4383, atomGroup: 7, atomRank: 1)
!4430 = distinct !DISubprogram(name: "StgGround_Probe", scope: !213, file: !213, line: 1677, type: !4431, scopeLine: 1677, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4433, keyInstructions: true)
!4431 = !DISubroutineType(types: !4432)
!4432 = !{null, !18, !1497, !4292, !10}
!4433 = !{!4434, !4435, !4436, !4437, !4438, !4439, !4440, !4441}
!4434 = !DILocalVariable(name: "zone", arg: 1, scope: !4430, file: !213, line: 1677, type: !18)
!4435 = !DILocalVariable(name: "box", arg: 2, scope: !4430, file: !213, line: 1677, type: !1497)
!4436 = !DILocalVariable(name: "out", arg: 3, scope: !4430, file: !213, line: 1677, type: !4292)
!4437 = !DILocalVariable(name: "minY", arg: 4, scope: !4430, file: !213, line: 1677, type: !10)
!4438 = !DILocalVariable(name: "ctx", scope: !4430, file: !213, line: 1678, type: !4387)
!4439 = !DILocalVariable(name: "b", scope: !4430, file: !213, line: 1679, type: !60)
!4440 = !DILocalVariable(name: "center", scope: !4430, file: !213, line: 1680, type: !36)
!4441 = !DILocalVariable(name: "z", scope: !4430, file: !213, line: 1681, type: !29)
!4442 = distinct !DIAssignID()
!4443 = !DILocation(line: 0, scope: !4254, inlinedAt: !4444)
!4444 = distinct !DILocation(line: 1688, column: 5, scope: !4430)
!4445 = distinct !DIAssignID()
!4446 = distinct !DIAssignID()
!4447 = !DILocation(line: 0, scope: !4430)
!4448 = distinct !DIAssignID()
!4449 = distinct !DIAssignID()
!4450 = !DILocation(line: 1678, column: 5, scope: !4430)
!4451 = !DILocation(line: 1679, column: 5, scope: !4430)
!4452 = !DILocation(line: 1680, column: 5, scope: !4430)
!4453 = !DILocation(line: 1683, column: 13, scope: !4454, atomGroup: 1, atomRank: 2)
!4454 = distinct !DILexicalBlock(scope: !4430, file: !213, line: 1683, column: 9)
!4455 = !DILocation(line: 1683, column: 13, scope: !4454, atomGroup: 1, atomRank: 1)
!4456 = !DILocation(line: 1684, column: 18, scope: !4457, atomGroup: 2, atomRank: 2)
!4457 = distinct !DILexicalBlock(scope: !4454, file: !213, line: 1683, column: 19)
!4458 = !DILocation(line: 1684, column: 14, scope: !4457)
!4459 = !DILocation(line: 1684, column: 16, scope: !4457, atomGroup: 2, atomRank: 1)
!4460 = !DILocation(line: 1685, column: 5, scope: !4457)
!4461 = !DILocation(line: 1686, column: 5, scope: !4430)
!4462 = !DILocation(line: 1687, column: 9, scope: !4430, atomGroup: 3, atomRank: 1)
!4463 = distinct !DIAssignID()
!4464 = !DILocation(line: 1610, column: 5, scope: !4254, inlinedAt: !4444)
!4465 = !DILocation(line: 1611, column: 5, scope: !4254, inlinedAt: !4444)
!4466 = !DILocation(line: 1613, column: 5, scope: !4254, inlinedAt: !4444)
!4467 = !DILocation(line: 1614, column: 5, scope: !4254, inlinedAt: !4444)
!4468 = !DILocation(line: 1615, column: 24, scope: !4254, inlinedAt: !4444)
!4469 = !DILocation(line: 1615, column: 26, scope: !4254, inlinedAt: !4444)
!4470 = !DILocation(line: 1615, column: 42, scope: !4254, inlinedAt: !4444)
!4471 = !DILocation(line: 1615, column: 59, scope: !4254, inlinedAt: !4444, atomGroup: 1, atomRank: 2)
!4472 = !DILocation(line: 1615, column: 14, scope: !4254, inlinedAt: !4444, atomGroup: 1, atomRank: 1)
!4473 = distinct !DIAssignID()
!4474 = !DILocation(line: 1616, column: 16, scope: !4254, inlinedAt: !4444)
!4475 = !DILocation(line: 1616, column: 28, scope: !4254, inlinedAt: !4444, atomGroup: 2, atomRank: 2)
!4476 = !DILocation(line: 1616, column: 12, scope: !4254, inlinedAt: !4444)
!4477 = !DILocation(line: 1616, column: 14, scope: !4254, inlinedAt: !4444, atomGroup: 2, atomRank: 1)
!4478 = distinct !DIAssignID()
!4479 = !DILocation(line: 1617, column: 5, scope: !4254, inlinedAt: !4444)
!4480 = !DILocation(line: 1618, column: 1, scope: !4254, inlinedAt: !4444)
!4481 = distinct !DIAssignID()
!4482 = !DILocation(line: 1690, column: 15, scope: !4430, atomGroup: 5, atomRank: 2)
!4483 = !DILocation(line: 1690, column: 13, scope: !4430, atomGroup: 5, atomRank: 1)
!4484 = distinct !DIAssignID()
!4485 = !DILocation(line: 1691, column: 9, scope: !4430)
!4486 = !DILocation(line: 1691, column: 14, scope: !4430, atomGroup: 6, atomRank: 1)
!4487 = distinct !DIAssignID()
!4488 = !DILocation(line: 1692, column: 26, scope: !4430)
!4489 = !DILocation(line: 1692, column: 9, scope: !4430, atomGroup: 7, atomRank: 3)
!4490 = !DILocation(line: 1693, column: 5, scope: !4430)
!4491 = !DILocation(line: 1694, column: 5, scope: !4430)
!4492 = !DILocation(line: 1695, column: 1, scope: !4430)
!4493 = !DILocation(line: 1695, column: 1, scope: !4430, atomGroup: 8, atomRank: 1)
!4494 = distinct !DISubprogram(name: "StgGround_UpdateFighter", scope: !213, file: !213, line: 1700, type: !4495, scopeLine: 1700, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4497, keyInstructions: true)
!4495 = !DISubroutineType(types: !4496)
!4496 = !{null, !81}
!4497 = !{!4498, !4499, !4500, !4501, !4502, !4503, !4505, !4506, !4507, !4513, !4514}
!4498 = !DILocalVariable(name: "obj", arg: 1, scope: !4494, file: !213, line: 1700, type: !81)
!4499 = !DILocalVariable(name: "box", scope: !4494, file: !213, line: 1701, type: !60)
!4500 = !DILocalVariable(name: "pos", scope: !4494, file: !213, line: 1702, type: !36)
!4501 = !DILocalVariable(name: "extent", scope: !4494, file: !213, line: 1703, type: !36)
!4502 = !DILocalVariable(name: "hitPos", scope: !4494, file: !213, line: 1704, type: !36)
!4503 = !DILocalVariable(name: "blk", scope: !4494, file: !213, line: 1705, type: !4504)
!4504 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 32)
!4505 = !DILocalVariable(name: "body", scope: !4494, file: !213, line: 1706, type: !135)
!4506 = !DILocalVariable(name: "work", scope: !4494, file: !213, line: 1707, type: !149)
!4507 = !DILocalVariable(name: "__r2l22", scope: !4508, file: !213, line: 1719, type: !563)
!4508 = distinct !DILexicalBlock(scope: !4509, file: !213, line: 1719, column: 14)
!4509 = distinct !DILexicalBlock(scope: !4510, file: !213, line: 1718, column: 65)
!4510 = distinct !DILexicalBlock(scope: !4511, file: !213, line: 1718, column: 13)
!4511 = distinct !DILexicalBlock(scope: !4512, file: !213, line: 1717, column: 36)
!4512 = distinct !DILexicalBlock(scope: !4494, file: !213, line: 1717, column: 9)
!4513 = !DILocalVariable(name: "__r2l23", scope: !4508, file: !213, line: 1719, type: !18)
!4514 = !DILocalVariable(name: "__r2l24", scope: !4508, file: !213, line: 1719, type: !81)
!4515 = distinct !DIAssignID()
!4516 = !DILocation(line: 0, scope: !4494)
!4517 = distinct !DIAssignID()
!4518 = distinct !DIAssignID()
!4519 = distinct !DIAssignID()
!4520 = !DILocation(line: 1701, column: 5, scope: !4494)
!4521 = !DILocation(line: 1702, column: 5, scope: !4494)
!4522 = !DILocation(line: 1703, column: 5, scope: !4494)
!4523 = !DILocation(line: 1703, column: 15, scope: !4494, atomGroup: 1, atomRank: 1)
!4524 = distinct !DIAssignID()
!4525 = !DILocation(line: 1704, column: 5, scope: !4494)
!4526 = !DILocation(line: 1704, column: 15, scope: !4494, atomGroup: 2, atomRank: 1)
!4527 = distinct !DIAssignID()
!4528 = !DILocation(line: 1706, column: 48, scope: !4494)
!4529 = !DILocation(line: 1706, column: 48, scope: !4494, atomGroup: 4, atomRank: 2)
!4530 = !DILocation(line: 1707, column: 48, scope: !4494)
!4531 = !DILocation(line: 1707, column: 48, scope: !4494, atomGroup: 5, atomRank: 2)
!4532 = !DILocation(line: 1709, column: 14, scope: !4533, atomGroup: 6, atomRank: 2)
!4533 = distinct !DILexicalBlock(scope: !4494, file: !213, line: 1709, column: 9)
!4534 = !DILocation(line: 1709, column: 19, scope: !4533, atomGroup: 6, atomRank: 1)
!4535 = !DILocation(line: 1705, column: 36, scope: !4494)
!4536 = !DILocation(line: 1705, column: 31, scope: !4494, atomGroup: 3, atomRank: 2)
!4537 = !DILocation(line: 1712, column: 27, scope: !4494)
!4538 = !DILocation(line: 1712, column: 5, scope: !4494)
!4539 = !DILocation(line: 1713, column: 19, scope: !4494)
!4540 = !DILocation(line: 1713, column: 19, scope: !4494, atomGroup: 9, atomRank: 2)
!4541 = !DILocation(line: 1713, column: 9, scope: !4494)
!4542 = !DILocation(line: 1713, column: 11, scope: !4494, atomGroup: 9, atomRank: 1)
!4543 = distinct !DIAssignID()
!4544 = !DILocation(line: 1714, column: 5, scope: !4494)
!4545 = !DILocation(line: 1715, column: 22, scope: !4494)
!4546 = !DILocation(line: 1715, column: 15, scope: !4494)
!4547 = !DILocation(line: 1715, column: 5, scope: !4494)
!4548 = !DILocation(line: 1716, column: 21, scope: !4494)
!4549 = !DILocation(line: 1716, column: 86, scope: !4494)
!4550 = !DILocation(line: 1716, column: 5, scope: !4494)
!4551 = !DILocation(line: 1717, column: 26, scope: !4512)
!4552 = !DILocation(line: 1717, column: 30, scope: !4512, atomGroup: 10, atomRank: 2)
!4553 = !DILocation(line: 1717, column: 30, scope: !4512, atomGroup: 10, atomRank: 1)
!4554 = !DILocation(line: 1718, column: 26, scope: !4510)
!4555 = !DILocation(line: 1718, column: 30, scope: !4510)
!4556 = !DILocation(line: 1718, column: 28, scope: !4510, atomGroup: 11, atomRank: 2)
!4557 = !DILocation(line: 1718, column: 28, scope: !4510, atomGroup: 11, atomRank: 1)
!4558 = !DILocation(line: 0, scope: !4508)
!4559 = !DILocation(line: 1719, column: 105, scope: !4508)
!4560 = !DILocation(line: 1719, column: 72, scope: !4508, atomGroup: 13, atomRank: 2)
!4561 = !DILocation(line: 1719, column: 145, scope: !4508)
!4562 = !DILocation(line: 1720, column: 9, scope: !4509)
!4563 = !DILocation(line: 1722, column: 1, scope: !4494)
!4564 = !DILocation(line: 1722, column: 1, scope: !4494, atomGroup: 15, atomRank: 1)
!4565 = !DISubprogram(name: "Vec3_Copy", scope: !213, file: !213, line: 56, type: !4566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4566 = !DISubroutineType(types: !4567)
!4567 = !{null, !251, !563}
!4568 = !DISubprogram(name: "BtlObj_GetNode", scope: !213, file: !213, line: 83, type: !4569, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4569 = !DISubroutineType(types: !4570)
!4570 = !{!4571, !81, !18}
!4571 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4572, size: 64)
!4572 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDetNodeMtx", file: !22, line: 235, baseType: !4573)
!4573 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDetNodeMtx", file: !22, line: 232, size: 640, elements: !4574)
!4574 = !{!4575, !4576}
!4575 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !4573, file: !22, line: 233, baseType: !86, size: 128)
!4576 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !4573, file: !22, line: 234, baseType: !4577, size: 512, offset: 128)
!4577 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 512, elements: !4578)
!4578 = !{!49, !49}
!4579 = !DISubprogram(name: "StgCol_FighterBreakObj", scope: !213, file: !213, line: 162, type: !4580, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4580 = !DISubroutineType(types: !4581)
!4581 = !{null, !81, !18, !563}
!4582 = !DISubprogram(name: "Port_TerrainEnabled", scope: !4583, file: !4583, line: 8, type: !4584, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4583 = !DIFile(filename: "port/include/mod_terrain_bridge.h", directory: "/src")
!4584 = !DISubroutineType(types: !4585)
!4585 = !{!19}
!4586 = !DISubprogram(name: "__fpclassifyf", scope: !4587, file: !4587, line: 398, type: !4588, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4587 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/math.h", directory: "")
!4588 = !DISubroutineType(types: !4589)
!4589 = !{!19, !11}
!4590 = distinct !DISubprogram(name: "td_probe_event", scope: !213, file: !213, line: 1730, type: !4591, scopeLine: 1730, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4593, keyInstructions: true)
!4591 = !DISubroutineType(types: !4592)
!4592 = !{!19, !19, !11, !11, !11, !4292}
!4593 = !{!4594, !4595, !4596, !4597, !4598, !4599, !4600}
!4594 = !DILocalVariable(name: "zone", arg: 1, scope: !4590, file: !213, line: 1730, type: !19)
!4595 = !DILocalVariable(name: "x", arg: 2, scope: !4590, file: !213, line: 1730, type: !11)
!4596 = !DILocalVariable(name: "y", arg: 3, scope: !4590, file: !213, line: 1730, type: !11)
!4597 = !DILocalVariable(name: "z", arg: 4, scope: !4590, file: !213, line: 1730, type: !11)
!4598 = !DILocalVariable(name: "g", arg: 5, scope: !4590, file: !213, line: 1730, type: !4292)
!4599 = !DILocalVariable(name: "box", scope: !4590, file: !213, line: 1730, type: !60)
!4600 = !DILocalVariable(name: "water", scope: !4590, file: !213, line: 1730, type: !11)
!4601 = distinct !DIAssignID()
!4602 = !DILocation(line: 0, scope: !4590)
!4603 = distinct !DIAssignID()
!4604 = !DILocation(line: 1730, column: 76, scope: !4590)
!4605 = !DILocation(line: 1730, column: 90, scope: !4590)
!4606 = !DILocation(line: 1730, column: 102, scope: !4590)
!4607 = !DILocation(line: 1730, column: 129, scope: !4590, atomGroup: 1, atomRank: 1)
!4608 = !DILocation(line: 1730, column: 135, scope: !4590)
!4609 = !DILocation(line: 1730, column: 136, scope: !4590, atomGroup: 2, atomRank: 1)
!4610 = !DILocation(line: 1730, column: 142, scope: !4590)
!4611 = !DILocation(line: 1730, column: 143, scope: !4590, atomGroup: 3, atomRank: 1)
!4612 = !DILocation(line: 1730, column: 158, scope: !4590, atomGroup: 4, atomRank: 2)
!4613 = !DILocation(line: 1730, column: 156, scope: !4590, atomGroup: 4, atomRank: 1)
!4614 = distinct !DIAssignID()
!4615 = !DILocation(line: 1730, column: 185, scope: !4590, atomGroup: 5, atomRank: 2)
!4616 = !DILocation(line: 1730, column: 177, scope: !4590)
!4617 = !DILocation(line: 1730, column: 183, scope: !4590, atomGroup: 5, atomRank: 1)
!4618 = distinct !DIAssignID()
!4619 = !DILocation(line: 1730, column: 212, scope: !4590, atomGroup: 6, atomRank: 2)
!4620 = !DILocation(line: 1730, column: 200, scope: !4590)
!4621 = !DILocation(line: 1730, column: 210, scope: !4590, atomGroup: 6, atomRank: 1)
!4622 = distinct !DIAssignID()
!4623 = !DILocation(line: 1730, column: 239, scope: !4590, atomGroup: 7, atomRank: 2)
!4624 = !DILocation(line: 1730, column: 227, scope: !4590)
!4625 = !DILocation(line: 1730, column: 237, scope: !4590, atomGroup: 7, atomRank: 1)
!4626 = distinct !DIAssignID()
!4627 = !DILocation(line: 1730, column: 266, scope: !4590, atomGroup: 8, atomRank: 2)
!4628 = !DILocation(line: 1730, column: 254, scope: !4590)
!4629 = !DILocation(line: 1730, column: 264, scope: !4590, atomGroup: 8, atomRank: 1)
!4630 = distinct !DIAssignID()
!4631 = !DILocation(line: 1730, column: 281, scope: !4590, atomGroup: 9, atomRank: 2)
!4632 = !DILocation(line: 1730, column: 269, scope: !4590)
!4633 = !DILocation(line: 1730, column: 279, scope: !4590, atomGroup: 9, atomRank: 1)
!4634 = distinct !DIAssignID()
!4635 = !DILocation(line: 1730, column: 284, scope: !4590)
!4636 = !DILocation(line: 1730, column: 526, scope: !4590)
!4637 = !DILocation(line: 1730, column: 509, scope: !4590)
!4638 = !DILocation(line: 1730, column: 662, scope: !4590)
!4639 = !DILocation(line: 1730, column: 672, scope: !4590, atomGroup: 11, atomRank: 2)
!4640 = !DILocation(line: 1730, column: 677, scope: !4590, atomGroup: 11, atomRank: 1)
!4641 = !DILocation(line: 1730, column: 682, scope: !4590)
!4642 = !DILocation(line: 1730, column: 683, scope: !4590, atomGroup: 12, atomRank: 2)
!4643 = !DILocation(line: 1730, column: 691, scope: !4590, atomGroup: 12, atomRank: 1)
!4644 = !DILocation(line: 1730, column: 700, scope: !4590)
!4645 = !DILocation(line: 1730, column: 701, scope: !4590, atomGroup: 13, atomRank: 2)
!4646 = !DILocation(line: 1730, column: 718, scope: !4590, atomGroup: 13, atomRank: 1)
!4647 = !DILocation(line: 1730, column: 722, scope: !4590)
!4648 = !DILocation(line: 1730, column: 722, scope: !4590, atomGroup: 14, atomRank: 2)
!4649 = !DILocation(line: 1730, column: 752, scope: !4590, atomGroup: 14, atomRank: 1)
!4650 = !DILocation(line: 1730, column: 757, scope: !4590)
!4651 = !DILocation(line: 1730, column: 760, scope: !4590)
!4652 = !DILocation(line: 1730, column: 758, scope: !4590)
!4653 = !DILocation(line: 1730, column: 718, scope: !4590, atomGroup: 15, atomRank: 2)
!4654 = !DILocation(line: 1730, column: 767, scope: !4590)
!4655 = !DILocation(line: 1730, column: 317, scope: !4590, atomGroup: 15, atomRank: 1)
!4656 = distinct !DISubprogram(name: "td_contact_ground", scope: !213, file: !213, line: 1733, type: !4657, scopeLine: 1733, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4659, keyInstructions: true)
!4657 = !DISubroutineType(types: !4658)
!4658 = !{!19, !2193, !563, !19, !4292}
!4659 = !{!4660, !4661, !4662, !4663, !4664, !4665}
!4660 = !DILocalVariable(name: "r", arg: 1, scope: !4656, file: !213, line: 1733, type: !2193)
!4661 = !DILocalVariable(name: "p", arg: 2, scope: !4656, file: !213, line: 1733, type: !563)
!4662 = !DILocalVariable(name: "stageHit", arg: 3, scope: !4656, file: !213, line: 1733, type: !19)
!4663 = !DILocalVariable(name: "g", arg: 4, scope: !4656, file: !213, line: 1733, type: !4292)
!4664 = !DILocalVariable(name: "water", scope: !4656, file: !213, line: 1734, type: !11)
!4665 = !DILocalVariable(name: "n", scope: !4666, file: !213, line: 1734, type: !1617)
!4666 = distinct !DILexicalBlock(scope: !4667, file: !213, line: 1734, column: 63)
!4667 = distinct !DILexicalBlock(scope: !4656, file: !213, line: 1734, column: 17)
!4668 = distinct !DIAssignID()
!4669 = !DILocation(line: 0, scope: !4656)
!4670 = !DILocation(line: 1734, column: 2, scope: !4656)
!4671 = !DILocation(line: 1734, column: 17, scope: !4667, atomGroup: 1, atomRank: 2)
!4672 = !DILocation(line: 1734, column: 25, scope: !4667, atomGroup: 1, atomRank: 1)
!4673 = !DILocation(line: 1734, column: 44, scope: !4667)
!4674 = !DILocation(line: 1734, column: 45, scope: !4667, atomGroup: 2, atomRank: 2)
!4675 = !DILocation(line: 1734, column: 25, scope: !4667, atomGroup: 2, atomRank: 1)
!4676 = !DILocation(line: 1734, column: 40, scope: !4667)
!4677 = !DILocation(line: 1734, column: 92, scope: !4666, atomGroup: 3, atomRank: 2)
!4678 = !DILocation(line: 0, scope: !4666)
!4679 = !DILocation(line: 1735, column: 3, scope: !4666)
!4680 = !DILocation(line: 1735, column: 34, scope: !4666, atomGroup: 4, atomRank: 2)
!4681 = !DILocation(line: 1735, column: 30, scope: !4666, atomGroup: 4, atomRank: 1)
!4682 = !DILocation(line: 1735, column: 44, scope: !4666)
!4683 = !DILocation(line: 1735, column: 44, scope: !4666, atomGroup: 5, atomRank: 2)
!4684 = !DILocation(line: 1735, column: 39, scope: !4666)
!4685 = !DILocation(line: 1735, column: 40, scope: !4666, atomGroup: 5, atomRank: 1)
!4686 = !DILocation(line: 1735, column: 49, scope: !4666)
!4687 = !DILocation(line: 1735, column: 50, scope: !4666, atomGroup: 6, atomRank: 1)
!4688 = !DILocation(line: 1735, column: 56, scope: !4666)
!4689 = !DILocation(line: 1735, column: 60, scope: !4666, atomGroup: 7, atomRank: 1)
!4690 = !DILocation(line: 1735, column: 72, scope: !4666)
!4691 = !DILocation(line: 1735, column: 77, scope: !4666)
!4692 = !DILocation(line: 1735, column: 82, scope: !4666)
!4693 = !DILocation(line: 1735, column: 78, scope: !4666)
!4694 = !DILocation(line: 1735, column: 73, scope: !4666)
!4695 = !DILocation(line: 1735, column: 87, scope: !4666)
!4696 = !DILocation(line: 1735, column: 92, scope: !4666)
!4697 = !DILocation(line: 1735, column: 88, scope: !4666)
!4698 = !DILocation(line: 1735, column: 83, scope: !4666)
!4699 = !DILocation(line: 1735, column: 98, scope: !4666)
!4700 = !DILocation(line: 1735, column: 94, scope: !4666, atomGroup: 8, atomRank: 2)
!4701 = !DILocation(line: 1735, column: 66, scope: !4666)
!4702 = !DILocation(line: 1735, column: 67, scope: !4666, atomGroup: 8, atomRank: 1)
!4703 = !DILocation(line: 1736, column: 195, scope: !4666)
!4704 = !DILocation(line: 1736, column: 348, scope: !4666)
!4705 = !DILocation(line: 1736, column: 358, scope: !4666, atomGroup: 10, atomRank: 2)
!4706 = !DILocation(line: 1736, column: 363, scope: !4666, atomGroup: 10, atomRank: 1)
!4707 = !DILocation(line: 1736, column: 379, scope: !4666)
!4708 = !DILocation(line: 1736, column: 384, scope: !4666)
!4709 = !DILocation(line: 1736, column: 380, scope: !4666)
!4710 = !DILocation(line: 1736, column: 365, scope: !4666)
!4711 = !DILocation(line: 1736, column: 386, scope: !4666, atomGroup: 11, atomRank: 2)
!4712 = !DILocation(line: 1736, column: 390, scope: !4666, atomGroup: 11, atomRank: 1)
!4713 = !DILocation(line: 1736, column: 394, scope: !4666)
!4714 = !DILocation(line: 1736, column: 394, scope: !4666, atomGroup: 12, atomRank: 2)
!4715 = !DILocation(line: 1736, column: 424, scope: !4666, atomGroup: 12, atomRank: 1)
!4716 = !DILocation(line: 1736, column: 429, scope: !4666)
!4717 = !DILocation(line: 1736, column: 432, scope: !4666)
!4718 = !DILocation(line: 1736, column: 430, scope: !4666)
!4719 = !DILocation(line: 1736, column: 390, scope: !4666, atomGroup: 9, atomRank: 2)
!4720 = !DILocation(line: 1738, column: 33, scope: !4656)
!4721 = !DILocation(line: 1738, column: 41, scope: !4656)
!4722 = !DILocation(line: 1738, column: 46, scope: !4656)
!4723 = !DILocation(line: 1738, column: 51, scope: !4656)
!4724 = !DILocation(line: 1738, column: 9, scope: !4656, atomGroup: 13, atomRank: 2)
!4725 = !DILocation(line: 1738, column: 2, scope: !4656, atomGroup: 13, atomRank: 1)
!4726 = !DILocation(line: 1739, column: 1, scope: !4656)
!4727 = !DILocation(line: 1739, column: 1, scope: !4656, atomGroup: 14, atomRank: 1)
!4728 = !DISubprogram(name: "Port_fabsf", scope: !4587, file: !4587, line: 192, type: !4729, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4729 = !DISubroutineType(types: !4730)
!4730 = !{!11, !11}
!4731 = !DISubprogram(name: "Port_TerrainImpact", scope: !4583, file: !4583, line: 12, type: !4732, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4732 = !DISubroutineType(types: !4733)
!4733 = !{!19, !251}
!4734 = distinct !DISubprogram(name: "Port_TerrainStruggleContact", scope: !213, file: !213, line: 1768, type: !4735, scopeLine: 1768, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4737, keyInstructions: true)
!4735 = !DISubroutineType(types: !4736)
!4736 = !{null, !251, !251}
!4737 = !{!4738, !4739, !4740, !4742, !4743}
!4738 = !DILocalVariable(name: "event", arg: 1, scope: !4734, file: !213, line: 1768, type: !251)
!4739 = !DILocalVariable(name: "position", arg: 2, scope: !4734, file: !213, line: 1768, type: !251)
!4740 = !DILocalVariable(name: "e", scope: !4734, file: !213, line: 1768, type: !4741)
!4741 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3668, size: 32)
!4742 = !DILocalVariable(name: "p", scope: !4734, file: !213, line: 1768, type: !1617)
!4743 = !DILocalVariable(name: "g", scope: !4734, file: !213, line: 1768, type: !163)
!4744 = distinct !DIAssignID()
!4745 = !DILocation(line: 0, scope: !4734)
!4746 = !DILocation(line: 1768, column: 86, scope: !4734, atomGroup: 1, atomRank: 2)
!4747 = !DILocation(line: 1768, column: 120, scope: !4734, atomGroup: 2, atomRank: 2)
!4748 = !DILocation(line: 1768, column: 129, scope: !4734)
!4749 = !DILocation(line: 1768, column: 148, scope: !4750)
!4750 = distinct !DILexicalBlock(scope: !4734, file: !213, line: 1768, column: 147)
!4751 = !DILocation(line: 1768, column: 148, scope: !4750, atomGroup: 3, atomRank: 2)
!4752 = !DILocation(line: 1768, column: 169, scope: !4750, atomGroup: 3, atomRank: 1)
!4753 = !DILocation(line: 1768, column: 193, scope: !4750)
!4754 = !DILocation(line: 1768, column: 198, scope: !4750)
!4755 = !DILocation(line: 1768, column: 203, scope: !4750)
!4756 = !DILocation(line: 1768, column: 172, scope: !4750)
!4757 = !DILocation(line: 1768, column: 172, scope: !4750, atomGroup: 4, atomRank: 2)
!4758 = !DILocation(line: 1768, column: 208, scope: !4750, atomGroup: 4, atomRank: 1)
!4759 = !DILocation(line: 1768, column: 212, scope: !4750)
!4760 = !DILocation(line: 1768, column: 217, scope: !4750)
!4761 = !DILocation(line: 1768, column: 213, scope: !4750)
!4762 = !DILocation(line: 1768, column: 222, scope: !4750)
!4763 = !DILocation(line: 1768, column: 218, scope: !4750, atomGroup: 5, atomRank: 2)
!4764 = !DILocation(line: 1768, column: 208, scope: !4750, atomGroup: 5, atomRank: 1)
!4765 = !DILocation(line: 1768, column: 246, scope: !4734, atomGroup: 7, atomRank: 2)
!4766 = !DILocation(line: 1768, column: 240, scope: !4734)
!4767 = !DILocation(line: 1768, column: 242, scope: !4734, atomGroup: 8, atomRank: 1)
!4768 = !DILocation(line: 1768, column: 234, scope: !4734)
!4769 = !DILocation(line: 1768, column: 236, scope: !4734, atomGroup: 7, atomRank: 1)
!4770 = !DILocation(line: 1768, column: 263, scope: !4734, atomGroup: 9, atomRank: 2)
!4771 = !DILocation(line: 1768, column: 257, scope: !4734)
!4772 = !DILocation(line: 1768, column: 259, scope: !4734, atomGroup: 10, atomRank: 1)
!4773 = !DILocation(line: 1768, column: 251, scope: !4734)
!4774 = !DILocation(line: 1768, column: 253, scope: !4734, atomGroup: 9, atomRank: 1)
!4775 = !DILocation(line: 1768, column: 268, scope: !4734)
!4776 = !DILocation(line: 1768, column: 270, scope: !4734, atomGroup: 11, atomRank: 1)
!4777 = !DILocation(line: 1768, column: 284, scope: !4734)
!4778 = !DILocation(line: 1768, column: 288, scope: !4734)
!4779 = !DILocation(line: 1768, column: 281, scope: !4734)
!4780 = !DILocation(line: 1768, column: 296, scope: !4734)
!4781 = !DILocation(line: 1768, column: 289, scope: !4734, atomGroup: 12, atomRank: 2)
!4782 = !DILocation(line: 1768, column: 278, scope: !4734)
!4783 = !DILocation(line: 1768, column: 280, scope: !4734, atomGroup: 12, atomRank: 1)
!4784 = !DILocation(line: 1768, column: 311, scope: !4734)
!4785 = !DILocation(line: 1768, column: 304, scope: !4734)
!4786 = !DILocation(line: 1768, column: 312, scope: !4734, atomGroup: 13, atomRank: 2)
!4787 = !DILocation(line: 1768, column: 301, scope: !4734)
!4788 = !DILocation(line: 1768, column: 303, scope: !4734, atomGroup: 13, atomRank: 1)
!4789 = !DILocation(line: 1768, column: 321, scope: !4734)
!4790 = !DILocation(line: 1768, column: 340, scope: !4734)
!4791 = !DILocation(line: 1768, column: 340, scope: !4734, atomGroup: 14, atomRank: 1)
!4792 = !DISubprogram(name: "Port_TerrainAdd", scope: !4583, file: !4583, line: 11, type: !4732, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4793 = !DISubprogram(name: "Port_BeamLog", scope: !213, file: !213, line: 1062, type: !4794, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4794 = !DISubroutineType(types: !4795)
!4795 = !{null, !19, !19, !19}
!4796 = !DISubprogram(name: "BtlCharApi_GetCostume", scope: !213, file: !213, line: 1727, type: !1447, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4797 = !DISubprogram(name: "BtlCharApi_GetChara", scope: !213, file: !213, line: 1727, type: !1447, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4798 = !DISubprogram(name: "Port_CharaPowerValue", scope: !213, file: !213, line: 1727, type: !4799, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4799 = !DISubroutineType(types: !4800)
!4800 = !{!7, !19, !19}
!4801 = !DISubprogram(name: "Port_logf", scope: !4587, file: !4587, line: 750, type: !4729, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4802 = !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !213, file: !213, line: 1728, type: !4732, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

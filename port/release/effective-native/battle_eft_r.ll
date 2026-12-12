; ModuleID = '/src/src/battle/eft_r.c'
source_filename = "/src/src/battle/eft_r.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftRClass = type { i32, i32, i32, i32, i32, i32 }
%union.EftRVec = type { %struct.anon }
%struct.anon = type { float, float, float, float }
%struct.EftStruggleArg = type { %union.EftRVec, float, [3 x i32], [2 x %struct.EftRRec] }
%struct.EftRRec = type { i32, [3 x i32], %struct.EftRPose, i32, i32, i32, i8, [3 x i8], i32, i32, i32, i32, i32, [2 x float], i32, i32, [268 x i8] }
%struct.EftRPose = type { %union.EftRVec, %union.EftRVec, %union.EftRVec, %union.EftRVec }
%struct.EftStruggleSide = type { i32, float }
%struct.EftClashSparkArg = type { %union.EftRVec, %union.EftRVec, i32, float, i32, i32 }
%struct.EftRPart = type { i32, i32, i8, [7 x i8] }
%struct.EftBlastChargeArg = type { %union.EftRVec, i32, i32, i32, i32 }
%struct.EftRMtx = type { [4 x %union.EftRVec] }
%struct.EftRBlastFx = type { %union.EftRVec, %union.EftRVec, i32, i32, i32, [4 x i8] }
%struct.TdEvent = type { i32, i32, i32, i32, float, float, float, float, float, float, float, float, float }
%struct.EftRArg = type { %union.EftRVec, i16, i16, i16, i16, i16, i8, i8, i16, i16, float, float, float, float, i32, i32, i32, i32, [16 x i8] }

@gPortClash = external local_unnamed_addr global [2 x i32], align 4
@gEftStruggle = external local_unnamed_addr global i32, align 4
@gEftStruggleClass = external global %struct.EftRClass, align 4
@sTdStruggleRadius = internal unnamed_addr global float 0.000000e+00, align 4, !dbg !0
@gEftClashSparkSet = external local_unnamed_addr global i32, align 4
@gEftClashSparkList = external local_unnamed_addr global i32, align 4
@gEftClashSparkClass = external global %struct.EftRClass, align 4
@gEftChargeClass = external global %struct.EftRClass, align 4
@gEftKiBlastClass = external global %struct.EftRClass, align 4
@gEftBlastChargeClass = external global %struct.EftRClass, align 4
@gEftKiBombClass = external global %struct.EftRClass, align 4
@__const.EftKiBomb_HandleHits.n = private unnamed_addr constant %union.EftRVec { %struct.anon { float 0.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 } }, align 16
@__const.EftKiBomb_HandleHits.angles = private unnamed_addr constant [3 x float] [float 0.000000e+00, float 9.000000e+01, float 2.700000e+02], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftCharaFx_Stop(i32 noundef %0) local_unnamed_addr #0 !dbg !237 {
    #dbg_value(i32 %0, !241, !DIExpression(), !254)
  %2 = tail call ptr @EftCharSlot_Get3(i32 noundef %0) #9, !dbg !255
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !256
    #dbg_value(ptr addrspace(271) %3, !242, !DIExpression(), !254)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !257
  br i1 %4, label %14, label %5, !dbg !259

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !260
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !261
    #dbg_value(ptr addrspace(271) %7, !243, !DIExpression(), !254)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2096, !dbg !262
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !262
  %10 = and i32 %9, 1, !dbg !264
  %11 = icmp eq i32 %10, 0, !dbg !265
  br i1 %11, label %14, label %12, !dbg !266

12:                                               ; preds = %5
  %13 = or i32 %9, 2, !dbg !267
  store i32 %13, ptr addrspace(271) %8, align 4, !dbg !268
  br label %14, !dbg !269

14:                                               ; preds = %5, %1, %12
  %15 = phi i32 [ 0, %1 ], [ 1, %12 ], [ 0, %5 ], !dbg !254
  ret i32 %15, !dbg !270
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !271 dso_local ptr @EftCharSlot_Get3(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @EftStruggle_Start(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !274 {
  %4 = alloca %struct.EftStruggleArg, align 16, !DIAssignID !285
    #dbg_assign(i1 poison, !283, !DIExpression(), !285, ptr %4, !DIExpression(), !286)
    #dbg_value(ptr %0, !280, !DIExpression(), !286)
    #dbg_value(ptr %1, !281, !DIExpression(), !286)
    #dbg_value(ptr %2, !282, !DIExpression(), !286)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !287
  %5 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 832) #9, !dbg !288
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %0) #9, !dbg !289
  %6 = load i32, ptr %1, align 16, !dbg !290
  %7 = load i32, ptr @gPortClash, align 4, !dbg !292
  %8 = icmp eq i32 %6, %7, !dbg !293
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !294
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 432, !dbg !294
    #dbg_assign(i1 poison, !283, !DIExpression(DW_OP_LLVM_fragment, 256, 3200), !295, ptr %9, !DIExpression(), !286)
    #dbg_assign(i1 poison, !283, !DIExpression(DW_OP_LLVM_fragment, 256, 3200), !295, ptr %9, !DIExpression(), !286)
    #dbg_assign(i1 poison, !283, !DIExpression(DW_OP_LLVM_fragment, 3456, 3200), !296, ptr %10, !DIExpression(), !286)
    #dbg_assign(i1 poison, !283, !DIExpression(DW_OP_LLVM_fragment, 3456, 3200), !296, ptr %10, !DIExpression(), !286)
  %11 = select i1 %8, ptr %1, ptr %2
  %12 = select i1 %8, ptr %2, ptr %1
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(400) %9, ptr noundef nonnull align 16 dereferenceable(400) %11, i64 400, i1 false), !dbg !294, !DIAssignID !295
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(400) %10, ptr noundef nonnull align 16 dereferenceable(400) %12, i64 400, i1 false), !dbg !294, !DIAssignID !296
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 448, !dbg !297
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 460, !dbg !298
  store float 1.000000e+00, ptr %14, align 4, !dbg !299, !DIAssignID !300
    #dbg_assign(float 1.000000e+00, !283, !DIExpression(DW_OP_LLVM_fragment, 3680, 32), !300, ptr %14, !DIExpression(), !286)
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !301
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !302
  store float 1.000000e+00, ptr %16, align 4, !dbg !303, !DIAssignID !304
    #dbg_assign(float 1.000000e+00, !283, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !304, ptr %16, !DIExpression(), !286)
  %17 = call float @Vec3_Dist(ptr noundef nonnull %13, ptr noundef nonnull %15) #9, !dbg !305
    #dbg_value(float %17, !284, !DIExpression(), !286)
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 64, !dbg !306
  %19 = call float @Vec3_Dist(ptr noundef nonnull %15, ptr noundef nonnull %18) #9, !dbg !307
  %20 = fdiv float %19, %17, !dbg !308
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !309
  store float %20, ptr %21, align 16, !dbg !310, !DIAssignID !311
    #dbg_assign(float %20, !283, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !311, ptr %21, !DIExpression(), !286)
  %22 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !312
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !313
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !312
  %25 = call ptr @BtlTaskList_AddTail(ptr noundef %24, ptr noundef nonnull @gEftStruggleClass, ptr noundef nonnull %4) #9, !dbg !314
  %26 = load float, ptr %21, align 16, !dbg !315
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !316
  ret float %26, !dbg !317
}

; Function Attrs: noimplicitfloat
declare !dbg !318 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !322 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !325 dso_local float @Vec3_Dist(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !328 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftStruggle_IsActive() local_unnamed_addr #4 !dbg !331 {
  %1 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !334
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !336
  br i1 %2, label %9, label %3, !dbg !337

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !338
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !339
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !339
  %7 = icmp ne ptr addrspace(271) %6, null, !dbg !340
  %8 = zext i1 %7 to i32, !dbg !341
  br label %9, !dbg !342

9:                                                ; preds = %0, %3
  %10 = phi i32 [ %8, %3 ], [ 0, %0 ], !dbg !343
  ret i32 %10, !dbg !344
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStruggle_End(i32 noundef %0) local_unnamed_addr #0 !dbg !345 {
    #dbg_value(i32 %0, !349, !DIExpression(), !354)
  %2 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !355
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !357
  br i1 %3, label %57, label %4, !dbg !358

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !359
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !360
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !361
    #dbg_value(ptr addrspace(271) %7, !350, !DIExpression(), !354)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !362
  br i1 %8, label %57, label %9, !dbg !364

9:                                                ; preds = %4
  %10 = load i8, ptr addrspace(271) %7, align 16, !dbg !365
  %11 = and i8 %10, 1, !dbg !367
  %12 = icmp eq i8 %11, 0, !dbg !368
  br i1 %12, label %13, label %57, !dbg !369

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !370
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 8, !dbg !370
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !372
  %17 = icmp eq ptr addrspace(271) %16, addrspacecast (ptr @EftStruggle_Update to ptr addrspace(271)), !dbg !373
  br i1 %17, label %18, label %57, !dbg !374

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 56, !dbg !375
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !376
    #dbg_value(ptr addrspace(271) %20, !351, !DIExpression(), !354)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 40, !dbg !377
  %22 = load i32, ptr addrspace(271) %21, align 8, !dbg !377
  %23 = and i32 %22, 1, !dbg !379
  %24 = icmp eq i32 %23, 0, !dbg !380
  br i1 %24, label %25, label %57, !dbg !381

25:                                               ; preds = %18
  %26 = or disjoint i32 %22, 1, !dbg !382
  store i32 %26, ptr addrspace(271) %21, align 8, !dbg !383
  %27 = icmp eq i32 %0, -1, !dbg !384
  %28 = load i32, ptr @gPortClash, align 4, !dbg !386
  br i1 %27, label %29, label %45, !dbg !387

29:                                               ; preds = %25
  tail call void @EftTechEvt_RequestExpire(i32 noundef %28) #9, !dbg !388
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !390
  tail call void @EftTechEvt_RequestExpire(i32 noundef %30) #9, !dbg !391
  %31 = load i32, ptr @gPortClash, align 4, !dbg !392
  %32 = icmp eq i32 %31, 0, !dbg !393
  %33 = add i32 %31, -2, !dbg !394
  %34 = icmp ult i32 %33, 14, !dbg !394
  %35 = add nsw i32 %31, 3, !dbg !394
  %36 = select i1 %34, i32 %35, i32 3, !dbg !394
  %37 = select i1 %32, i32 2, i32 %36, !dbg !394
  tail call void @BtlScene_Reset(i32 noundef %37) #9, !dbg !395
  %38 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !396
  %39 = icmp eq i32 %38, 0, !dbg !397
  %40 = add i32 %38, -2, !dbg !398
  %41 = icmp ult i32 %40, 14, !dbg !398
  %42 = add nsw i32 %38, 3, !dbg !398
  %43 = select i1 %41, i32 %42, i32 3, !dbg !398
  %44 = select i1 %39, i32 2, i32 %43, !dbg !398
  br label %55, !dbg !399

45:                                               ; preds = %25
  %46 = icmp eq i32 %0, %28, !dbg !400
  %47 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !403
  %48 = select i1 %46, i32 %47, i32 %28, !dbg !403
    #dbg_value(i32 %48, !353, !DIExpression(), !354)
  %49 = icmp eq i32 %48, 0, !dbg !404
  %50 = add i32 %48, -2, !dbg !405
  %51 = icmp ult i32 %50, 14, !dbg !405
  %52 = add nuw nsw i32 %48, 3, !dbg !405
  %53 = select i1 %51, i32 %52, i32 3, !dbg !405
  %54 = select i1 %49, i32 2, i32 %53, !dbg !405
    #dbg_value(i32 %54, !352, !DIExpression(), !354)
  tail call void @EftTechEvt_RequestExpire(i32 noundef %48) #9, !dbg !406
  br label %55

55:                                               ; preds = %45, %29
  %56 = phi i32 [ %44, %29 ], [ %54, %45 ]
  tail call void @BtlScene_Reset(i32 noundef %56) #9, !dbg !386
  br label %57, !dbg !407

57:                                               ; preds = %55, %18, %13, %9, %4, %1
  ret void, !dbg !407
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStruggle_Update(ptr noundef %0) #0 !dbg !408 {
    #dbg_value(ptr %0, !410, !DIExpression(), !411)
  %2 = tail call ptr @Battle_GetWork() #9, !dbg !412
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 6640, !dbg !412
  %4 = load i64, ptr %3, align 8, !dbg !412
  %5 = and i64 %4, 256, !dbg !414
  %6 = icmp eq i64 %5, 0, !dbg !415
  br i1 %6, label %7, label %8, !dbg !416

7:                                                ; preds = %1
  tail call void @EftStruggle_Step(ptr noundef %0) #11, !dbg !417
  br label %8, !dbg !419

8:                                                ; preds = %7, %1
  ret void, !dbg !420
}

; Function Attrs: noimplicitfloat
declare !dbg !421 dso_local void @EftTechEvt_RequestExpire(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !422 dso_local void @BtlScene_Reset(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftStruggle_SetBias(float noundef %0) local_unnamed_addr #5 !dbg !423 {
    #dbg_value(float %0, !427, !DIExpression(), !430)
  %2 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !431
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !433
  br i1 %3, label %26, label %4, !dbg !434

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !435
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !436
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !437
    #dbg_value(ptr addrspace(271) %7, !428, !DIExpression(), !430)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !438
  br i1 %8, label %26, label %9, !dbg !440

9:                                                ; preds = %4
  %10 = load i8, ptr addrspace(271) %7, align 16, !dbg !441
  %11 = and i8 %10, 1, !dbg !443
  %12 = icmp eq i8 %11, 0, !dbg !444
  br i1 %12, label %13, label %26, !dbg !445

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !446
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 8, !dbg !446
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !448
  %17 = icmp eq ptr addrspace(271) %16, addrspacecast (ptr @EftStruggle_Update to ptr addrspace(271)), !dbg !449
  br i1 %17, label %18, label %26, !dbg !450

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 56, !dbg !451
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !452
    #dbg_value(ptr addrspace(271) %20, !429, !DIExpression(), !430)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 32, !dbg !453
  %22 = fcmp ogt float %0, 1.000000e+00, !dbg !454
  %23 = select i1 %22, float 1.000000e+00, float %0, !dbg !456
  %24 = fcmp olt float %23, 0.000000e+00, !dbg !457
  %25 = select i1 %24, float 0.000000e+00, float %23, !dbg !459
  store float %25, ptr addrspace(271) %21, align 16, !dbg !430
  br label %26, !dbg !460

26:                                               ; preds = %13, %9, %4, %1, %18
  ret void, !dbg !461
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftStruggle_GetBias() local_unnamed_addr #4 !dbg !462 {
  %1 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !467
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !469
  br i1 %2, label %22, label %3, !dbg !470

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !471
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !472
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !473
    #dbg_value(ptr addrspace(271) %6, !466, !DIExpression(), !474)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !475
  br i1 %7, label %22, label %8, !dbg !477

8:                                                ; preds = %3
  %9 = load i8, ptr addrspace(271) %6, align 16, !dbg !478
  %10 = and i8 %9, 1, !dbg !480
  %11 = icmp eq i8 %10, 0, !dbg !481
  br i1 %11, label %12, label %22, !dbg !482

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40, !dbg !483
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 8, !dbg !483
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !485
  %16 = icmp eq ptr addrspace(271) %15, addrspacecast (ptr @EftStruggle_Update to ptr addrspace(271)), !dbg !486
  br i1 %16, label %17, label %22, !dbg !487

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !488
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 8, !dbg !488
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 32, !dbg !489
  %21 = load float, ptr addrspace(271) %20, align 16, !dbg !490
  br label %22, !dbg !491

22:                                               ; preds = %12, %8, %3, %0, %17
  %23 = phi float [ %21, %17 ], [ 0.000000e+00, %0 ], [ 0.000000e+00, %3 ], [ 0.000000e+00, %8 ], [ 0.000000e+00, %12 ], !dbg !474
  ret float %23, !dbg !492
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStruggle_GetPos(ptr noundef %0) local_unnamed_addr #0 !dbg !493 {
    #dbg_value(ptr %0, !497, !DIExpression(), !499)
  %2 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !500
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !502
  br i1 %3, label %22, label %4, !dbg !503

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !504
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !505
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !506
    #dbg_value(ptr addrspace(271) %7, !498, !DIExpression(), !499)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !507
  br i1 %8, label %22, label %9, !dbg !509

9:                                                ; preds = %4
  %10 = load i8, ptr addrspace(271) %7, align 16, !dbg !510
  %11 = and i8 %10, 1, !dbg !512
  %12 = icmp eq i8 %11, 0, !dbg !513
  br i1 %12, label %13, label %22, !dbg !514

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !515
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 8, !dbg !515
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !517
  %17 = icmp eq ptr addrspace(271) %16, addrspacecast (ptr @EftStruggle_Update to ptr addrspace(271)), !dbg !518
  br i1 %17, label %18, label %22, !dbg !519

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 56, !dbg !520
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !520
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !521
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %21) #9, !dbg !522
  br label %22, !dbg !523

22:                                               ; preds = %13, %9, %4, %1, %18
  ret void, !dbg !524
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStruggle_SetPos(ptr noundef %0) local_unnamed_addr #0 !dbg !525 {
    #dbg_value(ptr %0, !527, !DIExpression(), !529)
  %2 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !530
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !532
  br i1 %3, label %22, label %4, !dbg !533

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !534
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !535
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !536
    #dbg_value(ptr addrspace(271) %7, !528, !DIExpression(), !529)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !537
  br i1 %8, label %22, label %9, !dbg !539

9:                                                ; preds = %4
  %10 = load i8, ptr addrspace(271) %7, align 16, !dbg !540
  %11 = and i8 %10, 1, !dbg !542
  %12 = icmp eq i8 %11, 0, !dbg !543
  br i1 %12, label %13, label %22, !dbg !544

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !545
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 8, !dbg !545
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !547
  %17 = icmp eq ptr addrspace(271) %16, addrspacecast (ptr @EftStruggle_Update to ptr addrspace(271)), !dbg !548
  br i1 %17, label %18, label %22, !dbg !549

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 56, !dbg !550
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !550
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !551
  tail call void @Vec4_Copy(ptr noundef %21, ptr noundef %0) #9, !dbg !552
  br label %22, !dbg !553

22:                                               ; preds = %13, %9, %4, %1, %18
  ret void, !dbg !554
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @EftStruggle_GetCamDist(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !555 {
    #dbg_value(i32 %0, !559, !DIExpression(), !564)
    #dbg_value(i32 %1, !560, !DIExpression(), !564)
    #dbg_value(float 0.000000e+00, !561, !DIExpression(), !564)
    #dbg_value(float 1.000000e+00, !562, !DIExpression(), !564)
  %3 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !565
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !567
  br i1 %4, label %33, label %5, !dbg !568

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !569
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !571
  %8 = icmp eq i32 %7, %0, !dbg !572
  br i1 %8, label %9, label %12, !dbg !573

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !574
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !576
    #dbg_value(float %11, !562, !DIExpression(), !564)
  br label %12, !dbg !577

12:                                               ; preds = %9, %5
  %13 = phi float [ %11, %9 ], [ 1.000000e+00, %5 ], !dbg !564
    #dbg_value(float %13, !562, !DIExpression(), !564)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !578
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !580
  %16 = icmp eq i32 %15, %0, !dbg !581
  br i1 %16, label %17, label %20, !dbg !582

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !583
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !585
    #dbg_value(float %19, !562, !DIExpression(), !564)
  br label %20, !dbg !586

20:                                               ; preds = %17, %12
  %21 = phi float [ %19, %17 ], [ %13, %12 ], !dbg !564
    #dbg_value(float %21, !562, !DIExpression(), !564)
    #dbg_value(float poison, !562, !DIExpression(), !564)
  %22 = tail call float @BtlScene_GetCharScale(i32 noundef %0) #9, !dbg !587
    #dbg_value(float %22, !563, !DIExpression(), !564)
  %23 = icmp eq i32 %1, 0, !dbg !588
  br i1 %23, label %24, label %33, !dbg !588

24:                                               ; preds = %20
  %25 = fcmp ole float %21, 5.000000e-01, !dbg !589
  %26 = select i1 %25, float 5.000000e-01, float %21, !dbg !589
    #dbg_value(float %26, !562, !DIExpression(), !564)
  %27 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !591
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 20, !dbg !593
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !593
  %30 = fmul float %26, 5.000000e+00, !dbg !594
  %31 = fadd float %30, %29, !dbg !595
  %32 = fmul float %22, %31, !dbg !596
    #dbg_value(float %32, !561, !DIExpression(), !564)
  br label %33, !dbg !597

33:                                               ; preds = %20, %24, %2
  %34 = phi float [ 0.000000e+00, %2 ], [ %32, %24 ], [ 0.000000e+00, %20 ], !dbg !564
  ret float %34, !dbg !598
}

; Function Attrs: noimplicitfloat
declare !dbg !599 dso_local float @BtlScene_GetCharScale(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftStruggle_GetMidDist() local_unnamed_addr #4 !dbg !602 {
  %1 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !603
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !605
  br i1 %2, label %10, label %3, !dbg !606

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !607
  %5 = load float, ptr addrspace(271) %4, align 4, !dbg !607
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !608
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !608
  %8 = fmul float %7, 2.000000e+01, !dbg !609
  %9 = fadd float %5, %8, !dbg !610
  br label %10, !dbg !611

10:                                               ; preds = %0, %3
  %11 = phi float [ %9, %3 ], [ 0.000000e+00, %0 ], !dbg !612
  ret float %11, !dbg !613
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftStruggle_SetPower(i32 noundef %0, float noundef %1) local_unnamed_addr #5 !dbg !614 {
    #dbg_value(i32 %0, !618, !DIExpression(), !620)
    #dbg_value(float %1, !619, !DIExpression(), !620)
  %3 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !621
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !623
  br i1 %4, label %19, label %5, !dbg !624

5:                                                ; preds = %2
  %6 = getelementptr %struct.EftStruggleSide, ptr addrspace(271) %3, i32 %0, !dbg !625
  %7 = getelementptr i8, ptr addrspace(271) %6, i32 8, !dbg !627
  store float %1, ptr addrspace(271) %7, align 4, !dbg !628
  %8 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !629
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !630
  %10 = getelementptr inbounds %struct.EftStruggleSide, ptr addrspace(271) %9, i32 %0, !dbg !629
  store i32 %0, ptr addrspace(271) %10, align 4, !dbg !631
  %11 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !632
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !633
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !633
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !634
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !634
  %16 = fcmp ogt float %13, %15, !dbg !635
  %17 = select i1 %16, float %13, float %15, !dbg !632
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 28, !dbg !636
  store float %17, ptr addrspace(271) %18, align 4, !dbg !637
  br label %19, !dbg !638

19:                                               ; preds = %5, %2
  ret void, !dbg !639
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftStruggle_GetPower(i32 noundef %0) local_unnamed_addr #4 !dbg !640 {
    #dbg_value(i32 %0, !642, !DIExpression(), !643)
  %2 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !644
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !646
  br i1 %3, label %8, label %4, !dbg !647

4:                                                ; preds = %1
  %5 = getelementptr %struct.EftStruggleSide, ptr addrspace(271) %2, i32 %0, !dbg !648
  %6 = getelementptr i8, ptr addrspace(271) %5, i32 8, !dbg !649
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !650
  br label %8, !dbg !651

8:                                                ; preds = %1, %4
  %9 = phi float [ %7, %4 ], [ 0.000000e+00, %1 ], !dbg !643
  ret float %9, !dbg !652
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStruggleMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !653 {
    #dbg_value(ptr %0, !655, !DIExpression(), !660)
    #dbg_value(i64 32, !656, !DIExpression(), !661)
  %2 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !662
    #dbg_value(i32 %2, !659, !DIExpression(), !661)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 32) #9, !dbg !663
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !664
  store ptr addrspace(271) %4, ptr @gEftStruggle, align 4, !dbg !665
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 32) #9, !dbg !666
  %6 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !667
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !668
  store float 2.000000e+01, ptr addrspace(271) %7, align 4, !dbg !669
  %8 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !670
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !671
  store float 4.000000e+01, ptr addrspace(271) %9, align 4, !dbg !672
  %10 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !673
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !674
  store float 1.000000e+00, ptr addrspace(271) %11, align 4, !dbg !675
  %12 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !676
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !677
  store float 1.000000e+00, ptr addrspace(271) %13, align 4, !dbg !678
  %14 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !679
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !680
  store i32 0, ptr addrspace(271) %15, align 4, !dbg !681
  %16 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !682
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !683
  store float 1.000000e+00, ptr addrspace(271) %17, align 4, !dbg !684
  %18 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !685
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !685
  store i32 1, ptr addrspace(271) %19, align 4, !dbg !686
  %20 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 1, i32 noundef 896) #9, !dbg !687
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !688
  %22 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !689
  store ptr addrspace(271) %21, ptr addrspace(271) %22, align 4, !dbg !690
  ret void, !dbg !691
}

; Function Attrs: noimplicitfloat
declare !dbg !692 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !693 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStruggleMgr_Term() local_unnamed_addr #0 !dbg !699 {
  %1 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !729
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !730
  br i1 %2, label %6, label %3, !dbg !731

3:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !703, !DIExpression(), !732)
  %4 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !733
    #dbg_value(i32 %4, !728, !DIExpression(), !732)
  %5 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !734
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #9, !dbg !735
  store ptr addrspace(271) null, ptr @gEftStruggle, align 4, !dbg !736
  br label %6, !dbg !737

6:                                                ; preds = %3, %0
  ret void, !dbg !738
}

; Function Attrs: noimplicitfloat
declare !dbg !739 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftStruggleMgr_Update() local_unnamed_addr #6 !dbg !742 {
  ret void, !dbg !743
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStruggle_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !744 {
  %3 = alloca %struct.EftClashSparkArg, align 16, !DIAssignID !779
    #dbg_assign(i1 poison, !751, !DIExpression(), !779, ptr %3, !DIExpression(), !780)
  %4 = alloca %struct.EftClashSparkArg, align 16
    #dbg_value(ptr %0, !749, !DIExpression(), !780)
    #dbg_value(ptr %1, !750, !DIExpression(), !780)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !781
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !782
  %6 = load ptr addrspace(271), ptr %5, align 8, !dbg !783
    #dbg_value(ptr addrspace(271) %6, !761, !DIExpression(), !780)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !784
  %8 = tail call ptr @memset(ptr noundef %7, i32 noundef 0, i32 noundef 896) #9, !dbg !785
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !786
  %p32fix.1 = addrspacecast ptr addrspace(271) %9 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(832) %p32fix.1, ptr noundef nonnull align 16 dereferenceable(832) %1, i64 832, i1 false), !dbg !787
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !788
  %11 = load float, ptr addrspace(271) %10, align 16, !dbg !789
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !790
  store float %11, ptr addrspace(271) %12, align 16, !dbg !791
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 80, !dbg !792
    #dbg_value(ptr addrspace(271) %13, !762, !DIExpression(), !780)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 480, !dbg !793
    #dbg_value(ptr addrspace(271) %14, !764, !DIExpression(), !780)
  %15 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !794
    #dbg_value(ptr %15, !795, !DIExpression(), !800)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 112, !dbg !802
  %17 = load i32, ptr %16, align 16, !dbg !803
  switch i32 %17, label %25 [
    i32 0, label %19
    i32 1, label %18
  ], !dbg !804

18:                                               ; preds = %2
  br label %19, !dbg !805

19:                                               ; preds = %18, %2
  %20 = phi i32 [ 32, %18 ], [ 16, %2 ]
  %21 = getelementptr inbounds nuw i8, ptr %15, i64 124, !dbg !807
  %22 = load ptr addrspace(271), ptr %21, align 4, !dbg !807
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 %20, !dbg !807
  %24 = load float, ptr addrspace(271) %23, align 16, !dbg !807
  br label %25, !dbg !808

25:                                               ; preds = %2, %19
  %26 = phi float [ 0.000000e+00, %2 ], [ %24, %19 ], !dbg !800
    #dbg_value(float %26, !765, !DIExpression(), !780)
  %27 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !809
    #dbg_value(ptr %27, !795, !DIExpression(), !810)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 112, !dbg !812
  %29 = load i32, ptr %28, align 16, !dbg !813
  switch i32 %29, label %37 [
    i32 0, label %31
    i32 1, label %30
  ], !dbg !814

30:                                               ; preds = %25
  br label %31, !dbg !815

31:                                               ; preds = %30, %25
  %32 = phi i32 [ 32, %30 ], [ 16, %25 ]
  %33 = getelementptr inbounds nuw i8, ptr %27, i64 124, !dbg !816
  %34 = load ptr addrspace(271), ptr %33, align 4, !dbg !816
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 %32, !dbg !816
  %36 = load float, ptr addrspace(271) %35, align 16, !dbg !816
  br label %37, !dbg !817

37:                                               ; preds = %25, %31
  %38 = phi float [ 0.000000e+00, %25 ], [ %36, %31 ], !dbg !810
    #dbg_value(float %38, !766, !DIExpression(), !780)
  %39 = fadd float %26, %38, !dbg !818
  store float %39, ptr @sTdStruggleRadius, align 4, !dbg !819
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 180, !dbg !820
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !820
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 580, !dbg !820
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !820
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 36, !dbg !820
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !820
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 36, !dbg !820
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !820
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 136, !dbg !820
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !820
  %50 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !820
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 8, !dbg !820
  store float %49, ptr addrspace(271) %51, align 4, !dbg !820
  %52 = load i32, ptr addrspace(271) %13, align 16, !dbg !820
  %53 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !820
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 4, !dbg !820
  store i32 %52, ptr addrspace(271) %54, align 4, !dbg !820
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 136, !dbg !820
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !820
  %57 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !820
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !820
  store float %56, ptr addrspace(271) %58, align 4, !dbg !820
  %59 = load i32, ptr addrspace(271) %14, align 16, !dbg !820
  %60 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !820
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 12, !dbg !820
  store i32 %59, ptr addrspace(271) %61, align 4, !dbg !820
  %62 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !820
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 8, !dbg !820
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !820
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 16, !dbg !820
  %66 = load float, ptr addrspace(271) %65, align 4, !dbg !820
  %67 = fcmp ogt float %64, %66, !dbg !820
  %68 = select i1 %67, float %64, float %66, !dbg !820
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 28, !dbg !820
  store float %68, ptr addrspace(271) %69, align 4, !dbg !820
    #dbg_value(float 1.000000e+00, !767, !DIExpression(), !780)
  %70 = tail call float @BtlCharApi_GetClashBias() #9, !dbg !821
  %71 = fadd float %70, 1.000000e+00, !dbg !822
  %72 = fmul float %71, 5.000000e-01, !dbg !823
  %73 = fcmp olt float %72, 0.000000e+00, !dbg !824
  %74 = select i1 %73, float 0.000000e+00, float %72, !dbg !826
  %75 = fcmp ogt float %74, 1.000000e+00, !dbg !827
  %76 = select i1 %75, float 1.000000e+00, float %74, !dbg !829
  store float %76, ptr addrspace(271) %12, align 16, !dbg !780
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 496, !dbg !830
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !831
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !832
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !833
  tail call void @Vec3_Lerp(ptr noundef nonnull %7, ptr noundef %78, ptr noundef %80, float noundef %76) #9, !dbg !834
  %81 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 48) #9, !dbg !835
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %7) #9, !dbg !836
  %82 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !837
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 144, !dbg !838
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !839
  call void @Vec3_Normalize(ptr noundef nonnull %82, ptr noundef %84) #9, !dbg !840
  %85 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !841
  store float 1.000000e+00, ptr %85, align 4, !dbg !842, !DIAssignID !843
    #dbg_assign(float 1.000000e+00, !751, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !843, ptr %85, !DIExpression(), !780)
  %86 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !844
  store i32 0, ptr %86, align 16, !dbg !845, !DIAssignID !846
    #dbg_assign(i32 0, !751, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !846, ptr %86, !DIExpression(), !780)
  %87 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !847
  store i32 0, ptr %87, align 8, !dbg !848, !DIAssignID !849
    #dbg_assign(i32 0, !751, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !849, ptr %87, !DIExpression(), !780)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !850
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %4, ptr noundef nonnull align 16 dereferenceable(48) %3, i64 48, i1 false), !dbg !851
    #dbg_value(ptr %4, !852, !DIExpression(DW_OP_deref), !857)
  %88 = load ptr addrspace(271), ptr @gEftClashSparkList, align 4, !dbg !859
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !859
  %90 = call ptr @BtlTaskList_AddTail(ptr noundef %89, ptr noundef nonnull @gEftClashSparkClass, ptr noundef nonnull %4) #9, !dbg !860
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !850
  %91 = addrspacecast ptr %90 to ptr addrspace(271), !dbg !861
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 880, !dbg !862
  store ptr addrspace(271) %91, ptr addrspace(271) %92, align 16, !dbg !863
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !864
  ret void, !dbg !865
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftStruggle_GetRecRadius(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !796 {
    #dbg_value(ptr %0, !795, !DIExpression(), !866)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !867
  %3 = load i32, ptr %2, align 16, !dbg !868
  switch i32 %3, label %11 [
    i32 0, label %5
    i32 1, label %4
  ], !dbg !869

4:                                                ; preds = %1
  br label %5, !dbg !870

5:                                                ; preds = %1, %4
  %6 = phi i32 [ 32, %4 ], [ 16, %1 ]
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !871
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !871
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %6, !dbg !871
  %10 = load float, ptr addrspace(271) %9, align 16, !dbg !871
  br label %11, !dbg !872

11:                                               ; preds = %5, %1
  %12 = phi float [ 0.000000e+00, %1 ], [ %10, %5 ], !dbg !866
  ret float %12, !dbg !872
}

; Function Attrs: noimplicitfloat
declare !dbg !873 dso_local float @BtlCharApi_GetClashBias() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !874 dso_local void @Vec3_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !877 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftClashSpark_Create(ptr dead_on_return noundef %0) local_unnamed_addr #0 !dbg !853 {
    #dbg_value(ptr %0, !852, !DIExpression(DW_OP_deref), !878)
  %2 = load ptr addrspace(271), ptr @gEftClashSparkList, align 4, !dbg !879
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !879
  %4 = tail call ptr @BtlTaskList_AddTail(ptr noundef %3, ptr noundef nonnull @gEftClashSparkClass, ptr noundef %0) #9, !dbg !880
  ret ptr %4, !dbg !881
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftStruggle_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !882 {
    #dbg_value(ptr %0, !884, !DIExpression(), !886)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !887
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !888
    #dbg_value(ptr addrspace(271) %3, !885, !DIExpression(), !886)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 880, !dbg !889
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !889
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !890
    #dbg_value(ptr %6, !891, !DIExpression(), !970)
  %7 = icmp eq ptr %6, null, !dbg !972
  br i1 %7, label %22, label %8, !dbg !974

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 40, !dbg !975
  %10 = load ptr addrspace(271), ptr %9, align 8, !dbg !975
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !977
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftClashSpark_Update to ptr addrspace(271)), !dbg !978
  br i1 %12, label %13, label %22, !dbg !979

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 56, !dbg !980
  %15 = load ptr addrspace(271), ptr %14, align 8, !dbg !981
    #dbg_value(ptr addrspace(271) %15, !896, !DIExpression(), !970)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 1344, !dbg !982
  %17 = load i32, ptr addrspace(271) %16, align 16, !dbg !982
  %18 = and i32 %17, 1, !dbg !984
  %19 = icmp eq i32 %18, 0, !dbg !985
  br i1 %19, label %22, label %20, !dbg !986

20:                                               ; preds = %13
  %21 = or i32 %17, 2, !dbg !987
  store i32 %21, ptr addrspace(271) %16, align 16, !dbg !988
  br label %22, !dbg !989

22:                                               ; preds = %1, %8, %13, %20
  ret void, !dbg !990
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftClashSpark_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #5 !dbg !892 {
    #dbg_value(ptr %0, !891, !DIExpression(), !991)
  %2 = icmp eq ptr %0, null, !dbg !992
  br i1 %2, label %17, label %3, !dbg !993

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !994
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !994
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !995
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftClashSpark_Update to ptr addrspace(271)), !dbg !996
  br i1 %7, label %8, label %17, !dbg !997

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !998
  %10 = load ptr addrspace(271), ptr %9, align 8, !dbg !999
    #dbg_value(ptr addrspace(271) %10, !896, !DIExpression(), !991)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1344, !dbg !1000
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !1000
  %13 = and i32 %12, 1, !dbg !1001
  %14 = icmp eq i32 %13, 0, !dbg !1002
  br i1 %14, label %17, label %15, !dbg !1003

15:                                               ; preds = %8
  %16 = or i32 %12, 2, !dbg !1004
  store i32 %16, ptr addrspace(271) %11, align 16, !dbg !1005
  br label %17, !dbg !1006

17:                                               ; preds = %8, %3, %1, %15
  %18 = phi i32 [ 0, %3 ], [ 0, %1 ], [ 1, %15 ], [ 0, %8 ], !dbg !991
  ret i32 %18, !dbg !1007
}

; Function Attrs: noimplicitfloat
declare !dbg !1008 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStruggle_Step(ptr noundef %0) local_unnamed_addr #0 !dbg !1013 {
  %2 = alloca %union.EftRVec, align 16, !DIAssignID !1026
    #dbg_assign(i1 poison, !1016, !DIExpression(), !1026, ptr %2, !DIExpression(), !1027)
    #dbg_value(ptr %0, !1015, !DIExpression(), !1027)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1028
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1029
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !1030
    #dbg_value(ptr addrspace(271) %4, !1017, !DIExpression(), !1027)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !1031
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1032
  %7 = add nsw i32 %6, 1, !dbg !1033
  store i32 %7, ptr addrspace(271) %5, align 4, !dbg !1034
  %8 = load i32, ptr @gPortClash, align 4, !dbg !1035
  %9 = tail call i32 @BtlCharApi_IsInClashA(i32 noundef %8) #9, !dbg !1037
  %10 = icmp eq i32 %9, 0, !dbg !1038
  br i1 %10, label %15, label %11, !dbg !1039

11:                                               ; preds = %1
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1040
  %13 = tail call i32 @BtlCharApi_IsInClashA(i32 noundef %12) #9, !dbg !1041
  %14 = icmp eq i32 %13, 0, !dbg !1042
  br i1 %14, label %15, label %19, !dbg !1043

15:                                               ; preds = %1, %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !1044
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !1046
  %18 = or i32 %17, 1, !dbg !1047
  store i32 %18, ptr addrspace(271) %16, align 8, !dbg !1048
  br label %24, !dbg !1049

19:                                               ; preds = %11
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40
  %21 = load i32, ptr addrspace(271) %20, align 8, !dbg !1051
  %22 = and i32 %21, 1, !dbg !1052
  %23 = icmp eq i32 %22, 0, !dbg !1053
  br i1 %23, label %25, label %24, !dbg !1049

24:                                               ; preds = %15, %19
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !1054
  br label %120, !dbg !1056

25:                                               ; preds = %19
    #dbg_value(float 1.000000e+00, !1020, !DIExpression(), !1027)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 880, !dbg !1057
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 16, !dbg !1057
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !1058
  %29 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1059
    #dbg_value(ptr %28, !1060, !DIExpression(), !1067)
    #dbg_value(ptr %29, !1065, !DIExpression(), !1067)
  %30 = icmp eq ptr %28, null, !dbg !1069
  br i1 %30, label %31, label %33, !dbg !1071

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !1072
    #dbg_value(ptr addrspace(271) %32, !1018, !DIExpression(), !1027)
    #dbg_value(ptr null, !1073, !DIExpression(), !1080)
    #dbg_value(float 1.000000e+00, !1078, !DIExpression(), !1080)
  br label %70, !dbg !1082

33:                                               ; preds = %25
  %34 = getelementptr inbounds nuw i8, ptr %28, i64 40, !dbg !1084
  %35 = load ptr addrspace(271), ptr %34, align 8, !dbg !1084
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !1086
  %37 = icmp eq ptr addrspace(271) %36, addrspacecast (ptr @EftClashSpark_Update to ptr addrspace(271)), !dbg !1087
  br i1 %37, label %38, label %45, !dbg !1088

38:                                               ; preds = %33
  %39 = getelementptr inbounds nuw i8, ptr %28, i64 56, !dbg !1089
  %40 = load ptr addrspace(271), ptr %39, align 8, !dbg !1090
    #dbg_value(ptr addrspace(271) %40, !1066, !DIExpression(), !1067)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1344, !dbg !1091
  %42 = load i32, ptr addrspace(271) %41, align 16, !dbg !1091
  %43 = and i32 %42, 1, !dbg !1093
  %44 = icmp eq i32 %43, 0, !dbg !1094
  br i1 %44, label %45, label %47, !dbg !1095

45:                                               ; preds = %33, %38
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !1072
    #dbg_value(ptr addrspace(271) %46, !1018, !DIExpression(), !1027)
    #dbg_value(ptr %28, !1073, !DIExpression(), !1080)
    #dbg_value(float 1.000000e+00, !1078, !DIExpression(), !1080)
  br label %54, !dbg !1096

47:                                               ; preds = %38
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 16, !dbg !1097
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1098
  tail call void @Vec4_Copy(ptr noundef %49, ptr noundef %29) #9, !dbg !1099
  %50 = load ptr addrspace(271), ptr addrspace(271) %26, align 16, !dbg !1100
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !1101
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !1072
    #dbg_value(ptr addrspace(271) %52, !1018, !DIExpression(), !1027)
    #dbg_value(ptr %51, !1073, !DIExpression(), !1080)
    #dbg_value(float 1.000000e+00, !1078, !DIExpression(), !1080)
  %53 = icmp eq ptr %51, null, !dbg !1102
  br i1 %53, label %70, label %54, !dbg !1103

54:                                               ; preds = %45, %47
  %55 = phi ptr addrspace(271) [ %46, %45 ], [ %52, %47 ]
  %56 = phi ptr [ %28, %45 ], [ %51, %47 ]
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 40, !dbg !1104
  %58 = load ptr addrspace(271), ptr %57, align 8, !dbg !1104
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !1106
  %60 = icmp eq ptr addrspace(271) %59, addrspacecast (ptr @EftClashSpark_Update to ptr addrspace(271)), !dbg !1107
  br i1 %60, label %61, label %70, !dbg !1108

61:                                               ; preds = %54
  %62 = getelementptr inbounds nuw i8, ptr %56, i64 56, !dbg !1109
  %63 = load ptr addrspace(271), ptr %62, align 8, !dbg !1110
    #dbg_value(ptr addrspace(271) %63, !1079, !DIExpression(), !1080)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1344, !dbg !1111
  %65 = load i32, ptr addrspace(271) %64, align 16, !dbg !1111
  %66 = and i32 %65, 1, !dbg !1113
  %67 = icmp eq i32 %66, 0, !dbg !1114
  br i1 %67, label %70, label %68, !dbg !1115

68:                                               ; preds = %61
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1352, !dbg !1116
  store float 1.000000e+00, ptr addrspace(271) %69, align 8, !dbg !1117
  br label %70, !dbg !1118

70:                                               ; preds = %31, %47, %54, %61, %68
  %71 = phi ptr addrspace(271) [ %52, %47 ], [ %55, %54 ], [ %55, %61 ], [ %55, %68 ], [ %32, %31 ]
    #dbg_value(ptr addrspace(271) %4, !1019, !DIExpression(DW_OP_plus_uconst, 480, DW_OP_stack_value), !1027)
    #dbg_value(float 1.000000e+00, !1021, !DIExpression(), !1027)
  %72 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !1119
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 4, !dbg !1120
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 8, !dbg !1121
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !1122
    #dbg_value(float %75, !1022, !DIExpression(), !1027)
    #dbg_value(float 1.300000e+01, !1024, !DIExpression(), !1027)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 16, !dbg !1123
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !1124
    #dbg_value(float %77, !1023, !DIExpression(), !1027)
    #dbg_value(float %75, !1025, !DIExpression(), !1027)
  %78 = load i32, ptr addrspace(271) %73, align 4, !dbg !1125
  %79 = load i32, ptr addrspace(271) %71, align 16, !dbg !1127
  %80 = icmp eq i32 %78, %79, !dbg !1128
  %81 = select i1 %80, float %77, float %75, !dbg !1129
  %82 = select i1 %80, float %75, float %77, !dbg !1129
    #dbg_value(float %82, !1022, !DIExpression(), !1027)
    #dbg_value(float %81, !1023, !DIExpression(), !1027)
  %83 = tail call float @BtlCharApi_GetClashBias() #9, !dbg !1130
  %84 = fadd float %83, 1.000000e+00, !dbg !1131
  %85 = fmul float %84, 5.000000e-01, !dbg !1132
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !1133
  %87 = fcmp olt float %85, 0.000000e+00, !dbg !1134
  %88 = select i1 %87, float 0.000000e+00, float %85, !dbg !1136
  %89 = fcmp ogt float %88, 1.000000e+00, !dbg !1137
  %90 = select i1 %89, float 1.000000e+00, float %88, !dbg !1139
  store float %90, ptr addrspace(271) %86, align 16, !dbg !1027
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 496, !dbg !1140
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !1141
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !1142
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !1143
  tail call void @Vec3_Lerp(ptr noundef %29, ptr noundef %92, ptr noundef %94, float noundef %90) #9, !dbg !1144
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !1145
  store float 1.000000e+00, ptr addrspace(271) %95, align 4, !dbg !1146
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !1147
  %97 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !1147
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 36, !dbg !1148
  %99 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !1148
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 48, !dbg !1149
  %101 = load float, ptr addrspace(271) %100, align 4, !dbg !1150
    #dbg_value(float %101, !1021, !DIExpression(), !1027)
  %102 = fmul float %82, %101, !dbg !1151
  %103 = fmul float %102, 1.300000e+01, !dbg !1152
    #dbg_value(float %103, !1021, !DIExpression(), !1027)
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %94, ptr noundef %29) #9, !dbg !1153
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #9, !dbg !1154
  call void @Vec3_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %103) #9, !dbg !1155
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !1156
  %105 = load ptr addrspace(271), ptr addrspace(271) %104, align 16, !dbg !1156
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 16, !dbg !1157
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !1158
  call void @Vec3_Add(ptr noundef %107, ptr noundef %29, ptr noundef nonnull %2) #9, !dbg !1159
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 580, !dbg !1160
  %109 = load ptr addrspace(271), ptr addrspace(271) %108, align 4, !dbg !1160
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 36, !dbg !1161
  %111 = load ptr addrspace(271), ptr addrspace(271) %110, align 4, !dbg !1161
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 48, !dbg !1162
  %113 = load float, ptr addrspace(271) %112, align 4, !dbg !1163
    #dbg_value(float %113, !1021, !DIExpression(), !1027)
  %114 = fmul float %81, %113, !dbg !1164
  %115 = fmul float %114, 1.300000e+01, !dbg !1165
    #dbg_value(float %115, !1021, !DIExpression(), !1027)
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %92, ptr noundef %29) #9, !dbg !1166
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #9, !dbg !1167
  call void @Vec3_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %115) #9, !dbg !1168
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 576, !dbg !1169
  %117 = load ptr addrspace(271), ptr addrspace(271) %116, align 16, !dbg !1169
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 16, !dbg !1170
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !1171
  call void @Vec3_Add(ptr noundef %119, ptr noundef %29, ptr noundef nonnull %2) #9, !dbg !1172
  br label %120, !dbg !1173

120:                                              ; preds = %70, %24
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1173
  ret void, !dbg !1174
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStruggle_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1175 {
    #dbg_value(ptr %0, !1177, !DIExpression(), !1178)
  tail call void @BtlTask_SetDead(ptr noundef %0) #9, !dbg !1179
  ret void, !dbg !1180
}

; Function Attrs: noimplicitfloat
declare !dbg !1181 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftStruggle_Draw() local_unnamed_addr #6 !dbg !1182 {
  ret void, !dbg !1183
}

; Function Attrs: noimplicitfloat
declare !dbg !1184 dso_local i32 @BtlCharApi_IsInClashA(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftClashSpark_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1061 {
    #dbg_value(ptr %0, !1060, !DIExpression(), !1185)
    #dbg_value(ptr %1, !1065, !DIExpression(), !1185)
  %3 = icmp eq ptr %0, null, !dbg !1186
  br i1 %3, label %19, label %4, !dbg !1187

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1188
  %6 = load ptr addrspace(271), ptr %5, align 8, !dbg !1188
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1189
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftClashSpark_Update to ptr addrspace(271)), !dbg !1190
  br i1 %8, label %9, label %19, !dbg !1191

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1192
  %11 = load ptr addrspace(271), ptr %10, align 8, !dbg !1193
    #dbg_value(ptr addrspace(271) %11, !1066, !DIExpression(), !1185)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1344, !dbg !1194
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !1194
  %14 = and i32 %13, 1, !dbg !1195
  %15 = icmp eq i32 %14, 0, !dbg !1196
  br i1 %15, label %19, label %16, !dbg !1197

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !1198
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1199
  tail call void @Vec4_Copy(ptr noundef %18, ptr noundef %1) #9, !dbg !1200
  br label %19, !dbg !1201

19:                                               ; preds = %9, %4, %2, %16
  %20 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !1185
  ret i32 %20, !dbg !1202
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftClashSpark_SetScale(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #5 !dbg !1074 {
    #dbg_value(ptr %0, !1073, !DIExpression(), !1203)
    #dbg_value(float %1, !1078, !DIExpression(), !1203)
  %3 = icmp eq ptr %0, null, !dbg !1204
  br i1 %3, label %18, label %4, !dbg !1205

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1206
  %6 = load ptr addrspace(271), ptr %5, align 8, !dbg !1206
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1207
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftClashSpark_Update to ptr addrspace(271)), !dbg !1208
  br i1 %8, label %9, label %18, !dbg !1209

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1210
  %11 = load ptr addrspace(271), ptr %10, align 8, !dbg !1211
    #dbg_value(ptr addrspace(271) %11, !1079, !DIExpression(), !1203)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1344, !dbg !1212
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !1212
  %14 = and i32 %13, 1, !dbg !1213
  %15 = icmp eq i32 %14, 0, !dbg !1214
  br i1 %15, label %18, label %16, !dbg !1215

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1352, !dbg !1216
  store float %1, ptr addrspace(271) %17, align 8, !dbg !1217
  br label %18, !dbg !1218

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !1203
  ret i32 %19, !dbg !1219
}

; Function Attrs: noimplicitfloat
declare !dbg !1220 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1223 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1226 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftClashSpark_SpawnParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1227 {
    #dbg_value(i32 %0, !1232, !DIExpression(), !1246)
    #dbg_value(ptr %1, !1233, !DIExpression(), !1246)
    #dbg_value(ptr %2, !1234, !DIExpression(), !1246)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1247
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !1248
    #dbg_value(ptr addrspace(271) %5, !1235, !DIExpression(), !1246)
    #dbg_value(i32 0, !1236, !DIExpression(), !1246)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36
  %8 = addrspacecast ptr addrspace(271) %7 to ptr
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1344
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1348
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 752
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
  %15 = addrspacecast ptr addrspace(271) %5 to ptr
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1352
  br label %17, !dbg !1249

17:                                               ; preds = %3, %51
  %18 = phi i64 [ 0, %3 ], [ %52, %51 ]
    #dbg_value(i64 %18, !1236, !DIExpression(), !1246)
  %19 = load ptr addrspace(271), ptr %2, align 4, !dbg !1250
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1251
  %21 = trunc nuw nsw i64 %18 to i32, !dbg !1252
  %22 = shl nuw nsw i32 1, %21, !dbg !1252
  %23 = and i32 %20, %22, !dbg !1253
  %24 = icmp eq i32 %23, 0, !dbg !1254
  br i1 %24, label %51, label %25, !dbg !1255

25:                                               ; preds = %17
  %26 = getelementptr inbounds nuw %struct.EftRPart, ptr %6, i64 %18, !dbg !1256
  %27 = load ptr addrspace(271), ptr %26, align 4, !dbg !1257
    #dbg_value(ptr addrspace(271) %27, !1238, !DIExpression(), !1258)
    #dbg_value(i32 0, !1237, !DIExpression(), !1246)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !1259
  %30 = icmp eq i8 %29, 0, !dbg !1260
  br i1 %30, label %51, label %31, !dbg !1261

31:                                               ; preds = %25, %46
  %32 = phi i32 [ %47, %46 ], [ 0, %25 ]
    #dbg_value(i32 %32, !1237, !DIExpression(), !1246)
  %33 = load i32, ptr addrspace(271) %9, align 16, !dbg !1262
  %34 = and i32 %33, 2, !dbg !1263
  %35 = and i32 %33, 8, !dbg !1264
  %36 = load i8, ptr addrspace(271) %10, align 4, !dbg !1265
  %37 = zext i8 %36 to i32, !dbg !1266
  %38 = tail call i32 @EftEmit_GetFlagsFromMask(ptr noundef nonnull %2, ptr noundef %8, i32 noundef %0, i32 noundef %21, i32 noundef %32, i32 noundef %34, i32 noundef %35, i32 noundef %37) #9, !dbg !1267
    #dbg_value(i32 %38, !1243, !DIExpression(), !1268)
  %39 = load i32, ptr addrspace(271) %9, align 16, !dbg !1269
  %40 = and i32 %39, 16, !dbg !1271
  %41 = icmp eq i32 %40, 0, !dbg !1272
  %42 = select i1 %41, i32 %38, i32 2, !dbg !1273
    #dbg_value(i32 %42, !1243, !DIExpression(), !1268)
  %43 = icmp eq i32 %42, 0, !dbg !1274
  br i1 %43, label %46, label %44, !dbg !1276

44:                                               ; preds = %31
  %45 = load float, ptr addrspace(271) %16, align 8, !dbg !1277
  tail call void @EftEmit_Spawn(ptr noundef nonnull %2, ptr noundef %8, ptr noundef %12, ptr noundef %14, ptr noundef %15, i32 noundef %0, i32 noundef 0, i32 noundef 2, i32 noundef %21, i32 noundef %32, i32 noundef %42, float noundef %45) #9, !dbg !1279
  br label %46, !dbg !1280

46:                                               ; preds = %44, %31
  %47 = add nuw nsw i32 %32, 1, !dbg !1281
    #dbg_value(i32 %47, !1237, !DIExpression(), !1246)
  %48 = load i8, ptr addrspace(271) %28, align 1, !dbg !1259
  %49 = zext i8 %48 to i32, !dbg !1282
  %50 = icmp samesign ult i32 %47, %49, !dbg !1283
  br i1 %50, label %31, label %51, !dbg !1284, !llvm.loop !1285

51:                                               ; preds = %46, %25, %17
  %52 = add nuw nsw i64 %18, 1, !dbg !1288
    #dbg_value(i64 %52, !1236, !DIExpression(), !1246)
  %53 = icmp eq i64 %52, 19, !dbg !1289
  br i1 %53, label %54, label %17, !dbg !1290, !llvm.loop !1291

54:                                               ; preds = %51
  ret void, !dbg !1294
}

; Function Attrs: noimplicitfloat
declare !dbg !1295 dso_local i32 @EftEmit_GetFlagsFromMask(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1299 dso_local void @EftEmit_Spawn(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftClashSpark_GetSet(i32 noundef %0) local_unnamed_addr #7 !dbg !1303 {
    #dbg_value(i32 %0, !1307, !DIExpression(), !1308)
  %2 = load ptr addrspace(271), ptr @gEftClashSparkSet, align 4, !dbg !1309
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1310
  ret ptr %3, !dbg !1311
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 256) i32 @EftClashSpark_GetNodeMask(i32 noundef %0) local_unnamed_addr #6 !dbg !1312 {
    #dbg_assign(i1 poison, !1315, !DIExpression(), !1319, ptr poison, !DIExpression(), !1320)
    #dbg_value(i32 %0, !1314, !DIExpression(), !1320)
    #dbg_assign(i8 1, !1315, !DIExpression(), !1321, ptr poison, !DIExpression(), !1320)
  ret i32 1, !dbg !1322
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftClashSpark_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1323 {
    #dbg_value(ptr %0, !1328, !DIExpression(), !1332)
    #dbg_value(ptr %1, !1329, !DIExpression(), !1332)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1333
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !1334
    #dbg_value(ptr addrspace(271) %4, !1330, !DIExpression(), !1332)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1335
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 1376) #9, !dbg !1336
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1344, !dbg !1337
  %8 = load i32, ptr addrspace(271) %7, align 16, !dbg !1338
  %9 = or i32 %8, 1, !dbg !1339
  store i32 %9, ptr addrspace(271) %7, align 16, !dbg !1340
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1341
  %11 = load i32, ptr %10, align 16, !dbg !1342
  %12 = trunc i32 %11 to i8, !dbg !1343
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1349, !dbg !1344
  store i8 %12, ptr addrspace(271) %13, align 1, !dbg !1345
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1346
  %15 = load i32, ptr %14, align 8, !dbg !1347
  %16 = trunc i32 %15 to i8, !dbg !1348
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1350, !dbg !1349
  store i8 %16, ptr addrspace(271) %17, align 2, !dbg !1350
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !1351
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1352
  tail call void @Vec4_Copy(ptr noundef %19, ptr noundef %1) #9, !dbg !1353
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1354
  tail call void @Vec4_Copy(ptr noundef %5, ptr noundef nonnull %20) #9, !dbg !1355
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !1356
  store float 1.000000e+00, ptr addrspace(271) %21, align 4, !dbg !1357
  tail call void @Vec3_Normalize(ptr noundef %5, ptr noundef %5) #9, !dbg !1358
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1359
  %23 = load float, ptr %22, align 4, !dbg !1360
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1352, !dbg !1361
  store float %23, ptr addrspace(271) %24, align 8, !dbg !1362
    #dbg_value(i8 poison, !1307, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1363)
  %25 = load ptr addrspace(271), ptr @gEftClashSparkSet, align 4, !dbg !1365
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1366
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !1367
  store ptr addrspace(271) %25, ptr addrspace(271) %27, align 16, !dbg !1368
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !1369
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1370
  tail call void @EftEmit_InitState(ptr noundef %26, ptr noundef %29) #9, !dbg !1371
  %30 = load ptr addrspace(271), ptr addrspace(271) %27, align 16, !dbg !1372
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1373
  %32 = tail call i32 @EftEmit_GetEndFrames(ptr noundef %31) #9, !dbg !1374
  %33 = sitofp i32 %32 to float, !dbg !1375
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1364, !dbg !1376
  store float %33, ptr addrspace(271) %34, align 4, !dbg !1377
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1348, !dbg !1378
  store i8 1, ptr addrspace(271) %35, align 4, !dbg !1379
    #dbg_value(i32 0, !1331, !DIExpression(), !1332)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 752
  %37 = addrspacecast ptr addrspace(271) %36 to ptr
  tail call void @EftEmit_SetNode(ptr noundef %37, i32 noundef 0, i32 noundef -1, ptr noundef %19) #9, !dbg !1380
  %38 = load i8, ptr addrspace(271) %35, align 4, !dbg !1385
    #dbg_value(i32 1, !1331, !DIExpression(), !1332)
  %39 = zext i8 %38 to i32, !dbg !1386
  %40 = and i32 %39, 2, !dbg !1387
  %41 = icmp eq i32 %40, 0, !dbg !1387
  br i1 %41, label %45, label %42, !dbg !1388

42:                                               ; preds = %2
  tail call void @EftEmit_SetNode(ptr noundef %37, i32 noundef 1, i32 noundef -1, ptr noundef %19) #9, !dbg !1380
  %43 = load i8, ptr addrspace(271) %35, align 4, !dbg !1385
  %44 = zext i8 %43 to i32, !dbg !1386
  br label %45, !dbg !1389

45:                                               ; preds = %42, %2
  %46 = phi i32 [ %44, %42 ], [ %39, %2 ], !dbg !1386
    #dbg_value(i32 2, !1331, !DIExpression(), !1332)
  %47 = and i32 %46, 4, !dbg !1390
  %48 = icmp eq i32 %47, 0, !dbg !1390
  br i1 %48, label %52, label %49, !dbg !1391

49:                                               ; preds = %45
  tail call void @EftEmit_SetNode(ptr noundef %37, i32 noundef 2, i32 noundef -1, ptr noundef %19) #9, !dbg !1380
  %50 = load i8, ptr addrspace(271) %35, align 4, !dbg !1385
  %51 = zext i8 %50 to i32, !dbg !1386
  br label %52, !dbg !1389

52:                                               ; preds = %49, %45
  %53 = phi i32 [ %51, %49 ], [ %46, %45 ], !dbg !1386
    #dbg_value(i32 3, !1331, !DIExpression(), !1332)
  %54 = and i32 %53, 8, !dbg !1392
  %55 = icmp eq i32 %54, 0, !dbg !1392
  br i1 %55, label %59, label %56, !dbg !1393

56:                                               ; preds = %52
  tail call void @EftEmit_SetNode(ptr noundef %37, i32 noundef 3, i32 noundef -1, ptr noundef %19) #9, !dbg !1380
  %57 = load i8, ptr addrspace(271) %35, align 4, !dbg !1385
  %58 = zext i8 %57 to i32, !dbg !1386
  br label %59, !dbg !1389

59:                                               ; preds = %56, %52
  %60 = phi i32 [ %58, %56 ], [ %53, %52 ], !dbg !1386
    #dbg_value(i32 4, !1331, !DIExpression(), !1332)
  %61 = and i32 %60, 16, !dbg !1394
  %62 = icmp eq i32 %61, 0, !dbg !1394
  br i1 %62, label %66, label %63, !dbg !1395

63:                                               ; preds = %59
  tail call void @EftEmit_SetNode(ptr noundef %37, i32 noundef 4, i32 noundef -1, ptr noundef %19) #9, !dbg !1380
  %64 = load i8, ptr addrspace(271) %35, align 4, !dbg !1385
  %65 = zext i8 %64 to i32, !dbg !1386
  br label %66, !dbg !1389

66:                                               ; preds = %63, %59
  %67 = phi i32 [ %65, %63 ], [ %60, %59 ], !dbg !1386
    #dbg_value(i32 5, !1331, !DIExpression(), !1332)
  %68 = and i32 %67, 32, !dbg !1396
  %69 = icmp eq i32 %68, 0, !dbg !1396
  br i1 %69, label %71, label %70, !dbg !1397

70:                                               ; preds = %66
  tail call void @EftEmit_SetNode(ptr noundef %37, i32 noundef 5, i32 noundef -1, ptr noundef %19) #9, !dbg !1380
  br label %71, !dbg !1389

71:                                               ; preds = %70, %66
    #dbg_value(i32 6, !1331, !DIExpression(), !1332)
  ret void, !dbg !1398
}

; Function Attrs: noimplicitfloat
declare !dbg !1399 dso_local void @EftEmit_InitState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1402 dso_local i32 @EftEmit_GetEndFrames(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1405 dso_local void @EftEmit_SetNode(ptr noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftClashSpark_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1408 {
    #dbg_value(ptr %0, !1410, !DIExpression(), !1412)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1413
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !1414
    #dbg_value(ptr addrspace(271) %3, !1411, !DIExpression(), !1412)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1415
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !1415
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1416
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !1417
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1418
  tail call void @EftEmit_TermState(ptr noundef %6, ptr noundef %8) #9, !dbg !1419
  ret void, !dbg !1420
}

; Function Attrs: noimplicitfloat
declare !dbg !1421 dso_local void @EftEmit_TermState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftClashSpark_Update(ptr noundef %0) #0 !dbg !1422 {
    #dbg_value(ptr %0, !1424, !DIExpression(), !1427)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1428
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !1429
    #dbg_value(ptr addrspace(271) %3, !1425, !DIExpression(), !1427)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1350, !dbg !1430
  %5 = load i8, ptr addrspace(271) %4, align 2, !dbg !1430
  %6 = zext i8 %5 to i32, !dbg !1432
  %7 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %6, i32 noundef 2) #9, !dbg !1433
  %8 = icmp eq i32 %7, 0, !dbg !1434
  br i1 %8, label %9, label %46, !dbg !1435

9:                                                ; preds = %1
  %10 = load i8, ptr addrspace(271) %4, align 2, !dbg !1436
  %11 = zext i8 %10 to i32, !dbg !1438
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 752, !dbg !1439
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1440
  tail call void @EftEmit_RefreshFixedNodes(i32 noundef %11, ptr noundef %13) #9, !dbg !1441
  %14 = load i8, ptr addrspace(271) %4, align 2, !dbg !1442
  %15 = zext i8 %14 to i32, !dbg !1443
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1444
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 16, !dbg !1444
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1445
  tail call void @EftClashSpark_SpawnParts(i32 noundef %15, ptr noundef nonnull %0, ptr noundef %18) #11, !dbg !1446
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !1447
  %20 = load i32, ptr addrspace(271) %19, align 16, !dbg !1447
  %21 = and i32 %20, 2, !dbg !1449
  %22 = icmp eq i32 %21, 0, !dbg !1450
  br i1 %22, label %23, label %26, !dbg !1451

23:                                               ; preds = %9
  %24 = and i32 %20, 4, !dbg !1452
  %25 = icmp eq i32 %24, 0, !dbg !1454
  br i1 %25, label %46, label %32, !dbg !1455

26:                                               ; preds = %9
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !1456
  %28 = load float, ptr addrspace(271) %27, align 16, !dbg !1458
  %29 = fadd float %28, 1.000000e+00, !dbg !1459
  store float %29, ptr addrspace(271) %27, align 16, !dbg !1460
  %30 = and i32 %20, 4, !dbg !1452
  %31 = icmp eq i32 %30, 0, !dbg !1461
  br i1 %31, label %33, label %32, !dbg !1462

32:                                               ; preds = %26, %23
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !1463
    #dbg_value(i32 1, !1426, !DIExpression(), !1427)
  br label %46, !dbg !1465

33:                                               ; preds = %26
  %34 = and i32 %20, 8, !dbg !1466
  %35 = icmp eq i32 %34, 0, !dbg !1470
  br i1 %35, label %38, label %36, !dbg !1471

36:                                               ; preds = %33
  %37 = or disjoint i32 %20, 4, !dbg !1472
  store i32 %37, ptr addrspace(271) %19, align 16, !dbg !1474
  br label %46, !dbg !1475

38:                                               ; preds = %33
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !1476
  %40 = load float, ptr addrspace(271) %39, align 16, !dbg !1476
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1364, !dbg !1478
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !1478
  %43 = fcmp ult float %40, %42, !dbg !1479
  br i1 %43, label %46, label %44, !dbg !1480

44:                                               ; preds = %38
  %45 = or disjoint i32 %20, 4, !dbg !1481
  store i32 %45, ptr addrspace(271) %19, align 16, !dbg !1483
  br label %46, !dbg !1484

46:                                               ; preds = %23, %1, %36, %44, %38, %32
  ret void, !dbg !1485
}

; Function Attrs: noimplicitfloat
declare !dbg !1486 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1489 dso_local void @EftEmit_RefreshFixedNodes(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftClashSpark_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1492 {
    #dbg_value(ptr %0, !1494, !DIExpression(), !1496)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1497
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !1498
    #dbg_value(ptr addrspace(271) %3, !1495, !DIExpression(), !1496)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1350, !dbg !1499
  %5 = load i8, ptr addrspace(271) %4, align 2, !dbg !1499
  %6 = zext i8 %5 to i32, !dbg !1501
  %7 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %6, i32 noundef 2) #9, !dbg !1502
  %8 = icmp eq i32 %7, 0, !dbg !1503
  br i1 %8, label %9, label %26, !dbg !1504

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !1505
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !1505
  %12 = and i32 %11, 32, !dbg !1508
  %13 = icmp eq i32 %12, 0, !dbg !1509
  br i1 %13, label %23, label %14, !dbg !1510

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1511
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 16, !dbg !1511
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1513
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !1514
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1515
  %20 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %17, ptr noundef %19) #9, !dbg !1516
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1348, !dbg !1517
  store i8 0, ptr addrspace(271) %21, align 4, !dbg !1518
  %22 = load i32, ptr addrspace(271) %10, align 16, !dbg !1519
  br label %23, !dbg !1520

23:                                               ; preds = %14, %9
  %24 = phi i32 [ %22, %14 ], [ %11, %9 ], !dbg !1519
  %25 = or i32 %24, 32, !dbg !1521
  store i32 %25, ptr addrspace(271) %10, align 16, !dbg !1522
  br label %26, !dbg !1523

26:                                               ; preds = %23, %1
  ret void, !dbg !1524
}

; Function Attrs: noimplicitfloat
declare !dbg !1525 dso_local i32 @EftEmit_UpdateAlive(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftClashSpark_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1528 {
    #dbg_value(ptr %0, !1530, !DIExpression(), !1532)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1533
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !1534
    #dbg_value(ptr addrspace(271) %3, !1531, !DIExpression(), !1532)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !1535
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !1535
  %6 = and i32 %5, 16, !dbg !1537
  %7 = icmp eq i32 %6, 0, !dbg !1538
  br i1 %7, label %8, label %15, !dbg !1539

8:                                                ; preds = %1
  %9 = or disjoint i32 %5, 16, !dbg !1540
  store i32 %9, ptr addrspace(271) %4, align 16, !dbg !1542
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1543
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 16, !dbg !1543
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1544
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !1545
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1546
  tail call void @EftEmit_KillAll(ptr noundef %12, ptr noundef %14) #9, !dbg !1547
  br label %15, !dbg !1548

15:                                               ; preds = %8, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !1549
  ret void, !dbg !1550
}

; Function Attrs: noimplicitfloat
declare !dbg !1551 dso_local void @EftEmit_KillAll(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftClashSpark_Draw() local_unnamed_addr #6 !dbg !1552 {
  ret void, !dbg !1553
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftClashSparkMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !1554 {
    #dbg_assign(i1 poison, !1561, !DIExpression(), !1564, ptr poison, !DIExpression(), !1565)
    #dbg_value(ptr %0, !1556, !DIExpression(), !1566)
    #dbg_value(i64 800, !1558, !DIExpression(), !1567)
  %2 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !1568
    #dbg_value(i32 %2, !1560, !DIExpression(), !1567)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 800) #9, !dbg !1569
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1570
  store ptr addrspace(271) %4, ptr @gEftClashSparkSet, align 4, !dbg !1571
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 800) #9, !dbg !1572
  %6 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 3, i32 noundef 1376) #9, !dbg !1573
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1574
  store ptr addrspace(271) %7, ptr @gEftClashSparkList, align 4, !dbg !1575
    #dbg_assign(i1 poison, !1561, !DIExpression(), !1576, ptr poison, !DIExpression(), !1565)
    #dbg_value(i32 0, !1557, !DIExpression(), !1566)
    #dbg_value(i32 poison, !1557, !DIExpression(), !1566)
  %8 = load ptr addrspace(271), ptr @gEftClashSparkSet, align 4, !dbg !1577
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1580
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %9, i32 noundef 0, ptr noundef null, i32 noundef 1, i32 noundef 616) #9, !dbg !1581
    #dbg_value(i32 poison, !1557, !DIExpression(), !1566)
  ret void, !dbg !1582
}

; Function Attrs: noimplicitfloat
declare !dbg !1583 dso_local void @EftEmit_LoadSet(ptr noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftClashSparkMgr_Term() local_unnamed_addr #0 !dbg !1587 {
  %1 = load ptr addrspace(271), ptr @gEftClashSparkSet, align 4, !dbg !1592
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1592
  tail call void @EftEmit_FreeSet(ptr noundef %2) #9, !dbg !1593
  %3 = load ptr addrspace(271), ptr @gEftClashSparkSet, align 4, !dbg !1594
    #dbg_value(ptr addrspace(271) %3, !1589, !DIExpression(), !1595)
  %4 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !1596
    #dbg_value(i32 %4, !1591, !DIExpression(), !1595)
  %5 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1597
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #9, !dbg !1598
  store ptr addrspace(271) null, ptr @gEftClashSparkSet, align 4, !dbg !1599
  ret void, !dbg !1600
}

; Function Attrs: noimplicitfloat
declare !dbg !1601 dso_local void @EftEmit_FreeSet(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftClashSparkMgr_Update() local_unnamed_addr #0 !dbg !1604 {
  %1 = load ptr addrspace(271), ptr @gEftClashSparkSet, align 4, !dbg !1608
    #dbg_value(ptr addrspace(271) %1, !1606, !DIExpression(), !1609)
    #dbg_value(i32 0, !1607, !DIExpression(), !1609)
    #dbg_value(i32 poison, !1607, !DIExpression(), !1609)
  %2 = addrspacecast ptr addrspace(271) %1 to ptr
  tail call void @EftEmit_BeginFrame(ptr noundef %2) #9, !dbg !1610
    #dbg_value(i32 poison, !1607, !DIExpression(), !1609)
  ret void, !dbg !1613
}

; Function Attrs: noimplicitfloat
declare !dbg !1614 dso_local void @EftEmit_BeginFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftClashSparkMgr_Reset() local_unnamed_addr #6 !dbg !1615 {
  ret void, !dbg !1616
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharge_SpawnParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1617 {
  %4 = alloca %union.EftRVec, align 16, !DIAssignID !1650
    #dbg_assign(i1 poison, !1622, !DIExpression(), !1650, ptr %4, !DIExpression(), !1651)
    #dbg_value(i32 %0, !1619, !DIExpression(), !1651)
    #dbg_value(ptr %1, !1620, !DIExpression(), !1651)
    #dbg_value(ptr %2, !1621, !DIExpression(), !1651)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1652
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1653
  %6 = load ptr addrspace(271), ptr %5, align 8, !dbg !1654
    #dbg_value(ptr addrspace(271) %6, !1623, !DIExpression(), !1651)
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !1655
    #dbg_value(i32 0, !1640, !DIExpression(), !1651)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24
  %9 = addrspacecast ptr addrspace(271) %8 to ptr
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1344
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1352
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 752
  %13 = addrspacecast ptr addrspace(271) %12 to ptr
  %14 = addrspacecast ptr addrspace(271) %6 to ptr
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1348
  br label %16, !dbg !1656

16:                                               ; preds = %3, %44
  %17 = phi i64 [ 0, %3 ], [ %45, %44 ]
    #dbg_value(i64 %17, !1640, !DIExpression(), !1651)
  %18 = load ptr addrspace(271), ptr %2, align 4, !dbg !1657
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1658
  %20 = trunc nuw nsw i64 %17 to i32, !dbg !1659
  %21 = shl nuw nsw i32 1, %20, !dbg !1659
  %22 = and i32 %19, %21, !dbg !1660
  %23 = icmp eq i32 %22, 0, !dbg !1661
  br i1 %23, label %44, label %24, !dbg !1662

24:                                               ; preds = %16
  %25 = getelementptr inbounds nuw %struct.EftRPart, ptr %7, i64 %17, !dbg !1663
  %26 = load ptr addrspace(271), ptr %25, align 4, !dbg !1664
    #dbg_value(ptr addrspace(271) %26, !1642, !DIExpression(), !1665)
    #dbg_value(i32 0, !1641, !DIExpression(), !1651)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 1
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !1666
  %29 = icmp eq i8 %28, 0, !dbg !1667
  br i1 %29, label %44, label %30, !dbg !1668

30:                                               ; preds = %24, %39
  %31 = phi i32 [ %40, %39 ], [ 0, %24 ]
    #dbg_value(i32 %31, !1641, !DIExpression(), !1651)
  %32 = load i32, ptr addrspace(271) %10, align 16, !dbg !1669
  %33 = and i32 %32, 2, !dbg !1670
  %34 = load i32, ptr addrspace(271) %11, align 8, !dbg !1671
  %35 = call i32 @EftEmit_GetFlagsFromMask(ptr noundef nonnull %2, ptr noundef %9, i32 noundef %0, i32 noundef %20, i32 noundef %31, i32 noundef %33, i32 noundef 0, i32 noundef %34) #9, !dbg !1672
    #dbg_value(i32 %35, !1647, !DIExpression(), !1673)
  %36 = icmp eq i32 %35, 0, !dbg !1674
  br i1 %36, label %39, label %37, !dbg !1676

37:                                               ; preds = %30
  %38 = load float, ptr addrspace(271) %15, align 4, !dbg !1677
  call void @EftEmit_Spawn(ptr noundef nonnull %2, ptr noundef %9, ptr noundef %13, ptr noundef %14, ptr noundef nonnull %4, i32 noundef %0, i32 noundef 0, i32 noundef 3, i32 noundef %20, i32 noundef %31, i32 noundef %35, float noundef %38) #9, !dbg !1679
  br label %39, !dbg !1680

39:                                               ; preds = %37, %30
  %40 = add nuw nsw i32 %31, 1, !dbg !1681
    #dbg_value(i32 %40, !1641, !DIExpression(), !1651)
  %41 = load i8, ptr addrspace(271) %27, align 1, !dbg !1666
  %42 = zext i8 %41 to i32, !dbg !1682
  %43 = icmp samesign ult i32 %40, %42, !dbg !1683
  br i1 %43, label %30, label %44, !dbg !1684, !llvm.loop !1685

44:                                               ; preds = %39, %24, %16
  %45 = add nuw nsw i64 %17, 1, !dbg !1688
    #dbg_value(i64 %45, !1640, !DIExpression(), !1651)
  %46 = icmp eq i64 %45, 19, !dbg !1689
  br i1 %46, label %47, label %16, !dbg !1690, !llvm.loop !1691

47:                                               ; preds = %44
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1694
  ret void, !dbg !1695
}

; Function Attrs: noimplicitfloat
declare !dbg !1696 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharge_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1699 {
    #dbg_value(ptr %0, !1703, !DIExpression(), !1720)
    #dbg_value(ptr %1, !1704, !DIExpression(), !1720)
  %3 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #9, !dbg !1721
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !1722
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !1723
    #dbg_value(ptr addrspace(271) %5, !1705, !DIExpression(), !1720)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1724
  %7 = load ptr addrspace(271), ptr %6, align 8, !dbg !1725
    #dbg_value(ptr addrspace(271) %7, !1717, !DIExpression(), !1720)
  %8 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1726
    #dbg_value(ptr addrspace(271) %8, !1718, !DIExpression(), !1720)
  %9 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1727
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 1376) #9, !dbg !1728
  %11 = load i32, ptr %1, align 4, !dbg !1729
    #dbg_value(i32 %11, !1719, !DIExpression(), !1720)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1344, !dbg !1730
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !1731
  %14 = or i32 %13, 1, !dbg !1732
  store i32 %14, ptr addrspace(271) %12, align 16, !dbg !1733
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1734
  store i32 %11, ptr addrspace(271) %15, align 16, !dbg !1735
  %16 = tail call float @BtlCharApi_GetHeight(i32 noundef %11) #9, !dbg !1736
  %17 = fdiv float %16, 0x4033599980000000, !dbg !1737
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1348, !dbg !1738
  %19 = fcmp olt float %17, 5.000000e-01, !dbg !1739
  %20 = select i1 %19, float 5.000000e-01, float %17, !dbg !1741
  store float %20, ptr addrspace(271) %18, align 4, !dbg !1720
  %21 = load i32, ptr addrspace(271) %15, align 16, !dbg !1742
  tail call void @BtlCharApi_GetNodePos(i32 noundef %21, i32 noundef 3, ptr noundef %9) #9, !dbg !1743
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !1744
  store ptr addrspace(271) %8, ptr addrspace(271) %22, align 4, !dbg !1745
  %23 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1746
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24, !dbg !1747
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1748
  tail call void @EftEmit_InitState(ptr noundef %23, ptr noundef %25) #9, !dbg !1749
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1352, !dbg !1750
  %27 = load i32, ptr addrspace(271) %26, align 8, !dbg !1751
  %28 = or i32 %27, 1, !dbg !1752
  store i32 %28, ptr addrspace(271) %26, align 8, !dbg !1753
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 752, !dbg !1754
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1755
  tail call void @EftEmit_SetNode(ptr noundef %30, i32 noundef 0, i32 noundef 3, ptr noundef null) #9, !dbg !1756
  %31 = load i32, ptr addrspace(271) %12, align 16, !dbg !1757
  %32 = or i32 %31, 32, !dbg !1758
  store i32 %32, ptr addrspace(271) %12, align 16, !dbg !1759
  %33 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1760
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1761
  %35 = tail call i32 @EftEmit_GetEndFrames(ptr noundef %34) #9, !dbg !1762
  %36 = sitofp i32 %35 to float, !dbg !1763
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1360, !dbg !1764
  store float %36, ptr addrspace(271) %37, align 16, !dbg !1765
  %38 = load i32, ptr %1, align 4, !dbg !1766
  %39 = icmp eq i32 %38, 0, !dbg !1767
  br i1 %39, label %46, label %40, !dbg !1768

40:                                               ; preds = %2
  %41 = add i32 %38, -2, !dbg !1769
  %42 = icmp ult i32 %41, 14, !dbg !1770
  br i1 %42, label %43, label %46, !dbg !1771

43:                                               ; preds = %40
  %44 = shl nuw nsw i32 %38, 20, !dbg !1772
  %45 = add nsw i32 %44, -1048576, !dbg !1772
  br label %46, !dbg !1773

46:                                               ; preds = %43, %40, %2
  %47 = phi i32 [ 2048, %2 ], [ %45, %43 ], [ 4096, %40 ], !dbg !1774
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %47) #9, !dbg !1775
  ret void, !dbg !1776
}

; Function Attrs: noimplicitfloat
declare !dbg !1777 dso_local ptr @BtlTask_GetParent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1780 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1781 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1784 dso_local void @BtlTask_SetOwnerTag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharge_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1787 {
    #dbg_value(ptr %0, !1789, !DIExpression(), !1792)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1793
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !1794
    #dbg_value(ptr addrspace(271) %3, !1790, !DIExpression(), !1792)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1795
    #dbg_value(ptr addrspace(271) %4, !1791, !DIExpression(), !1792)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1796
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1796
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1797
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !1798
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1799
  tail call void @EftEmit_TermState(ptr noundef %7, ptr noundef %9) #9, !dbg !1800
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !1801
  store i32 0, ptr addrspace(271) %10, align 16, !dbg !1802
  %11 = load i32, ptr addrspace(271) %4, align 16, !dbg !1803
  tail call void @EftCharSlot_Clear0(i32 noundef %11) #9, !dbg !1804
  ret void, !dbg !1805
}

; Function Attrs: noimplicitfloat
declare !dbg !1806 dso_local void @EftCharSlot_Clear0(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharge_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !1807 {
    #dbg_value(ptr %0, !1809, !DIExpression(), !1814)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1815
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !1816
    #dbg_value(ptr addrspace(271) %3, !1810, !DIExpression(), !1814)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1817
    #dbg_value(ptr addrspace(271) %4, !1811, !DIExpression(), !1814)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1818
  %6 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %5, i32 noundef 3) #9, !dbg !1820
  %7 = icmp eq i32 %6, 0, !dbg !1821
  br i1 %7, label %11, label %8, !dbg !1822

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344
  %10 = load i32, ptr addrspace(271) %9, align 16, !dbg !1823
  br label %55, !dbg !1822

11:                                               ; preds = %1
  %12 = load i32, ptr addrspace(271) %4, align 4, !dbg !1825
  %13 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1827
  tail call void @BtlCharApi_GetNodePos(i32 noundef %12, i32 noundef 3, ptr noundef %13) #9, !dbg !1828
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !1829
  %15 = load i32, ptr addrspace(271) %14, align 16, !dbg !1829
  %16 = and i32 %15, 8, !dbg !1831
  %17 = icmp eq i32 %16, 0, !dbg !1832
  br i1 %17, label %33, label %18, !dbg !1833

18:                                               ; preds = %11
  %19 = and i32 %15, 16, !dbg !1834
  %20 = icmp eq i32 %19, 0, !dbg !1837
  br i1 %20, label %21, label %31, !dbg !1838

21:                                               ; preds = %18
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1352, !dbg !1839
  %23 = load i32, ptr addrspace(271) %22, align 8, !dbg !1841
  %24 = or i32 %23, 2, !dbg !1842
  store i32 %24, ptr addrspace(271) %22, align 8, !dbg !1843
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 752, !dbg !1844
    #dbg_value(ptr addrspace(271) %25, !1812, !DIExpression(), !1814)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1845
  tail call void @EftEmit_SetNode(ptr noundef %26, i32 noundef 1, i32 noundef 3, ptr noundef null) #9, !dbg !1846
  %27 = load i32, ptr addrspace(271) %4, align 8, !dbg !1847
  %28 = tail call i32 @ScrWarp_Spawn(i32 noundef %27, ptr noundef %13, float noundef 0x3FE9999980000000, float noundef 1.000000e+01, float noundef 5.000000e+01, float noundef 1.000000e+01, float noundef 5.000000e-01) #9, !dbg !1848
  %29 = load i32, ptr addrspace(271) %14, align 16, !dbg !1849
  %30 = or i32 %29, 16, !dbg !1850
  store i32 %30, ptr addrspace(271) %14, align 16, !dbg !1851
  br label %35, !dbg !1852

31:                                               ; preds = %18
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 752, !dbg !1853
    #dbg_value(ptr addrspace(271) %32, !1812, !DIExpression(), !1814)
  br label %35

33:                                               ; preds = %11
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 752, !dbg !1855
    #dbg_value(ptr addrspace(271) %34, !1812, !DIExpression(), !1814)
  br label %35

35:                                               ; preds = %21, %31, %33
  %36 = phi ptr addrspace(271) [ %32, %31 ], [ %25, %21 ], [ %34, %33 ], !dbg !1857
    #dbg_value(ptr addrspace(271) %36, !1812, !DIExpression(), !1814)
  %37 = load i32, ptr addrspace(271) %4, align 16, !dbg !1858
  %38 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1859
  tail call void @EftEmit_RefreshFixedNodes(i32 noundef %37, ptr noundef %38) #9, !dbg !1860
  %39 = load i32, ptr addrspace(271) %4, align 16, !dbg !1861
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1862
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !1862
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !1863
  tail call void @EftCharge_SpawnParts(i32 noundef %39, ptr noundef nonnull %0, ptr noundef %42) #11, !dbg !1864
  %43 = load i32, ptr addrspace(271) %14, align 16, !dbg !1865
  %44 = and i32 %43, 2, !dbg !1867
  %45 = icmp eq i32 %44, 0, !dbg !1868
  br i1 %45, label %55, label %46, !dbg !1869

46:                                               ; preds = %35
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1356, !dbg !1870
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !1872
  %49 = fadd float %48, 1.000000e+00, !dbg !1873
  store float %49, ptr addrspace(271) %47, align 4, !dbg !1874
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !1875
  %51 = load float, ptr addrspace(271) %50, align 16, !dbg !1875
  %52 = fcmp ult float %49, %51, !dbg !1877
  br i1 %52, label %55, label %53, !dbg !1878

53:                                               ; preds = %46
  %54 = or i32 %43, 4, !dbg !1879
  store i32 %54, ptr addrspace(271) %14, align 16, !dbg !1881
  br label %55, !dbg !1882

55:                                               ; preds = %8, %35, %53, %46
  %56 = phi i32 [ %10, %8 ], [ %43, %35 ], [ %54, %53 ], [ %43, %46 ], !dbg !1823
  %57 = and i32 %56, 4, !dbg !1883
  %58 = icmp eq i32 %57, 0, !dbg !1884
  br i1 %58, label %60, label %59, !dbg !1885

59:                                               ; preds = %55
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !1886
  br label %60, !dbg !1888

60:                                               ; preds = %59, %55
  ret void, !dbg !1889
}

; Function Attrs: noimplicitfloat
declare !dbg !1890 dso_local i32 @ScrWarp_Spawn(i32 noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharge_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1893 {
    #dbg_value(ptr %0, !1895, !DIExpression(), !1897)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1898
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !1899
    #dbg_value(ptr addrspace(271) %3, !1896, !DIExpression(), !1897)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !1900
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !1900
  %6 = and i32 %5, 128, !dbg !1902
  %7 = icmp eq i32 %6, 0, !dbg !1903
  br i1 %7, label %8, label %15, !dbg !1904

8:                                                ; preds = %1
  %9 = or disjoint i32 %5, 128, !dbg !1905
  store i32 %9, ptr addrspace(271) %4, align 16, !dbg !1907
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1908
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1908
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1909
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !1910
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1911
  tail call void @EftEmit_KillAll(ptr noundef %12, ptr noundef %14) #9, !dbg !1912
  br label %15, !dbg !1913

15:                                               ; preds = %8, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !1914
  ret void, !dbg !1915
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharge_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1916 {
    #dbg_value(ptr %0, !1918, !DIExpression(), !1920)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1921
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !1922
    #dbg_value(ptr addrspace(271) %3, !1919, !DIExpression(), !1920)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !1923
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !1923
  %6 = and i32 %5, 64, !dbg !1925
  %7 = icmp eq i32 %6, 0, !dbg !1926
  br i1 %7, label %21, label %8, !dbg !1927

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1928
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1928
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1931
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !1932
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1933
  %14 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %11, ptr noundef %13) #9, !dbg !1934
  %15 = icmp eq i32 %14, 0, !dbg !1935
  %16 = load i32, ptr addrspace(271) %4, align 16, !dbg !1936
  %17 = and i32 %16, -33, !dbg !1937
  %18 = select i1 %15, i32 0, i32 32, !dbg !1937
  %19 = or disjoint i32 %17, %18, !dbg !1937
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1352, !dbg !1938
  store i32 0, ptr addrspace(271) %20, align 8, !dbg !1939
  br label %21, !dbg !1940

21:                                               ; preds = %8, %1
  %22 = phi i32 [ %19, %8 ], [ %5, %1 ], !dbg !1941
  %23 = or i32 %22, 64, !dbg !1942
  store i32 %23, ptr addrspace(271) %4, align 16, !dbg !1943
  ret void, !dbg !1944
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftCharge_Draw() local_unnamed_addr #6 !dbg !1945 {
  ret void, !dbg !1946
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChargeMgr_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1947 {
    #dbg_value(ptr %0, !1949, !DIExpression(), !1958)
    #dbg_value(ptr %1, !1950, !DIExpression(), !1958)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1959
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !1960
    #dbg_value(ptr addrspace(271) %4, !1951, !DIExpression(), !1958)
    #dbg_value(i64 804, !1955, !DIExpression(), !1961)
  %5 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !1962
    #dbg_value(i32 %5, !1957, !DIExpression(), !1961)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 804) #9, !dbg !1963
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1964
  store ptr addrspace(271) %7, ptr addrspace(271) %4, align 4, !dbg !1965
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 804) #9, !dbg !1966
  %9 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1967
    #dbg_value(ptr addrspace(271) %9, !1952, !DIExpression(), !1958)
  %10 = load i32, ptr %1, align 4, !dbg !1968
  %11 = tail call ptr @BtlScene_GetCharPackEntry(i32 noundef %10, i32 noundef 2) #9, !dbg !1969
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !1970
    #dbg_value(ptr addrspace(271) %12, !1953, !DIExpression(), !1958)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 800, !dbg !1971
  store ptr addrspace(271) %12, ptr addrspace(271) %13, align 4, !dbg !1972
  %14 = icmp eq ptr addrspace(271) %12, null, !dbg !1973
  br i1 %14, label %17, label %15, !dbg !1975

15:                                               ; preds = %2
  %16 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1976
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %16, i32 noundef 0, ptr noundef %11, i32 noundef 2, i32 noundef 1) #9, !dbg !1978
  br label %17, !dbg !1979

17:                                               ; preds = %15, %2
  %18 = tail call ptr @BtlTask_CreateChildList(ptr noundef nonnull %0, i32 noundef 4, i32 noundef 1376) #9, !dbg !1980
    #dbg_value(ptr addrspace(271) poison, !1954, !DIExpression(), !1958)
  %19 = load i32, ptr %1, align 4, !dbg !1981
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1982
  %21 = load i32, ptr %20, align 4, !dbg !1982
  tail call void @EftChar_SetList(i32 noundef %19, i32 noundef %21, ptr noundef %18) #9, !dbg !1983
  ret void, !dbg !1984
}

; Function Attrs: noimplicitfloat
declare !dbg !1985 dso_local ptr @BtlScene_GetCharPackEntry(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1988 dso_local void @EftChar_SetList(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChargeMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1991 {
    #dbg_value(ptr %0, !1993, !DIExpression(), !2000)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2001
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !2002
    #dbg_value(ptr addrspace(271) %3, !1994, !DIExpression(), !2000)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2003
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !2005
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2005
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2006
  br i1 %7, label %11, label %8, !dbg !2007

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2008
  tail call void @EftEmit_FreeSet(ptr noundef %9) #9, !dbg !2010
  %10 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2011
  br label %11, !dbg !2012

11:                                               ; preds = %8, %1
  %12 = phi ptr addrspace(271) [ %10, %8 ], [ %4, %1 ], !dbg !2011
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !2013
  br i1 %13, label %17, label %14, !dbg !2014

14:                                               ; preds = %11
    #dbg_value(ptr addrspace(271) %12, !1995, !DIExpression(), !2015)
  %15 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !2016
    #dbg_value(i32 %15, !1999, !DIExpression(), !2015)
  %16 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2017
  tail call void @BtlPool_Free(i32 noundef %15, ptr noundef %16) #9, !dbg !2018
  br label %17, !dbg !2019

17:                                               ; preds = %14, %11
  ret void, !dbg !2020
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChargeMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2021 {
    #dbg_value(ptr %0, !2023, !DIExpression(), !2025)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2026
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !2027
    #dbg_value(ptr addrspace(271) %3, !2024, !DIExpression(), !2025)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2028
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !2030
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2030
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2031
  br i1 %7, label %10, label %8, !dbg !2032

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2033
  tail call void @EftEmit_BeginFrame(ptr noundef %9) #9, !dbg !2035
  br label %10, !dbg !2036

10:                                               ; preds = %8, %1
  ret void, !dbg !2037
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftCharge_Start(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2038 {
  %2 = alloca i32, align 4, !DIAssignID !2046
    #dbg_assign(i1 poison, !2043, !DIExpression(), !2046, ptr %2, !DIExpression(), !2047)
    #dbg_value(ptr %0, !2042, !DIExpression(), !2047)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2048
  %3 = load i32, ptr %0, align 4, !dbg !2049
  store i32 %3, ptr %2, align 4, !dbg !2050, !DIAssignID !2051
    #dbg_assign(i32 %3, !2043, !DIExpression(), !2051, ptr %2, !DIExpression(), !2047)
  %4 = tail call ptr @EftCharSlot_Get0(i32 noundef %3) #9, !dbg !2052
  %5 = icmp eq ptr %4, null, !dbg !2054
  br i1 %5, label %6, label %16, !dbg !2055

6:                                                ; preds = %1
  %7 = tail call ptr @EftChar_GetList(i32 noundef %3, i32 noundef 0) #9, !dbg !2056
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2057
    #dbg_value(ptr addrspace(271) %8, !2044, !DIExpression(), !2047)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !2058
  br i1 %9, label %16, label %10, !dbg !2060

10:                                               ; preds = %6
  %11 = call ptr @BtlTaskList_AddTail(ptr noundef %7, ptr noundef nonnull @gEftChargeClass, ptr noundef nonnull %2) #9, !dbg !2061
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !2062
    #dbg_value(ptr addrspace(271) %12, !2045, !DIExpression(), !2047)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !2063
  br i1 %13, label %16, label %14, !dbg !2065

14:                                               ; preds = %10
  %15 = load i32, ptr %2, align 4, !dbg !2066
  call void @EftCharSlot_Set0(i32 noundef %15, ptr noundef %11) #9, !dbg !2067
  br label %16, !dbg !2068

16:                                               ; preds = %10, %6, %1, %14
  %17 = phi i32 [ 1, %14 ], [ 0, %1 ], [ 0, %6 ], [ 0, %10 ], !dbg !2047
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2069
  ret i32 %17, !dbg !2070
}

; Function Attrs: noimplicitfloat
declare !dbg !2071 dso_local ptr @EftCharSlot_Get0(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2072 dso_local ptr @EftChar_GetList(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2073 dso_local void @EftCharSlot_Set0(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftCharge_Burst(i32 noundef %0) local_unnamed_addr #0 !dbg !2076 {
    #dbg_value(i32 %0, !2078, !DIExpression(), !2081)
  %2 = tail call ptr @EftCharSlot_Get0(i32 noundef %0) #9, !dbg !2082
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2083
    #dbg_value(ptr addrspace(271) %3, !2079, !DIExpression(), !2081)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2084
  br i1 %4, label %14, label %5, !dbg !2086

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !2087
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !2088
    #dbg_value(ptr addrspace(271) %7, !2080, !DIExpression(), !2081)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1344, !dbg !2089
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !2089
  %10 = and i32 %9, 1, !dbg !2091
  %11 = icmp eq i32 %10, 0, !dbg !2092
  br i1 %11, label %14, label %12, !dbg !2093

12:                                               ; preds = %5
  %13 = or i32 %9, 8, !dbg !2094
  store i32 %13, ptr addrspace(271) %8, align 16, !dbg !2095
  br label %14, !dbg !2096

14:                                               ; preds = %5, %1, %12
  %15 = phi i32 [ 0, %1 ], [ 1, %12 ], [ 0, %5 ], !dbg !2081
  ret i32 %15, !dbg !2097
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftCharge_Stop(i32 noundef %0) local_unnamed_addr #0 !dbg !2098 {
    #dbg_value(i32 %0, !2100, !DIExpression(), !2103)
  %2 = tail call ptr @EftCharSlot_Get0(i32 noundef %0) #9, !dbg !2104
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2105
    #dbg_value(ptr addrspace(271) %3, !2101, !DIExpression(), !2103)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2106
  br i1 %4, label %14, label %5, !dbg !2108

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !2109
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !2110
    #dbg_value(ptr addrspace(271) %7, !2102, !DIExpression(), !2103)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1344, !dbg !2111
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !2111
  %10 = and i32 %9, 1, !dbg !2113
  %11 = icmp eq i32 %10, 0, !dbg !2114
  br i1 %11, label %14, label %12, !dbg !2115

12:                                               ; preds = %5
  %13 = or i32 %9, 2, !dbg !2116
  store i32 %13, ptr addrspace(271) %8, align 16, !dbg !2117
  br label %14, !dbg !2118

14:                                               ; preds = %5, %1, %12
  %15 = phi i32 [ 0, %1 ], [ 1, %12 ], [ 0, %5 ], !dbg !2103
  ret i32 %15, !dbg !2119
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftCharge_IsActive(i32 noundef %0) local_unnamed_addr #0 !dbg !2120 {
    #dbg_value(i32 %0, !2122, !DIExpression(), !2125)
  %2 = tail call ptr @EftCharSlot_Get0(i32 noundef %0) #9, !dbg !2126
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2127
    #dbg_value(ptr addrspace(271) %3, !2123, !DIExpression(), !2125)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2128
  br i1 %4, label %11, label %5, !dbg !2130

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !2131
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !2132
    #dbg_value(ptr addrspace(271) %7, !2124, !DIExpression(), !2125)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1344, !dbg !2133
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !2133
  %10 = and i32 %9, 1, !dbg !2135
  br label %11, !dbg !2125

11:                                               ; preds = %5, %1
  %12 = phi i32 [ 0, %1 ], [ %10, %5 ], !dbg !2125
  ret i32 %12, !dbg !2136
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlast_AddHitRecord(ptr noundef %0) local_unnamed_addr #0 !dbg !2137 {
    #dbg_value(ptr %0, !2139, !DIExpression(), !2164)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2165
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !2166
    #dbg_value(ptr addrspace(271) %3, !2140, !DIExpression(), !2164)
  %4 = tail call ptr @EftHit_GetNew() #9, !dbg !2167
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2168
    #dbg_value(ptr addrspace(271) %5, !2160, !DIExpression(), !2164)
  %6 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2169
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !2170
  store ptr addrspace(271) %6, ptr addrspace(271) %7, align 16, !dbg !2171
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !2172
  %p32fix.2 = addrspacecast ptr addrspace(271) %8 to ptr
  %p32fix.3 = addrspacecast ptr addrspace(271) %3 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %p32fix.2, ptr noundef align 16 dereferenceable(64) %p32fix.3, i64 64, i1 false), !dbg !2173
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !2174
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !2175
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456, !dbg !2176
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !2176
  %12 = lshr i32 %11, 9, !dbg !2177
  %13 = trunc i32 %12 to i8, !dbg !2178
  %14 = and i8 %13, 1, !dbg !2178
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 92, !dbg !2179
  store i8 %14, ptr addrspace(271) %15, align 4, !dbg !2180
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !2181
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !2182
  store ptr addrspace(271) %16, ptr addrspace(271) %17, align 8, !dbg !2183
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1468, !dbg !2184
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !2184
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !2185
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !2186
  %22 = tail call float @EftEmit_GetTrailWidth(ptr noundef %21) #9, !dbg !2187
  %23 = fmul float %19, %22, !dbg !2188
    #dbg_value(float %23, !2163, !DIExpression(), !2164)
  %24 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !2189
    #dbg_value(ptr addrspace(271) poison, !2161, !DIExpression(), !2164)
  %25 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !2190
    #dbg_value(ptr addrspace(271) poison, !2162, !DIExpression(), !2164)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2191
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !2192
  tail call void @ColSphere_Set(ptr noundef %24, ptr noundef %27, float noundef %23) #9, !dbg !2193
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !2194
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !2195
  tail call void @ColSphere_Set(ptr noundef %25, ptr noundef %29, float noundef %23) #9, !dbg !2196
  tail call void @EftHit_SetShapeSpheres(ptr noundef %4, ptr noundef %24, ptr noundef %25) #9, !dbg !2197
  tail call void @EftHit_Add(ptr noundef %4) #9, !dbg !2198
  ret void, !dbg !2199
}

; Function Attrs: noimplicitfloat
declare !dbg !2200 dso_local ptr @EftHit_GetNew() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !2203 dso_local float @EftEmit_GetTrailWidth(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2206 dso_local ptr @EftHitArena_AllocSphere() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2210 dso_local void @ColSphere_Set(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2213 dso_local void @EftHit_SetShapeSpheres(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2216 dso_local void @EftHit_Add(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlast_Turn(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2219 {
  %3 = alloca %union.EftRVec, align 16, !DIAssignID !2231
    #dbg_assign(i1 poison, !2226, !DIExpression(), !2231, ptr %3, !DIExpression(), !2232)
    #dbg_value(ptr %0, !2224, !DIExpression(), !2232)
    #dbg_value(ptr %1, !2225, !DIExpression(), !2232)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2233
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2234
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2235
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2236
  tail call void @Vec3_Lerp(ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef nonnull %6, float noundef 0x3FE6666660000000) #9, !dbg !2237
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2238
  %8 = load i32, ptr %7, align 4, !dbg !2238
  %9 = and i32 %8, 64, !dbg !2240
  %10 = icmp eq i32 %9, 0, !dbg !2241
  br i1 %10, label %23, label %11, !dbg !2242

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 82, !dbg !2243
  %13 = load i16, ptr %12, align 2, !dbg !2243
  %14 = xor i16 %13, 1, !dbg !2245
  %15 = sext i16 %14 to i32, !dbg !2246
  call void @BtlCharApi_GetDeflectDir(i32 noundef %15, ptr noundef nonnull %3) #9, !dbg !2247
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2248
  call void @Vec4_Copy(ptr noundef nonnull %16, ptr noundef nonnull %3) #9, !dbg !2249
  %17 = load i16, ptr %12, align 2, !dbg !2250
  %18 = xor i16 %17, 1, !dbg !2251
  store i16 %18, ptr %12, align 2, !dbg !2252
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 1456, !dbg !2253
  %20 = load i32, ptr %19, align 16, !dbg !2253
  %21 = and i32 %20, -13, !dbg !2254
  %22 = or disjoint i32 %21, 8, !dbg !2255
  store i32 %22, ptr %19, align 16, !dbg !2256
  br label %38, !dbg !2257

23:                                               ; preds = %2
  %24 = and i32 %8, 128, !dbg !2258
  %25 = icmp eq i32 %24, 0, !dbg !2260
  br i1 %25, label %38, label %26, !dbg !2261

26:                                               ; preds = %23
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 82, !dbg !2262
  %28 = load i16, ptr %27, align 2, !dbg !2262
  %29 = xor i16 %28, 1, !dbg !2264
  %30 = sext i16 %29 to i32, !dbg !2265
  call void @BtlCharApi_GetDeflectDir(i32 noundef %30, ptr noundef nonnull %3) #9, !dbg !2266
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2267
  call void @Vec4_Copy(ptr noundef nonnull %31, ptr noundef nonnull %3) #9, !dbg !2268
  %32 = load i16, ptr %27, align 2, !dbg !2269
  %33 = xor i16 %32, 1, !dbg !2270
  store i16 %33, ptr %27, align 2, !dbg !2271
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !2272
  %35 = load i16, ptr %34, align 4, !dbg !2273
  %36 = sext i16 %35 to i32, !dbg !2274
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 1460, !dbg !2275
  store i32 %36, ptr %37, align 4, !dbg !2276
  br label %38, !dbg !2277

38:                                               ; preds = %23, %26, %11
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2278
  ret void, !dbg !2279
}

; Function Attrs: noimplicitfloat
declare !dbg !2280 dso_local void @BtlCharApi_GetDeflectDir(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlast_SpawnParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !2283 {
    #dbg_value(i32 %0, !2287, !DIExpression(), !2302)
    #dbg_value(ptr %1, !2288, !DIExpression(), !2302)
    #dbg_value(ptr %2, !2289, !DIExpression(), !2302)
    #dbg_value(i32 %3, !2290, !DIExpression(), !2302)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2303
  %6 = load ptr addrspace(271), ptr %5, align 8, !dbg !2304
    #dbg_value(ptr addrspace(271) %6, !2291, !DIExpression(), !2302)
    #dbg_value(i32 0, !2292, !DIExpression(), !2302)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %8 = icmp eq i32 %3, 0
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 148
  %10 = addrspacecast ptr addrspace(271) %9 to ptr
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1456
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1476
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 864
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16
  %16 = addrspacecast ptr addrspace(271) %15 to ptr
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48
  %18 = addrspacecast ptr addrspace(271) %17 to ptr
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1468
  br label %20, !dbg !2305

20:                                               ; preds = %4, %53
  %21 = phi i64 [ 0, %4 ], [ %54, %53 ]
    #dbg_value(i64 %21, !2292, !DIExpression(), !2302)
  %22 = load ptr addrspace(271), ptr %2, align 4, !dbg !2306
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2307
  %24 = trunc nuw nsw i64 %21 to i32, !dbg !2308
  %25 = shl nuw nsw i32 1, %24, !dbg !2308
  %26 = and i32 %23, %25, !dbg !2309
  %27 = icmp eq i32 %26, 0, !dbg !2310
  br i1 %27, label %53, label %28, !dbg !2311

28:                                               ; preds = %20
  %29 = getelementptr inbounds nuw %struct.EftRPart, ptr %7, i64 %21, !dbg !2312
  %30 = load ptr addrspace(271), ptr %29, align 4, !dbg !2313
    #dbg_value(ptr addrspace(271) %30, !2294, !DIExpression(), !2314)
    #dbg_value(i32 0, !2293, !DIExpression(), !2302)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 1
  %32 = load i8, ptr addrspace(271) %31, align 1, !dbg !2315
  %33 = icmp eq i8 %32, 0, !dbg !2316
  br i1 %33, label %53, label %34, !dbg !2317

34:                                               ; preds = %28, %48
  %35 = phi i32 [ %49, %48 ], [ 0, %28 ]
    #dbg_value(i32 %35, !2293, !DIExpression(), !2302)
  br i1 %8, label %36, label %41, !dbg !2318

36:                                               ; preds = %34
  %37 = load i32, ptr addrspace(271) %11, align 16, !dbg !2320
  %38 = and i32 %37, 16, !dbg !2322
  %39 = load i32, ptr addrspace(271) %12, align 4, !dbg !2323
  %40 = tail call i32 @EftEmit_GetFlagsFromMask(ptr noundef nonnull %2, ptr noundef %10, i32 noundef %0, i32 noundef %24, i32 noundef %35, i32 noundef %38, i32 noundef 0, i32 noundef %39) #9, !dbg !2324
    #dbg_value(i32 %40, !2299, !DIExpression(), !2325)
  br label %43, !dbg !2326

41:                                               ; preds = %34
  %42 = tail call i32 @EftEmit_GetResetFlags(ptr noundef nonnull %2, ptr noundef %10, i32 noundef %24, i32 noundef %35) #9, !dbg !2327
    #dbg_value(i32 %42, !2299, !DIExpression(), !2325)
  br label %43

43:                                               ; preds = %41, %36
  %44 = phi i32 [ %40, %36 ], [ %42, %41 ], !dbg !2329
    #dbg_value(i32 %44, !2299, !DIExpression(), !2325)
  %45 = icmp eq i32 %44, 0, !dbg !2330
  br i1 %45, label %48, label %46, !dbg !2332

46:                                               ; preds = %43
  %47 = load float, ptr addrspace(271) %19, align 4, !dbg !2333
  tail call void @EftEmit_Spawn(ptr noundef nonnull %2, ptr noundef %10, ptr noundef %14, ptr noundef %16, ptr noundef %18, i32 noundef %0, i32 noundef 0, i32 noundef 0, i32 noundef %24, i32 noundef %35, i32 noundef %44, float noundef %47) #9, !dbg !2335
  br label %48, !dbg !2336

48:                                               ; preds = %46, %43
  %49 = add nuw nsw i32 %35, 1, !dbg !2337
    #dbg_value(i32 %49, !2293, !DIExpression(), !2302)
  %50 = load i8, ptr addrspace(271) %31, align 1, !dbg !2315
  %51 = zext i8 %50 to i32, !dbg !2338
  %52 = icmp samesign ult i32 %49, %51, !dbg !2339
  br i1 %52, label %34, label %53, !dbg !2340, !llvm.loop !2341

53:                                               ; preds = %48, %28, %20
  %54 = add nuw nsw i64 %21, 1, !dbg !2344
    #dbg_value(i64 %54, !2292, !DIExpression(), !2302)
  %55 = icmp eq i64 %54, 19, !dbg !2345
  br i1 %55, label %56, label %20, !dbg !2346, !llvm.loop !2347

56:                                               ; preds = %53
  ret void, !dbg !2350
}

; Function Attrs: noimplicitfloat
declare !dbg !2351 dso_local i32 @EftEmit_GetResetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftKiBlast_EndTrail(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #8 !dbg !2354 {
    #dbg_value(i32 %0, !2356, !DIExpression(), !2366)
    #dbg_value(ptr %1, !2357, !DIExpression(), !2366)
    #dbg_value(ptr %2, !2358, !DIExpression(), !2366)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2367
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !2368
    #dbg_value(ptr addrspace(271) %5, !2359, !DIExpression(), !2366)
  %6 = load ptr addrspace(271), ptr %2, align 4, !dbg !2369
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2370
  %8 = and i32 %7, 131072, !dbg !2371
  %9 = icmp eq i32 %8, 0, !dbg !2372
  br i1 %9, label %32, label %10, !dbg !2373

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 284, !dbg !2374
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !2375
    #dbg_value(ptr addrspace(271) %12, !2361, !DIExpression(), !2376)
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2377
    #dbg_value(ptr addrspace(271) %13, !2365, !DIExpression(), !2376)
    #dbg_value(i32 0, !2360, !DIExpression(), !2366)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !2378
  %16 = icmp eq i8 %15, 0, !dbg !2380
  br i1 %16, label %32, label %17, !dbg !2381

17:                                               ; preds = %10
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 468
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8
  br label %20, !dbg !2381

20:                                               ; preds = %17, %20
  %21 = phi i32 [ 0, %17 ], [ %28, %20 ]
    #dbg_value(i32 %21, !2360, !DIExpression(), !2366)
  %22 = load i8, ptr addrspace(271) %19, align 4, !dbg !2382
  %23 = zext i8 %22 to i32, !dbg !2384
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 %21, !dbg !2385
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 %23, !dbg !2385
  %26 = load i8, ptr addrspace(271) %25, align 1, !dbg !2386
  %27 = or i8 %26, -128, !dbg !2387
  store i8 %27, ptr addrspace(271) %25, align 1, !dbg !2388
  %28 = add nuw nsw i32 %21, 1, !dbg !2389
    #dbg_value(i32 %28, !2360, !DIExpression(), !2366)
  %29 = load i8, ptr addrspace(271) %14, align 1, !dbg !2378
  %30 = zext i8 %29 to i32, !dbg !2390
  %31 = icmp samesign ult i32 %28, %30, !dbg !2391
  br i1 %31, label %20, label %32, !dbg !2392, !llvm.loop !2393

32:                                               ; preds = %20, %10, %3
  ret void, !dbg !2396
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlast_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2397 {
    #dbg_value(ptr %0, !2402, !DIExpression(), !2407)
    #dbg_value(ptr %1, !2403, !DIExpression(), !2407)
  %3 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #9, !dbg !2408
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !2409
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !2410
    #dbg_value(ptr addrspace(271) %5, !2404, !DIExpression(), !2407)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2411
  %7 = load ptr addrspace(271), ptr %6, align 8, !dbg !2412
    #dbg_value(ptr addrspace(271) %7, !2405, !DIExpression(), !2407)
  %8 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2413
    #dbg_value(ptr addrspace(271) %8, !2406, !DIExpression(), !2407)
  %9 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2414
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 1504) #9, !dbg !2415
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !2416
  %p32fix.4 = addrspacecast ptr addrspace(271) %11 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %p32fix.4, ptr noundef nonnull align 16 dereferenceable(80) %1, i64 80, i1 false), !dbg !2417
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 18, !dbg !2418
  %13 = load i16, ptr %12, align 2, !dbg !2419
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !2420
  store i16 %13, ptr addrspace(271) %14, align 16, !dbg !2421
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 26, !dbg !2422
  %16 = load i8, ptr %15, align 2, !dbg !2422
  %17 = icmp eq i8 %16, 0, !dbg !2424
  br i1 %17, label %23, label %18, !dbg !2425

18:                                               ; preds = %2
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1456, !dbg !2426
  %20 = load i32, ptr addrspace(271) %19, align 16, !dbg !2428
  %21 = or i32 %20, 128, !dbg !2429
  store i32 %21, ptr addrspace(271) %19, align 16, !dbg !2430
  %22 = load i16, ptr %12, align 2, !dbg !2431
  br label %23, !dbg !2432

23:                                               ; preds = %18, %2
  %24 = phi i16 [ %22, %18 ], [ %13, %2 ], !dbg !2431
  %25 = sext i16 %24 to i32, !dbg !2433
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !2434
  %27 = load i16, ptr %26, align 4, !dbg !2434
  %28 = sext i16 %27 to i32, !dbg !2435
  tail call void @BtlCharApi_GetNodePos(i32 noundef %25, i32 noundef %28, ptr noundef %9) #9, !dbg !2436
  %29 = load i16, ptr %12, align 2, !dbg !2437
  %30 = sext i16 %29 to i32, !dbg !2438
  %31 = load i16, ptr %26, align 4, !dbg !2439
  %32 = sext i16 %31 to i32, !dbg !2440
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !2441
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !2442
  tail call void @BtlCharApi_GetNodePos(i32 noundef %30, i32 noundef %32, ptr noundef %34) #9, !dbg !2443
  %35 = load i16, ptr %12, align 2, !dbg !2444
  %36 = sext i16 %35 to i32, !dbg !2445
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !2446
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !2447
  tail call void @BtlCharApi_GetNodePos(i32 noundef %36, i32 noundef 17, ptr noundef %38) #9, !dbg !2448
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !2449
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !2450
  tail call void @Vec4_Copy(ptr noundef %40, ptr noundef nonnull %1) #9, !dbg !2451
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !2452
  %42 = load float, ptr %41, align 8, !dbg !2453
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1468, !dbg !2454
  store float %42, ptr addrspace(271) %43, align 4, !dbg !2455
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !2456
  %45 = load float, ptr %44, align 4, !dbg !2457
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1472, !dbg !2458
  store float %45, ptr addrspace(271) %46, align 16, !dbg !2459
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !2460
  %48 = load i16, ptr %47, align 4, !dbg !2461
  %49 = sext i16 %48 to i32, !dbg !2462
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1460, !dbg !2463
  store i32 %49, ptr addrspace(271) %50, align 4, !dbg !2464
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 27, !dbg !2465
  %52 = load i8, ptr %51, align 1, !dbg !2466
  %53 = zext i8 %52 to i32, !dbg !2467
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1464, !dbg !2468
  store i32 %53, ptr addrspace(271) %54, align 8, !dbg !2469
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 144, !dbg !2470
  store ptr addrspace(271) %8, ptr addrspace(271) %55, align 16, !dbg !2471
  %56 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !2472
  %57 = tail call i32 @EftEmit_HasWidth2(ptr noundef %56) #9, !dbg !2474
  %58 = icmp eq i32 %57, 0, !dbg !2475
  br i1 %58, label %67, label %59, !dbg !2476

59:                                               ; preds = %23
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 148, !dbg !2477
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !2479
  %62 = tail call float @EftEmit_GetWidth2(ptr noundef %61) #9, !dbg !2480
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 96, !dbg !2481
  store float %62, ptr addrspace(271) %63, align 16, !dbg !2482
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1456, !dbg !2483
  %65 = load i32, ptr addrspace(271) %64, align 16, !dbg !2484
  %66 = or i32 %65, 2048, !dbg !2485
  store i32 %66, ptr addrspace(271) %64, align 16, !dbg !2486
  br label %67, !dbg !2487

67:                                               ; preds = %23, %59
  %68 = load ptr addrspace(271), ptr addrspace(271) %55, align 16, !dbg !2488
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !2489
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 148, !dbg !2490
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !2491
  tail call void @EftEmit_InitState(ptr noundef %69, ptr noundef %71) #9, !dbg !2492
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1476, !dbg !2493
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !2494
  %74 = or i32 %73, 2, !dbg !2495
  store i32 %74, ptr addrspace(271) %72, align 4, !dbg !2496
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 864, !dbg !2497
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !2498
  %77 = load i16, ptr %26, align 4, !dbg !2499
  %78 = sext i16 %77 to i32, !dbg !2500
  tail call void @EftEmit_SetNode(ptr noundef %76, i32 noundef 1, i32 noundef %78, ptr noundef null) #9, !dbg !2501
  %79 = load i16, ptr %12, align 2, !dbg !2502
  %80 = sext i16 %79 to i32, !dbg !2503
  tail call void @EftEmit_RefreshFixedNodes(i32 noundef %80, ptr noundef %76) #9, !dbg !2504
  %81 = load ptr addrspace(271), ptr addrspace(271) %55, align 16, !dbg !2505
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !2506
  %83 = tail call i32 @EftEmit_GetEndFrames(ptr noundef %82) #9, !dbg !2507
  %84 = sitofp i32 %83 to float, !dbg !2508
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1484, !dbg !2509
  store float %84, ptr addrspace(271) %85, align 4, !dbg !2510
  %86 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2511
  %87 = load i32, ptr %86, align 8, !dbg !2511
  %88 = icmp eq i32 %87, 0, !dbg !2513
  br i1 %88, label %98, label %89, !dbg !2514

89:                                               ; preds = %67
  %90 = load i16, ptr %12, align 2, !dbg !2515
  %91 = sext i16 %90 to i32, !dbg !2516
  %92 = tail call i32 @BtlCharApi_IsLockedOn(i32 noundef %91) #9, !dbg !2517
  %93 = icmp eq i32 %92, 0, !dbg !2518
  br i1 %93, label %98, label %94, !dbg !2519

94:                                               ; preds = %89
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1456, !dbg !2520
  %96 = load i32, ptr addrspace(271) %95, align 16, !dbg !2522
  %97 = or i32 %96, 4, !dbg !2523
  store i32 %97, ptr addrspace(271) %95, align 16, !dbg !2524
  br label %98, !dbg !2525

98:                                               ; preds = %94, %89, %67
  %99 = load i16, ptr %12, align 2, !dbg !2526
  %100 = sext i16 %99 to i32, !dbg !2527
  %101 = icmp eq i16 %99, 0, !dbg !2528
  br i1 %101, label %108, label %102, !dbg !2529

102:                                              ; preds = %98
  %103 = add nsw i32 %100, -2, !dbg !2530
  %104 = icmp ult i32 %103, 14, !dbg !2531
  br i1 %104, label %105, label %108, !dbg !2532

105:                                              ; preds = %102
  %106 = shl nuw nsw i32 %100, 20, !dbg !2533
  %107 = add nsw i32 %106, -1048576, !dbg !2533
  br label %108, !dbg !2534

108:                                              ; preds = %105, %102, %98
  %109 = phi i32 [ 2048, %98 ], [ %107, %105 ], [ 4096, %102 ], !dbg !2527
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %109) #9, !dbg !2535
  ret void, !dbg !2536
}

; Function Attrs: noimplicitfloat
declare !dbg !2537 dso_local i32 @EftEmit_HasWidth2(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2538 dso_local float @EftEmit_GetWidth2(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2539 dso_local i32 @BtlCharApi_IsLockedOn(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlast_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2540 {
    #dbg_value(ptr %0, !2542, !DIExpression(), !2544)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2545
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !2546
    #dbg_value(ptr addrspace(271) %3, !2543, !DIExpression(), !2544)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !2547
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !2547
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2548
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !2549
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2550
  tail call void @EftEmit_TermState(ptr noundef %6, ptr noundef %8) #9, !dbg !2551
  ret void, !dbg !2552
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlast_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !2553 {
  %2 = alloca %union.EftRVec, align 16, !DIAssignID !2561
    #dbg_assign(i1 poison, !2556, !DIExpression(), !2561, ptr %2, !DIExpression(), !2562)
  %3 = alloca %union.EftRVec, align 16, !DIAssignID !2563
    #dbg_assign(i1 poison, !2557, !DIExpression(), !2563, ptr %3, !DIExpression(), !2562)
    #dbg_value(ptr %0, !2555, !DIExpression(), !2562)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2564
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2565
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2566
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !2567
    #dbg_value(ptr addrspace(271) %5, !2558, !DIExpression(), !2562)
    #dbg_value(ptr addrspace(271) %5, !2559, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2562)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 120, !dbg !2568
  %7 = load i32, ptr addrspace(271) %6, align 8, !dbg !2568
  %8 = icmp eq i32 %7, 0, !dbg !2570
  br i1 %8, label %15, label %9, !dbg !2571

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 82, !dbg !2572
  %11 = load i16, ptr addrspace(271) %10, align 2, !dbg !2572
  %12 = sext i16 %11 to i32, !dbg !2573
  %13 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %12, i32 noundef 0) #9, !dbg !2574
  %14 = icmp eq i32 %13, 0, !dbg !2575
  br i1 %14, label %15, label %104, !dbg !2576

15:                                               ; preds = %9, %1
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1456, !dbg !2577
  %17 = load i32, ptr addrspace(271) %16, align 16, !dbg !2577
  %18 = and i32 %17, 256, !dbg !2580
  %19 = icmp eq i32 %18, 0, !dbg !2581
  br i1 %19, label %20, label %67, !dbg !2582

20:                                               ; preds = %15
  %21 = and i32 %17, 4, !dbg !2583
  %22 = icmp eq i32 %21, 0, !dbg !2586
  br i1 %22, label %36, label %23, !dbg !2587

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !2588
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !2590
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !2591
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !2592
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 82, !dbg !2593
  %29 = load i16, ptr addrspace(271) %28, align 2, !dbg !2593
  %30 = sext i16 %29 to i32, !dbg !2594
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !2595
  %32 = load float, ptr addrspace(271) %31, align 16, !dbg !2595
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 100, !dbg !2596
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !2596
  call void @EftAim_Home(ptr noundef nonnull %2, ptr noundef %25, ptr noundef %27, i32 noundef %30, float noundef %32, float noundef %34) #9, !dbg !2597
  call void @Vec4_Copy(ptr noundef %27, ptr noundef nonnull %2) #9, !dbg !2598
  %35 = load i32, ptr addrspace(271) %16, align 16, !dbg !2599
  br label %36, !dbg !2601

36:                                               ; preds = %23, %20
  %37 = phi i32 [ %35, %23 ], [ %17, %20 ], !dbg !2599
  %38 = and i32 %37, 1, !dbg !2602
  %39 = icmp eq i32 %38, 0, !dbg !2603
  br i1 %39, label %64, label %40, !dbg !2604

40:                                               ; preds = %36
  %41 = and i32 %37, 2, !dbg !2605
  %42 = icmp eq i32 %41, 0, !dbg !2608
  br i1 %42, label %49, label %43, !dbg !2609

43:                                               ; preds = %40
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !2610
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !2612
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !2613
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !2614
  call void @Vec4_Copy(ptr noundef %45, ptr noundef %47) #9, !dbg !2615
  %48 = load i32, ptr addrspace(271) %16, align 16, !dbg !2616
  br label %49, !dbg !2618

49:                                               ; preds = %43, %40
  %50 = phi i32 [ %48, %43 ], [ %37, %40 ], !dbg !2616
  %51 = and i32 %50, 16, !dbg !2619
  %52 = icmp eq i32 %51, 0, !dbg !2620
  br i1 %52, label %53, label %61, !dbg !2621

53:                                               ; preds = %49
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !2622
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !2624
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !2625
  %57 = load float, ptr addrspace(271) %56, align 16, !dbg !2625
  call void @Vec3_Scale(ptr noundef nonnull %3, ptr noundef %55, float noundef %57) #9, !dbg !2626
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !2627
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !2628
  call void @Vec3_Add(ptr noundef %59, ptr noundef %59, ptr noundef nonnull %3) #9, !dbg !2629
  %60 = load i32, ptr addrspace(271) %16, align 16, !dbg !2630
  br label %61, !dbg !2631

61:                                               ; preds = %53, %49
  %62 = phi i32 [ %60, %53 ], [ %50, %49 ], !dbg !2630
  %63 = or i32 %62, 2, !dbg !2632
  br label %64, !dbg !2633

64:                                               ; preds = %61, %36
  %65 = phi i32 [ %63, %61 ], [ %37, %36 ], !dbg !2634
  %66 = or i32 %65, 1, !dbg !2635
  store i32 %66, ptr addrspace(271) %16, align 16, !dbg !2636
  br label %67, !dbg !2637

67:                                               ; preds = %64, %15
  %68 = phi i32 [ %66, %64 ], [ %17, %15 ]
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1460, !dbg !2638
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !2639
  %71 = add nsw i32 %70, -1, !dbg !2640
  store i32 %71, ptr addrspace(271) %69, align 4, !dbg !2641
  %72 = icmp slt i32 %70, 2, !dbg !2642
  br i1 %72, label %73, label %75, !dbg !2644

73:                                               ; preds = %67
  %74 = or i32 %68, 16, !dbg !2645
  store i32 %74, ptr addrspace(271) %16, align 16, !dbg !2647
  br label %75, !dbg !2648

75:                                               ; preds = %73, %67
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !2649
  %77 = load i16, ptr addrspace(271) %76, align 16, !dbg !2649
  %78 = sext i16 %77 to i32, !dbg !2650
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !2651
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 16, !dbg !2651
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !2652
  call void @EftKiBlast_SpawnParts(i32 noundef %78, ptr noundef nonnull %0, ptr noundef %81, i32 noundef 0) #11, !dbg !2653
  %82 = load i32, ptr addrspace(271) %16, align 16, !dbg !2654
  %83 = and i32 %82, 32, !dbg !2656
  %84 = icmp eq i32 %83, 0, !dbg !2657
  br i1 %84, label %87, label %85, !dbg !2658

85:                                               ; preds = %75
  %86 = or i32 %82, 64, !dbg !2659
  store i32 %86, ptr addrspace(271) %16, align 16, !dbg !2661
  br label %104, !dbg !2662

87:                                               ; preds = %75
  %88 = and i32 %82, 16, !dbg !2663
  %89 = icmp eq i32 %88, 0, !dbg !2665
  br i1 %89, label %100, label %90, !dbg !2666

90:                                               ; preds = %87
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1480, !dbg !2667
  %92 = load float, ptr addrspace(271) %91, align 8, !dbg !2667
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1484, !dbg !2670
  %94 = load float, ptr addrspace(271) %93, align 4, !dbg !2670
  %95 = fcmp ult float %92, %94, !dbg !2671
  br i1 %95, label %98, label %96, !dbg !2672

96:                                               ; preds = %90
  %97 = or disjoint i32 %82, 32, !dbg !2673
  store i32 %97, ptr addrspace(271) %16, align 16, !dbg !2675
  br label %98, !dbg !2676

98:                                               ; preds = %96, %90
  %99 = fadd float %92, 1.000000e+00, !dbg !2677
  store float %99, ptr addrspace(271) %91, align 8, !dbg !2678
  br label %104, !dbg !2679

100:                                              ; preds = %87
  %101 = load i32, ptr addrspace(271) %6, align 8, !dbg !2680
  %102 = icmp eq i32 %101, 0, !dbg !2682
  br i1 %102, label %104, label %103, !dbg !2683

103:                                              ; preds = %100
  call void @EftKiBlast_AddHitRecord(ptr noundef nonnull %0) #11, !dbg !2684
  br label %104, !dbg !2686

104:                                              ; preds = %85, %100, %103, %98, %9
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1456, !dbg !2687
  %106 = load i32, ptr addrspace(271) %105, align 16, !dbg !2687
  %107 = and i32 %106, 64, !dbg !2689
  %108 = icmp eq i32 %107, 0, !dbg !2690
  br i1 %108, label %111, label %109, !dbg !2691

109:                                              ; preds = %104
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !2692
  %110 = load i32, ptr addrspace(271) %105, align 16, !dbg !2694
  br label %111, !dbg !2696

111:                                              ; preds = %109, %104
  %112 = phi i32 [ %110, %109 ], [ %106, %104 ], !dbg !2694
  %113 = and i32 %112, 16, !dbg !2697
  %114 = icmp eq i32 %113, 0, !dbg !2698
  br i1 %114, label %119, label %115, !dbg !2699

115:                                              ; preds = %111
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1488, !dbg !2700
  %117 = load i32, ptr addrspace(271) %116, align 16, !dbg !2702
  %118 = add nsw i32 %117, 1, !dbg !2703
  store i32 %118, ptr addrspace(271) %116, align 16, !dbg !2704
  br label %119, !dbg !2705

119:                                              ; preds = %115, %111
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2706
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2706
  ret void, !dbg !2707
}

; Function Attrs: noimplicitfloat
declare !dbg !2708 dso_local void @EftAim_Home(ptr noundef, ptr noundef, ptr noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlast_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !2711 {
    #dbg_value(ptr %0, !2713, !DIExpression(), !2715)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2716
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !2717
    #dbg_value(ptr addrspace(271) %3, !2714, !DIExpression(), !2715)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456, !dbg !2718
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !2718
  %6 = and i32 %5, 4096, !dbg !2720
  %7 = icmp eq i32 %6, 0, !dbg !2721
  br i1 %7, label %8, label %15, !dbg !2722

8:                                                ; preds = %1
  %9 = or disjoint i32 %5, 4096, !dbg !2723
  store i32 %9, ptr addrspace(271) %4, align 16, !dbg !2725
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !2726
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 16, !dbg !2726
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2727
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !2728
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2729
  tail call void @EftEmit_KillAll(ptr noundef %12, ptr noundef %14) #9, !dbg !2730
  br label %15, !dbg !2731

15:                                               ; preds = %8, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !2732
  ret void, !dbg !2733
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlast_PostUpdate(ptr noundef %0) local_unnamed_addr #0 !dbg !2734 {
    #dbg_value(ptr %0, !2736, !DIExpression(), !2739)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2740
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !2741
    #dbg_value(ptr addrspace(271) %3, !2737, !DIExpression(), !2739)
    #dbg_value(ptr addrspace(271) %3, !2738, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2739)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !2742
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !2742
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2743
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !2744
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2745
  %9 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %6, ptr noundef %8) #9, !dbg !2746
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1476, !dbg !2747
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !2748
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2749
  %12 = load i32, ptr %11, align 4, !dbg !2749
  %13 = and i32 %12, 63, !dbg !2751
  %14 = icmp eq i32 %13, 0, !dbg !2752
  br i1 %14, label %110, label %15, !dbg !2753

15:                                               ; preds = %1
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1460, !dbg !2754
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !2756
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456, !dbg !2757
  %18 = load i32, ptr addrspace(271) %17, align 16, !dbg !2758
  %19 = or i32 %18, 16, !dbg !2759
  store i32 %19, ptr addrspace(271) %17, align 16, !dbg !2760
  %20 = and i32 %18, 256, !dbg !2761
  %21 = icmp eq i32 %20, 0, !dbg !2763
  br i1 %21, label %22, label %26, !dbg !2764

22:                                               ; preds = %15
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2765
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2767
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2768
  tail call void @Vec3_Copy(ptr noundef %24, ptr noundef nonnull %25) #9, !dbg !2769
  br label %26, !dbg !2770

26:                                               ; preds = %22, %15
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !2771
  %28 = load i16, ptr addrspace(271) %27, align 16, !dbg !2771
  %29 = sext i16 %28 to i32, !dbg !2772
  %30 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !2773
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2774
    #dbg_value(i32 %29, !2287, !DIExpression(), !2775)
    #dbg_value(ptr %0, !2288, !DIExpression(), !2775)
    #dbg_value(ptr %31, !2289, !DIExpression(), !2775)
    #dbg_value(i32 1, !2290, !DIExpression(), !2775)
  %32 = load ptr addrspace(271), ptr %2, align 8, !dbg !2777
    #dbg_value(ptr addrspace(271) %32, !2291, !DIExpression(), !2775)
    #dbg_value(i32 0, !2292, !DIExpression(), !2775)
  %33 = getelementptr inbounds nuw i8, ptr %31, i64 12
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 148
  %35 = addrspacecast ptr addrspace(271) %34 to ptr
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 864
  %37 = addrspacecast ptr addrspace(271) %36 to ptr
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 16
  %39 = addrspacecast ptr addrspace(271) %38 to ptr
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 48
  %41 = addrspacecast ptr addrspace(271) %40 to ptr
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1468
  br label %43, !dbg !2778

43:                                               ; preds = %68, %26
  %44 = phi i64 [ 0, %26 ], [ %69, %68 ]
    #dbg_value(i64 %44, !2292, !DIExpression(), !2775)
  %45 = load ptr addrspace(271), ptr %31, align 4, !dbg !2779
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !2780
  %47 = trunc nuw nsw i64 %44 to i32, !dbg !2781
  %48 = shl nuw nsw i32 1, %47, !dbg !2781
  %49 = and i32 %46, %48, !dbg !2782
  %50 = icmp eq i32 %49, 0, !dbg !2783
  br i1 %50, label %68, label %51, !dbg !2784

51:                                               ; preds = %43
  %52 = getelementptr inbounds nuw %struct.EftRPart, ptr %33, i64 %44, !dbg !2785
  %53 = load ptr addrspace(271), ptr %52, align 4, !dbg !2786
    #dbg_value(ptr addrspace(271) %53, !2294, !DIExpression(), !2787)
    #dbg_value(i32 0, !2293, !DIExpression(), !2775)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1
  %55 = load i8, ptr addrspace(271) %54, align 1, !dbg !2788
  %56 = icmp eq i8 %55, 0, !dbg !2789
  br i1 %56, label %68, label %57, !dbg !2790

57:                                               ; preds = %51, %63
  %58 = phi i32 [ %64, %63 ], [ 0, %51 ]
    #dbg_value(i32 %58, !2293, !DIExpression(), !2775)
  %59 = tail call i32 @EftEmit_GetResetFlags(ptr noundef nonnull %31, ptr noundef %35, i32 noundef %47, i32 noundef %58) #9, !dbg !2791
    #dbg_value(i32 %59, !2299, !DIExpression(), !2792)
  %60 = icmp eq i32 %59, 0, !dbg !2793
  br i1 %60, label %63, label %61, !dbg !2794

61:                                               ; preds = %57
  %62 = load float, ptr addrspace(271) %42, align 4, !dbg !2795
  tail call void @EftEmit_Spawn(ptr noundef nonnull %31, ptr noundef %35, ptr noundef %37, ptr noundef %39, ptr noundef %41, i32 noundef %29, i32 noundef 0, i32 noundef 0, i32 noundef %47, i32 noundef %58, i32 noundef %59, float noundef %62) #9, !dbg !2796
  br label %63, !dbg !2797

63:                                               ; preds = %61, %57
  %64 = add nuw nsw i32 %58, 1, !dbg !2798
    #dbg_value(i32 %64, !2293, !DIExpression(), !2775)
  %65 = load i8, ptr addrspace(271) %54, align 1, !dbg !2788
  %66 = zext i8 %65 to i32, !dbg !2799
  %67 = icmp samesign ult i32 %64, %66, !dbg !2800
  br i1 %67, label %57, label %68, !dbg !2801, !llvm.loop !2802

68:                                               ; preds = %63, %51, %43
  %69 = add nuw nsw i64 %44, 1, !dbg !2805
    #dbg_value(i64 %69, !2292, !DIExpression(), !2775)
  %70 = icmp eq i64 %69, 19, !dbg !2806
  br i1 %70, label %71, label %43, !dbg !2807, !llvm.loop !2808

71:                                               ; preds = %68
  %72 = load i32, ptr addrspace(271) %17, align 16, !dbg !2811
  %73 = and i32 %72, 256, !dbg !2813
  %74 = icmp eq i32 %73, 0, !dbg !2814
  br i1 %74, label %75, label %107, !dbg !2815

75:                                               ; preds = %71
  %76 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !2816
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !2818
    #dbg_value(i16 poison, !2356, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2819)
    #dbg_value(ptr %0, !2357, !DIExpression(), !2819)
    #dbg_value(ptr %77, !2358, !DIExpression(), !2819)
  %78 = load ptr addrspace(271), ptr %2, align 8, !dbg !2821
    #dbg_value(ptr addrspace(271) %78, !2359, !DIExpression(), !2819)
  %79 = load ptr addrspace(271), ptr %77, align 4, !dbg !2822
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !2823
  %81 = and i32 %80, 131072, !dbg !2824
  %82 = icmp eq i32 %81, 0, !dbg !2825
  br i1 %82, label %107, label %83, !dbg !2826

83:                                               ; preds = %75
  %84 = getelementptr inbounds nuw i8, ptr %77, i64 284, !dbg !2827
  %85 = addrspacecast ptr %84 to ptr addrspace(271), !dbg !2828
    #dbg_value(ptr addrspace(271) %85, !2361, !DIExpression(), !2829)
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !2830
    #dbg_value(ptr addrspace(271) %86, !2365, !DIExpression(), !2829)
    #dbg_value(i32 0, !2360, !DIExpression(), !2819)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 1
  %88 = load i8, ptr addrspace(271) %87, align 1, !dbg !2831
  %89 = icmp eq i8 %88, 0, !dbg !2832
  br i1 %89, label %107, label %90, !dbg !2833

90:                                               ; preds = %83
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 468
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 8
  br label %93, !dbg !2833

93:                                               ; preds = %93, %90
  %94 = phi i32 [ 0, %90 ], [ %101, %93 ]
    #dbg_value(i32 %94, !2360, !DIExpression(), !2819)
  %95 = load i8, ptr addrspace(271) %92, align 4, !dbg !2834
  %96 = zext i8 %95 to i32, !dbg !2835
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 %94, !dbg !2836
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 %96, !dbg !2836
  %99 = load i8, ptr addrspace(271) %98, align 1, !dbg !2837
  %100 = or i8 %99, -128, !dbg !2838
  store i8 %100, ptr addrspace(271) %98, align 1, !dbg !2839
  %101 = add nuw nsw i32 %94, 1, !dbg !2840
    #dbg_value(i32 %101, !2360, !DIExpression(), !2819)
  %102 = load i8, ptr addrspace(271) %87, align 1, !dbg !2831
  %103 = zext i8 %102 to i32, !dbg !2841
  %104 = icmp samesign ult i32 %101, %103, !dbg !2842
  br i1 %104, label %93, label %105, !dbg !2843, !llvm.loop !2844

105:                                              ; preds = %93
  %106 = load i32, ptr addrspace(271) %17, align 16, !dbg !2847
  br label %107, !dbg !2847

107:                                              ; preds = %105, %83, %75, %71
  %108 = phi i32 [ %106, %105 ], [ %72, %83 ], [ %72, %75 ], [ %72, %71 ], !dbg !2847
  %109 = or i32 %108, 256, !dbg !2848
  store i32 %109, ptr addrspace(271) %17, align 16, !dbg !2849
  br label %208, !dbg !2850

110:                                              ; preds = %1
  %111 = and i32 %12, 192, !dbg !2851
  %112 = icmp eq i32 %111, 0, !dbg !2853
  br i1 %112, label %208, label %113, !dbg !2854

113:                                              ; preds = %110
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456, !dbg !2855
  %115 = load i32, ptr addrspace(271) %114, align 16, !dbg !2855
  %116 = and i32 %115, 8, !dbg !2858
  %117 = icmp eq i32 %116, 0, !dbg !2859
  br i1 %117, label %118, label %208, !dbg !2860

118:                                              ; preds = %113
  %119 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2861
  tail call void @EftKiBlast_Turn(ptr noundef nonnull %0, ptr noundef %119) #11, !dbg !2863
  %120 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2864
  %121 = load float, ptr %120, align 16, !dbg !2865
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2866
  store float %121, ptr addrspace(271) %122, align 16, !dbg !2867
  %123 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2868
  %124 = load float, ptr %123, align 4, !dbg !2869
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !2870
  store float %124, ptr addrspace(271) %125, align 4, !dbg !2871
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2872
  %127 = load float, ptr %126, align 8, !dbg !2873
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !2874
  store float %127, ptr addrspace(271) %128, align 8, !dbg !2875
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !2876
  %130 = load i16, ptr addrspace(271) %129, align 16, !dbg !2876
  %131 = sext i16 %130 to i32, !dbg !2877
  %132 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !2878
  %133 = addrspacecast ptr addrspace(271) %132 to ptr, !dbg !2879
    #dbg_value(i32 %131, !2287, !DIExpression(), !2880)
    #dbg_value(ptr %0, !2288, !DIExpression(), !2880)
    #dbg_value(ptr %133, !2289, !DIExpression(), !2880)
    #dbg_value(i32 1, !2290, !DIExpression(), !2880)
  %134 = load ptr addrspace(271), ptr %2, align 8, !dbg !2882
    #dbg_value(ptr addrspace(271) %134, !2291, !DIExpression(), !2880)
    #dbg_value(i32 0, !2292, !DIExpression(), !2880)
  %135 = getelementptr inbounds nuw i8, ptr %133, i64 12
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 148
  %137 = addrspacecast ptr addrspace(271) %136 to ptr
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 864
  %139 = addrspacecast ptr addrspace(271) %138 to ptr
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 16
  %141 = addrspacecast ptr addrspace(271) %140 to ptr
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 48
  %143 = addrspacecast ptr addrspace(271) %142 to ptr
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 1468
  br label %145, !dbg !2883

145:                                              ; preds = %170, %118
  %146 = phi i64 [ 0, %118 ], [ %171, %170 ]
    #dbg_value(i64 %146, !2292, !DIExpression(), !2880)
  %147 = load ptr addrspace(271), ptr %133, align 4, !dbg !2884
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !2885
  %149 = trunc nuw nsw i64 %146 to i32, !dbg !2886
  %150 = shl nuw nsw i32 1, %149, !dbg !2886
  %151 = and i32 %148, %150, !dbg !2887
  %152 = icmp eq i32 %151, 0, !dbg !2888
  br i1 %152, label %170, label %153, !dbg !2889

153:                                              ; preds = %145
  %154 = getelementptr inbounds nuw %struct.EftRPart, ptr %135, i64 %146, !dbg !2890
  %155 = load ptr addrspace(271), ptr %154, align 4, !dbg !2891
    #dbg_value(ptr addrspace(271) %155, !2294, !DIExpression(), !2892)
    #dbg_value(i32 0, !2293, !DIExpression(), !2880)
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 1
  %157 = load i8, ptr addrspace(271) %156, align 1, !dbg !2893
  %158 = icmp eq i8 %157, 0, !dbg !2894
  br i1 %158, label %170, label %159, !dbg !2895

159:                                              ; preds = %153, %165
  %160 = phi i32 [ %166, %165 ], [ 0, %153 ]
    #dbg_value(i32 %160, !2293, !DIExpression(), !2880)
  %161 = tail call i32 @EftEmit_GetResetFlags(ptr noundef nonnull %133, ptr noundef %137, i32 noundef %149, i32 noundef %160) #9, !dbg !2896
    #dbg_value(i32 %161, !2299, !DIExpression(), !2897)
  %162 = icmp eq i32 %161, 0, !dbg !2898
  br i1 %162, label %165, label %163, !dbg !2899

163:                                              ; preds = %159
  %164 = load float, ptr addrspace(271) %144, align 4, !dbg !2900
  tail call void @EftEmit_Spawn(ptr noundef nonnull %133, ptr noundef %137, ptr noundef %139, ptr noundef %141, ptr noundef %143, i32 noundef %131, i32 noundef 0, i32 noundef 0, i32 noundef %149, i32 noundef %160, i32 noundef %161, float noundef %164) #9, !dbg !2901
  br label %165, !dbg !2902

165:                                              ; preds = %163, %159
  %166 = add nuw nsw i32 %160, 1, !dbg !2903
    #dbg_value(i32 %166, !2293, !DIExpression(), !2880)
  %167 = load i8, ptr addrspace(271) %156, align 1, !dbg !2893
  %168 = zext i8 %167 to i32, !dbg !2904
  %169 = icmp samesign ult i32 %166, %168, !dbg !2905
  br i1 %169, label %159, label %170, !dbg !2906, !llvm.loop !2907

170:                                              ; preds = %165, %153, %145
  %171 = add nuw nsw i64 %146, 1, !dbg !2910
    #dbg_value(i64 %171, !2292, !DIExpression(), !2880)
  %172 = icmp eq i64 %171, 19, !dbg !2911
  br i1 %172, label %173, label %145, !dbg !2912, !llvm.loop !2913

173:                                              ; preds = %170
  %174 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !2916
  %175 = addrspacecast ptr addrspace(271) %174 to ptr, !dbg !2917
    #dbg_value(i16 poison, !2356, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2918)
    #dbg_value(ptr %0, !2357, !DIExpression(), !2918)
    #dbg_value(ptr %175, !2358, !DIExpression(), !2918)
  %176 = load ptr addrspace(271), ptr %2, align 8, !dbg !2920
    #dbg_value(ptr addrspace(271) %176, !2359, !DIExpression(), !2918)
  %177 = load ptr addrspace(271), ptr %175, align 4, !dbg !2921
  %178 = load i32, ptr addrspace(271) %177, align 4, !dbg !2922
  %179 = and i32 %178, 131072, !dbg !2923
  %180 = icmp eq i32 %179, 0, !dbg !2924
  br i1 %180, label %203, label %181, !dbg !2925

181:                                              ; preds = %173
  %182 = getelementptr inbounds nuw i8, ptr %175, i64 284, !dbg !2926
  %183 = addrspacecast ptr %182 to ptr addrspace(271), !dbg !2927
    #dbg_value(ptr addrspace(271) %183, !2361, !DIExpression(), !2928)
  %184 = load ptr addrspace(271), ptr addrspace(271) %183, align 4, !dbg !2929
    #dbg_value(ptr addrspace(271) %184, !2365, !DIExpression(), !2928)
    #dbg_value(i32 0, !2360, !DIExpression(), !2918)
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 1
  %186 = load i8, ptr addrspace(271) %185, align 1, !dbg !2930
  %187 = icmp eq i8 %186, 0, !dbg !2931
  br i1 %187, label %203, label %188, !dbg !2932

188:                                              ; preds = %181
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 468
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 8
  br label %191, !dbg !2932

191:                                              ; preds = %191, %188
  %192 = phi i32 [ 0, %188 ], [ %199, %191 ]
    #dbg_value(i32 %192, !2360, !DIExpression(), !2918)
  %193 = load i8, ptr addrspace(271) %190, align 4, !dbg !2933
  %194 = zext i8 %193 to i32, !dbg !2934
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 %192, !dbg !2935
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 %194, !dbg !2935
  %197 = load i8, ptr addrspace(271) %196, align 1, !dbg !2936
  %198 = or i8 %197, -128, !dbg !2937
  store i8 %198, ptr addrspace(271) %196, align 1, !dbg !2938
  %199 = add nuw nsw i32 %192, 1, !dbg !2939
    #dbg_value(i32 %199, !2360, !DIExpression(), !2918)
  %200 = load i8, ptr addrspace(271) %185, align 1, !dbg !2930
  %201 = zext i8 %200 to i32, !dbg !2940
  %202 = icmp samesign ult i32 %199, %201, !dbg !2941
  br i1 %202, label %191, label %203, !dbg !2942, !llvm.loop !2943

203:                                              ; preds = %191, %173, %181
  %204 = load i32, ptr addrspace(271) %114, align 16, !dbg !2946
  %205 = or i32 %204, 512, !dbg !2947
  store i32 %205, ptr addrspace(271) %114, align 16, !dbg !2948
  %206 = load i32, ptr %11, align 4, !dbg !2949
  %207 = and i32 %206, -193, !dbg !2950
  store i32 %207, ptr %11, align 4, !dbg !2951
  br label %208, !dbg !2952

208:                                              ; preds = %110, %203, %113, %107
  ret void, !dbg !2953
}

; Function Attrs: noimplicitfloat
declare !dbg !2954 dso_local void @Vec3_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlast_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2955 {
    #dbg_value(ptr %0, !2957, !DIExpression(), !2959)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2960
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !2961
    #dbg_value(ptr addrspace(271) %3, !2958, !DIExpression(), !2959)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 82, !dbg !2962
  %5 = load i16, ptr addrspace(271) %4, align 2, !dbg !2962
  %6 = sext i16 %5 to i32, !dbg !2964
  %7 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %6, i32 noundef 0) #9, !dbg !2965
  ret void, !dbg !2966
}

; Function Attrs: noimplicitfloat
declare !dbg !2967 dso_local i32 @BtlScene_IsEffectHidden(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlastMgr_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !2968 {
    #dbg_value(ptr %0, !2970, !DIExpression(), !2981)
    #dbg_value(ptr %1, !2971, !DIExpression(), !2981)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2982
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !2983
    #dbg_value(ptr addrspace(271) %4, !2972, !DIExpression(), !2981)
    #dbg_value(i64 804, !2978, !DIExpression(), !2984)
  %5 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !2985
    #dbg_value(i32 %5, !2980, !DIExpression(), !2984)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 804) #9, !dbg !2986
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2987
  store ptr addrspace(271) %7, ptr addrspace(271) %4, align 4, !dbg !2988
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 804) #9, !dbg !2989
    #dbg_value(i32 4, !2975, !DIExpression(), !2981)
  %9 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2990
    #dbg_value(ptr addrspace(271) %9, !2973, !DIExpression(), !2981)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2991
  %11 = load i32, ptr %10, align 4, !dbg !2991
  %12 = icmp eq i32 %11, 1, !dbg !2993
  %13 = select i1 %12, i32 3, i32 4
    #dbg_value(i32 %13, !2975, !DIExpression(), !2981)
    #dbg_value(i32 poison, !2976, !DIExpression(), !2981)
  %14 = load i32, ptr %1, align 4, !dbg !2994
  %15 = tail call ptr @BtlScene_GetCharPackEntry(i32 noundef %14, i32 noundef %13) #9, !dbg !2995
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !2996
    #dbg_value(ptr addrspace(271) %16, !2974, !DIExpression(), !2981)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 800, !dbg !2997
  store ptr addrspace(271) %16, ptr addrspace(271) %17, align 4, !dbg !2998
  %18 = icmp eq ptr addrspace(271) %16, null, !dbg !2999
  br i1 %18, label %21, label %19, !dbg !3001

19:                                               ; preds = %2
  %20 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !3002
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %20, i32 noundef 0, ptr noundef %15, i32 noundef 2, i32 noundef 1) #9, !dbg !3004
  br label %21, !dbg !3005

21:                                               ; preds = %19, %2
  %22 = select i1 %12, i32 20, i32 10
    #dbg_value(i32 %22, !2976, !DIExpression(), !2981)
  %23 = tail call ptr @BtlTask_CreateChildList(ptr noundef nonnull %0, i32 noundef %22, i32 noundef 1504) #9, !dbg !3006
    #dbg_value(ptr addrspace(271) poison, !2977, !DIExpression(), !2981)
  %24 = load i32, ptr %1, align 4, !dbg !3007
  %25 = load i32, ptr %10, align 4, !dbg !3008
  tail call void @EftChar_SetList(i32 noundef %24, i32 noundef %25, ptr noundef %23) #9, !dbg !3009
  ret void, !dbg !3010
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlastMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3011 {
    #dbg_value(ptr %0, !3013, !DIExpression(), !3020)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3021
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3022
    #dbg_value(ptr addrspace(271) %3, !3014, !DIExpression(), !3020)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !3023
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !3025
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3025
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !3026
  br i1 %7, label %11, label %8, !dbg !3027

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3028
  tail call void @EftEmit_FreeSet(ptr noundef %9) #9, !dbg !3030
  %10 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !3031
  br label %11, !dbg !3032

11:                                               ; preds = %8, %1
  %12 = phi ptr addrspace(271) [ %10, %8 ], [ %4, %1 ], !dbg !3031
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !3033
  br i1 %13, label %17, label %14, !dbg !3034

14:                                               ; preds = %11
    #dbg_value(ptr addrspace(271) %12, !3015, !DIExpression(), !3035)
  %15 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !3036
    #dbg_value(i32 %15, !3019, !DIExpression(), !3035)
  %16 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !3037
  tail call void @BtlPool_Free(i32 noundef %15, ptr noundef %16) #9, !dbg !3038
  br label %17, !dbg !3039

17:                                               ; preds = %14, %11
  ret void, !dbg !3040
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlastMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3041 {
    #dbg_value(ptr %0, !3043, !DIExpression(), !3045)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3046
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3047
    #dbg_value(ptr addrspace(271) %3, !3044, !DIExpression(), !3045)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !3048
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !3050
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3050
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !3051
  br i1 %7, label %10, label %8, !dbg !3052

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3053
  tail call void @EftEmit_BeginFrame(ptr noundef %9) #9, !dbg !3055
  br label %10, !dbg !3056

10:                                               ; preds = %8, %1
  ret void, !dbg !3057
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBlast_Fire(ptr dead_on_return noundef %0) local_unnamed_addr #0 !dbg !3058 {
    #dbg_value(ptr %0, !3062, !DIExpression(DW_OP_deref), !3064)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !3065
  %3 = load i16, ptr %2, align 2, !dbg !3065
  %4 = sext i16 %3 to i32, !dbg !3066
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 26, !dbg !3067
  %6 = load i8, ptr %5, align 2, !dbg !3067
  %7 = icmp eq i8 %6, 0, !dbg !3068
  %8 = select i1 %7, i32 1, i32 2, !dbg !3069
  %9 = tail call ptr @EftChar_GetList(i32 noundef %4, i32 noundef %8) #9, !dbg !3070
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !3071
    #dbg_value(ptr addrspace(271) %10, !3063, !DIExpression(), !3064)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !3072
  br i1 %11, label %14, label %12, !dbg !3074

12:                                               ; preds = %1
  %13 = tail call ptr @BtlTaskList_AddTail(ptr noundef %9, ptr noundef nonnull @gEftKiBlastClass, ptr noundef nonnull %0) #9, !dbg !3075
  br label %14, !dbg !3077

14:                                               ; preds = %12, %1
  ret void, !dbg !3078
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @EftKiBlast_Ret1A() local_unnamed_addr #6 !dbg !3079 {
  ret i32 1, !dbg !3080
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @EftKiBlast_Ret1B() local_unnamed_addr #6 !dbg !3081 {
  ret i32 1, !dbg !3082
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastCharge_SpawnParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !3083 {
    #dbg_value(i32 %0, !3085, !DIExpression(), !3124)
    #dbg_value(ptr %1, !3086, !DIExpression(), !3124)
    #dbg_value(ptr %2, !3087, !DIExpression(), !3124)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !3125
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !3126
    #dbg_value(ptr addrspace(271) %5, !3088, !DIExpression(), !3124)
    #dbg_value(i32 0, !3114, !DIExpression(), !3124)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 68
  %8 = addrspacecast ptr addrspace(271) %7 to ptr
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1376
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1388
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 784
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = addrspacecast ptr addrspace(271) %5 to ptr
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16
  %15 = addrspacecast ptr addrspace(271) %14 to ptr
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1384
  br label %17, !dbg !3127

17:                                               ; preds = %3, %45
  %18 = phi i64 [ 0, %3 ], [ %46, %45 ]
    #dbg_value(i64 %18, !3114, !DIExpression(), !3124)
  %19 = load ptr addrspace(271), ptr %2, align 4, !dbg !3128
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !3129
  %21 = trunc nuw nsw i64 %18 to i32, !dbg !3130
  %22 = shl nuw nsw i32 1, %21, !dbg !3130
  %23 = and i32 %20, %22, !dbg !3131
  %24 = icmp eq i32 %23, 0, !dbg !3132
  br i1 %24, label %45, label %25, !dbg !3133

25:                                               ; preds = %17
  %26 = getelementptr inbounds nuw %struct.EftRPart, ptr %6, i64 %18, !dbg !3134
  %27 = load ptr addrspace(271), ptr %26, align 4, !dbg !3135
    #dbg_value(ptr addrspace(271) %27, !3116, !DIExpression(), !3136)
    #dbg_value(i32 0, !3115, !DIExpression(), !3124)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !3137
  %30 = icmp eq i8 %29, 0, !dbg !3138
  br i1 %30, label %45, label %31, !dbg !3139

31:                                               ; preds = %25, %40
  %32 = phi i32 [ %41, %40 ], [ 0, %25 ]
    #dbg_value(i32 %32, !3115, !DIExpression(), !3124)
  %33 = load i32, ptr addrspace(271) %9, align 16, !dbg !3140
  %34 = and i32 %33, 2, !dbg !3141
  %35 = load i32, ptr addrspace(271) %10, align 4, !dbg !3142
  %36 = tail call i32 @EftEmit_GetFlagsFromMask(ptr noundef nonnull %2, ptr noundef %8, i32 noundef %0, i32 noundef %21, i32 noundef %32, i32 noundef %34, i32 noundef 0, i32 noundef %35) #9, !dbg !3143
    #dbg_value(i32 %36, !3121, !DIExpression(), !3144)
  %37 = icmp eq i32 %36, 0, !dbg !3145
  br i1 %37, label %40, label %38, !dbg !3147

38:                                               ; preds = %31
  %39 = load float, ptr addrspace(271) %16, align 8, !dbg !3148
  tail call void @EftEmit_Spawn(ptr noundef nonnull %2, ptr noundef %8, ptr noundef %12, ptr noundef %13, ptr noundef %15, i32 noundef %0, i32 noundef 0, i32 noundef 0, i32 noundef %21, i32 noundef %32, i32 noundef %36, float noundef %39) #9, !dbg !3150
  br label %40, !dbg !3151

40:                                               ; preds = %38, %31
  %41 = add nuw nsw i32 %32, 1, !dbg !3152
    #dbg_value(i32 %41, !3115, !DIExpression(), !3124)
  %42 = load i8, ptr addrspace(271) %28, align 1, !dbg !3137
  %43 = zext i8 %42 to i32, !dbg !3153
  %44 = icmp samesign ult i32 %41, %43, !dbg !3154
  br i1 %44, label %31, label %45, !dbg !3155, !llvm.loop !3156

45:                                               ; preds = %40, %25, %17
  %46 = add nuw nsw i64 %18, 1, !dbg !3159
    #dbg_value(i64 %46, !3114, !DIExpression(), !3124)
  %47 = icmp eq i64 %46, 19, !dbg !3160
  br i1 %47, label %48, label %17, !dbg !3161, !llvm.loop !3162

48:                                               ; preds = %45
  ret void, !dbg !3165
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastCharge_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !3166 {
    #dbg_value(ptr %0, !3171, !DIExpression(), !3176)
    #dbg_value(ptr %1, !3172, !DIExpression(), !3176)
  %3 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #9, !dbg !3177
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !3178
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !3179
    #dbg_value(ptr addrspace(271) %5, !3173, !DIExpression(), !3176)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3180
  %7 = load ptr addrspace(271), ptr %6, align 8, !dbg !3181
    #dbg_value(ptr addrspace(271) %7, !3174, !DIExpression(), !3176)
  %8 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3182
    #dbg_value(ptr addrspace(271) %8, !3175, !DIExpression(), !3176)
  %9 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3183
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 1408) #9, !dbg !3184
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !3185
  %p32fix.5 = addrspacecast ptr addrspace(271) %11 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %p32fix.5, ptr noundef nonnull align 16 dereferenceable(32) %1, i64 32, i1 false), !dbg !3186
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3187
  %13 = load i32, ptr %12, align 16, !dbg !3187
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !3188
  %15 = load i32, ptr %14, align 4, !dbg !3188
  tail call void @BtlCharApi_GetNodePos(i32 noundef %13, i32 noundef %15, ptr noundef %9) #9, !dbg !3189
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !3190
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !3191
  %18 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !3192
  tail call void @Vec4_Copy(ptr noundef %17, ptr noundef %18) #9, !dbg !3193
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1376, !dbg !3194
  %20 = load i32, ptr addrspace(271) %19, align 16, !dbg !3195
  %21 = or i32 %20, 1, !dbg !3196
  store i32 %21, ptr addrspace(271) %19, align 16, !dbg !3197
  %22 = load i32, ptr %12, align 16, !dbg !3198
  %23 = tail call float @BtlCharApi_GetHeight(i32 noundef %22) #9, !dbg !3199
  %24 = fdiv float %23, 0x4033599980000000, !dbg !3200
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1384, !dbg !3201
  %26 = fcmp olt float %24, 5.000000e-01, !dbg !3202
  %27 = select i1 %26, float 5.000000e-01, float %24, !dbg !3204
  store float %27, ptr addrspace(271) %25, align 8, !dbg !3176
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 56, !dbg !3205
  %29 = load i32, ptr addrspace(271) %28, align 8, !dbg !3206
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1380, !dbg !3207
  store i32 %29, ptr addrspace(271) %30, align 4, !dbg !3208
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !3209
  store ptr addrspace(271) %8, ptr addrspace(271) %31, align 16, !dbg !3210
  %32 = icmp eq ptr addrspace(271) %8, null, !dbg !3211
  br i1 %32, label %33, label %34, !dbg !3213

33:                                               ; preds = %2
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !3214
  br label %59, !dbg !3216

34:                                               ; preds = %2
  %35 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3217
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 68, !dbg !3218
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !3219
  tail call void @EftEmit_InitState(ptr noundef %35, ptr noundef %37) #9, !dbg !3220
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1388, !dbg !3221
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !3222
  %40 = or i32 %39, 1, !dbg !3223
  store i32 %40, ptr addrspace(271) %38, align 4, !dbg !3224
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 784, !dbg !3225
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !3226
  %43 = load i32, ptr %14, align 4, !dbg !3227
  tail call void @EftEmit_SetNode(ptr noundef %42, i32 noundef 0, i32 noundef %43, ptr noundef null) #9, !dbg !3228
  %44 = load ptr addrspace(271), ptr addrspace(271) %31, align 16, !dbg !3229
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !3230
  %46 = tail call i32 @EftEmit_GetEndFrames(ptr noundef %45) #9, !dbg !3231
  %47 = sitofp i32 %46 to float, !dbg !3232
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1396, !dbg !3233
  store float %47, ptr addrspace(271) %48, align 4, !dbg !3234
  %49 = load i32, ptr %12, align 16, !dbg !3235
  %50 = icmp eq i32 %49, 0, !dbg !3236
  br i1 %50, label %57, label %51, !dbg !3237

51:                                               ; preds = %34
  %52 = add i32 %49, -2, !dbg !3238
  %53 = icmp ult i32 %52, 14, !dbg !3239
  br i1 %53, label %54, label %57, !dbg !3240

54:                                               ; preds = %51
  %55 = shl nuw nsw i32 %49, 20, !dbg !3241
  %56 = add nsw i32 %55, -1048576, !dbg !3241
  br label %57, !dbg !3242

57:                                               ; preds = %54, %51, %34
  %58 = phi i32 [ 2048, %34 ], [ %56, %54 ], [ 4096, %51 ], !dbg !3243
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %58) #9, !dbg !3244
  br label %59, !dbg !3245

59:                                               ; preds = %57, %33
  ret void, !dbg !3246
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastCharge_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3247 {
    #dbg_value(ptr %0, !3249, !DIExpression(), !3253)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3254
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3255
    #dbg_value(ptr addrspace(271) %3, !3250, !DIExpression(), !3253)
    #dbg_value(ptr addrspace(271) %3, !3251, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !3253)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !3256
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !3256
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3258
  br i1 %6, label %11, label %7, !dbg !3259

7:                                                ; preds = %1
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !3260
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 68, !dbg !3262
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !3263
  tail call void @EftEmit_TermState(ptr noundef %8, ptr noundef %10) #9, !dbg !3264
  br label %11, !dbg !3265

11:                                               ; preds = %7, %1
    #dbg_value(ptr addrspace(271) %3, !3251, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !3253)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !3266
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !3266
  tail call void @EftCharSlot_Clear1(i32 noundef %13) #9, !dbg !3267
  ret void, !dbg !3268
}

; Function Attrs: noimplicitfloat
declare !dbg !3269 dso_local void @EftCharSlot_Clear1(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastCharge_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !3270 {
    #dbg_value(ptr %0, !3272, !DIExpression(), !3276)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3277
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3278
    #dbg_value(ptr addrspace(271) %3, !3273, !DIExpression(), !3276)
    #dbg_value(ptr addrspace(271) %3, !3274, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !3276)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !3279
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !3279
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3281
  br i1 %6, label %7, label %8, !dbg !3282

7:                                                ; preds = %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !3283
  br label %54, !dbg !3285

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !3286
  %10 = load i32, ptr addrspace(271) %9, align 16, !dbg !3286
  %11 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %10, i32 noundef 0) #9, !dbg !3288
  %12 = icmp eq i32 %11, 0, !dbg !3289
  br i1 %12, label %17, label %13, !dbg !3290

13:                                               ; preds = %8
  %14 = load i32, ptr addrspace(271) %9, align 16, !dbg !3291
  %15 = tail call i32 @Port_StoryChargeHandActive(i32 noundef %14) #9, !dbg !3292
  %16 = icmp eq i32 %15, 0, !dbg !3293
  br i1 %16, label %39, label %17, !dbg !3294

17:                                               ; preds = %13, %8
  %18 = load i32, ptr addrspace(271) %9, align 16, !dbg !3295
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !3297
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !3297
  %21 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3298
  tail call void @BtlCharApi_GetNodePos(i32 noundef %18, i32 noundef %20, ptr noundef %21) #9, !dbg !3299
  %22 = load i32, ptr addrspace(271) %9, align 16, !dbg !3300
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 784, !dbg !3301
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !3302
  tail call void @EftEmit_RefreshFixedNodes(i32 noundef %22, ptr noundef %24) #9, !dbg !3303
  %25 = load i32, ptr addrspace(271) %9, align 16, !dbg !3304
  %26 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !3305
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !3306
  tail call void @EftBlastCharge_SpawnParts(i32 noundef %25, ptr noundef nonnull %0, ptr noundef %27) #11, !dbg !3307
  %28 = load i32, ptr addrspace(271) %9, align 16, !dbg !3308
  %29 = tail call i32 @BtlCharApi_IsChargingKiBlast(i32 noundef %28) #9, !dbg !3310
  %30 = icmp eq i32 %29, 0, !dbg !3311
  br i1 %30, label %31, label %39, !dbg !3312

31:                                               ; preds = %17
  %32 = load i32, ptr addrspace(271) %9, align 16, !dbg !3313
  %33 = tail call i32 @Port_StoryChargeHandActive(i32 noundef %32) #9, !dbg !3314
  %34 = icmp eq i32 %33, 0, !dbg !3315
  br i1 %34, label %35, label %39, !dbg !3316

35:                                               ; preds = %31
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1376, !dbg !3317
  %37 = load i32, ptr addrspace(271) %36, align 16, !dbg !3319
  %38 = or i32 %37, 2, !dbg !3320
  store i32 %38, ptr addrspace(271) %36, align 16, !dbg !3321
  br label %39, !dbg !3322

39:                                               ; preds = %17, %31, %35, %13
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1376, !dbg !3323
  %41 = load i32, ptr addrspace(271) %40, align 16, !dbg !3323
  %42 = and i32 %41, 4, !dbg !3325
  %43 = icmp eq i32 %42, 0, !dbg !3326
  br i1 %43, label %45, label %44, !dbg !3327

44:                                               ; preds = %39
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !3328
    #dbg_value(i32 1, !3275, !DIExpression(), !3276)
  br label %54, !dbg !3330

45:                                               ; preds = %39
  %46 = and i32 %41, 2, !dbg !3331
  %47 = icmp eq i32 %46, 0, !dbg !3333
  br i1 %47, label %54, label %48, !dbg !3334

48:                                               ; preds = %45
  %49 = load i32, ptr addrspace(271) %9, align 16, !dbg !3335
  %50 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !3337
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !3338
  tail call void @EftBlastCharge_SpawnParts(i32 noundef %49, ptr noundef nonnull %0, ptr noundef %51) #11, !dbg !3339
  %52 = load i32, ptr addrspace(271) %40, align 16, !dbg !3340
  %53 = or i32 %52, 4, !dbg !3341
  store i32 %53, ptr addrspace(271) %40, align 16, !dbg !3342
  br label %54, !dbg !3343

54:                                               ; preds = %44, %48, %45, %7
  ret void, !dbg !3344
}

; Function Attrs: noimplicitfloat
declare !dbg !3345 dso_local i32 @Port_StoryChargeHandActive(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3348 dso_local i32 @BtlCharApi_IsChargingKiBlast(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastCharge_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !3349 {
    #dbg_value(ptr %0, !3351, !DIExpression(), !3352)
  tail call void @BtlTask_SetDead(ptr noundef %0) #9, !dbg !3353
  ret void, !dbg !3354
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastCharge_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3355 {
    #dbg_value(ptr %0, !3357, !DIExpression(), !3359)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3360
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3361
    #dbg_value(ptr addrspace(271) %3, !3358, !DIExpression(), !3359)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1376, !dbg !3362
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !3362
  %6 = and i32 %5, 8, !dbg !3364
  %7 = icmp eq i32 %6, 0, !dbg !3365
  br i1 %7, label %17, label %8, !dbg !3366

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !3367
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 16, !dbg !3367
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3369
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 68, !dbg !3370
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !3371
  %14 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %11, ptr noundef %13) #9, !dbg !3372
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1388, !dbg !3373
  store i32 0, ptr addrspace(271) %15, align 4, !dbg !3374
  %16 = load i32, ptr addrspace(271) %4, align 16, !dbg !3375
  br label %17, !dbg !3376

17:                                               ; preds = %8, %1
  %18 = phi i32 [ %16, %8 ], [ %5, %1 ], !dbg !3375
  %19 = or i32 %18, 8, !dbg !3377
  store i32 %19, ptr addrspace(271) %4, align 16, !dbg !3378
  ret void, !dbg !3379
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBlastCharge_Draw() local_unnamed_addr #6 !dbg !3380 {
  ret void, !dbg !3381
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastChargeMgr_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !3382 {
    #dbg_value(ptr %0, !3384, !DIExpression(), !3393)
    #dbg_value(ptr %1, !3385, !DIExpression(), !3393)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3394
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !3395
    #dbg_value(ptr addrspace(271) %4, !3386, !DIExpression(), !3393)
    #dbg_value(i64 804, !3390, !DIExpression(), !3396)
  %5 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !3397
    #dbg_value(i32 %5, !3392, !DIExpression(), !3396)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 804) #9, !dbg !3398
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3399
  store ptr addrspace(271) %7, ptr addrspace(271) %4, align 4, !dbg !3400
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 804) #9, !dbg !3401
  %9 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3402
    #dbg_value(ptr addrspace(271) %9, !3387, !DIExpression(), !3393)
  %10 = load i32, ptr %1, align 4, !dbg !3403
  %11 = tail call ptr @BtlScene_GetCharPackEntry(i32 noundef %10, i32 noundef 4) #9, !dbg !3404
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !3405
    #dbg_value(ptr addrspace(271) %12, !3388, !DIExpression(), !3393)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 800, !dbg !3406
  store ptr addrspace(271) %12, ptr addrspace(271) %13, align 4, !dbg !3407
  %14 = icmp eq ptr addrspace(271) %12, null, !dbg !3408
  br i1 %14, label %17, label %15, !dbg !3410

15:                                               ; preds = %2
  %16 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !3411
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %16, i32 noundef 0, ptr noundef %11, i32 noundef 2, i32 noundef 1) #9, !dbg !3413
  br label %17, !dbg !3414

17:                                               ; preds = %15, %2
  %18 = tail call ptr @BtlTask_CreateChildList(ptr noundef nonnull %0, i32 noundef 10, i32 noundef 1408) #9, !dbg !3415
    #dbg_value(ptr addrspace(271) poison, !3389, !DIExpression(), !3393)
  %19 = load i32, ptr %1, align 4, !dbg !3416
  tail call void @EftChar_SetList(i32 noundef %19, i32 noundef 3, ptr noundef %18) #9, !dbg !3417
  ret void, !dbg !3418
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastChargeMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3419 {
    #dbg_value(ptr %0, !3421, !DIExpression(), !3428)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3429
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3430
    #dbg_value(ptr addrspace(271) %3, !3422, !DIExpression(), !3428)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !3431
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !3433
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3433
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !3434
  br i1 %7, label %11, label %8, !dbg !3435

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3436
  tail call void @EftEmit_FreeSet(ptr noundef %9) #9, !dbg !3438
  %10 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !3439
  br label %11, !dbg !3440

11:                                               ; preds = %8, %1
  %12 = phi ptr addrspace(271) [ %10, %8 ], [ %4, %1 ], !dbg !3439
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !3441
  br i1 %13, label %17, label %14, !dbg !3442

14:                                               ; preds = %11
    #dbg_value(ptr addrspace(271) %12, !3423, !DIExpression(), !3443)
  %15 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !3444
    #dbg_value(i32 %15, !3427, !DIExpression(), !3443)
  %16 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !3445
  tail call void @BtlPool_Free(i32 noundef %15, ptr noundef %16) #9, !dbg !3446
  br label %17, !dbg !3447

17:                                               ; preds = %14, %11
  ret void, !dbg !3448
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastChargeMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3449 {
    #dbg_value(ptr %0, !3451, !DIExpression(), !3453)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3454
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3455
    #dbg_value(ptr addrspace(271) %3, !3452, !DIExpression(), !3453)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !3456
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !3458
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3458
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !3459
  br i1 %7, label %10, label %8, !dbg !3460

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3461
  tail call void @EftEmit_BeginFrame(ptr noundef %9) #9, !dbg !3463
  br label %10, !dbg !3464

10:                                               ; preds = %8, %1
  ret void, !dbg !3465
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBlastCharge_Start(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 !dbg !3466 {
  %2 = alloca %struct.EftBlastChargeArg, align 16, !DIAssignID !3474
    #dbg_assign(i1 poison, !3471, !DIExpression(), !3474, ptr %2, !DIExpression(), !3475)
    #dbg_value(ptr %0, !3470, !DIExpression(), !3475)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3476
  %3 = icmp eq ptr %0, null, !dbg !3477
  br i1 %3, label %16, label %4, !dbg !3479

4:                                                ; preds = %1
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %2, ptr noundef nonnull align 16 dereferenceable(32) %0, i64 32, i1 false), !dbg !3480, !DIAssignID !3481
    #dbg_assign(i1 poison, !3471, !DIExpression(), !3481, ptr %2, !DIExpression(), !3475)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !3482
  %6 = load i32, ptr %5, align 16, !dbg !3482
  %7 = tail call ptr @EftChar_GetList(i32 noundef %6, i32 noundef 3) #9, !dbg !3483
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !3484
    #dbg_value(ptr addrspace(271) %8, !3472, !DIExpression(), !3475)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !3485
  br i1 %9, label %16, label %10, !dbg !3487

10:                                               ; preds = %4
  %11 = call ptr @BtlTaskList_AddTail(ptr noundef %7, ptr noundef nonnull @gEftBlastChargeClass, ptr noundef nonnull %2) #9, !dbg !3488
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !3489
    #dbg_value(ptr addrspace(271) %12, !3473, !DIExpression(), !3475)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !3490
  br i1 %13, label %16, label %14, !dbg !3492

14:                                               ; preds = %10
  %15 = load i32, ptr %5, align 16, !dbg !3493
  call void @EftCharSlot_Set1(i32 noundef %15, ptr noundef %11) #9, !dbg !3494
  br label %16, !dbg !3495

16:                                               ; preds = %10, %4, %1, %14
  %17 = phi i32 [ 1, %14 ], [ 0, %1 ], [ 0, %4 ], [ 0, %10 ], !dbg !3475
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3496
  ret i32 %17, !dbg !3497
}

; Function Attrs: noimplicitfloat
declare !dbg !3498 dso_local void @EftCharSlot_Set1(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBlastCharge_Stop(i32 noundef %0) local_unnamed_addr #0 !dbg !3499 {
    #dbg_value(i32 %0, !3501, !DIExpression(), !3504)
  %2 = tail call ptr @EftCharSlot_Get1(i32 noundef %0) #9, !dbg !3505
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3506
    #dbg_value(ptr addrspace(271) %3, !3502, !DIExpression(), !3504)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3507
  br i1 %4, label %14, label %5, !dbg !3509

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !3510
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !3511
    #dbg_value(ptr addrspace(271) %7, !3503, !DIExpression(), !3504)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1376, !dbg !3512
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !3512
  %10 = and i32 %9, 1, !dbg !3514
  %11 = icmp eq i32 %10, 0, !dbg !3515
  br i1 %11, label %14, label %12, !dbg !3516

12:                                               ; preds = %5
  %13 = or i32 %9, 2, !dbg !3517
  store i32 %13, ptr addrspace(271) %8, align 16, !dbg !3518
  br label %14, !dbg !3519

14:                                               ; preds = %5, %1, %12
  %15 = phi i32 [ 0, %1 ], [ 1, %12 ], [ 0, %5 ], !dbg !3504
  ret i32 %15, !dbg !3520
}

; Function Attrs: noimplicitfloat
declare !dbg !3521 dso_local ptr @EftCharSlot_Get1(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBomb_AddHitRecord(ptr noundef %0) local_unnamed_addr #0 !dbg !3522 {
    #dbg_value(ptr %0, !3524, !DIExpression(), !3530)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3531
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3532
    #dbg_value(ptr addrspace(271) %3, !3525, !DIExpression(), !3530)
  %4 = tail call ptr @EftHit_GetNew() #9, !dbg !3533
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3534
    #dbg_value(ptr addrspace(271) %5, !3526, !DIExpression(), !3530)
  %6 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3535
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !3536
  store ptr addrspace(271) %6, ptr addrspace(271) %7, align 16, !dbg !3537
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !3538
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !3539
  %p32fix.6 = addrspacecast ptr addrspace(271) %8 to ptr
  %p32fix.7 = addrspacecast ptr addrspace(271) %9 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %p32fix.6, ptr noundef nonnull align 16 dereferenceable(64) %p32fix.7, i64 64, i1 false), !dbg !3540
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !3541
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !3542
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !3543
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !3543
  %13 = trunc i32 %12 to i8, !dbg !3544
  %14 = lshr i8 %13, 5, !dbg !3544
  %15 = and i8 %14, 1, !dbg !3544
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 92, !dbg !3545
  store i8 %15, ptr addrspace(271) %16, align 4, !dbg !3546
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !3547
  %18 = load i32, ptr addrspace(271) %17, align 16, !dbg !3548
  %19 = or i32 %18, 514, !dbg !3549
  store i32 %19, ptr addrspace(271) %17, align 16, !dbg !3550
  %20 = load i32, ptr addrspace(271) %11, align 16, !dbg !3551
  %21 = lshr i32 %20, 9, !dbg !3552
  %22 = and i32 %21, 1, !dbg !3553
  store i32 %22, ptr addrspace(271) %10, align 4, !dbg !3554
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !3555
  store ptr addrspace(271) %3, ptr addrspace(271) %23, align 8, !dbg !3556
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 228, !dbg !3557
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !3558
    #dbg_value(float %25, !3529, !DIExpression(), !3530)
  %26 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !3559
    #dbg_value(ptr addrspace(271) poison, !3527, !DIExpression(), !3530)
  %27 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !3560
    #dbg_value(ptr addrspace(271) poison, !3528, !DIExpression(), !3530)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !3561
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !3562
  tail call void @ColSphere_Set(ptr noundef %26, ptr noundef %29, float noundef %25) #9, !dbg !3563
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !3564
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !3565
  tail call void @ColSphere_Set(ptr noundef %27, ptr noundef %31, float noundef %25) #9, !dbg !3566
  tail call void @EftHit_SetShapeSpheres(ptr noundef %4, ptr noundef %26, ptr noundef %27) #9, !dbg !3567
  tail call void @EftHit_Add(ptr noundef %4) #9, !dbg !3568
  ret void, !dbg !3569
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBomb_Launch(ptr noundef %0) local_unnamed_addr #0 !dbg !3570 {
  %2 = alloca %struct.EftRMtx, align 16, !DIAssignID !3577
    #dbg_assign(i1 poison, !3573, !DIExpression(), !3577, ptr %2, !DIExpression(), !3578)
    #dbg_value(ptr %0, !3572, !DIExpression(), !3578)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3579
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3580
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !3581
    #dbg_value(ptr addrspace(271) %4, !3574, !DIExpression(), !3578)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 18, !dbg !3582
  %6 = load i16, ptr addrspace(271) %5, align 2, !dbg !3582
  %7 = sext i16 %6 to i32, !dbg !3583
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !3584
  %9 = load i16, ptr addrspace(271) %8, align 4, !dbg !3584
  %10 = sext i16 %9 to i32, !dbg !3585
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !3586
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !3587
  tail call void @BtlCharApi_GetNodePos(i32 noundef %7, i32 noundef %10, ptr noundef %12) #9, !dbg !3588
  %13 = load i16, ptr addrspace(271) %5, align 2, !dbg !3589
  %14 = sext i16 %13 to i32, !dbg !3590
  %15 = load i16, ptr addrspace(271) %8, align 4, !dbg !3591
  %16 = sext i16 %15 to i32, !dbg !3592
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !3593
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3594
  tail call void @BtlCharApi_GetNodePos(i32 noundef %14, i32 noundef %16, ptr noundef %18) #9, !dbg !3595
  %19 = load i16, ptr addrspace(271) %5, align 2, !dbg !3596
  %20 = sext i16 %19 to i32, !dbg !3597
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !3598
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !3599
  tail call void @BtlCharApi_GetNodePos(i32 noundef %20, i32 noundef 17, ptr noundef %22) #9, !dbg !3600
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !3601
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !3602
  %25 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3603
  tail call void @Vec4_Copy(ptr noundef %24, ptr noundef %25) #9, !dbg !3604
  %26 = tail call float @Rand_FloatRange(float noundef 0xBFC9999980000000, float noundef 0x3FC9999980000000) #9, !dbg !3605
  %27 = load float, ptr addrspace(271) %23, align 16, !dbg !3606
  %28 = fadd float %26, %27, !dbg !3607
  store float %28, ptr addrspace(271) %23, align 16, !dbg !3608
  %29 = tail call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 0x3FD3333320000000) #9, !dbg !3609
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !3610
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !3611
  %32 = fsub float %31, %29, !dbg !3612
  store float %32, ptr addrspace(271) %30, align 4, !dbg !3613
  %33 = tail call float @Rand_FloatRange(float noundef 0xBFC9999980000000, float noundef 0x3FC9999980000000) #9, !dbg !3614
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !3615
  %35 = load float, ptr addrspace(271) %34, align 8, !dbg !3616
  %36 = fadd float %33, %35, !dbg !3617
  store float %36, ptr addrspace(271) %34, align 8, !dbg !3618
  tail call void @Vec3_Normalize(ptr noundef %24, ptr noundef %24) #9, !dbg !3619
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !3620
  %38 = load float, ptr addrspace(271) %37, align 8, !dbg !3621
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 224, !dbg !3622
  store float %38, ptr addrspace(271) %39, align 16, !dbg !3623
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !3624
  %41 = load i16, ptr addrspace(271) %40, align 4, !dbg !3625
  %42 = sext i16 %41 to i32, !dbg !3626
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 212, !dbg !3627
  store i32 %42, ptr addrspace(271) %43, align 4, !dbg !3628
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !3629
  %45 = load float, ptr addrspace(271) %44, align 16, !dbg !3630
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 220, !dbg !3631
  store float %45, ptr addrspace(271) %46, align 4, !dbg !3632
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 250, !dbg !3633
  store i16 15, ptr addrspace(271) %47, align 2, !dbg !3634
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 246, !dbg !3635
  store i16 300, ptr addrspace(271) %48, align 2, !dbg !3636
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 216, !dbg !3637
  store i32 3, ptr addrspace(271) %49, align 8, !dbg !3638
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 240, !dbg !3639
  store float 5.000000e-01, ptr addrspace(271) %50, align 16, !dbg !3640
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 228, !dbg !3641
  store float 5.000000e+00, ptr addrspace(271) %51, align 4, !dbg !3642
  %52 = tail call i32 @Port_Rand() #9, !dbg !3643
  %53 = sitofp i32 %52 to float, !dbg !3644
  %54 = fdiv float %53, 0x41DFFFFFE0000000, !dbg !3645
  %55 = fmul float %54, 1.000000e+01, !dbg !3646
  %56 = fadd float %55, -5.000000e+00, !dbg !3647
  %57 = fadd float %56, 3.200000e+01, !dbg !3648
    #dbg_value(float %57, !3576, !DIExpression(), !3578)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 236, !dbg !3649
  store float %57, ptr addrspace(271) %58, align 4, !dbg !3650
  %59 = tail call i32 @Port_Rand() #9, !dbg !3651
  %60 = sitofp i32 %59 to float, !dbg !3652
  %61 = fdiv float %60, 0x41DFFFFFE0000000, !dbg !3653
  %62 = fcmp olt float %61, 5.000000e-01, !dbg !3654
  %63 = fneg float %57, !dbg !3655
  %64 = select i1 %62, float %57, float %63, !dbg !3655
  store float %64, ptr addrspace(271) %58, align 4, !dbg !3656
  %65 = load float, ptr addrspace(271) %46, align 4, !dbg !3657
  tail call void @Vec3_Scale(ptr noundef %24, ptr noundef %24, float noundef %65) #9, !dbg !3658
  %66 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #9, !dbg !3659
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 56, !dbg !3660
  %68 = load ptr addrspace(271), ptr %67, align 8, !dbg !3660
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !3661
    #dbg_value(ptr addrspace(271) %69, !3575, !DIExpression(), !3578)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #9, !dbg !3662
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 252, !dbg !3663
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !3664
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 80, !dbg !3665
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !3665
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !3666
  %75 = call i32 @EftObj_Create(ptr noundef %71, ptr noundef %74) #9, !dbg !3667
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 300, !dbg !3668
  store i32 %75, ptr addrspace(271) %76, align 4, !dbg !3669
  %77 = icmp eq i32 %75, -1, !dbg !3670
  br i1 %77, label %80, label %78, !dbg !3672

78:                                               ; preds = %1
  call void @Mtx_SetTrans(ptr noundef nonnull %2, ptr noundef %18) #9, !dbg !3673
  %79 = load i32, ptr addrspace(271) %76, align 4, !dbg !3675
  call void @EftObj_SetMtx(i32 noundef %79, ptr noundef nonnull %2) #9, !dbg !3676
  br label %80, !dbg !3677

80:                                               ; preds = %78, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3678
  ret void, !dbg !3679
}

; Function Attrs: noimplicitfloat
declare !dbg !3680 dso_local float @Rand_FloatRange(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3683 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3684 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3688 dso_local i32 @EftObj_Create(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3691 dso_local void @Mtx_SetTrans(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3694 dso_local void @EftObj_SetMtx(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBomb_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !3697 {
    #dbg_value(ptr %0, !3699, !DIExpression(), !3702)
    #dbg_value(ptr %1, !3700, !DIExpression(), !3702)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3703
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !3704
    #dbg_value(ptr addrspace(271) %4, !3701, !DIExpression(), !3702)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3705
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 304) #9, !dbg !3706
  %p32fix.8 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(80) %p32fix.8, ptr noundef nonnull align 16 dereferenceable(80) %1, i64 80, i1 false), !dbg !3707
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 18, !dbg !3708
  %8 = load i16, ptr %7, align 2, !dbg !3709
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !3710
  store i16 %8, ptr addrspace(271) %9, align 16, !dbg !3711
  tail call void @EftKiBomb_Launch(ptr noundef %0) #11, !dbg !3712
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 208, !dbg !3713
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !3714
  %12 = or i32 %11, 192, !dbg !3715
  store i32 %12, ptr addrspace(271) %10, align 16, !dbg !3716
  %13 = load i16, ptr %7, align 2, !dbg !3717
  %14 = sext i16 %13 to i32, !dbg !3718
  %15 = icmp eq i16 %13, 0, !dbg !3719
  br i1 %15, label %22, label %16, !dbg !3720

16:                                               ; preds = %2
  %17 = add nsw i32 %14, -2, !dbg !3721
  %18 = icmp ult i32 %17, 14, !dbg !3722
  br i1 %18, label %19, label %22, !dbg !3723

19:                                               ; preds = %16
  %20 = shl nuw nsw i32 %14, 20, !dbg !3724
  %21 = add nsw i32 %20, -1048576, !dbg !3724
  br label %22, !dbg !3725

22:                                               ; preds = %19, %16, %2
  %23 = phi i32 [ 2048, %2 ], [ %21, %19 ], [ 4096, %16 ], !dbg !3718
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %23) #9, !dbg !3726
  ret void, !dbg !3727
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBomb_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3728 {
    #dbg_value(ptr %0, !3730, !DIExpression(), !3732)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3733
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3734
    #dbg_value(ptr addrspace(271) %3, !3731, !DIExpression(), !3732)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 300, !dbg !3735
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !3735
  %6 = icmp eq i32 %5, -1, !dbg !3737
  br i1 %6, label %8, label %7, !dbg !3738

7:                                                ; preds = %1
  tail call void @EftObj_Destroy(i32 noundef %5) #9, !dbg !3739
  br label %8, !dbg !3741

8:                                                ; preds = %7, %1
  ret void, !dbg !3742
}

; Function Attrs: noimplicitfloat
declare !dbg !3743 dso_local void @EftObj_Destroy(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBomb_Update(ptr noundef %0) #0 !dbg !3744 {
    #dbg_value(ptr %0, !3746, !DIExpression(), !3749)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3750
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3751
    #dbg_value(ptr addrspace(271) %3, !3747, !DIExpression(), !3749)
  %4 = tail call i32 @BtlScene_IsAnyCharStopped() #9, !dbg !3752
  %5 = icmp eq i32 %4, 0, !dbg !3754
  br i1 %5, label %6, label %48, !dbg !3755

6:                                                ; preds = %1
  %7 = tail call i32 @EftKiBomb_Move(ptr noundef nonnull %0) #11, !dbg !3756
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !3758
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !3758
  %10 = and i32 %9, 128, !dbg !3760
  %11 = icmp eq i32 %10, 0, !dbg !3761
  br i1 %11, label %43, label %12, !dbg !3762

12:                                               ; preds = %6
    #dbg_value(ptr %0, !3524, !DIExpression(), !3763)
  %13 = load ptr addrspace(271), ptr %2, align 8, !dbg !3766
    #dbg_value(ptr addrspace(271) %13, !3525, !DIExpression(), !3763)
  %14 = tail call ptr @EftHit_GetNew() #9, !dbg !3767
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !3768
    #dbg_value(ptr addrspace(271) %15, !3526, !DIExpression(), !3763)
  %16 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3769
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 96, !dbg !3770
  store ptr addrspace(271) %16, ptr addrspace(271) %17, align 16, !dbg !3771
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !3772
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 80, !dbg !3773
  %p32fix.9 = addrspacecast ptr addrspace(271) %18 to ptr
  %p32fix.10 = addrspacecast ptr addrspace(271) %19 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %p32fix.9, ptr noundef nonnull align 16 dereferenceable(64) %p32fix.10, i64 64, i1 false), !dbg !3774
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 84, !dbg !3775
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !3776
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 208, !dbg !3777
  %22 = load i32, ptr addrspace(271) %21, align 16, !dbg !3777
  %23 = trunc i32 %22 to i8, !dbg !3778
  %24 = lshr i8 %23, 5, !dbg !3778
  %25 = and i8 %24, 1, !dbg !3778
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 92, !dbg !3779
  store i8 %25, ptr addrspace(271) %26, align 4, !dbg !3780
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 80, !dbg !3781
  %28 = load i32, ptr addrspace(271) %27, align 16, !dbg !3782
  %29 = or i32 %28, 514, !dbg !3783
  store i32 %29, ptr addrspace(271) %27, align 16, !dbg !3784
  %30 = load i32, ptr addrspace(271) %21, align 16, !dbg !3785
  %31 = lshr i32 %30, 9, !dbg !3786
  %32 = and i32 %31, 1, !dbg !3787
  store i32 %32, ptr addrspace(271) %20, align 4, !dbg !3788
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 104, !dbg !3789
  store ptr addrspace(271) %13, ptr addrspace(271) %33, align 8, !dbg !3790
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 228, !dbg !3791
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !3792
    #dbg_value(float %35, !3529, !DIExpression(), !3763)
  %36 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !3793
    #dbg_value(ptr addrspace(271) poison, !3527, !DIExpression(), !3763)
  %37 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !3794
    #dbg_value(ptr addrspace(271) poison, !3528, !DIExpression(), !3763)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 96, !dbg !3795
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !3796
  tail call void @ColSphere_Set(ptr noundef %36, ptr noundef %39, float noundef %35) #9, !dbg !3797
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 112, !dbg !3798
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !3799
  tail call void @ColSphere_Set(ptr noundef %37, ptr noundef %41, float noundef %35) #9, !dbg !3800
  tail call void @EftHit_SetShapeSpheres(ptr noundef %14, ptr noundef %36, ptr noundef %37) #9, !dbg !3801
  tail call void @EftHit_Add(ptr noundef %14) #9, !dbg !3802
  %42 = load i32, ptr addrspace(271) %8, align 16, !dbg !3803
  br label %43, !dbg !3805

43:                                               ; preds = %12, %6
  %44 = phi i32 [ %42, %12 ], [ %9, %6 ], !dbg !3803
  %45 = and i32 %44, 8, !dbg !3806
  %46 = icmp eq i32 %45, 0, !dbg !3807
  br i1 %46, label %48, label %47, !dbg !3808

47:                                               ; preds = %43
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !3809
    #dbg_value(i32 1, !3748, !DIExpression(), !3749)
  br label %48, !dbg !3811

48:                                               ; preds = %43, %47, %1
  ret void, !dbg !3812
}

; Function Attrs: noimplicitfloat
declare !dbg !3813 dso_local i32 @BtlScene_IsAnyCharStopped() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftKiBomb_Move(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3814 {
  %2 = alloca %union.EftRVec, align 16, !DIAssignID !3846
    #dbg_assign(i1 poison, !3818, !DIExpression(), !3846, ptr %2, !DIExpression(), !3847)
  %3 = alloca %struct.EftRBlastFx, align 16, !DIAssignID !3848
    #dbg_assign(i1 poison, !3819, !DIExpression(), !3848, ptr %3, !DIExpression(), !3847)
    #dbg_value(ptr %0, !3816, !DIExpression(), !3847)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3849
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !3850
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3851
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !3852
    #dbg_value(ptr addrspace(271) %5, !3828, !DIExpression(), !3847)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 244, !dbg !3853
  %7 = load i16, ptr addrspace(271) %6, align 4, !dbg !3854
  %8 = add i16 %7, 1, !dbg !3855
  store i16 %8, ptr addrspace(271) %6, align 4, !dbg !3856
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 300, !dbg !3857
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3857
  %11 = icmp eq i32 %10, -1, !dbg !3859
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 208
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !3847
  br i1 %11, label %14, label %16, !dbg !3860

14:                                               ; preds = %1
  %15 = or i32 %13, 8, !dbg !3861
  store i32 %15, ptr addrspace(271) %12, align 16, !dbg !3863
  br label %16, !dbg !3864

16:                                               ; preds = %1, %14
  %17 = phi i32 [ %15, %14 ], [ %13, %1 ], !dbg !3865
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !3867
    #dbg_value(ptr addrspace(271) %18, !3829, !DIExpression(), !3847)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 208, !dbg !3865
  %20 = and i32 %17, 2, !dbg !3868
  %21 = icmp eq i32 %20, 0, !dbg !3869
  br i1 %21, label %27, label %22, !dbg !3870

22:                                               ; preds = %16
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 112, !dbg !3871
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !3873
  %25 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !3874
  tail call void @Vec4_Copy(ptr noundef %24, ptr noundef %25) #9, !dbg !3875
  %26 = load i32, ptr addrspace(271) %19, align 16, !dbg !3876
  br label %27, !dbg !3877

27:                                               ; preds = %16, %22
  %28 = phi i32 [ %26, %22 ], [ %17, %16 ], !dbg !3876
  %29 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !3878
  %30 = or i32 %28, 2, !dbg !3879
  store i32 %30, ptr addrspace(271) %19, align 16, !dbg !3880
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 128, !dbg !3881
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !3882
  tail call void @Vec3_Add(ptr noundef %29, ptr noundef %29, ptr noundef %32) #9, !dbg !3883
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 240, !dbg !3884
  %34 = load float, ptr addrspace(271) %33, align 16, !dbg !3884
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 132, !dbg !3885
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !3886
  %37 = fadd float %34, %36, !dbg !3887
  store float %37, ptr addrspace(271) %35, align 4, !dbg !3888
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 246, !dbg !3889
  %39 = load i16, ptr addrspace(271) %38, align 2, !dbg !3890
  %40 = add i16 %39, -1, !dbg !3891
  store i16 %40, ptr addrspace(271) %38, align 2, !dbg !3892
  %41 = icmp slt i16 %40, 1, !dbg !3893
  br i1 %41, label %42, label %45, !dbg !3895

42:                                               ; preds = %27
  %43 = load i32, ptr addrspace(271) %19, align 16, !dbg !3896
  %44 = or i32 %43, 256, !dbg !3898
  store i32 %44, ptr addrspace(271) %19, align 16, !dbg !3899
  br label %45, !dbg !3900

45:                                               ; preds = %42, %27
  %46 = tail call float @BtlStage_GetBottom() #9, !dbg !3901
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 100, !dbg !3903
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !3903
  %49 = fcmp olt float %46, %48, !dbg !3904
  br i1 %49, label %50, label %53, !dbg !3905

50:                                               ; preds = %45
  %51 = load i32, ptr addrspace(271) %19, align 16, !dbg !3906
  %52 = or i32 %51, 256, !dbg !3908
  store i32 %52, ptr addrspace(271) %19, align 16, !dbg !3909
  br label %53, !dbg !3910

53:                                               ; preds = %50, %45
    #dbg_value(ptr %2, !3834, !DIExpression(), !3911)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 18, !dbg !3912
  %55 = load i16, ptr addrspace(271) %54, align 2, !dbg !3912
  %56 = sext i16 %55 to i32, !dbg !3913
  %57 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %56) #9, !dbg !3914
    #dbg_value(i32 %57, !3836, !DIExpression(), !3911)
  call void @BtlCharApi_GetPos(i32 noundef %57, ptr noundef nonnull %2) #9, !dbg !3915
  %58 = load float, ptr %2, align 16, !dbg !3916
  %59 = load float, ptr addrspace(271) %18, align 16, !dbg !3917
  %60 = fsub float %58, %59, !dbg !3918
    #dbg_value(float %60, !3817, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3847)
  %61 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3919
  %62 = load float, ptr %61, align 4, !dbg !3919
  %63 = load float, ptr addrspace(271) %47, align 4, !dbg !3920
  %64 = fsub float %62, %63, !dbg !3921
    #dbg_value(float %64, !3817, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3847)
  %65 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3922
  %66 = load float, ptr %65, align 8, !dbg !3922
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !3923
  %68 = load float, ptr addrspace(271) %67, align 8, !dbg !3923
  %69 = fsub float %66, %68, !dbg !3924
    #dbg_value(float %69, !3817, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3847)
  %70 = fmul float %60, %60, !dbg !3925
  %71 = fmul float %64, %64, !dbg !3926
  %72 = fadd float %70, %71, !dbg !3927
  %73 = fmul float %69, %69, !dbg !3928
  %74 = fadd float %72, %73, !dbg !3929
  %75 = call float @Port_sqrtf(float noundef %74) #9, !dbg !3930
    #dbg_value(float %75, !3831, !DIExpression(), !3847)
  %76 = fcmp olt float %75, 2.800000e+01, !dbg !3931
  %77 = load i32, ptr addrspace(271) %19, align 16, !dbg !3933
  br i1 %76, label %78, label %80, !dbg !3935

78:                                               ; preds = %53
  %79 = or i32 %77, 256, !dbg !3936
  store i32 %79, ptr addrspace(271) %19, align 16, !dbg !3938
  br label %80, !dbg !3939

80:                                               ; preds = %78, %53
  %81 = phi i32 [ %79, %78 ], [ %77, %53 ], !dbg !3933
  %82 = and i32 %81, 512, !dbg !3940
  %83 = icmp eq i32 %82, 0, !dbg !3941
  br i1 %83, label %84, label %100, !dbg !3942

84:                                               ; preds = %80
  %85 = load i16, ptr addrspace(271) %6, align 4, !dbg !3943
  %86 = sext i16 %85 to i32, !dbg !3945
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 236, !dbg !3946
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !3946
  %89 = fptosi float %88 to i32, !dbg !3947
  %90 = mul nsw i32 %89, %86, !dbg !3948
  %91 = srem i32 %90, 360, !dbg !3949
  %92 = sitofp i32 %91 to float, !dbg !3950
  %93 = fmul float %92, 0x400921FB40000000, !dbg !3951
  %94 = fdiv float %93, 1.800000e+02, !dbg !3952
  %95 = call float @EftMath_WrapAngle(float noundef %94) #9, !dbg !3953
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 232, !dbg !3954
  store float %95, ptr addrspace(271) %96, align 8, !dbg !3955
  %97 = load i32, ptr addrspace(271) %19, align 16, !dbg !3956
  %98 = and i32 %97, 512, !dbg !3958
  %99 = icmp eq i32 %98, 0, !dbg !3959
  br i1 %99, label %107, label %100, !dbg !3960

100:                                              ; preds = %80, %84
  %101 = phi i32 [ %97, %84 ], [ %81, %80 ]
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 212, !dbg !3961
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !3961
  %104 = sitofp i32 %103 to float, !dbg !3963
  %105 = fadd float %104, -1.000000e+00, !dbg !3964
  %106 = fptosi float %105 to i32, !dbg !3965
  store i32 %106, ptr addrspace(271) %102, align 4, !dbg !3966
  br label %107, !dbg !3967

107:                                              ; preds = %100, %84
  %108 = phi i32 [ %101, %100 ], [ %97, %84 ]
  %109 = and i32 %108, 1024, !dbg !3968
  %110 = icmp eq i32 %109, 0, !dbg !3969
  br i1 %110, label %111, label %138, !dbg !3970

111:                                              ; preds = %107
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 212, !dbg !3971
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !3971
  %114 = icmp sgt i32 %113, 0, !dbg !3972
  %115 = and i32 %108, 256
  %116 = icmp eq i32 %115, 0
  %117 = and i1 %116, %114, !dbg !3973
  br i1 %117, label %146, label %118, !dbg !3973

118:                                              ; preds = %111
  store i32 0, ptr addrspace(271) %112, align 4, !dbg !3974
  %p32fix.11 = addrspacecast ptr addrspace(271) %18 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.11, i64 16, i1 false), !dbg !3975
  %119 = load i16, ptr addrspace(271) %54, align 2, !dbg !3976
  %120 = sext i16 %119 to i32, !dbg !3977
  %121 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3978
  store float 0.000000e+00, ptr %121, align 16, !dbg !3978, !DIAssignID !3979
  %122 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !3978
  store float -1.000000e+00, ptr %122, align 4, !dbg !3978, !DIAssignID !3980
  %123 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !3978
  store float 0.000000e+00, ptr %123, align 8, !dbg !3978, !DIAssignID !3981
  %124 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !3978
  store float 1.000000e+00, ptr %124, align 4, !dbg !3978, !DIAssignID !3982
  %125 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !3978
  store i32 1, ptr %125, align 16, !dbg !3978, !DIAssignID !3983
  %126 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !3978
  store i32 %120, ptr %126, align 4, !dbg !3978, !DIAssignID !3984
  %127 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !3978
  store i32 0, ptr %127, align 8, !dbg !3978, !DIAssignID !3985
  %128 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !3978
  store i32 0, ptr %128, align 4, !dbg !3978, !DIAssignID !3986
    #dbg_assign(i1 poison, !3819, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !3987, ptr %3, !DIExpression(), !3847)
    #dbg_assign(float 0.000000e+00, !3819, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3979, ptr %121, !DIExpression(), !3847)
    #dbg_assign(float -1.000000e+00, !3819, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3980, ptr %122, !DIExpression(), !3847)
    #dbg_assign(float 0.000000e+00, !3819, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3981, ptr %123, !DIExpression(), !3847)
    #dbg_assign(float 1.000000e+00, !3819, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3982, ptr %124, !DIExpression(), !3847)
    #dbg_assign(i32 1, !3819, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3983, ptr %125, !DIExpression(), !3847)
    #dbg_assign(i32 %120, !3819, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3984, ptr %126, !DIExpression(), !3847)
    #dbg_assign(i32 0, !3819, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3985, ptr %127, !DIExpression(), !3847)
    #dbg_assign(i32 0, !3819, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3986, ptr %128, !DIExpression(), !3847)
  %129 = call i32 @EftImpact_SpawnBlast(ptr noundef nonnull %3, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !3988
    #dbg_value(float 2.800000e+01, !3832, !DIExpression(), !3847)
    #dbg_value(float 1.500000e+03, !3837, !DIExpression(), !3989)
    #dbg_value(float 2.000000e+02, !3843, !DIExpression(), !3989)
  %130 = call i32 @Port_Rand() #9, !dbg !3990
  %131 = and i32 %130, 2, !dbg !3991
  %132 = icmp eq i32 %131, 0, !dbg !3992
  %133 = select i1 %132, i32 17, i32 27, !dbg !3993
    #dbg_value(i32 %133, !3844, !DIExpression(), !3989)
    #dbg_value(ptr addrspace(271) %18, !3845, !DIExpression(), !3989)
  call void @BtlCharApi_PlaySoundAt(ptr noundef %29, i32 noundef 0, i32 noundef %133, float noundef 2.000000e+02, float noundef 1.500000e+03) #9, !dbg !3994
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 228, !dbg !3995
  store float 2.800000e+01, ptr addrspace(271) %134, align 4, !dbg !3996
  %135 = load i32, ptr addrspace(271) %19, align 16, !dbg !3997
  %136 = and i32 %135, -1089, !dbg !3998
  %137 = or disjoint i32 %136, 1024, !dbg !3999
  store i32 %137, ptr addrspace(271) %19, align 16, !dbg !4000
  br label %138, !dbg !4001

138:                                              ; preds = %118, %107
  %139 = phi i32 [ %108, %107 ], [ %137, %118 ]
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 250, !dbg !4002
  %141 = load i16, ptr addrspace(271) %140, align 2, !dbg !4002
  %142 = add i16 %141, -1, !dbg !4005
  store i16 %142, ptr addrspace(271) %140, align 2, !dbg !4006
  %143 = icmp slt i16 %142, 1, !dbg !4007
  br i1 %143, label %144, label %146, !dbg !4009

144:                                              ; preds = %138
  store i16 0, ptr addrspace(271) %140, align 2, !dbg !4010
  %145 = or i32 %139, 8, !dbg !4012
  store i32 %145, ptr addrspace(271) %19, align 16, !dbg !4013
  br label %146, !dbg !4014

146:                                              ; preds = %111, %138, %144
  %147 = phi i32 [ 1, %144 ], [ 0, %138 ], [ 0, %111 ], !dbg !3847
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !4015
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !4015
  ret i32 %147, !dbg !4016
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBomb_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !4017 {
    #dbg_value(ptr %0, !4019, !DIExpression(), !4020)
  tail call void @BtlTask_SetDead(ptr noundef %0) #9, !dbg !4021
  ret void, !dbg !4022
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBomb_PostUpdate(ptr noundef %0) local_unnamed_addr #0 !dbg !4023 {
    #dbg_value(ptr %0, !4025, !DIExpression(), !4026)
  tail call void @EftKiBomb_HandleHits(ptr noundef %0) #11, !dbg !4027
  ret void, !dbg !4028
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBomb_HandleHits(ptr noundef %0) local_unnamed_addr #0 !dbg !4029 {
  %2 = alloca %union.EftRVec, align 16, !DIAssignID !4041
    #dbg_assign(i1 poison, !4032, !DIExpression(), !4041, ptr %2, !DIExpression(), !4042)
    #dbg_assign(i1 poison, !4033, !DIExpression(), !4043, ptr @__const.EftKiBomb_HandleHits.angles, !DIExpression(), !4042)
  %3 = alloca %union.EftRVec, align 16, !DIAssignID !4044
    #dbg_assign(i1 poison, !4035, !DIExpression(), !4044, ptr %3, !DIExpression(), !4042)
    #dbg_value(ptr %0, !4031, !DIExpression(), !4042)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !4045
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftKiBomb_HandleHits.n, i64 16, i1 false), !dbg !4046, !DIAssignID !4047
    #dbg_assign(i1 poison, !4032, !DIExpression(), !4047, ptr %2, !DIExpression(), !4042)
    #dbg_assign(i1 poison, !4033, !DIExpression(), !4048, ptr @__const.EftKiBomb_HandleHits.angles, !DIExpression(), !4042)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !4049
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4050
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !4051
    #dbg_value(ptr addrspace(271) %5, !4036, !DIExpression(), !4042)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 300, !dbg !4052
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !4052
  %8 = icmp eq i32 %7, -1, !dbg !4054
  br i1 %8, label %176, label %9, !dbg !4055

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 208, !dbg !4056
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !4056
  %12 = and i32 %11, 64, !dbg !4058
  %13 = icmp eq i32 %12, 0, !dbg !4059
  br i1 %13, label %23, label %14, !dbg !4060

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 18, !dbg !4061
  %16 = load i16, ptr addrspace(271) %15, align 2, !dbg !4061
  %17 = sext i16 %16 to i32, !dbg !4064
  %18 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %17, i32 noundef 0) #9, !dbg !4065
  %19 = icmp eq i32 %18, 0, !dbg !4066
  %20 = load i32, ptr addrspace(271) %6, align 4, !dbg !4067
  br i1 %19, label %21, label %22, !dbg !4068

21:                                               ; preds = %14
  tail call void @EftObj_SetVisible(i32 noundef %20, i32 noundef 1) #9, !dbg !4069
  br label %24, !dbg !4071

22:                                               ; preds = %14
  tail call void @EftObj_SetVisible(i32 noundef %20, i32 noundef 0) #9, !dbg !4072
  br label %24

23:                                               ; preds = %9
  tail call void @EftObj_SetVisible(i32 noundef %7, i32 noundef 0) #9, !dbg !4074
  br label %24

24:                                               ; preds = %21, %22, %23
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4076
  %26 = load i32, ptr %25, align 4, !dbg !4076
  %27 = and i32 %26, 2, !dbg !4078
  %28 = icmp eq i32 %27, 0, !dbg !4079
  br i1 %28, label %36, label %29, !dbg !4080

29:                                               ; preds = %24
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !4081
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !4083
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4084
  tail call void @Vec4_Copy(ptr noundef %31, ptr noundef nonnull %32) #9, !dbg !4085
  %33 = load i32, ptr addrspace(271) %10, align 16, !dbg !4086
  %34 = and i32 %33, -385, !dbg !4087
  %35 = or disjoint i32 %34, 256, !dbg !4087
  store i32 %35, ptr addrspace(271) %10, align 16, !dbg !4088
  br label %176, !dbg !4089

36:                                               ; preds = %24
  %37 = and i32 %26, 1, !dbg !4090
  %38 = icmp eq i32 %37, 0, !dbg !4092
  br i1 %38, label %45, label %39, !dbg !4093

39:                                               ; preds = %36
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !4094
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !4096
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4097
  tail call void @Vec4_Copy(ptr noundef %41, ptr noundef nonnull %42) #9, !dbg !4098
  %43 = load i32, ptr addrspace(271) %10, align 16, !dbg !4099
  %44 = or i32 %43, 256, !dbg !4100
  store i32 %44, ptr addrspace(271) %10, align 16, !dbg !4101
  br label %176, !dbg !4102

45:                                               ; preds = %36
  %46 = and i32 %26, 20, !dbg !4103
  %47 = icmp eq i32 %46, 0, !dbg !4105
  br i1 %47, label %176, label %48, !dbg !4106

48:                                               ; preds = %45
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 128, !dbg !4107
    #dbg_value(ptr addrspace(271) %49, !4037, !DIExpression(), !4042)
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !4109
  tail call void @Vec3_Normalize(ptr noundef %50, ptr noundef %50) #9, !dbg !4110
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4111
  %52 = load float, ptr %51, align 16, !dbg !4112
  %53 = load float, ptr addrspace(271) %49, align 16, !dbg !4113
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 228, !dbg !4114
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !4114
  %56 = fmul float %53, %55, !dbg !4115
  %57 = fsub float %52, %56, !dbg !4115
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !4116
  store float %57, ptr addrspace(271) %58, align 16, !dbg !4117
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !4118
  %60 = load float, ptr %59, align 4, !dbg !4118
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 132, !dbg !4119
  %62 = load float, ptr addrspace(271) %61, align 4, !dbg !4119
  %63 = fmul float %55, %62, !dbg !4120
  %64 = fsub float %60, %63, !dbg !4120
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 100, !dbg !4121
  store float %64, ptr addrspace(271) %65, align 4, !dbg !4122
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !4123
  %67 = load float, ptr %66, align 8, !dbg !4123
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 136, !dbg !4124
  %69 = load float, ptr addrspace(271) %68, align 8, !dbg !4124
  %70 = fmul float %55, %69, !dbg !4125
  %71 = fsub float %67, %70, !dbg !4125
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !4126
  store float %71, ptr addrspace(271) %72, align 8, !dbg !4127
  %73 = load i32, ptr %25, align 4, !dbg !4128
  %74 = and i32 %73, 4, !dbg !4130
  %75 = icmp eq i32 %74, 0, !dbg !4131
  br i1 %75, label %81, label %76, !dbg !4132

76:                                               ; preds = %48
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 18, !dbg !4133
  %78 = load i16, ptr addrspace(271) %77, align 2, !dbg !4133
  %79 = sext i16 %78 to i32, !dbg !4135
  %80 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !4136
  tail call void @EftGndDust_SpawnImpact(i32 noundef %79, ptr noundef %80, float noundef 1.000000e+00) #9, !dbg !4137
  br label %81, !dbg !4138

81:                                               ; preds = %76, %48
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 248, !dbg !4139
  %83 = load i16, ptr addrspace(271) %82, align 8, !dbg !4139
  %84 = icmp slt i16 %83, 3, !dbg !4141
  br i1 %84, label %85, label %130, !dbg !4142

85:                                               ; preds = %81
  %86 = load i32, ptr %25, align 4, !dbg !4143
  %87 = and i32 %86, 16, !dbg !4146
  %88 = icmp eq i32 %87, 0, !dbg !4147
  br i1 %88, label %91, label %89, !dbg !4148

89:                                               ; preds = %85
  %90 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !4149
  call void @Vec3_Scale(ptr noundef nonnull %2, ptr noundef %90, float noundef -1.000000e+00) #9, !dbg !4151
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #9, !dbg !4152
  br label %94, !dbg !4153

91:                                               ; preds = %85
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 192, !dbg !4154
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !4156
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef %93) #9, !dbg !4157
  br label %94

94:                                               ; preds = %91, %89
  call void @EftKiBomb_Reflect(ptr noundef nonnull %3, ptr noundef %50, ptr noundef nonnull %2) #11, !dbg !4158
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 220, !dbg !4159
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !4159
  %97 = fmul float %96, 5.000000e-01, !dbg !4160
    #dbg_value(float %97, !4039, !DIExpression(), !4042)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 236, !dbg !4161
  %99 = load float, ptr addrspace(271) %98, align 4, !dbg !4162
  %100 = fmul float %99, 5.000000e-01, !dbg !4163
  store float %100, ptr addrspace(271) %98, align 4, !dbg !4164
  %101 = load float, ptr addrspace(271) %54, align 4, !dbg !4165
  %102 = fadd float %101, 1.000000e+00, !dbg !4166
    #dbg_value(float %102, !4038, !DIExpression(), !4042)
  store float %97, ptr addrspace(271) %95, align 4, !dbg !4167
  %103 = load float, ptr %51, align 16, !dbg !4168
  %104 = load float, ptr %2, align 16, !dbg !4169
  %105 = fmul float %102, %104, !dbg !4170
  %106 = fadd float %103, %105, !dbg !4171
  store float %106, ptr addrspace(271) %58, align 16, !dbg !4172
  %107 = load float, ptr %59, align 4, !dbg !4173
  %108 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !4174
  %109 = load float, ptr %108, align 4, !dbg !4174
  %110 = fmul float %102, %109, !dbg !4175
  %111 = fadd float %107, %110, !dbg !4176
  store float %111, ptr addrspace(271) %65, align 4, !dbg !4177
  %112 = load float, ptr %66, align 8, !dbg !4178
  %113 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !4179
  %114 = load float, ptr %113, align 8, !dbg !4179
  %115 = fmul float %102, %114, !dbg !4180
  %116 = fadd float %112, %115, !dbg !4181
  store float %116, ptr addrspace(271) %72, align 8, !dbg !4182
  %117 = load float, ptr %3, align 16, !dbg !4183
  %118 = fmul float %97, %117, !dbg !4184
  store float %118, ptr addrspace(271) %49, align 16, !dbg !4185
  %119 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4186
  %120 = load float, ptr %119, align 4, !dbg !4186
  %121 = fmul float %97, %120, !dbg !4187
  store float %121, ptr addrspace(271) %61, align 4, !dbg !4188
  %122 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !4189
  %123 = load float, ptr %122, align 8, !dbg !4189
  %124 = fmul float %97, %123, !dbg !4190
  store float %124, ptr addrspace(271) %68, align 8, !dbg !4191
  %125 = load i16, ptr addrspace(271) %82, align 8, !dbg !4192
  %126 = add i16 %125, 1, !dbg !4193
  store i16 %126, ptr addrspace(271) %82, align 8, !dbg !4194
  %127 = load i32, ptr %25, align 4, !dbg !4195
  %128 = and i32 %127, 20, !dbg !4197
  %129 = icmp eq i32 %128, 0, !dbg !4197
  br i1 %129, label %176, label %174, !dbg !4197

130:                                              ; preds = %81
  store float 0.000000e+00, ptr addrspace(271) %49, align 16, !dbg !4198
  store float 0.000000e+00, ptr addrspace(271) %61, align 4, !dbg !4200
  store float 0.000000e+00, ptr addrspace(271) %68, align 8, !dbg !4201
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 240, !dbg !4202
  store float 0.000000e+00, ptr addrspace(271) %131, align 16, !dbg !4203
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 236, !dbg !4204
  store float 0.000000e+00, ptr addrspace(271) %132, align 4, !dbg !4205
  %133 = load float, ptr %51, align 16, !dbg !4206
  store float %133, ptr addrspace(271) %58, align 16, !dbg !4207
  %134 = load float, ptr %59, align 4, !dbg !4208
  %135 = load float, ptr addrspace(271) %54, align 4, !dbg !4209
  %136 = fsub float %134, %135, !dbg !4210
  store float %136, ptr addrspace(271) %65, align 4, !dbg !4211
  %137 = load float, ptr %66, align 8, !dbg !4212
  store float %137, ptr addrspace(271) %72, align 8, !dbg !4213
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 192, !dbg !4214
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !4215
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef %139) #9, !dbg !4216
  %140 = load float, ptr %51, align 16, !dbg !4217
  %141 = load float, ptr %2, align 16, !dbg !4218
  %142 = load float, ptr addrspace(271) %54, align 4, !dbg !4219
  %143 = fmul float %141, %142, !dbg !4220
  %144 = fadd float %140, %143, !dbg !4221
  store float %144, ptr addrspace(271) %58, align 16, !dbg !4222
  %145 = load float, ptr %59, align 4, !dbg !4223
  %146 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !4224
  %147 = load float, ptr %146, align 4, !dbg !4224
  %148 = fmul float %142, %147, !dbg !4225
  %149 = fadd float %145, %148, !dbg !4226
  store float %149, ptr addrspace(271) %65, align 4, !dbg !4227
  %150 = load float, ptr %66, align 8, !dbg !4228
  %151 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !4229
  %152 = load float, ptr %151, align 8, !dbg !4229
  %153 = fmul float %142, %152, !dbg !4230
  %154 = fadd float %150, %153, !dbg !4231
  store float %154, ptr addrspace(271) %72, align 8, !dbg !4232
  %155 = load i32, ptr addrspace(271) %10, align 16, !dbg !4233
  %156 = and i32 %155, 512, !dbg !4235
  %157 = icmp eq i32 %156, 0, !dbg !4236
  br i1 %157, label %158, label %171, !dbg !4237

158:                                              ; preds = %130
  %159 = call i32 @Port_Rand() #9, !dbg !4238
  %160 = srem i32 %159, 3, !dbg !4240
  %161 = sext i32 %160 to i64, !dbg !4241
  %162 = getelementptr inbounds float, ptr @__const.EftKiBomb_HandleHits.angles, i64 %161, !dbg !4241
  %163 = load float, ptr %162, align 4, !dbg !4241
  %164 = fmul float %163, 0x400921FB40000000, !dbg !4242
  %165 = fdiv float %164, 1.800000e+02, !dbg !4243
  %166 = call float @EftMath_WrapAngle(float noundef %165) #9, !dbg !4244
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 232, !dbg !4245
  store float %166, ptr addrspace(271) %167, align 8, !dbg !4246
  %168 = load i32, ptr %25, align 4, !dbg !4247
  %169 = and i32 %168, -5, !dbg !4248
  store i32 %169, ptr %25, align 4, !dbg !4249
  %170 = load i32, ptr addrspace(271) %10, align 16, !dbg !4250
  br label %171, !dbg !4251

171:                                              ; preds = %158, %130
  %172 = phi i32 [ %170, %158 ], [ %155, %130 ], !dbg !4250
  %173 = or i32 %172, 512, !dbg !4252
  store i32 %173, ptr addrspace(271) %10, align 16, !dbg !4253
  br label %176

174:                                              ; preds = %94
  %175 = and i32 %127, -21, !dbg !4254
  store i32 %175, ptr %25, align 4, !dbg !4197
  br label %176, !dbg !4197

176:                                              ; preds = %174, %94, %29, %45, %171, %39, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !4197
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !4197
  ret void, !dbg !4256
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBomb_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4257 {
    #dbg_value(ptr %0, !4259, !DIExpression(), !4260)
  tail call void @EftKiBomb_UpdateModel(ptr noundef %0) #11, !dbg !4261
  ret void, !dbg !4262
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBomb_UpdateModel(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4263 {
  %2 = alloca %struct.EftRMtx, align 16, !DIAssignID !4276
    #dbg_assign(i1 poison, !4266, !DIExpression(), !4276, ptr %2, !DIExpression(), !4277)
  %3 = alloca %struct.EftRMtx, align 16, !DIAssignID !4278
    #dbg_assign(i1 poison, !4267, !DIExpression(), !4278, ptr %3, !DIExpression(), !4277)
  %4 = alloca %union.EftRVec, align 16, !DIAssignID !4279
    #dbg_assign(i1 poison, !4268, !DIExpression(), !4279, ptr %4, !DIExpression(), !4277)
    #dbg_value(ptr %0, !4265, !DIExpression(), !4277)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !4280
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !4281
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !4282
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4283
  %6 = load ptr addrspace(271), ptr %5, align 8, !dbg !4284
    #dbg_value(ptr addrspace(271) %6, !4269, !DIExpression(), !4277)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 300, !dbg !4285
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !4285
  %9 = icmp eq i32 %8, -1, !dbg !4286
  br i1 %9, label %28, label %10, !dbg !4287

10:                                               ; preds = %1
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #9, !dbg !4288
  call void @Mtx_StoreIdentity(ptr noundef nonnull %3) #9, !dbg !4289
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 224, !dbg !4290
  %12 = load float, ptr addrspace(271) %11, align 16, !dbg !4290
  %13 = fmul float %12, 3.500000e+00, !dbg !4291
  store float %13, ptr %3, align 16, !dbg !4292, !DIAssignID !4293
    #dbg_assign(float %13, !4267, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4293, ptr %3, !DIExpression(), !4277)
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !4294
  store float %13, ptr %14, align 4, !dbg !4295, !DIAssignID !4296
    #dbg_assign(float %13, !4267, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4296, ptr %14, !DIExpression(), !4277)
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !4297
  store float %13, ptr %15, align 8, !dbg !4298, !DIAssignID !4299
    #dbg_assign(float %13, !4267, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !4299, ptr %15, !DIExpression(), !4277)
  call void @Mtx_Mul(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %3) #9, !dbg !4300
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 232, !dbg !4301
  %17 = load float, ptr addrspace(271) %16, align 8, !dbg !4301
  %18 = fneg float %17, !dbg !4302
  %19 = call float @EftMath_WrapAngle(float noundef %18) #9, !dbg !4303
    #dbg_value(float %19, !4270, !DIExpression(), !4304)
    #dbg_value(ptr %2, !4274, !DIExpression(), !4304)
    #dbg_value(ptr %2, !4275, !DIExpression(), !4304)
  call void @Mtx_RotateX(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %19) #9, !dbg !4305
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !4306
  %21 = load float, ptr addrspace(271) %20, align 16, !dbg !4307
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 100, !dbg !4308
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !4308
  %24 = fadd float %23, 1.500000e+00, !dbg !4309
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 104, !dbg !4310
  %26 = load float, ptr addrspace(271) %25, align 8, !dbg !4310
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef %21, float noundef %24, float noundef %26, float noundef 1.000000e+00) #9, !dbg !4311
  call void @Mtx_SetTrans(ptr noundef nonnull %2, ptr noundef nonnull %4) #9, !dbg !4312
  %27 = load i32, ptr addrspace(271) %7, align 4, !dbg !4313
  call void @EftObj_SetMtx(i32 noundef %27, ptr noundef nonnull %2) #9, !dbg !4314
  br label %28, !dbg !4315

28:                                               ; preds = %10, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !4316
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !4316
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !4316
  ret void, !dbg !4317
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBombMgr_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !4318 {
    #dbg_value(ptr %0, !4320, !DIExpression(), !4328)
    #dbg_value(ptr %1, !4321, !DIExpression(), !4328)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4329
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !4330
    #dbg_value(ptr addrspace(271) %4, !4322, !DIExpression(), !4328)
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !4331
    #dbg_value(i64 88, !4325, !DIExpression(), !4332)
  %5 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !4333
    #dbg_value(i32 %5, !4327, !DIExpression(), !4332)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 88) #9, !dbg !4334
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4335
  store ptr addrspace(271) %7, ptr addrspace(271) %4, align 4, !dbg !4336
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 88) #9, !dbg !4337
  %9 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4338
    #dbg_value(ptr addrspace(271) %9, !4323, !DIExpression(), !4328)
  %10 = load i32, ptr %1, align 4, !dbg !4339
  %11 = tail call ptr @BtlScene_GetCharPackEntry(i32 noundef %10, i32 noundef 4) #9, !dbg !4340
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !4341
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84, !dbg !4342
  store ptr addrspace(271) %12, ptr addrspace(271) %13, align 4, !dbg !4343
  %14 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %11, i32 noundef 1) #9, !dbg !4344
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !4345
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !4346
  store ptr addrspace(271) %15, ptr addrspace(271) %16, align 4, !dbg !4347
  %17 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 10, i32 noundef 304) #9, !dbg !4348
    #dbg_value(ptr addrspace(271) poison, !4324, !DIExpression(), !4328)
  %18 = load i32, ptr %1, align 4, !dbg !4349
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4350
  %20 = load i32, ptr %19, align 4, !dbg !4350
  tail call void @EftChar_SetList(i32 noundef %18, i32 noundef %20, ptr noundef %17) #9, !dbg !4351
  ret void, !dbg !4352
}

; Function Attrs: noimplicitfloat
declare !dbg !4353 dso_local ptr @BtlScene_GetPackEntry(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBombMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4356 {
    #dbg_value(ptr %0, !4358, !DIExpression(), !4365)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4366
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !4367
    #dbg_value(ptr addrspace(271) %3, !4359, !DIExpression(), !4365)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !4368
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !4369
  br i1 %5, label %9, label %6, !dbg !4370

6:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %4, !4360, !DIExpression(), !4371)
  %7 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !4372
    #dbg_value(i32 %7, !4364, !DIExpression(), !4371)
  %8 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4373
  tail call void @BtlPool_Free(i32 noundef %7, ptr noundef %8) #9, !dbg !4374
  store ptr addrspace(271) null, ptr addrspace(271) %3, align 4, !dbg !4375
  br label %9, !dbg !4376

9:                                                ; preds = %6, %1
  ret void, !dbg !4377
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftKiBombMgr_Update() local_unnamed_addr #6 !dbg !4378 {
  ret void, !dbg !4379
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBomb_Fire(ptr dead_on_return noundef %0) local_unnamed_addr #0 !dbg !4380 {
    #dbg_value(ptr %0, !4382, !DIExpression(DW_OP_deref), !4384)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !4385
  %3 = load i16, ptr %2, align 2, !dbg !4385
  %4 = sext i16 %3 to i32, !dbg !4386
  %5 = tail call ptr @EftChar_GetList(i32 noundef %4, i32 noundef 2) #9, !dbg !4387
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !4388
    #dbg_value(ptr addrspace(271) %6, !4383, !DIExpression(), !4384)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !4389
  br i1 %7, label %11, label %8, !dbg !4391

8:                                                ; preds = %1
  %9 = tail call ptr @BtlTaskList_AddTail(ptr noundef %5, ptr noundef nonnull @gEftKiBombClass, ptr noundef nonnull %0) #9, !dbg !4392
  %10 = tail call ptr @BtlTaskList_AddTail(ptr noundef %5, ptr noundef nonnull @gEftKiBombClass, ptr noundef nonnull %0) #9, !dbg !4394
  br label %11, !dbg !4395

11:                                               ; preds = %8, %1
  ret void, !dbg !4396
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftKiBomb_SetContact(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #5 !dbg !4397 {
    #dbg_value(ptr %0, !4401, !DIExpression(), !4403)
    #dbg_value(ptr %1, !4402, !DIExpression(), !4403)
  %3 = icmp eq ptr %0, null, !dbg !4404
  br i1 %3, label %17, label %4, !dbg !4406

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 16, !dbg !4407
  %6 = and i8 %5, 1, !dbg !4408
  %7 = icmp eq i8 %6, 0, !dbg !4409
  br i1 %7, label %8, label %17, !dbg !4410

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4411
  %10 = load ptr addrspace(271), ptr %9, align 8, !dbg !4411
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !4412
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftKiBomb_Update to ptr addrspace(271)), !dbg !4413
  br i1 %12, label %13, label %17, !dbg !4414

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4415
  %15 = load ptr addrspace(271), ptr %14, align 8, !dbg !4415
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 144, !dbg !4417
  %p32fix.12 = addrspacecast ptr addrspace(271) %16 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %p32fix.12, ptr noundef nonnull align 16 dereferenceable(64) %1, i64 64, i1 false), !dbg !4418
  br label %17, !dbg !4419

17:                                               ; preds = %13, %8, %4, %2
  ret void, !dbg !4420
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiBomb_Reflect(ptr noundef initializes((0, 16)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !4421 {
    #dbg_value(ptr %0, !4423, !DIExpression(), !4428)
    #dbg_value(ptr %1, !4424, !DIExpression(), !4428)
    #dbg_value(ptr %2, !4425, !DIExpression(), !4428)
  %4 = load float, ptr %2, align 16, !dbg !4429
    #dbg_value(float poison, !4426, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4428)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !4430
  %6 = load float, ptr %5, align 4, !dbg !4430
  %7 = fneg float %6, !dbg !4431
    #dbg_value(float %7, !4426, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4428)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !4432
  %9 = load float, ptr %8, align 8, !dbg !4432
    #dbg_value(float poison, !4426, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4428)
  %10 = load float, ptr %1, align 16, !dbg !4433
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4434
  %12 = load float, ptr %11, align 4, !dbg !4434
  %13 = fmul float %12, %7, !dbg !4435
  %14 = fmul float %4, %10, !dbg !4436
  %15 = fsub float %13, %14, !dbg !4436
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !4437
  %17 = load float, ptr %16, align 8, !dbg !4437
  %18 = fmul float %9, %17, !dbg !4438
  %19 = fsub float %15, %18, !dbg !4438
  %20 = fmul float %19, -2.000000e+00, !dbg !4439
    #dbg_value(float %20, !4427, !DIExpression(), !4428)
  %21 = fmul float %4, %20, !dbg !4440
  %22 = fsub float %10, %21, !dbg !4440
  store float %22, ptr %0, align 16, !dbg !4441
  %23 = load float, ptr %11, align 4, !dbg !4442
  %24 = fmul float %6, %20, !dbg !4443
  %25 = fsub float %23, %24, !dbg !4443
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4444
  store float %25, ptr %26, align 4, !dbg !4445
  %27 = load float, ptr %16, align 8, !dbg !4446
  %28 = fmul float %9, %20, !dbg !4447
  %29 = fsub float %27, %28, !dbg !4447
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4448
  store float %29, ptr %30, align 8, !dbg !4449
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4450
  store float 1.000000e+00, ptr %31, align 4, !dbg !4451
  tail call void @Vec3_Normalize(ptr noundef nonnull %0, ptr noundef nonnull %0) #9, !dbg !4452
  ret void, !dbg !4453
}

; Function Attrs: noimplicitfloat
declare !dbg !4454 dso_local float @BtlStage_GetBottom() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4455 dso_local i32 @BtlCharApi_GetOpponentObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4456 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4457 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4460 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !4463 dso_local i32 @EftImpact_SpawnBlast(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4467 dso_local void @BtlCharApi_PlaySoundAt(ptr noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4470 dso_local void @EftObj_SetVisible(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4473 dso_local void @EftGndDust_SpawnImpact(i32 noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4476 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4479 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_AddHitRecord(ptr noundef %0) local_unnamed_addr #0 !dbg !4482 {
    #dbg_value(ptr %0, !4484, !DIExpression(), !4503)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4504
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !4505
    #dbg_value(ptr addrspace(271) %3, !4485, !DIExpression(), !4503)
  %4 = tail call ptr @EftHit_GetNew() #9, !dbg !4506
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !4507
    #dbg_value(ptr addrspace(271) %5, !4499, !DIExpression(), !4503)
  %6 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !4508
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !4509
  store ptr addrspace(271) %6, ptr addrspace(271) %7, align 16, !dbg !4510
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !4511
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !4512
  %p32fix.13 = addrspacecast ptr addrspace(271) %8 to ptr
  %p32fix.14 = addrspacecast ptr addrspace(271) %9 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %p32fix.13, ptr noundef nonnull align 16 dereferenceable(64) %p32fix.14, i64 64, i1 false), !dbg !4513
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !4514
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !4515
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !4516
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !4516
  %13 = trunc i32 %12 to i8, !dbg !4517
  %14 = lshr i8 %13, 5, !dbg !4517
  %15 = and i8 %14, 1, !dbg !4517
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 92, !dbg !4518
  store i8 %15, ptr addrspace(271) %16, align 4, !dbg !4519
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !4520
  %18 = load i32, ptr addrspace(271) %17, align 16, !dbg !4521
  %19 = or i32 %18, 1024, !dbg !4522
  store i32 %19, ptr addrspace(271) %17, align 16, !dbg !4523
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !4524
  store ptr addrspace(271) %3, ptr addrspace(271) %20, align 8, !dbg !4525
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 228, !dbg !4526
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !4527
    #dbg_value(float %22, !4502, !DIExpression(), !4503)
  %23 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !4528
    #dbg_value(ptr addrspace(271) poison, !4500, !DIExpression(), !4503)
  %24 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !4529
    #dbg_value(ptr addrspace(271) poison, !4501, !DIExpression(), !4503)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !4530
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !4531
  tail call void @ColSphere_Set(ptr noundef %23, ptr noundef %26, float noundef %22) #9, !dbg !4532
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !4533
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !4534
  tail call void @ColSphere_Set(ptr noundef %24, ptr noundef %28, float noundef %22) #9, !dbg !4535
  tail call void @EftHit_SetShapeSpheres(ptr noundef %4, ptr noundef %23, ptr noundef %24) #9, !dbg !4536
  tail call void @EftHit_Add(ptr noundef %4) #9, !dbg !4537
  ret void, !dbg !4538
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_Turn(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !4539 {
  %3 = alloca %union.EftRVec, align 16, !DIAssignID !4547
    #dbg_assign(i1 poison, !4546, !DIExpression(), !4547, ptr %3, !DIExpression(), !4548)
    #dbg_value(ptr %0, !4544, !DIExpression(), !4548)
    #dbg_value(ptr %1, !4545, !DIExpression(), !4548)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !4549
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !4550
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4551
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !4552
  tail call void @Vec3_Lerp(ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef nonnull %6, float noundef 0x3FE6666660000000) #9, !dbg !4553
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4554
  %8 = load i32, ptr %7, align 4, !dbg !4554
  %9 = and i32 %8, 64, !dbg !4556
  %10 = icmp eq i32 %9, 0, !dbg !4557
  br i1 %10, label %22, label %11, !dbg !4558

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 18, !dbg !4559
  %13 = load i16, ptr %12, align 2, !dbg !4559
  %14 = xor i16 %13, 1, !dbg !4561
  %15 = sext i16 %14 to i32, !dbg !4562
  call void @BtlCharApi_GetDeflectDir(i32 noundef %15, ptr noundef nonnull %3) #9, !dbg !4563
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !4564
  call void @Vec4_Copy(ptr noundef nonnull %16, ptr noundef nonnull %3) #9, !dbg !4565
  %17 = load i16, ptr %12, align 2, !dbg !4566
  %18 = xor i16 %17, 1, !dbg !4567
  store i16 %18, ptr %12, align 2, !dbg !4568
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 208, !dbg !4569
  %20 = load i32, ptr %19, align 16, !dbg !4570
  %21 = or i32 %20, 4, !dbg !4571
  store i32 %21, ptr %19, align 16, !dbg !4572
  br label %37, !dbg !4573

22:                                               ; preds = %2
  %23 = and i32 %8, 128, !dbg !4574
  %24 = icmp eq i32 %23, 0, !dbg !4576
  br i1 %24, label %37, label %25, !dbg !4577

25:                                               ; preds = %22
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 18, !dbg !4578
  %27 = load i16, ptr %26, align 2, !dbg !4578
  %28 = xor i16 %27, 1, !dbg !4580
  %29 = sext i16 %28 to i32, !dbg !4581
  call void @BtlCharApi_GetDeflectDir(i32 noundef %29, ptr noundef nonnull %3) #9, !dbg !4582
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !4583
  call void @Vec4_Copy(ptr noundef nonnull %30, ptr noundef nonnull %3) #9, !dbg !4584
  %31 = load i16, ptr %26, align 2, !dbg !4585
  %32 = xor i16 %31, 1, !dbg !4586
  store i16 %32, ptr %26, align 2, !dbg !4587
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !4588
  %34 = load i16, ptr %33, align 4, !dbg !4589
  %35 = sext i16 %34 to i32, !dbg !4590
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 212, !dbg !4591
  store i32 %35, ptr %36, align 4, !dbg !4592
  br label %37, !dbg !4593

37:                                               ; preds = %22, %25, %11
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !4594
  ret void, !dbg !4595
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_Launch(ptr noundef %0) local_unnamed_addr #0 !dbg !4596 {
  %2 = alloca %struct.EftRMtx, align 16, !DIAssignID !4603
    #dbg_assign(i1 poison, !4599, !DIExpression(), !4603, ptr %2, !DIExpression(), !4604)
    #dbg_value(ptr %0, !4598, !DIExpression(), !4604)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !4605
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4606
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !4607
    #dbg_value(ptr addrspace(271) %4, !4600, !DIExpression(), !4604)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 18, !dbg !4608
  %6 = load i16, ptr addrspace(271) %5, align 2, !dbg !4608
  %7 = sext i16 %6 to i32, !dbg !4609
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !4610
  %9 = load i16, ptr addrspace(271) %8, align 4, !dbg !4610
  %10 = sext i16 %9 to i32, !dbg !4611
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !4612
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4613
  tail call void @BtlCharApi_GetNodePos(i32 noundef %7, i32 noundef %10, ptr noundef %12) #9, !dbg !4614
  %13 = load i16, ptr addrspace(271) %5, align 2, !dbg !4615
  %14 = sext i16 %13 to i32, !dbg !4616
  %15 = load i16, ptr addrspace(271) %8, align 4, !dbg !4617
  %16 = sext i16 %15 to i32, !dbg !4618
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4619
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !4620
  tail call void @BtlCharApi_GetNodePos(i32 noundef %14, i32 noundef %16, ptr noundef %18) #9, !dbg !4621
  %19 = load i16, ptr addrspace(271) %5, align 2, !dbg !4622
  %20 = sext i16 %19 to i32, !dbg !4623
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !4624
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !4625
  tail call void @BtlCharApi_GetNodePos(i32 noundef %20, i32 noundef 17, ptr noundef %22) #9, !dbg !4626
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !4627
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !4628
  %25 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4629
  tail call void @Vec4_Copy(ptr noundef %24, ptr noundef %25) #9, !dbg !4630
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !4631
  %27 = load float, ptr addrspace(271) %26, align 8, !dbg !4632
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 224, !dbg !4633
  store float %27, ptr addrspace(271) %28, align 16, !dbg !4634
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !4635
  %30 = load float, ptr addrspace(271) %29, align 16, !dbg !4636
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 220, !dbg !4637
  store float %30, ptr addrspace(271) %31, align 4, !dbg !4638
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !4639
  %33 = load i16, ptr addrspace(271) %32, align 4, !dbg !4640
  %34 = sext i16 %33 to i32, !dbg !4641
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 212, !dbg !4642
  store i32 %34, ptr addrspace(271) %35, align 4, !dbg !4643
  %36 = fmul float %27, 5.000000e+00, !dbg !4644
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 228, !dbg !4645
  store float %36, ptr addrspace(271) %37, align 4, !dbg !4646
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 240, !dbg !4647
  store float 5.000000e-01, ptr addrspace(271) %38, align 16, !dbg !4648
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 250, !dbg !4649
  store i16 0, ptr addrspace(271) %39, align 2, !dbg !4650
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 246, !dbg !4651
  store i16 0, ptr addrspace(271) %40, align 2, !dbg !4652
  %41 = tail call i32 @Port_Rand() #9, !dbg !4653
  %42 = sitofp i32 %41 to float, !dbg !4654
  %43 = fdiv float %42, 0x41DFFFFFE0000000, !dbg !4655
  %44 = fmul float %43, 1.000000e+01, !dbg !4656
  %45 = fadd float %44, -5.000000e+00, !dbg !4657
  %46 = fadd float %45, 3.200000e+01, !dbg !4658
    #dbg_value(float %46, !4602, !DIExpression(), !4604)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 236, !dbg !4659
  store float %46, ptr addrspace(271) %47, align 4, !dbg !4660
  %48 = tail call i32 @Port_Rand() #9, !dbg !4661
  %49 = sitofp i32 %48 to float, !dbg !4662
  %50 = fdiv float %49, 0x41DFFFFFE0000000, !dbg !4663
  %51 = fcmp olt float %50, 5.000000e-01, !dbg !4664
  %52 = fneg float %46, !dbg !4665
  %53 = select i1 %51, float %46, float %52, !dbg !4665
  store float %53, ptr addrspace(271) %47, align 4, !dbg !4666
  %54 = load float, ptr addrspace(271) %31, align 4, !dbg !4667
  tail call void @Vec3_Scale(ptr noundef %24, ptr noundef %24, float noundef %54) #9, !dbg !4668
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 216, !dbg !4669
  store i32 0, ptr addrspace(271) %55, align 8, !dbg !4670
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 468, !dbg !4671
  store i16 15, ptr addrspace(271) %56, align 4, !dbg !4672
  %57 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #9, !dbg !4673
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 56, !dbg !4674
  %59 = load ptr addrspace(271), ptr %58, align 8, !dbg !4674
  %60 = load ptr addrspace(271), ptr addrspace(271) %59, align 4, !dbg !4675
    #dbg_value(ptr addrspace(271) %60, !4601, !DIExpression(), !4604)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #9, !dbg !4676
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 252, !dbg !4677
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !4678
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 80, !dbg !4679
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !4679
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !4680
  %66 = call i32 @EftObj_Create(ptr noundef %62, ptr noundef %65) #9, !dbg !4681
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 300, !dbg !4682
  store i32 %66, ptr addrspace(271) %67, align 4, !dbg !4683
  %68 = icmp eq i32 %66, -1, !dbg !4684
  br i1 %68, label %71, label %69, !dbg !4686

69:                                               ; preds = %1
  call void @Mtx_SetTrans(ptr noundef nonnull %2, ptr noundef %18) #9, !dbg !4687
  %70 = load i32, ptr addrspace(271) %67, align 4, !dbg !4689
  call void @EftObj_SetMtx(i32 noundef %70, ptr noundef nonnull %2) #9, !dbg !4690
  br label %71, !dbg !4691

71:                                               ; preds = %69, %1
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 8, !dbg !4692
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 464, !dbg !4693
  store ptr addrspace(271) %72, ptr addrspace(271) %73, align 16, !dbg !4694
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !4695
  ret void, !dbg !4696
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_StepTex(ptr noundef %0) local_unnamed_addr #0 !dbg !4697 {
    #dbg_value(ptr %0, !4711, !DIExpression(), !4716)
  %2 = icmp eq ptr %0, null, !dbg !4717
  br i1 %2, label %15, label %3, !dbg !4718

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !4719
  %5 = load i32, ptr %4, align 4, !dbg !4719
  %6 = and i32 %5, 1, !dbg !4720
  %7 = icmp eq i32 %6, 0, !dbg !4721
  br i1 %7, label %8, label %15, !dbg !4722

8:                                                ; preds = %3
  %9 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %0, i32 noundef 1, i32 noundef 0) #9, !dbg !4723
    #dbg_value(i64 %9, !4712, !DIExpression(), !4724)
  %10 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %0) #9, !dbg !4725
    #dbg_value(i64 %10, !4715, !DIExpression(), !4724)
  %11 = shl i64 %10, 37, !dbg !4726
  %12 = or i64 %11, %9, !dbg !4727
  store i64 %12, ptr %0, align 8, !dbg !4728
  %13 = load i32, ptr %4, align 4, !dbg !4729
  %14 = or i32 %13, 1, !dbg !4730
  store i32 %14, ptr %4, align 4, !dbg !4731
  br label %15, !dbg !4732

15:                                               ; preds = %8, %3, %1
  ret void, !dbg !4733
}

; Function Attrs: noimplicitfloat
declare !dbg !4734 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4739 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !4742 {
    #dbg_value(ptr %0, !4744, !DIExpression(), !4747)
    #dbg_value(ptr %1, !4745, !DIExpression(), !4747)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4748
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !4749
    #dbg_value(ptr addrspace(271) %4, !4746, !DIExpression(), !4747)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4750
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 480) #9, !dbg !4751
  %p32fix.15 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(80) %p32fix.15, ptr noundef nonnull align 16 dereferenceable(80) %1, i64 80, i1 false), !dbg !4752
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 18, !dbg !4753
  %8 = load i16, ptr %7, align 2, !dbg !4754
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !4755
  store i16 %8, ptr addrspace(271) %9, align 16, !dbg !4756
  tail call void @EftKiObj_Launch(ptr noundef %0) #11, !dbg !4757
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 208, !dbg !4758
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !4759
  %12 = or i32 %11, 192, !dbg !4760
  store i32 %12, ptr addrspace(271) %10, align 16, !dbg !4761
  %13 = load i16, ptr %7, align 2, !dbg !4762
  %14 = sext i16 %13 to i32, !dbg !4763
  %15 = icmp eq i16 %13, 0, !dbg !4764
  br i1 %15, label %22, label %16, !dbg !4765

16:                                               ; preds = %2
  %17 = add nsw i32 %14, -2, !dbg !4766
  %18 = icmp ult i32 %17, 14, !dbg !4767
  br i1 %18, label %19, label %22, !dbg !4768

19:                                               ; preds = %16
  %20 = shl nuw nsw i32 %14, 20, !dbg !4769
  %21 = add nsw i32 %20, -1048576, !dbg !4769
  br label %22, !dbg !4770

22:                                               ; preds = %19, %16, %2
  %23 = phi i32 [ 2048, %2 ], [ %21, %19 ], [ 4096, %16 ], !dbg !4763
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %23) #9, !dbg !4771
  ret void, !dbg !4772
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4773 {
    #dbg_value(ptr %0, !4775, !DIExpression(), !4777)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4778
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !4779
    #dbg_value(ptr addrspace(271) %3, !4776, !DIExpression(), !4777)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 300, !dbg !4780
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !4780
  %6 = icmp eq i32 %5, -1, !dbg !4782
  br i1 %6, label %8, label %7, !dbg !4783

7:                                                ; preds = %1
  tail call void @EftObj_Destroy(i32 noundef %5) #9, !dbg !4784
  br label %8, !dbg !4786

8:                                                ; preds = %7, %1
  ret void, !dbg !4787
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !4788 {
    #dbg_value(ptr %0, !4790, !DIExpression(), !4793)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4794
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !4795
    #dbg_value(ptr addrspace(271) %3, !4791, !DIExpression(), !4793)
  %4 = tail call i32 @BtlScene_IsAnyCharStopped() #9, !dbg !4796
  %5 = icmp eq i32 %4, 0, !dbg !4798
  br i1 %5, label %6, label %62, !dbg !4799

6:                                                ; preds = %1
  %7 = tail call i32 @EftKiObj_Step(ptr noundef nonnull %0) #9, !dbg !4800
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !4802
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !4802
  %10 = and i32 %9, 128, !dbg !4804
  %11 = icmp eq i32 %10, 0, !dbg !4805
  br i1 %11, label %40, label %12, !dbg !4806

12:                                               ; preds = %6
    #dbg_value(ptr %0, !4484, !DIExpression(), !4807)
  %13 = load ptr addrspace(271), ptr %2, align 8, !dbg !4810
    #dbg_value(ptr addrspace(271) %13, !4485, !DIExpression(), !4807)
  %14 = tail call ptr @EftHit_GetNew() #9, !dbg !4811
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !4812
    #dbg_value(ptr addrspace(271) %15, !4499, !DIExpression(), !4807)
  %16 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !4813
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 96, !dbg !4814
  store ptr addrspace(271) %16, ptr addrspace(271) %17, align 16, !dbg !4815
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !4816
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 80, !dbg !4817
  %p32fix.16 = addrspacecast ptr addrspace(271) %18 to ptr
  %p32fix.17 = addrspacecast ptr addrspace(271) %19 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %p32fix.16, ptr noundef nonnull align 16 dereferenceable(64) %p32fix.17, i64 64, i1 false), !dbg !4818
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 84, !dbg !4819
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !4820
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 208, !dbg !4821
  %22 = load i32, ptr addrspace(271) %21, align 16, !dbg !4821
  %23 = trunc i32 %22 to i8, !dbg !4822
  %24 = lshr i8 %23, 5, !dbg !4822
  %25 = and i8 %24, 1, !dbg !4822
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 92, !dbg !4823
  store i8 %25, ptr addrspace(271) %26, align 4, !dbg !4824
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 80, !dbg !4825
  %28 = load i32, ptr addrspace(271) %27, align 16, !dbg !4826
  %29 = or i32 %28, 1024, !dbg !4827
  store i32 %29, ptr addrspace(271) %27, align 16, !dbg !4828
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 104, !dbg !4829
  store ptr addrspace(271) %13, ptr addrspace(271) %30, align 8, !dbg !4830
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 228, !dbg !4831
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !4832
    #dbg_value(float %32, !4502, !DIExpression(), !4807)
  %33 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !4833
    #dbg_value(ptr addrspace(271) poison, !4500, !DIExpression(), !4807)
  %34 = tail call ptr @EftHitArena_AllocSphere() #9, !dbg !4834
    #dbg_value(ptr addrspace(271) poison, !4501, !DIExpression(), !4807)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 96, !dbg !4835
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !4836
  tail call void @ColSphere_Set(ptr noundef %33, ptr noundef %36, float noundef %32) #9, !dbg !4837
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 112, !dbg !4838
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !4839
  tail call void @ColSphere_Set(ptr noundef %34, ptr noundef %38, float noundef %32) #9, !dbg !4840
  tail call void @EftHit_SetShapeSpheres(ptr noundef %14, ptr noundef %33, ptr noundef %34) #9, !dbg !4841
  tail call void @EftHit_Add(ptr noundef %14) #9, !dbg !4842
  %39 = load i32, ptr addrspace(271) %8, align 16, !dbg !4843
  br label %40, !dbg !4845

40:                                               ; preds = %12, %6
  %41 = phi i32 [ %39, %12 ], [ %9, %6 ], !dbg !4843
  %42 = and i32 %41, 8, !dbg !4846
  %43 = icmp eq i32 %42, 0, !dbg !4847
  br i1 %43, label %45, label %44, !dbg !4848

44:                                               ; preds = %40
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !4849
    #dbg_value(i32 1, !4792, !DIExpression(), !4793)
  br label %62, !dbg !4851

45:                                               ; preds = %40
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 464, !dbg !4852
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 16, !dbg !4852
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !4854
    #dbg_value(ptr %48, !4711, !DIExpression(), !4855)
  %49 = icmp eq ptr %48, null, !dbg !4857
  br i1 %49, label %62, label %50, !dbg !4858

50:                                               ; preds = %45
  %51 = getelementptr inbounds nuw i8, ptr %48, i64 68, !dbg !4859
  %52 = load i32, ptr %51, align 4, !dbg !4859
  %53 = and i32 %52, 1, !dbg !4860
  %54 = icmp eq i32 %53, 0, !dbg !4861
  br i1 %54, label %55, label %62, !dbg !4862

55:                                               ; preds = %50
  %56 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %48, i32 noundef 1, i32 noundef 0) #9, !dbg !4863
    #dbg_value(i64 %56, !4712, !DIExpression(), !4864)
  %57 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %48) #9, !dbg !4865
    #dbg_value(i64 %57, !4715, !DIExpression(), !4864)
  %58 = shl i64 %57, 37, !dbg !4866
  %59 = or i64 %58, %56, !dbg !4867
  store i64 %59, ptr %48, align 8, !dbg !4868
  %60 = load i32, ptr %51, align 4, !dbg !4869
  %61 = or i32 %60, 1, !dbg !4870
  store i32 %61, ptr %51, align 4, !dbg !4871
  br label %62, !dbg !4872

62:                                               ; preds = %55, %50, %45, %44, %1
  ret void, !dbg !4873
}

; Function Attrs: noimplicitfloat
declare !dbg !4874 dso_local i32 @EftKiObj_Step(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_TerrainBeamStruggle() local_unnamed_addr #0 !dbg !4875 {
  %1 = alloca %struct.TdEvent, align 4, !DIAssignID !4903
    #dbg_assign(i1 poison, !4881, !DIExpression(), !4903, ptr %1, !DIExpression(), !4904)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !4905
  %2 = load ptr addrspace(271), ptr @gEftStruggle, align 4, !dbg !4906
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !4908
  br i1 %3, label %58, label %4, !dbg !4909

4:                                                ; preds = %0
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !4910
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !4911
  br i1 %6, label %58, label %7, !dbg !4912

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !4913
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !4914
    #dbg_value(ptr addrspace(271) %9, !4877, !DIExpression(), !4904)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !4915
  br i1 %10, label %58, label %11, !dbg !4916

11:                                               ; preds = %7
  %12 = load i8, ptr addrspace(271) %9, align 16, !dbg !4917
  %13 = and i8 %12, 1, !dbg !4918
  %14 = icmp eq i8 %13, 0, !dbg !4919
  br i1 %14, label %15, label %58, !dbg !4920

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !4921
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 8, !dbg !4921
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !4922
  %19 = icmp eq ptr addrspace(271) %18, addrspacecast (ptr @EftStruggle_Update to ptr addrspace(271)), !dbg !4923
  br i1 %19, label %20, label %58, !dbg !4924

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !4925
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 8, !dbg !4926
    #dbg_value(ptr addrspace(271) %22, !4878, !DIExpression(), !4904)
  %23 = load float, ptr @sTdStruggleRadius, align 4, !dbg !4927
    #dbg_value(float %23, !4879, !DIExpression(), !4904)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !4928
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !4928
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !4929
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !4929
    #dbg_value(float poison, !4880, !DIExpression(), !4904)
  %28 = tail call i32 @__fpclassifyf(float noundef %23) #9, !dbg !4930
  %29 = and i32 %28, 256, !dbg !4932
  %30 = icmp ne i32 %29, 0, !dbg !4933
  %31 = fcmp ole float %23, 0.000000e+00
  %32 = or i1 %31, %30, !dbg !4934
  br i1 %32, label %58, label %33, !dbg !4934

33:                                               ; preds = %20
  %34 = fadd float %25, %27, !dbg !4935
  %35 = fmul float %34, 5.000000e-01, !dbg !4936
    #dbg_value(float %35, !4880, !DIExpression(), !4904)
  %36 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 52) #9, !dbg !4937
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4938
  store i32 -1, ptr %37, align 4, !dbg !4939, !DIAssignID !4940
    #dbg_assign(i32 -1, !4881, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4940, ptr %37, !DIExpression(), !4904)
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !4941
  store i32 8, ptr %38, align 4, !dbg !4942, !DIAssignID !4943
    #dbg_assign(i32 8, !4881, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4943, ptr %38, !DIExpression(), !4904)
  %39 = fmul float %23, 1.500000e+00, !dbg !4944
    #dbg_value(float %35, !4945, !DIExpression(), !4951)
    #dbg_value(float 1.000000e+00, !4950, !DIExpression(), !4951)
  %40 = fcmp ogt float %35, 1.000000e+00, !dbg !4953
  %41 = select i1 %40, float %35, float 1.000000e+00, !dbg !4954
  %42 = call float @Port_sqrtf(float noundef %41) #9, !dbg !4955
    #dbg_value(float %42, !4901, !DIExpression(), !4956)
    #dbg_value(float %42, !4957, !DIExpression(), !4964)
    #dbg_value(float 1.000000e+00, !4962, !DIExpression(), !4964)
    #dbg_value(float 2.000000e+00, !4963, !DIExpression(), !4964)
  %43 = fcmp olt float %42, 1.000000e+00, !dbg !4966
  %44 = fcmp ogt float %42, 2.000000e+00, !dbg !4967
  %45 = select i1 %44, float 2.000000e+00, float %42, !dbg !4967
  %46 = select i1 %43, float 1.000000e+00, float %45, !dbg !4967
  %47 = fmul float %39, %46, !dbg !4968
    #dbg_value(float %47, !4899, !DIExpression(), !4969)
    #dbg_value(float %47, !4957, !DIExpression(), !4970)
    #dbg_value(float 1.000000e+01, !4962, !DIExpression(), !4970)
    #dbg_value(float 2.500000e+02, !4963, !DIExpression(), !4970)
  %48 = fcmp olt float %47, 1.000000e+01, !dbg !4972
  %49 = fcmp ogt float %47, 2.500000e+02, !dbg !4973
  %50 = select i1 %49, float 2.500000e+02, float %47, !dbg !4973
  %51 = select i1 %48, float 1.000000e+01, float %50, !dbg !4973
  %52 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !4974
  store float %51, ptr %52, align 4, !dbg !4975, !DIAssignID !4976
    #dbg_assign(float %51, !4881, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !4976, ptr %52, !DIExpression(), !4904)
  %53 = fmul float %51, 0x3FD9999980000000, !dbg !4977
    #dbg_value(float 1.200000e+02, !4978, !DIExpression(), !4982)
    #dbg_value(float %53, !4981, !DIExpression(), !4982)
  %54 = fcmp ogt float %53, 1.200000e+02, !dbg !4984
  %55 = select i1 %54, float 1.200000e+02, float %53, !dbg !4985
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !4986
  store float %55, ptr %56, align 4, !dbg !4987, !DIAssignID !4988
    #dbg_assign(float %55, !4881, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !4988, ptr %56, !DIExpression(), !4904)
  %57 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !4989
  call void @Port_TerrainStruggleContact(ptr noundef nonnull %1, ptr noundef %57) #9, !dbg !4990
  br label %58, !dbg !4991

58:                                               ; preds = %20, %0, %4, %7, %11, %15, %33
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !4991
  ret void, !dbg !4992
}

; Function Attrs: noimplicitfloat
declare !dbg !4993 dso_local i32 @__fpclassifyf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4997 dso_local void @Port_TerrainStruggleContact(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryVisualKiBlast(i32 noundef %0, ptr noundef readonly captures(address_is_null) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !5000 {
  %4 = alloca %struct.EftRArg, align 16, !DIAssignID !5015
    #dbg_assign(i1 poison, !5009, !DIExpression(), !5015, ptr %4, !DIExpression(), !5016)
  %5 = alloca %union.EftRVec, align 16, !DIAssignID !5017
    #dbg_assign(i1 poison, !5010, !DIExpression(), !5017, ptr %5, !DIExpression(), !5016)
  %6 = alloca %struct.EftRArg, align 16
    #dbg_value(i32 %0, !5006, !DIExpression(), !5016)
    #dbg_value(ptr %1, !5007, !DIExpression(), !5016)
    #dbg_value(i32 %2, !5008, !DIExpression(), !5016)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !5018
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !5019
  %7 = icmp eq ptr %1, null, !dbg !5020
  br i1 %7, label %66, label %8, !dbg !5022

8:                                                ; preds = %3
  %9 = tail call ptr @EftChar_GetList(i32 noundef %0, i32 noundef 1) #9, !dbg !5023
  %10 = icmp eq ptr %9, null, !dbg !5024
  br i1 %10, label %66, label %11, !dbg !5025

11:                                               ; preds = %8
  %12 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 80) #9, !dbg !5026
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef 21, ptr noundef nonnull %5) #9, !dbg !5027
  %13 = load float, ptr %1, align 16, !dbg !5028
  %14 = load float, ptr %5, align 16, !dbg !5029
  %15 = fsub float %13, %14, !dbg !5030
    #dbg_value(float %15, !5011, !DIExpression(), !5016)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !5031
  %17 = load float, ptr %16, align 4, !dbg !5031
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !5032
  %19 = load float, ptr %18, align 4, !dbg !5032
  %20 = fsub float %17, %19, !dbg !5033
    #dbg_value(float %20, !5012, !DIExpression(), !5016)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !5034
  %22 = load float, ptr %21, align 8, !dbg !5034
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !5035
  %24 = load float, ptr %23, align 8, !dbg !5035
  %25 = fsub float %22, %24, !dbg !5036
    #dbg_value(float %25, !5013, !DIExpression(), !5016)
  %26 = fmul float %15, %15, !dbg !5037
  %27 = fmul float %20, %20, !dbg !5038
  %28 = fadd float %26, %27, !dbg !5039
  %29 = fmul float %25, %25, !dbg !5040
  %30 = fadd float %28, %29, !dbg !5041
  %31 = call float @Port_sqrtf(float noundef %30) #9, !dbg !5042
    #dbg_value(float %31, !5014, !DIExpression(), !5016)
  %32 = fcmp olt float %31, 0x3F50624DC0000000, !dbg !5043
  br i1 %32, label %66, label %33, !dbg !5045

33:                                               ; preds = %11
  %34 = fdiv float %15, %31, !dbg !5046
  %35 = fdiv float %20, %31, !dbg !5047
  %36 = fdiv float %25, %31, !dbg !5048
  store float %34, ptr %4, align 16, !dbg !5049, !DIAssignID !5050
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !5049
  store float %35, ptr %37, align 4, !dbg !5049, !DIAssignID !5051
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !5049
  store float %36, ptr %38, align 8, !dbg !5049, !DIAssignID !5052
  %39 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !5049
  store float 0.000000e+00, ptr %39, align 4, !dbg !5049, !DIAssignID !5053
    #dbg_assign(float %34, !5009, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5050, ptr %4, !DIExpression(), !5016)
    #dbg_assign(float %35, !5009, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5051, ptr %37, !DIExpression(), !5016)
    #dbg_assign(float %36, !5009, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5052, ptr %38, !DIExpression(), !5016)
    #dbg_assign(float 0.000000e+00, !5009, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5053, ptr %39, !DIExpression(), !5016)
  %40 = trunc i32 %0 to i16, !dbg !5054
  %41 = getelementptr inbounds nuw i8, ptr %4, i64 18, !dbg !5055
  store i16 %40, ptr %41, align 2, !dbg !5056, !DIAssignID !5057
    #dbg_assign(i16 %40, !5009, !DIExpression(DW_OP_LLVM_fragment, 144, 16), !5057, ptr %41, !DIExpression(), !5016)
  %42 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !5058
  store i16 %40, ptr %42, align 16, !dbg !5059, !DIAssignID !5060
    #dbg_assign(i16 %40, !5009, !DIExpression(DW_OP_LLVM_fragment, 128, 16), !5060, ptr %42, !DIExpression(), !5016)
  %43 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !5061
  store i16 21, ptr %43, align 4, !dbg !5062, !DIAssignID !5063
    #dbg_assign(i16 21, !5009, !DIExpression(DW_OP_LLVM_fragment, 160, 16), !5063, ptr %43, !DIExpression(), !5016)
  %44 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !5064
  store i16 0, ptr %44, align 8, !dbg !5065, !DIAssignID !5066
    #dbg_assign(i16 0, !5009, !DIExpression(DW_OP_LLVM_fragment, 192, 16), !5066, ptr %44, !DIExpression(), !5016)
  %45 = getelementptr inbounds nuw i8, ptr %4, i64 26, !dbg !5067
  store i8 0, ptr %45, align 2, !dbg !5068, !DIAssignID !5069
    #dbg_assign(i8 0, !5009, !DIExpression(DW_OP_LLVM_fragment, 208, 8), !5069, ptr %45, !DIExpression(), !5016)
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !5070
  store i16 36, ptr %46, align 4, !dbg !5071, !DIAssignID !5072
    #dbg_assign(i16 36, !5009, !DIExpression(DW_OP_LLVM_fragment, 224, 16), !5072, ptr %46, !DIExpression(), !5016)
  %47 = sitofp i32 %2 to float, !dbg !5073
  %48 = fmul float %47, 3.906250e-03, !dbg !5074
  %49 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !5075
  store float %48, ptr %49, align 16, !dbg !5076, !DIAssignID !5077
    #dbg_assign(float %48, !5009, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5077, ptr %49, !DIExpression(), !5016)
  %50 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !5078
  store float 1.000000e+00, ptr %50, align 8, !dbg !5079, !DIAssignID !5080
    #dbg_assign(float 1.000000e+00, !5009, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !5080, ptr %50, !DIExpression(), !5016)
  %51 = getelementptr inbounds nuw i8, ptr %4, i64 44, !dbg !5081
  store float 1.000000e+00, ptr %51, align 4, !dbg !5082, !DIAssignID !5083
    #dbg_assign(float 1.000000e+00, !5009, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !5083, ptr %51, !DIExpression(), !5016)
  %52 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !5084
  store i32 0, ptr %52, align 8, !dbg !5085, !DIAssignID !5086
    #dbg_assign(i32 0, !5009, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !5086, ptr %52, !DIExpression(), !5016)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !5087
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %6, ptr noundef nonnull align 16 dereferenceable(80) %4, i64 80, i1 false), !dbg !5087
    #dbg_value(ptr %6, !3062, !DIExpression(DW_OP_deref), !5088)
  %53 = getelementptr inbounds nuw i8, ptr %6, i64 18, !dbg !5090
  %54 = load i16, ptr %53, align 2, !dbg !5090
  %55 = sext i16 %54 to i32, !dbg !5091
  %56 = getelementptr inbounds nuw i8, ptr %6, i64 26, !dbg !5092
  %57 = load i8, ptr %56, align 2, !dbg !5092
  %58 = icmp eq i8 %57, 0, !dbg !5093
  %59 = select i1 %58, i32 1, i32 2, !dbg !5094
  %60 = call ptr @EftChar_GetList(i32 noundef %55, i32 noundef %59) #9, !dbg !5095
  %61 = addrspacecast ptr %60 to ptr addrspace(271), !dbg !5096
    #dbg_value(ptr addrspace(271) %61, !3063, !DIExpression(), !5088)
  %62 = icmp eq ptr addrspace(271) %61, null, !dbg !5097
  br i1 %62, label %65, label %63, !dbg !5098

63:                                               ; preds = %33
  %64 = call ptr @BtlTaskList_AddTail(ptr noundef %60, ptr noundef nonnull @gEftKiBlastClass, ptr noundef nonnull %6) #9, !dbg !5099
  br label %65, !dbg !5100

65:                                               ; preds = %33, %63
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !5087
  br label %66, !dbg !5101

66:                                               ; preds = %11, %3, %8, %65
  %67 = phi i32 [ 0, %3 ], [ 1, %65 ], [ 0, %8 ], [ 0, %11 ], !dbg !5016
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !5102
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !5102
  ret i32 %67, !dbg !5103
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nounwind }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!229, !230, !231, !232, !233, !234, !235}
!llvm.ident = !{!236}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sTdStruggleRadius", scope: !2, file: !228, line: 10, type: !23, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !227, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/eft_r.c", directory: "/src")
!4 = !{!5, !8, !9, !139, !145, !152, !156, !22, !158, !174, !34, !226}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStruggle", file: !11, line: 217, baseType: !12)
!11 = !DIFile(filename: "include/battle/eft_r.h", directory: "/src")
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStruggle", file: !11, line: 207, size: 7168, elements: !13)
!13 = !{!14, !31, !32, !33, !36, !37, !38, !137, !138}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !12, file: !11, line: 208, baseType: !15, size: 128, align: 128)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRVec", file: !11, line: 36, baseType: !16)
!16 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftRVec", file: !11, line: 28, size: 128, align: 128, elements: !17)
!17 = !{!18, !27}
!18 = !DIDerivedType(tag: DW_TAG_member, scope: !16, file: !11, line: 29, baseType: !19, size: 128)
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !16, file: !11, line: 29, size: 128, elements: !20)
!20 = !{!21, !24, !25, !26}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !19, file: !11, line: 30, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !23)
!23 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !19, file: !11, line: 31, baseType: !22, size: 32, offset: 32)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !19, file: !11, line: 32, baseType: !22, size: 32, offset: 64)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !19, file: !11, line: 33, baseType: !22, size: 32, offset: 96)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !16, file: !11, line: 35, baseType: !28, size: 128)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 128, elements: !29)
!29 = !{!30}
!30 = !DISubrange(count: 4)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !12, file: !11, line: 209, baseType: !15, size: 128, align: 128, offset: 128)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "bias", scope: !12, file: !11, line: 210, baseType: !22, size: 32, offset: 256)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !12, file: !11, line: 211, baseType: !34, size: 32, offset: 288)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !35)
!35 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !12, file: !11, line: 212, baseType: !34, size: 32, offset: 320)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !12, file: !11, line: 213, baseType: !34, size: 32, offset: 352)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !12, file: !11, line: 214, baseType: !39, size: 6656, offset: 384)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStruggleArg", file: !11, line: 203, baseType: !40)
!40 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStruggleArg", file: !11, line: 198, size: 6656, elements: !41)
!41 = !{!42, !43, !44, !48}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !40, file: !11, line: 199, baseType: !15, size: 128, align: 128)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "ratio", scope: !40, file: !11, line: 200, baseType: !22, size: 32, offset: 128)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !40, file: !11, line: 201, baseType: !45, size: 96, offset: 160)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 96, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 3)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !40, file: !11, line: 202, baseType: !49, size: 6400, offset: 256)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 6400, elements: !79)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRRec", file: !11, line: 179, baseType: !51)
!51 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRRec", file: !11, line: 161, size: 3200, elements: !52)
!52 = !{!53, !54, !55, !63, !64, !65, !66, !67, !69, !102, !126, !127, !128, !129, !131, !132, !133}
!53 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !51, file: !11, line: 162, baseType: !34, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !51, file: !11, line: 163, baseType: !45, size: 96, offset: 32)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !51, file: !11, line: 164, baseType: !56, size: 512, offset: 128)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRPose", file: !11, line: 159, baseType: !57)
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRPose", file: !11, line: 154, size: 512, elements: !58)
!58 = !{!59, !60, !61, !62}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !57, file: !11, line: 155, baseType: !15, size: 128, align: 128)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !57, file: !11, line: 156, baseType: !15, size: 128, align: 128, offset: 128)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !57, file: !11, line: 157, baseType: !15, size: 128, align: 128, offset: 256)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !57, file: !11, line: 158, baseType: !15, size: 128, align: 128, offset: 384)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !51, file: !11, line: 165, baseType: !34, size: 32, offset: 640)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !51, file: !11, line: 166, baseType: !34, size: 32, offset: 672)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !51, file: !11, line: 167, baseType: !34, size: 32, offset: 704)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !51, file: !11, line: 168, baseType: !5, size: 8, offset: 736)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "unk5D", scope: !51, file: !11, line: 169, baseType: !68, size: 24, offset: 744)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 24, elements: !46)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !51, file: !11, line: 170, baseType: !70, size: 32, offset: 768)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRTask", file: !11, line: 78, baseType: !72)
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRTask", file: !11, line: 67, size: 512, elements: !73)
!73 = !{!74, !75, !76, !77, !81, !82, !83, !99, !100, !101}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !72, file: !11, line: 68, baseType: !5, size: 8)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !72, file: !11, line: 69, baseType: !68, size: 24, offset: 8)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !72, file: !11, line: 70, baseType: !34, size: 32, offset: 32)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !72, file: !11, line: 71, baseType: !78, size: 64, offset: 64)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 64, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 2)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !72, file: !11, line: 72, baseType: !15, size: 128, align: 128, offset: 128)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !72, file: !11, line: 73, baseType: !78, size: 64, offset: 256)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !72, file: !11, line: 74, baseType: !84, size: 32, offset: 320)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRClass", file: !11, line: 52, baseType: !86)
!86 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRClass", file: !11, line: 45, size: 192, elements: !87)
!87 = !{!88, !93, !95, !96, !97, !98}
!88 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !86, file: !11, line: 46, baseType: !89, size: 32)
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !90, size: 32)
!90 = !DISubroutineType(types: !91)
!91 = !{null, !92}
!92 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 64)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !86, file: !11, line: 47, baseType: !94, size: 32, offset: 32)
!94 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "term", scope: !86, file: !11, line: 48, baseType: !94, size: 32, offset: 64)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "postUpdate", scope: !86, file: !11, line: 49, baseType: !94, size: 32, offset: 96)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "reset", scope: !86, file: !11, line: 50, baseType: !94, size: 32, offset: 128)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !86, file: !11, line: 51, baseType: !94, size: 32, offset: 160)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !72, file: !11, line: 75, baseType: !45, size: 96, offset: 352)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !72, file: !11, line: 76, baseType: !94, size: 32, offset: 448)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !72, file: !11, line: 77, baseType: !34, size: 32, offset: 480)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !51, file: !11, line: 171, baseType: !103, size: 32, offset: 800)
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 32)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRSrc", file: !11, line: 140, baseType: !105)
!105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRSrc", file: !11, line: 137, size: 320, elements: !106)
!106 = !{!107, !111}
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !105, file: !11, line: 138, baseType: !108, size: 288)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 288, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 36)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !105, file: !11, line: 139, baseType: !112, size: 32, offset: 288)
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 32)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRDef", file: !11, line: 135, baseType: !114)
!114 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRDef", file: !11, line: 130, size: 1120, elements: !115)
!115 = !{!116, !120, !121, !125}
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !114, file: !11, line: 131, baseType: !117, size: 384)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 384, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 48)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !114, file: !11, line: 132, baseType: !22, size: 32, offset: 384)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !114, file: !11, line: 133, baseType: !122, size: 672, offset: 416)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 672, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 84)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "power", scope: !114, file: !11, line: 134, baseType: !22, size: 32, offset: 1088)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "atk", scope: !51, file: !11, line: 172, baseType: !94, size: 32, offset: 832)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !51, file: !11, line: 173, baseType: !34, size: 32, offset: 864)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "shapeType", scope: !51, file: !11, line: 174, baseType: !34, size: 32, offset: 896)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "unk74", scope: !51, file: !11, line: 175, baseType: !130, size: 64, offset: 928)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 64, elements: !79)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "shapeA", scope: !51, file: !11, line: 176, baseType: !94, size: 32, offset: 992)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "shapeB", scope: !51, file: !11, line: 177, baseType: !94, size: 32, offset: 1024)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !51, file: !11, line: 178, baseType: !134, size: 2144, offset: 1056)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 2144, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 268)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "spark", scope: !12, file: !11, line: 215, baseType: !70, size: 32, offset: 7040)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unk374", scope: !12, file: !11, line: 216, baseType: !45, size: 96, offset: 7072)
!139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 32)
!140 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRSphere", file: !11, line: 145, baseType: !141)
!141 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRSphere", file: !11, line: 142, size: 256, elements: !142)
!142 = !{!143, !144}
!143 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !141, file: !11, line: 143, baseType: !15, size: 128, align: 128)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !141, file: !11, line: 144, baseType: !22, size: 32, offset: 128)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !146, size: 32)
!146 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRBox", file: !11, line: 151, baseType: !147)
!147 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRBox", file: !11, line: 147, size: 384, elements: !148)
!148 = !{!149, !150, !151}
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !147, file: !11, line: 148, baseType: !15, size: 128, align: 128)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !147, file: !11, line: 149, baseType: !15, size: 128, align: 128, offset: 128)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !147, file: !11, line: 150, baseType: !22, size: 32, offset: 256)
!152 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !153, size: 32)
!153 = !DISubroutineType(types: !154)
!154 = !{null, !155}
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!156 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !157)
!157 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 32)
!159 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftKiBombMgr", file: !11, line: 392, baseType: !160)
!160 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftKiBombMgr", file: !11, line: 390, size: 32, elements: !161)
!161 = !{!162}
!162 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !160, file: !11, line: 391, baseType: !163, size: 32)
!163 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !164, size: 32)
!164 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftKiBombRes", file: !11, line: 388, baseType: !165)
!165 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftKiBombRes", file: !11, line: 384, size: 704, elements: !166)
!166 = !{!167, !171, !172}
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !165, file: !11, line: 385, baseType: !168, size: 640)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 640, elements: !169)
!169 = !{!170}
!170 = !DISubrange(count: 80)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !165, file: !11, line: 386, baseType: !94, size: 32, offset: 640)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !165, file: !11, line: 387, baseType: !173, size: 32, offset: 672)
!173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 32)
!174 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !175, size: 32)
!175 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftKiBomb", file: !11, line: 413, baseType: !176)
!176 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftKiBomb", file: !11, line: 394, size: 2432, elements: !177)
!177 = !{!178, !204, !205, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !224, !225}
!178 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !176, file: !11, line: 395, baseType: !179, size: 640)
!179 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRArg", file: !11, line: 306, baseType: !180)
!180 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRArg", file: !11, line: 285, size: 640, elements: !181)
!181 = !{!182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200}
!182 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !180, file: !11, line: 286, baseType: !15, size: 128, align: 128)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "srcId", scope: !180, file: !11, line: 287, baseType: !156, size: 16, offset: 128)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !180, file: !11, line: 288, baseType: !156, size: 16, offset: 144)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !180, file: !11, line: 290, baseType: !156, size: 16, offset: 160)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !180, file: !11, line: 291, baseType: !156, size: 16, offset: 176)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !180, file: !11, line: 292, baseType: !156, size: 16, offset: 192)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !180, file: !11, line: 293, baseType: !5, size: 8, offset: 208)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B", scope: !180, file: !11, line: 294, baseType: !5, size: 8, offset: 216)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !180, file: !11, line: 295, baseType: !156, size: 16, offset: 224)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "unk1E", scope: !180, file: !11, line: 296, baseType: !156, size: 16, offset: 240)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !180, file: !11, line: 297, baseType: !22, size: 32, offset: 256)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "turn", scope: !180, file: !11, line: 298, baseType: !22, size: 32, offset: 288)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !180, file: !11, line: 299, baseType: !22, size: 32, offset: 320)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !180, file: !11, line: 300, baseType: !22, size: 32, offset: 352)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !180, file: !11, line: 301, baseType: !34, size: 32, offset: 384)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !180, file: !11, line: 302, baseType: !34, size: 32, offset: 416)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "canHit", scope: !180, file: !11, line: 303, baseType: !34, size: 32, offset: 448)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !180, file: !11, line: 304, baseType: !34, size: 32, offset: 480)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !180, file: !11, line: 305, baseType: !201, size: 128, offset: 512)
!201 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 128, elements: !202)
!202 = !{!203}
!203 = !DISubrange(count: 16)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !176, file: !11, line: 396, baseType: !56, size: 512, offset: 640)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "contact", scope: !176, file: !11, line: 397, baseType: !206, size: 512, offset: 1152)
!206 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRMtx", file: !11, line: 40, baseType: !207)
!207 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRMtx", file: !11, line: 38, size: 512, elements: !208)
!208 = !{!209}
!209 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !207, file: !11, line: 39, baseType: !210, size: 512, align: 128)
!210 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 512, align: 128, elements: !29)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !176, file: !11, line: 398, baseType: !34, size: 32, offset: 1664)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !176, file: !11, line: 399, baseType: !34, size: 32, offset: 1696)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !176, file: !11, line: 400, baseType: !34, size: 32, offset: 1728)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !176, file: !11, line: 401, baseType: !22, size: 32, offset: 1760)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !176, file: !11, line: 402, baseType: !22, size: 32, offset: 1792)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !176, file: !11, line: 403, baseType: !22, size: 32, offset: 1824)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !176, file: !11, line: 404, baseType: !22, size: 32, offset: 1856)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !176, file: !11, line: 405, baseType: !22, size: 32, offset: 1888)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "gravity", scope: !176, file: !11, line: 406, baseType: !22, size: 32, offset: 1920)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !176, file: !11, line: 407, baseType: !156, size: 16, offset: 1952)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "maxLife", scope: !176, file: !11, line: 408, baseType: !156, size: 16, offset: 1968)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "bounces", scope: !176, file: !11, line: 409, baseType: !156, size: 16, offset: 1984)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !176, file: !11, line: 410, baseType: !156, size: 16, offset: 2000)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "handleBuf", scope: !176, file: !11, line: 411, baseType: !117, size: 384, offset: 2016)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "handle", scope: !176, file: !11, line: 412, baseType: !34, size: 32, offset: 2400)
!226 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!227 = !{!0}
!228 = !DIFile(filename: "src/battle/eft_r.c", directory: "/src")
!229 = !{i32 7, !"Dwarf Version", i32 4}
!230 = !{i32 2, !"Debug Info Version", i32 3}
!231 = !{i32 1, !"wchar_size", i32 2}
!232 = !{i32 8, !"PIC Level", i32 2}
!233 = !{i32 7, !"uwtable", i32 2}
!234 = !{i32 1, !"MaxTLSAlign", i32 65536}
!235 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!236 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!237 = distinct !DISubprogram(name: "EftCharaFx_Stop", scope: !228, file: !228, line: 160, type: !238, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !240, keyInstructions: true)
!238 = !DISubroutineType(types: !239)
!239 = !{!34, !34}
!240 = !{!241, !242, !243}
!241 = !DILocalVariable(name: "objId", arg: 1, scope: !237, file: !228, line: 160, type: !34)
!242 = !DILocalVariable(name: "task", scope: !237, file: !228, line: 161, type: !70)
!243 = !DILocalVariable(name: "w", scope: !237, file: !228, line: 162, type: !244)
!244 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 32)
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftCharaFxWork", file: !228, line: 157, baseType: !246)
!246 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftCharaFxWork", file: !228, line: 154, size: 16800, elements: !247)
!247 = !{!248, !252}
!248 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !246, file: !228, line: 155, baseType: !249, size: 16768)
!249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 16768, elements: !250)
!250 = !{!251}
!251 = !DISubrange(count: 2096)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !246, file: !228, line: 156, baseType: !253, size: 32, offset: 16768)
!253 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !8)
!254 = !DILocation(line: 0, scope: !237)
!255 = !DILocation(line: 161, column: 38, scope: !237, atomGroup: 1, atomRank: 3)
!256 = !DILocation(line: 161, column: 38, scope: !237, atomGroup: 1, atomRank: 2)
!257 = !DILocation(line: 164, column: 14, scope: !258, atomGroup: 2, atomRank: 2)
!258 = distinct !DILexicalBlock(scope: !237, file: !228, line: 164, column: 9)
!259 = !DILocation(line: 164, column: 14, scope: !258, atomGroup: 2, atomRank: 1)
!260 = !DILocation(line: 167, column: 15, scope: !237)
!261 = !DILocation(line: 167, column: 15, scope: !237, atomGroup: 4, atomRank: 2)
!262 = !DILocation(line: 168, column: 14, scope: !263)
!263 = distinct !DILexicalBlock(scope: !237, file: !228, line: 168, column: 9)
!264 = !DILocation(line: 168, column: 20, scope: !263)
!265 = !DILocation(line: 168, column: 20, scope: !263, atomGroup: 5, atomRank: 2)
!266 = !DILocation(line: 168, column: 9, scope: !263, atomGroup: 5, atomRank: 1)
!267 = !DILocation(line: 171, column: 14, scope: !237, atomGroup: 7, atomRank: 2)
!268 = !DILocation(line: 171, column: 14, scope: !237, atomGroup: 7, atomRank: 1)
!269 = !DILocation(line: 172, column: 5, scope: !237, atomGroup: 8, atomRank: 1)
!270 = !DILocation(line: 173, column: 1, scope: !237, atomGroup: 9, atomRank: 1)
!271 = !DISubprogram(name: "EftCharSlot_Get3", scope: !228, file: !228, line: 136, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!272 = !DISubroutineType(types: !273)
!273 = !{!155, !34}
!274 = distinct !DISubprogram(name: "EftStruggle_Start", scope: !228, file: !228, line: 192, type: !275, scopeLine: 192, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !279, keyInstructions: true)
!275 = !DISubroutineType(types: !276)
!276 = !{!22, !277, !278, !278}
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!278 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 64)
!279 = !{!280, !281, !282, !283, !284}
!280 = !DILocalVariable(name: "pos", arg: 1, scope: !274, file: !228, line: 192, type: !277)
!281 = !DILocalVariable(name: "a", arg: 2, scope: !274, file: !228, line: 192, type: !278)
!282 = !DILocalVariable(name: "b", arg: 3, scope: !274, file: !228, line: 192, type: !278)
!283 = !DILocalVariable(name: "arg", scope: !274, file: !228, line: 193, type: !39)
!284 = !DILocalVariable(name: "d", scope: !274, file: !228, line: 194, type: !22)
!285 = distinct !DIAssignID()
!286 = !DILocation(line: 0, scope: !274)
!287 = !DILocation(line: 193, column: 5, scope: !274)
!288 = !DILocation(line: 196, column: 5, scope: !274)
!289 = !DILocation(line: 197, column: 5, scope: !274)
!290 = !DILocation(line: 198, column: 12, scope: !291)
!291 = distinct !DILexicalBlock(scope: !274, file: !228, line: 198, column: 9)
!292 = !DILocation(line: 198, column: 21, scope: !291)
!293 = !DILocation(line: 198, column: 18, scope: !291, atomGroup: 1, atomRank: 2)
!294 = !DILocation(line: 0, scope: !291)
!295 = distinct !DIAssignID()
!296 = distinct !DIAssignID()
!297 = !DILocation(line: 205, column: 16, scope: !274)
!298 = !DILocation(line: 205, column: 27, scope: !274)
!299 = !DILocation(line: 205, column: 29, scope: !274, atomGroup: 6, atomRank: 1)
!300 = distinct !DIAssignID()
!301 = !DILocation(line: 206, column: 16, scope: !274)
!302 = !DILocation(line: 206, column: 27, scope: !274)
!303 = !DILocation(line: 206, column: 29, scope: !274, atomGroup: 7, atomRank: 1)
!304 = distinct !DIAssignID()
!305 = !DILocation(line: 207, column: 9, scope: !274, atomGroup: 8, atomRank: 2)
!306 = !DILocation(line: 208, column: 68, scope: !274)
!307 = !DILocation(line: 208, column: 17, scope: !274)
!308 = !DILocation(line: 208, column: 73, scope: !274, atomGroup: 9, atomRank: 2)
!309 = !DILocation(line: 208, column: 9, scope: !274)
!310 = !DILocation(line: 208, column: 15, scope: !274, atomGroup: 9, atomRank: 1)
!311 = distinct !DIAssignID()
!312 = !DILocation(line: 209, column: 25, scope: !274)
!313 = !DILocation(line: 209, column: 39, scope: !274)
!314 = !DILocation(line: 209, column: 5, scope: !274)
!315 = !DILocation(line: 210, column: 16, scope: !274, atomGroup: 11, atomRank: 2)
!316 = !DILocation(line: 211, column: 1, scope: !274)
!317 = !DILocation(line: 210, column: 5, scope: !274, atomGroup: 11, atomRank: 1)
!318 = !DISubprogram(name: "memset", scope: !228, file: !228, line: 36, type: !319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!319 = !DISubroutineType(types: !320)
!320 = !{!321, !321, !34, !253}
!321 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!322 = !DISubprogram(name: "Vec4_Copy", scope: !228, file: !228, line: 41, type: !323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!323 = !DISubroutineType(types: !324)
!324 = !{null, !277, !277}
!325 = !DISubprogram(name: "Vec3_Dist", scope: !228, file: !228, line: 52, type: !326, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!326 = !DISubroutineType(types: !327)
!327 = !{!22, !277, !277}
!328 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !228, file: !228, line: 59, type: !329, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!329 = !DISubroutineType(types: !330)
!330 = !{!155, !321, !321, !321}
!331 = distinct !DISubprogram(name: "EftStruggle_IsActive", scope: !228, file: !228, line: 214, type: !332, scopeLine: 214, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!332 = !DISubroutineType(types: !333)
!333 = !{!34}
!334 = !DILocation(line: 215, column: 9, scope: !335)
!335 = distinct !DILexicalBlock(scope: !331, file: !228, line: 215, column: 9)
!336 = !DILocation(line: 215, column: 22, scope: !335, atomGroup: 1, atomRank: 2)
!337 = !DILocation(line: 215, column: 22, scope: !335, atomGroup: 1, atomRank: 1)
!338 = !DILocation(line: 218, column: 26, scope: !331)
!339 = !DILocation(line: 218, column: 32, scope: !331)
!340 = !DILocation(line: 218, column: 38, scope: !331, atomGroup: 3, atomRank: 3)
!341 = !DILocation(line: 218, column: 38, scope: !331, atomGroup: 3, atomRank: 2)
!342 = !DILocation(line: 218, column: 5, scope: !331, atomGroup: 3, atomRank: 1)
!343 = !DILocation(line: 0, scope: !331)
!344 = !DILocation(line: 219, column: 1, scope: !331, atomGroup: 4, atomRank: 1)
!345 = distinct !DISubprogram(name: "EftStruggle_End", scope: !228, file: !228, line: 223, type: !346, scopeLine: 223, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !348, keyInstructions: true)
!346 = !DISubroutineType(types: !347)
!347 = !{null, !34}
!348 = !{!349, !350, !351, !352, !353}
!349 = !DILocalVariable(name: "winner", arg: 1, scope: !345, file: !228, line: 223, type: !34)
!350 = !DILocalVariable(name: "task", scope: !345, file: !228, line: 224, type: !70)
!351 = !DILocalVariable(name: "w", scope: !345, file: !228, line: 225, type: !9)
!352 = !DILocalVariable(name: "layer", scope: !345, file: !228, line: 226, type: !34)
!353 = !DILocalVariable(name: "loser", scope: !345, file: !228, line: 227, type: !34)
!354 = !DILocation(line: 0, scope: !345)
!355 = !DILocation(line: 229, column: 9, scope: !356)
!356 = distinct !DILexicalBlock(scope: !345, file: !228, line: 229, column: 9)
!357 = !DILocation(line: 229, column: 22, scope: !356, atomGroup: 1, atomRank: 2)
!358 = !DILocation(line: 229, column: 22, scope: !356, atomGroup: 1, atomRank: 1)
!359 = !DILocation(line: 232, column: 26, scope: !345)
!360 = !DILocation(line: 232, column: 32, scope: !345)
!361 = !DILocation(line: 232, column: 32, scope: !345, atomGroup: 3, atomRank: 2)
!362 = !DILocation(line: 233, column: 14, scope: !363, atomGroup: 4, atomRank: 2)
!363 = distinct !DILexicalBlock(scope: !345, file: !228, line: 233, column: 9)
!364 = !DILocation(line: 233, column: 14, scope: !363, atomGroup: 4, atomRank: 1)
!365 = !DILocation(line: 236, column: 23, scope: !366)
!366 = distinct !DILexicalBlock(scope: !345, file: !228, line: 236, column: 9)
!367 = !DILocation(line: 236, column: 29, scope: !366)
!368 = !DILocation(line: 236, column: 10, scope: !366, atomGroup: 6, atomRank: 2)
!369 = !DILocation(line: 236, column: 9, scope: !366, atomGroup: 6, atomRank: 1)
!370 = !DILocation(line: 239, column: 15, scope: !371)
!371 = distinct !DILexicalBlock(scope: !345, file: !228, line: 239, column: 9)
!372 = !DILocation(line: 239, column: 20, scope: !371)
!373 = !DILocation(line: 239, column: 27, scope: !371, atomGroup: 8, atomRank: 2)
!374 = !DILocation(line: 239, column: 27, scope: !371, atomGroup: 8, atomRank: 1)
!375 = !DILocation(line: 242, column: 15, scope: !345)
!376 = !DILocation(line: 242, column: 15, scope: !345, atomGroup: 10, atomRank: 2)
!377 = !DILocation(line: 243, column: 12, scope: !378)
!378 = distinct !DILexicalBlock(scope: !345, file: !228, line: 243, column: 9)
!379 = !DILocation(line: 243, column: 18, scope: !378)
!380 = !DILocation(line: 243, column: 18, scope: !378, atomGroup: 11, atomRank: 2)
!381 = !DILocation(line: 243, column: 18, scope: !378, atomGroup: 11, atomRank: 1)
!382 = !DILocation(line: 246, column: 14, scope: !345, atomGroup: 13, atomRank: 2)
!383 = !DILocation(line: 246, column: 14, scope: !345, atomGroup: 13, atomRank: 1)
!384 = !DILocation(line: 247, column: 16, scope: !385, atomGroup: 14, atomRank: 2)
!385 = distinct !DILexicalBlock(scope: !345, file: !228, line: 247, column: 9)
!386 = !DILocation(line: 0, scope: !385)
!387 = !DILocation(line: 247, column: 16, scope: !385, atomGroup: 14, atomRank: 1)
!388 = !DILocation(line: 248, column: 9, scope: !389)
!389 = distinct !DILexicalBlock(scope: !385, file: !228, line: 247, column: 23)
!390 = !DILocation(line: 249, column: 34, scope: !389)
!391 = !DILocation(line: 249, column: 9, scope: !389)
!392 = !DILocation(line: 251, column: 26, scope: !389)
!393 = !DILocation(line: 251, column: 40, scope: !389, atomGroup: 15, atomRank: 2)
!394 = !DILocation(line: 251, column: 25, scope: !389, atomGroup: 15, atomRank: 1)
!395 = !DILocation(line: 251, column: 9, scope: !389)
!396 = !DILocation(line: 252, column: 26, scope: !389)
!397 = !DILocation(line: 252, column: 40, scope: !389, atomGroup: 17, atomRank: 2)
!398 = !DILocation(line: 252, column: 25, scope: !389, atomGroup: 17, atomRank: 1)
!399 = !DILocation(line: 257, column: 5, scope: !389)
!400 = !DILocation(line: 258, column: 20, scope: !401, atomGroup: 19, atomRank: 2)
!401 = distinct !DILexicalBlock(scope: !402, file: !228, line: 258, column: 13)
!402 = distinct !DILexicalBlock(scope: !385, file: !228, line: 257, column: 12)
!403 = !DILocation(line: 258, column: 20, scope: !401, atomGroup: 19, atomRank: 1)
!404 = !DILocation(line: 266, column: 25, scope: !402, atomGroup: 25, atomRank: 2)
!405 = !DILocation(line: 266, column: 18, scope: !402, atomGroup: 25, atomRank: 1)
!406 = !DILocation(line: 268, column: 9, scope: !402)
!407 = !DILocation(line: 271, column: 1, scope: !345, atomGroup: 27, atomRank: 1)
!408 = distinct !DISubprogram(name: "EftStruggle_Update", scope: !228, file: !228, line: 528, type: !153, scopeLine: 528, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !409, keyInstructions: true)
!409 = !{!410}
!410 = !DILocalVariable(name: "task", arg: 1, scope: !408, file: !228, line: 528, type: !155)
!411 = !DILocation(line: 0, scope: !408)
!412 = !DILocation(line: 529, column: 11, scope: !413)
!413 = distinct !DILexicalBlock(scope: !408, file: !228, line: 529, column: 9)
!414 = !DILocation(line: 529, column: 40, scope: !413)
!415 = !DILocation(line: 529, column: 40, scope: !413, atomGroup: 1, atomRank: 2)
!416 = !DILocation(line: 529, column: 9, scope: !413, atomGroup: 1, atomRank: 1)
!417 = !DILocation(line: 530, column: 9, scope: !418)
!418 = distinct !DILexicalBlock(scope: !413, file: !228, line: 529, column: 50)
!419 = !DILocation(line: 531, column: 5, scope: !418)
!420 = !DILocation(line: 532, column: 1, scope: !408, atomGroup: 2, atomRank: 1)
!421 = !DISubprogram(name: "EftTechEvt_RequestExpire", scope: !228, file: !228, line: 87, type: !346, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!422 = !DISubprogram(name: "BtlScene_Reset", scope: !228, file: !228, line: 67, type: !346, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!423 = distinct !DISubprogram(name: "EftStruggle_SetBias", scope: !228, file: !228, line: 275, type: !424, scopeLine: 275, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !426, keyInstructions: true)
!424 = !DISubroutineType(types: !425)
!425 = !{null, !22}
!426 = !{!427, !428, !429}
!427 = !DILocalVariable(name: "bias", arg: 1, scope: !423, file: !228, line: 275, type: !22)
!428 = !DILocalVariable(name: "task", scope: !423, file: !228, line: 276, type: !70)
!429 = !DILocalVariable(name: "w", scope: !423, file: !228, line: 277, type: !9)
!430 = !DILocation(line: 0, scope: !423)
!431 = !DILocation(line: 279, column: 9, scope: !432)
!432 = distinct !DILexicalBlock(scope: !423, file: !228, line: 279, column: 9)
!433 = !DILocation(line: 279, column: 22, scope: !432, atomGroup: 1, atomRank: 2)
!434 = !DILocation(line: 279, column: 22, scope: !432, atomGroup: 1, atomRank: 1)
!435 = !DILocation(line: 282, column: 26, scope: !423)
!436 = !DILocation(line: 282, column: 32, scope: !423)
!437 = !DILocation(line: 282, column: 32, scope: !423, atomGroup: 3, atomRank: 2)
!438 = !DILocation(line: 283, column: 14, scope: !439, atomGroup: 4, atomRank: 2)
!439 = distinct !DILexicalBlock(scope: !423, file: !228, line: 283, column: 9)
!440 = !DILocation(line: 283, column: 14, scope: !439, atomGroup: 4, atomRank: 1)
!441 = !DILocation(line: 286, column: 23, scope: !442)
!442 = distinct !DILexicalBlock(scope: !423, file: !228, line: 286, column: 9)
!443 = !DILocation(line: 286, column: 29, scope: !442)
!444 = !DILocation(line: 286, column: 10, scope: !442, atomGroup: 6, atomRank: 2)
!445 = !DILocation(line: 286, column: 9, scope: !442, atomGroup: 6, atomRank: 1)
!446 = !DILocation(line: 289, column: 15, scope: !447)
!447 = distinct !DILexicalBlock(scope: !423, file: !228, line: 289, column: 9)
!448 = !DILocation(line: 289, column: 20, scope: !447)
!449 = !DILocation(line: 289, column: 27, scope: !447, atomGroup: 8, atomRank: 2)
!450 = !DILocation(line: 289, column: 27, scope: !447, atomGroup: 8, atomRank: 1)
!451 = !DILocation(line: 292, column: 15, scope: !423)
!452 = !DILocation(line: 292, column: 15, scope: !423, atomGroup: 10, atomRank: 2)
!453 = !DILocation(line: 293, column: 8, scope: !423)
!454 = !DILocation(line: 294, column: 14, scope: !455, atomGroup: 12, atomRank: 2)
!455 = distinct !DILexicalBlock(scope: !423, file: !228, line: 294, column: 9)
!456 = !DILocation(line: 294, column: 14, scope: !455, atomGroup: 12, atomRank: 1)
!457 = !DILocation(line: 297, column: 17, scope: !458, atomGroup: 14, atomRank: 2)
!458 = distinct !DILexicalBlock(scope: !423, file: !228, line: 297, column: 9)
!459 = !DILocation(line: 297, column: 17, scope: !458, atomGroup: 14, atomRank: 1)
!460 = !DILocation(line: 300, column: 1, scope: !423)
!461 = !DILocation(line: 300, column: 1, scope: !423, atomGroup: 16, atomRank: 1)
!462 = distinct !DISubprogram(name: "EftStruggle_GetBias", scope: !228, file: !228, line: 303, type: !463, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !465, keyInstructions: true)
!463 = !DISubroutineType(types: !464)
!464 = !{!22}
!465 = !{!466}
!466 = !DILocalVariable(name: "task", scope: !462, file: !228, line: 304, type: !70)
!467 = !DILocation(line: 306, column: 9, scope: !468)
!468 = distinct !DILexicalBlock(scope: !462, file: !228, line: 306, column: 9)
!469 = !DILocation(line: 306, column: 22, scope: !468, atomGroup: 1, atomRank: 2)
!470 = !DILocation(line: 306, column: 22, scope: !468, atomGroup: 1, atomRank: 1)
!471 = !DILocation(line: 309, column: 26, scope: !462)
!472 = !DILocation(line: 309, column: 32, scope: !462)
!473 = !DILocation(line: 309, column: 32, scope: !462, atomGroup: 3, atomRank: 2)
!474 = !DILocation(line: 0, scope: !462)
!475 = !DILocation(line: 310, column: 14, scope: !476, atomGroup: 4, atomRank: 2)
!476 = distinct !DILexicalBlock(scope: !462, file: !228, line: 310, column: 9)
!477 = !DILocation(line: 310, column: 14, scope: !476, atomGroup: 4, atomRank: 1)
!478 = !DILocation(line: 313, column: 23, scope: !479)
!479 = distinct !DILexicalBlock(scope: !462, file: !228, line: 313, column: 9)
!480 = !DILocation(line: 313, column: 29, scope: !479)
!481 = !DILocation(line: 313, column: 10, scope: !479, atomGroup: 6, atomRank: 2)
!482 = !DILocation(line: 313, column: 9, scope: !479, atomGroup: 6, atomRank: 1)
!483 = !DILocation(line: 316, column: 15, scope: !484)
!484 = distinct !DILexicalBlock(scope: !462, file: !228, line: 316, column: 9)
!485 = !DILocation(line: 316, column: 20, scope: !484)
!486 = !DILocation(line: 316, column: 27, scope: !484, atomGroup: 8, atomRank: 2)
!487 = !DILocation(line: 316, column: 27, scope: !484, atomGroup: 8, atomRank: 1)
!488 = !DILocation(line: 319, column: 50, scope: !462)
!489 = !DILocation(line: 319, column: 57, scope: !462)
!490 = !DILocation(line: 319, column: 57, scope: !462, atomGroup: 10, atomRank: 2)
!491 = !DILocation(line: 319, column: 5, scope: !462, atomGroup: 10, atomRank: 1)
!492 = !DILocation(line: 320, column: 1, scope: !462, atomGroup: 11, atomRank: 1)
!493 = distinct !DISubprogram(name: "EftStruggle_GetPos", scope: !228, file: !228, line: 323, type: !494, scopeLine: 323, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !496, keyInstructions: true)
!494 = !DISubroutineType(types: !495)
!495 = !{null, !277}
!496 = !{!497, !498}
!497 = !DILocalVariable(name: "out", arg: 1, scope: !493, file: !228, line: 323, type: !277)
!498 = !DILocalVariable(name: "task", scope: !493, file: !228, line: 324, type: !70)
!499 = !DILocation(line: 0, scope: !493)
!500 = !DILocation(line: 326, column: 9, scope: !501)
!501 = distinct !DILexicalBlock(scope: !493, file: !228, line: 326, column: 9)
!502 = !DILocation(line: 326, column: 22, scope: !501, atomGroup: 1, atomRank: 2)
!503 = !DILocation(line: 326, column: 22, scope: !501, atomGroup: 1, atomRank: 1)
!504 = !DILocation(line: 329, column: 26, scope: !493)
!505 = !DILocation(line: 329, column: 32, scope: !493)
!506 = !DILocation(line: 329, column: 32, scope: !493, atomGroup: 3, atomRank: 2)
!507 = !DILocation(line: 330, column: 14, scope: !508, atomGroup: 4, atomRank: 2)
!508 = distinct !DILexicalBlock(scope: !493, file: !228, line: 330, column: 9)
!509 = !DILocation(line: 330, column: 14, scope: !508, atomGroup: 4, atomRank: 1)
!510 = !DILocation(line: 333, column: 23, scope: !511)
!511 = distinct !DILexicalBlock(scope: !493, file: !228, line: 333, column: 9)
!512 = !DILocation(line: 333, column: 29, scope: !511)
!513 = !DILocation(line: 333, column: 10, scope: !511, atomGroup: 6, atomRank: 2)
!514 = !DILocation(line: 333, column: 9, scope: !511, atomGroup: 6, atomRank: 1)
!515 = !DILocation(line: 336, column: 15, scope: !516)
!516 = distinct !DILexicalBlock(scope: !493, file: !228, line: 336, column: 9)
!517 = !DILocation(line: 336, column: 20, scope: !516)
!518 = !DILocation(line: 336, column: 27, scope: !516, atomGroup: 8, atomRank: 2)
!519 = !DILocation(line: 336, column: 27, scope: !516, atomGroup: 8, atomRank: 1)
!520 = !DILocation(line: 339, column: 59, scope: !493)
!521 = !DILocation(line: 339, column: 20, scope: !493)
!522 = !DILocation(line: 339, column: 5, scope: !493)
!523 = !DILocation(line: 340, column: 1, scope: !493)
!524 = !DILocation(line: 340, column: 1, scope: !493, atomGroup: 10, atomRank: 1)
!525 = distinct !DISubprogram(name: "EftStruggle_SetPos", scope: !228, file: !228, line: 343, type: !494, scopeLine: 343, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !526, keyInstructions: true)
!526 = !{!527, !528}
!527 = !DILocalVariable(name: "pos", arg: 1, scope: !525, file: !228, line: 343, type: !277)
!528 = !DILocalVariable(name: "task", scope: !525, file: !228, line: 344, type: !70)
!529 = !DILocation(line: 0, scope: !525)
!530 = !DILocation(line: 346, column: 9, scope: !531)
!531 = distinct !DILexicalBlock(scope: !525, file: !228, line: 346, column: 9)
!532 = !DILocation(line: 346, column: 22, scope: !531, atomGroup: 1, atomRank: 2)
!533 = !DILocation(line: 346, column: 22, scope: !531, atomGroup: 1, atomRank: 1)
!534 = !DILocation(line: 349, column: 26, scope: !525)
!535 = !DILocation(line: 349, column: 32, scope: !525)
!536 = !DILocation(line: 349, column: 32, scope: !525, atomGroup: 3, atomRank: 2)
!537 = !DILocation(line: 350, column: 14, scope: !538, atomGroup: 4, atomRank: 2)
!538 = distinct !DILexicalBlock(scope: !525, file: !228, line: 350, column: 9)
!539 = !DILocation(line: 350, column: 14, scope: !538, atomGroup: 4, atomRank: 1)
!540 = !DILocation(line: 353, column: 23, scope: !541)
!541 = distinct !DILexicalBlock(scope: !525, file: !228, line: 353, column: 9)
!542 = !DILocation(line: 353, column: 29, scope: !541)
!543 = !DILocation(line: 353, column: 10, scope: !541, atomGroup: 6, atomRank: 2)
!544 = !DILocation(line: 353, column: 9, scope: !541, atomGroup: 6, atomRank: 1)
!545 = !DILocation(line: 356, column: 15, scope: !546)
!546 = distinct !DILexicalBlock(scope: !525, file: !228, line: 356, column: 9)
!547 = !DILocation(line: 356, column: 20, scope: !546)
!548 = !DILocation(line: 356, column: 27, scope: !546, atomGroup: 8, atomRank: 2)
!549 = !DILocation(line: 356, column: 27, scope: !546, atomGroup: 8, atomRank: 1)
!550 = !DILocation(line: 359, column: 54, scope: !525)
!551 = !DILocation(line: 359, column: 15, scope: !525)
!552 = !DILocation(line: 359, column: 5, scope: !525)
!553 = !DILocation(line: 360, column: 1, scope: !525)
!554 = !DILocation(line: 360, column: 1, scope: !525, atomGroup: 10, atomRank: 1)
!555 = distinct !DISubprogram(name: "EftStruggle_GetCamDist", scope: !228, file: !228, line: 364, type: !556, scopeLine: 364, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !558, keyInstructions: true)
!556 = !DISubroutineType(types: !557)
!557 = !{!22, !34, !34}
!558 = !{!559, !560, !561, !562, !563}
!559 = !DILocalVariable(name: "objId", arg: 1, scope: !555, file: !228, line: 364, type: !34)
!560 = !DILocalVariable(name: "mode", arg: 2, scope: !555, file: !228, line: 364, type: !34)
!561 = !DILocalVariable(name: "ret", scope: !555, file: !228, line: 365, type: !22)
!562 = !DILocalVariable(name: "power", scope: !555, file: !228, line: 366, type: !22)
!563 = !DILocalVariable(name: "scale", scope: !555, file: !228, line: 367, type: !22)
!564 = !DILocation(line: 0, scope: !555)
!565 = !DILocation(line: 369, column: 9, scope: !566)
!566 = distinct !DILexicalBlock(scope: !555, file: !228, line: 369, column: 9)
!567 = !DILocation(line: 369, column: 22, scope: !566, atomGroup: 3, atomRank: 2)
!568 = !DILocation(line: 369, column: 22, scope: !566, atomGroup: 3, atomRank: 1)
!569 = !DILocation(line: 372, column: 23, scope: !570)
!570 = distinct !DILexicalBlock(scope: !555, file: !228, line: 372, column: 9)
!571 = !DILocation(line: 372, column: 31, scope: !570)
!572 = !DILocation(line: 372, column: 37, scope: !570, atomGroup: 5, atomRank: 2)
!573 = !DILocation(line: 372, column: 37, scope: !570, atomGroup: 5, atomRank: 1)
!574 = !DILocation(line: 373, column: 39, scope: !575)
!575 = distinct !DILexicalBlock(scope: !570, file: !228, line: 372, column: 47)
!576 = !DILocation(line: 373, column: 39, scope: !575, atomGroup: 6, atomRank: 2)
!577 = !DILocation(line: 374, column: 5, scope: !575)
!578 = !DILocation(line: 375, column: 9, scope: !579)
!579 = distinct !DILexicalBlock(scope: !555, file: !228, line: 375, column: 9)
!580 = !DILocation(line: 375, column: 31, scope: !579)
!581 = !DILocation(line: 375, column: 37, scope: !579, atomGroup: 7, atomRank: 2)
!582 = !DILocation(line: 375, column: 37, scope: !579, atomGroup: 7, atomRank: 1)
!583 = !DILocation(line: 376, column: 39, scope: !584)
!584 = distinct !DILexicalBlock(scope: !579, file: !228, line: 375, column: 47)
!585 = !DILocation(line: 376, column: 39, scope: !584, atomGroup: 8, atomRank: 2)
!586 = !DILocation(line: 377, column: 5, scope: !584)
!587 = !DILocation(line: 381, column: 13, scope: !555, atomGroup: 11, atomRank: 2)
!588 = !DILocation(line: 382, column: 5, scope: !555, atomGroup: 12, atomRank: 1)
!589 = !DILocation(line: 378, column: 15, scope: !590, atomGroup: 9, atomRank: 1)
!590 = distinct !DILexicalBlock(scope: !555, file: !228, line: 378, column: 9)
!591 = !DILocation(line: 384, column: 16, scope: !592)
!592 = distinct !DILexicalBlock(scope: !555, file: !228, line: 382, column: 19)
!593 = !DILocation(line: 384, column: 30, scope: !592)
!594 = !DILocation(line: 384, column: 46, scope: !592)
!595 = !DILocation(line: 384, column: 38, scope: !592)
!596 = !DILocation(line: 384, column: 63, scope: !592, atomGroup: 13, atomRank: 2)
!597 = !DILocation(line: 385, column: 9, scope: !592, atomGroup: 14, atomRank: 1)
!598 = !DILocation(line: 395, column: 1, scope: !555, atomGroup: 19, atomRank: 1)
!599 = !DISubprogram(name: "BtlScene_GetCharScale", scope: !228, file: !228, line: 71, type: !600, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!600 = !DISubroutineType(types: !601)
!601 = !{!22, !34}
!602 = distinct !DISubprogram(name: "EftStruggle_GetMidDist", scope: !228, file: !228, line: 398, type: !463, scopeLine: 398, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!603 = !DILocation(line: 399, column: 9, scope: !604)
!604 = distinct !DILexicalBlock(scope: !602, file: !228, line: 399, column: 9)
!605 = !DILocation(line: 399, column: 22, scope: !604, atomGroup: 1, atomRank: 2)
!606 = !DILocation(line: 399, column: 22, scope: !604, atomGroup: 1, atomRank: 1)
!607 = !DILocation(line: 402, column: 26, scope: !602)
!608 = !DILocation(line: 402, column: 50, scope: !602)
!609 = !DILocation(line: 402, column: 59, scope: !602)
!610 = !DILocation(line: 402, column: 34, scope: !602, atomGroup: 3, atomRank: 2)
!611 = !DILocation(line: 402, column: 5, scope: !602, atomGroup: 3, atomRank: 1)
!612 = !DILocation(line: 0, scope: !602)
!613 = !DILocation(line: 403, column: 1, scope: !602, atomGroup: 4, atomRank: 1)
!614 = distinct !DISubprogram(name: "EftStruggle_SetPower", scope: !228, file: !228, line: 406, type: !615, scopeLine: 406, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !617, keyInstructions: true)
!615 = !DISubroutineType(types: !616)
!616 = !{null, !34, !22}
!617 = !{!618, !619}
!618 = !DILocalVariable(name: "side", arg: 1, scope: !614, file: !228, line: 406, type: !34)
!619 = !DILocalVariable(name: "power", arg: 2, scope: !614, file: !228, line: 406, type: !22)
!620 = !DILocation(line: 0, scope: !614)
!621 = !DILocation(line: 407, column: 9, scope: !622)
!622 = distinct !DILexicalBlock(scope: !614, file: !228, line: 407, column: 9)
!623 = !DILocation(line: 407, column: 22, scope: !622, atomGroup: 1, atomRank: 2)
!624 = !DILocation(line: 407, column: 22, scope: !622, atomGroup: 1, atomRank: 1)
!625 = !DILocation(line: 408, column: 9, scope: !626)
!626 = distinct !DILexicalBlock(scope: !622, file: !228, line: 407, column: 28)
!627 = !DILocation(line: 408, column: 34, scope: !626)
!628 = !DILocation(line: 408, column: 40, scope: !626, atomGroup: 2, atomRank: 1)
!629 = !DILocation(line: 409, column: 9, scope: !626)
!630 = !DILocation(line: 409, column: 23, scope: !626)
!631 = !DILocation(line: 409, column: 40, scope: !626, atomGroup: 3, atomRank: 1)
!632 = !DILocation(line: 410, column: 34, scope: !626)
!633 = !DILocation(line: 410, column: 56, scope: !626)
!634 = !DILocation(line: 410, column: 86, scope: !626)
!635 = !DILocation(line: 410, column: 62, scope: !626, atomGroup: 5, atomRank: 2)
!636 = !DILocation(line: 410, column: 23, scope: !626)
!637 = !DILocation(line: 410, column: 32, scope: !626, atomGroup: 4, atomRank: 1)
!638 = !DILocation(line: 413, column: 5, scope: !626)
!639 = !DILocation(line: 414, column: 1, scope: !614, atomGroup: 6, atomRank: 1)
!640 = distinct !DISubprogram(name: "EftStruggle_GetPower", scope: !228, file: !228, line: 417, type: !600, scopeLine: 417, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !641, keyInstructions: true)
!641 = !{!642}
!642 = !DILocalVariable(name: "side", arg: 1, scope: !640, file: !228, line: 417, type: !34)
!643 = !DILocation(line: 0, scope: !640)
!644 = !DILocation(line: 418, column: 9, scope: !645)
!645 = distinct !DILexicalBlock(scope: !640, file: !228, line: 418, column: 9)
!646 = !DILocation(line: 418, column: 22, scope: !645, atomGroup: 1, atomRank: 2)
!647 = !DILocation(line: 418, column: 22, scope: !645, atomGroup: 1, atomRank: 1)
!648 = !DILocation(line: 421, column: 12, scope: !640)
!649 = !DILocation(line: 421, column: 37, scope: !640)
!650 = !DILocation(line: 421, column: 37, scope: !640, atomGroup: 3, atomRank: 2)
!651 = !DILocation(line: 421, column: 5, scope: !640, atomGroup: 3, atomRank: 1)
!652 = !DILocation(line: 422, column: 1, scope: !640, atomGroup: 4, atomRank: 1)
!653 = distinct !DISubprogram(name: "EftStruggleMgr_Init", scope: !228, file: !228, line: 425, type: !153, scopeLine: 425, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !654, keyInstructions: true)
!654 = !{!655, !656, !659}
!655 = !DILocalVariable(name: "task", arg: 1, scope: !653, file: !228, line: 425, type: !155)
!656 = !DILocalVariable(name: "__r2l1", scope: !657, file: !228, line: 426, type: !658)
!657 = distinct !DILexicalBlock(scope: !653, file: !228, line: 426, column: 21)
!658 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!659 = !DILocalVariable(name: "__r2l2", scope: !657, file: !228, line: 426, type: !34)
!660 = !DILocation(line: 0, scope: !653)
!661 = !DILocation(line: 0, scope: !657)
!662 = !DILocation(line: 426, column: 92, scope: !657, atomGroup: 3, atomRank: 2)
!663 = !DILocation(line: 426, column: 115, scope: !657, atomGroup: 1, atomRank: 2)
!664 = !DILocation(line: 426, column: 20, scope: !653, atomGroup: 1, atomRank: 2)
!665 = !DILocation(line: 426, column: 18, scope: !653, atomGroup: 1, atomRank: 1)
!666 = !DILocation(line: 427, column: 5, scope: !653)
!667 = !DILocation(line: 428, column: 5, scope: !653)
!668 = !DILocation(line: 428, column: 19, scope: !653)
!669 = !DILocation(line: 428, column: 27, scope: !653, atomGroup: 4, atomRank: 1)
!670 = !DILocation(line: 429, column: 5, scope: !653)
!671 = !DILocation(line: 429, column: 19, scope: !653)
!672 = !DILocation(line: 429, column: 27, scope: !653, atomGroup: 5, atomRank: 1)
!673 = !DILocation(line: 430, column: 5, scope: !653)
!674 = !DILocation(line: 430, column: 19, scope: !653)
!675 = !DILocation(line: 430, column: 28, scope: !653, atomGroup: 6, atomRank: 1)
!676 = !DILocation(line: 431, column: 5, scope: !653)
!677 = !DILocation(line: 431, column: 27, scope: !653)
!678 = !DILocation(line: 431, column: 33, scope: !653, atomGroup: 7, atomRank: 1)
!679 = !DILocation(line: 432, column: 5, scope: !653)
!680 = !DILocation(line: 432, column: 19, scope: !653)
!681 = !DILocation(line: 432, column: 33, scope: !653, atomGroup: 8, atomRank: 1)
!682 = !DILocation(line: 433, column: 5, scope: !653)
!683 = !DILocation(line: 433, column: 27, scope: !653)
!684 = !DILocation(line: 433, column: 33, scope: !653, atomGroup: 9, atomRank: 1)
!685 = !DILocation(line: 434, column: 5, scope: !653)
!686 = !DILocation(line: 434, column: 33, scope: !653, atomGroup: 10, atomRank: 1)
!687 = !DILocation(line: 435, column: 26, scope: !653, atomGroup: 11, atomRank: 3)
!688 = !DILocation(line: 435, column: 26, scope: !653, atomGroup: 11, atomRank: 2)
!689 = !DILocation(line: 435, column: 5, scope: !653)
!690 = !DILocation(line: 435, column: 24, scope: !653, atomGroup: 11, atomRank: 1)
!691 = !DILocation(line: 436, column: 1, scope: !653, atomGroup: 12, atomRank: 1)
!692 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !228, file: !228, line: 55, type: !332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!693 = !DISubprogram(name: "BtlPool_Alloc", scope: !228, file: !228, line: 56, type: !694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!694 = !DISubroutineType(types: !695)
!695 = !{!321, !34, !34}
!696 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !228, file: !228, line: 58, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{!321, !155, !34, !34}
!699 = distinct !DISubprogram(name: "EftStruggleMgr_Term", scope: !228, file: !228, line: 439, type: !700, scopeLine: 439, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !702, keyInstructions: true)
!700 = !DISubroutineType(types: !701)
!701 = !{null}
!702 = !{!703, !728}
!703 = !DILocalVariable(name: "__r2l3", scope: !704, file: !228, line: 441, type: !707)
!704 = distinct !DILexicalBlock(scope: !705, file: !228, line: 441, column: 10)
!705 = distinct !DILexicalBlock(scope: !706, file: !228, line: 440, column: 28)
!706 = distinct !DILexicalBlock(scope: !699, file: !228, line: 440, column: 9)
!707 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !708, size: 32)
!708 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStruggleMgr", file: !11, line: 195, baseType: !709)
!709 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStruggleMgr", file: !11, line: 189, size: 256, elements: !710)
!710 = !{!711, !718, !725, !726, !727}
!711 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !709, file: !11, line: 190, baseType: !712, size: 32)
!712 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !713, size: 32)
!713 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRList", file: !11, line: 83, baseType: !714)
!714 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRList", file: !11, line: 80, size: 64, elements: !715)
!715 = !{!716, !717}
!716 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !714, file: !11, line: 81, baseType: !34, size: 32)
!717 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !714, file: !11, line: 82, baseType: !70, size: 32, offset: 32)
!718 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !709, file: !11, line: 191, baseType: !719, size: 128, offset: 32)
!719 = !DICompositeType(tag: DW_TAG_array_type, baseType: !720, size: 128, elements: !79)
!720 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStruggleSide", file: !11, line: 186, baseType: !721)
!721 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStruggleSide", file: !11, line: 183, size: 64, elements: !722)
!722 = !{!723, !724}
!723 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !721, file: !11, line: 184, baseType: !34, size: 32)
!724 = !DIDerivedType(tag: DW_TAG_member, name: "power", scope: !721, file: !11, line: 185, baseType: !22, size: 32, offset: 32)
!725 = !DIDerivedType(tag: DW_TAG_member, name: "camDist", scope: !709, file: !11, line: 192, baseType: !22, size: 32, offset: 160)
!726 = !DIDerivedType(tag: DW_TAG_member, name: "midDist", scope: !709, file: !11, line: 193, baseType: !22, size: 32, offset: 192)
!727 = !DIDerivedType(tag: DW_TAG_member, name: "maxPower", scope: !709, file: !11, line: 194, baseType: !22, size: 32, offset: 224)
!728 = !DILocalVariable(name: "__r2l4", scope: !704, file: !228, line: 441, type: !34)
!729 = !DILocation(line: 440, column: 9, scope: !706)
!730 = !DILocation(line: 440, column: 22, scope: !706, atomGroup: 1, atomRank: 2)
!731 = !DILocation(line: 440, column: 22, scope: !706, atomGroup: 1, atomRank: 1)
!732 = !DILocation(line: 0, scope: !704)
!733 = !DILocation(line: 441, column: 71, scope: !704, atomGroup: 3, atomRank: 2)
!734 = !DILocation(line: 441, column: 115, scope: !704)
!735 = !DILocation(line: 441, column: 94, scope: !704)
!736 = !DILocation(line: 442, column: 22, scope: !705, atomGroup: 4, atomRank: 1)
!737 = !DILocation(line: 443, column: 5, scope: !705)
!738 = !DILocation(line: 444, column: 1, scope: !699, atomGroup: 5, atomRank: 1)
!739 = !DISubprogram(name: "BtlPool_Free", scope: !228, file: !228, line: 57, type: !740, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!740 = !DISubroutineType(types: !741)
!741 = !{null, !34, !321}
!742 = distinct !DISubprogram(name: "EftStruggleMgr_Update", scope: !228, file: !228, line: 447, type: !700, scopeLine: 447, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!743 = !DILocation(line: 448, column: 1, scope: !742, atomGroup: 1, atomRank: 1)
!744 = distinct !DISubprogram(name: "EftStruggle_Init", scope: !228, file: !228, line: 456, type: !745, scopeLine: 456, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !748, keyInstructions: true)
!745 = !DISubroutineType(types: !746)
!746 = !{null, !155, !747}
!747 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!748 = !{!749, !750, !751, !761, !762, !764, !765, !766, !767, !768, !771, !772, !773, !774, !776, !777, !778}
!749 = !DILocalVariable(name: "task", arg: 1, scope: !744, file: !228, line: 456, type: !155)
!750 = !DILocalVariable(name: "arg", arg: 2, scope: !744, file: !228, line: 456, type: !747)
!751 = !DILocalVariable(name: "spark", scope: !744, file: !228, line: 457, type: !752)
!752 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftClashSparkArg", file: !11, line: 228, baseType: !753)
!753 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftClashSparkArg", file: !11, line: 221, size: 384, elements: !754)
!754 = !{!755, !756, !757, !758, !759, !760}
!755 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !753, file: !11, line: 222, baseType: !15, size: 128, align: 128)
!756 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !753, file: !11, line: 223, baseType: !15, size: 128, align: 128, offset: 128)
!757 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !753, file: !11, line: 224, baseType: !34, size: 32, offset: 256)
!758 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !753, file: !11, line: 225, baseType: !22, size: 32, offset: 288)
!759 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !753, file: !11, line: 226, baseType: !34, size: 32, offset: 320)
!760 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !753, file: !11, line: 227, baseType: !34, size: 32, offset: 352)
!761 = !DILocalVariable(name: "w", scope: !744, file: !228, line: 458, type: !9)
!762 = !DILocalVariable(name: "r0", scope: !744, file: !228, line: 459, type: !763)
!763 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 32)
!764 = !DILocalVariable(name: "r1", scope: !744, file: !228, line: 460, type: !763)
!765 = !DILocalVariable(name: "p0", scope: !744, file: !228, line: 461, type: !22)
!766 = !DILocalVariable(name: "p1", scope: !744, file: !228, line: 462, type: !22)
!767 = !DILocalVariable(name: "one", scope: !744, file: !228, line: 463, type: !22)
!768 = !DILocalVariable(name: "s0", scope: !769, file: !228, line: 476, type: !103)
!769 = distinct !DILexicalBlock(scope: !770, file: !228, line: 475, column: 18)
!770 = distinct !DILexicalBlock(scope: !744, file: !228, line: 475, column: 9)
!771 = !DILocalVariable(name: "s1", scope: !769, file: !228, line: 477, type: !103)
!772 = !DILocalVariable(name: "d0", scope: !769, file: !228, line: 478, type: !112)
!773 = !DILocalVariable(name: "d1", scope: !769, file: !228, line: 479, type: !112)
!774 = !DILocalVariable(name: "s0", scope: !775, file: !228, line: 489, type: !103)
!775 = distinct !DILexicalBlock(scope: !770, file: !228, line: 488, column: 12)
!776 = !DILocalVariable(name: "s1", scope: !775, file: !228, line: 490, type: !103)
!777 = !DILocalVariable(name: "d0", scope: !775, file: !228, line: 491, type: !112)
!778 = !DILocalVariable(name: "d1", scope: !775, file: !228, line: 492, type: !112)
!779 = distinct !DIAssignID()
!780 = !DILocation(line: 0, scope: !744)
!781 = !DILocation(line: 457, column: 5, scope: !744)
!782 = !DILocation(line: 458, column: 44, scope: !744)
!783 = !DILocation(line: 458, column: 44, scope: !744, atomGroup: 1, atomRank: 2)
!784 = !DILocation(line: 465, column: 12, scope: !744)
!785 = !DILocation(line: 465, column: 5, scope: !744)
!786 = !DILocation(line: 466, column: 8, scope: !744)
!787 = !DILocation(line: 466, column: 14, scope: !744, atomGroup: 2, atomRank: 1)
!788 = !DILocation(line: 467, column: 22, scope: !744)
!789 = !DILocation(line: 467, column: 22, scope: !744, atomGroup: 3, atomRank: 2)
!790 = !DILocation(line: 467, column: 8, scope: !744)
!791 = !DILocation(line: 467, column: 13, scope: !744, atomGroup: 3, atomRank: 1)
!792 = !DILocation(line: 468, column: 18, scope: !744)
!793 = !DILocation(line: 469, column: 11, scope: !744, atomGroup: 5, atomRank: 2)
!794 = !DILocation(line: 470, column: 35, scope: !744)
!795 = !DILocalVariable(name: "rec", arg: 1, scope: !796, file: !228, line: 544, type: !278)
!796 = distinct !DISubprogram(name: "EftStruggle_GetRecRadius", scope: !228, file: !228, line: 544, type: !797, scopeLine: 544, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !799, keyInstructions: true)
!797 = !DISubroutineType(types: !798)
!798 = !{!22, !278}
!799 = !{!795}
!800 = !DILocation(line: 0, scope: !796, inlinedAt: !801)
!801 = distinct !DILocation(line: 470, column: 10, scope: !744)
!802 = !DILocation(line: 545, column: 18, scope: !796, inlinedAt: !801)
!803 = !DILocation(line: 545, column: 18, scope: !796, inlinedAt: !801, atomGroup: 1, atomRank: 2)
!804 = !DILocation(line: 545, column: 5, scope: !796, inlinedAt: !801, atomGroup: 1, atomRank: 1)
!805 = !DILocation(line: 549, column: 9, scope: !806, inlinedAt: !801, atomGroup: 3, atomRank: 1)
!806 = distinct !DILexicalBlock(scope: !796, file: !228, line: 545, column: 29)
!807 = !DILocation(line: 0, scope: !806, inlinedAt: !801)
!808 = !DILocation(line: 552, column: 1, scope: !796, inlinedAt: !801, atomGroup: 5, atomRank: 1)
!809 = !DILocation(line: 471, column: 35, scope: !744)
!810 = !DILocation(line: 0, scope: !796, inlinedAt: !811)
!811 = distinct !DILocation(line: 471, column: 10, scope: !744)
!812 = !DILocation(line: 545, column: 18, scope: !796, inlinedAt: !811)
!813 = !DILocation(line: 545, column: 18, scope: !796, inlinedAt: !811, atomGroup: 1, atomRank: 2)
!814 = !DILocation(line: 545, column: 5, scope: !796, inlinedAt: !811, atomGroup: 1, atomRank: 1)
!815 = !DILocation(line: 549, column: 9, scope: !806, inlinedAt: !811, atomGroup: 3, atomRank: 1)
!816 = !DILocation(line: 0, scope: !806, inlinedAt: !811)
!817 = !DILocation(line: 552, column: 1, scope: !796, inlinedAt: !811, atomGroup: 5, atomRank: 1)
!818 = !DILocation(line: 473, column: 25, scope: !744, atomGroup: 8, atomRank: 2)
!819 = !DILocation(line: 473, column: 22, scope: !744, atomGroup: 8, atomRank: 1)
!820 = !DILocation(line: 0, scope: !770)
!821 = !DILocation(line: 503, column: 16, scope: !744)
!822 = !DILocation(line: 503, column: 42, scope: !744)
!823 = !DILocation(line: 503, column: 49, scope: !744, atomGroup: 31, atomRank: 2)
!824 = !DILocation(line: 504, column: 17, scope: !825, atomGroup: 32, atomRank: 2)
!825 = distinct !DILexicalBlock(scope: !744, file: !228, line: 504, column: 9)
!826 = !DILocation(line: 504, column: 17, scope: !825, atomGroup: 32, atomRank: 1)
!827 = !DILocation(line: 507, column: 17, scope: !828, atomGroup: 34, atomRank: 2)
!828 = distinct !DILexicalBlock(scope: !744, file: !228, line: 507, column: 9)
!829 = !DILocation(line: 507, column: 17, scope: !828, atomGroup: 34, atomRank: 1)
!830 = !DILocation(line: 510, column: 39, scope: !744)
!831 = !DILocation(line: 510, column: 24, scope: !744)
!832 = !DILocation(line: 510, column: 66, scope: !744)
!833 = !DILocation(line: 510, column: 51, scope: !744)
!834 = !DILocation(line: 510, column: 5, scope: !744)
!835 = !DILocation(line: 511, column: 5, scope: !744)
!836 = !DILocation(line: 512, column: 5, scope: !744)
!837 = !DILocation(line: 513, column: 27, scope: !744)
!838 = !DILocation(line: 513, column: 52, scope: !744)
!839 = !DILocation(line: 513, column: 32, scope: !744)
!840 = !DILocation(line: 513, column: 5, scope: !744)
!841 = !DILocation(line: 514, column: 11, scope: !744)
!842 = !DILocation(line: 514, column: 17, scope: !744, atomGroup: 36, atomRank: 1)
!843 = distinct !DIAssignID()
!844 = !DILocation(line: 515, column: 11, scope: !744)
!845 = !DILocation(line: 515, column: 16, scope: !744, atomGroup: 37, atomRank: 1)
!846 = distinct !DIAssignID()
!847 = !DILocation(line: 516, column: 11, scope: !744)
!848 = !DILocation(line: 516, column: 17, scope: !744, atomGroup: 38, atomRank: 1)
!849 = distinct !DIAssignID()
!850 = !DILocation(line: 517, column: 16, scope: !744)
!851 = !DILocation(line: 517, column: 16, scope: !744, atomGroup: 39, atomRank: 1)
!852 = !DILocalVariable(name: "arg", arg: 1, scope: !853, file: !228, line: 778, type: !752)
!853 = distinct !DISubprogram(name: "EftClashSpark_Create", scope: !228, file: !228, line: 778, type: !854, scopeLine: 778, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !856, keyInstructions: true)
!854 = !DISubroutineType(types: !855)
!855 = !{!155, !752}
!856 = !{!852}
!857 = !DILocation(line: 0, scope: !853, inlinedAt: !858)
!858 = distinct !DILocation(line: 517, column: 16, scope: !744)
!859 = !DILocation(line: 779, column: 32, scope: !853, inlinedAt: !858)
!860 = !DILocation(line: 779, column: 12, scope: !853, inlinedAt: !858, atomGroup: 1, atomRank: 2)
!861 = !DILocation(line: 517, column: 16, scope: !744, atomGroup: 39, atomRank: 2)
!862 = !DILocation(line: 517, column: 8, scope: !744)
!863 = !DILocation(line: 517, column: 14, scope: !744, atomGroup: 39, atomRank: 1)
!864 = !DILocation(line: 518, column: 1, scope: !744)
!865 = !DILocation(line: 518, column: 1, scope: !744, atomGroup: 40, atomRank: 1)
!866 = !DILocation(line: 0, scope: !796)
!867 = !DILocation(line: 545, column: 18, scope: !796)
!868 = !DILocation(line: 545, column: 18, scope: !796, atomGroup: 1, atomRank: 2)
!869 = !DILocation(line: 545, column: 5, scope: !796, atomGroup: 1, atomRank: 1)
!870 = !DILocation(line: 549, column: 9, scope: !806, atomGroup: 3, atomRank: 1)
!871 = !DILocation(line: 0, scope: !806)
!872 = !DILocation(line: 552, column: 1, scope: !796, atomGroup: 5, atomRank: 1)
!873 = !DISubprogram(name: "BtlCharApi_GetClashBias", scope: !228, file: !228, line: 83, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!874 = !DISubprogram(name: "Vec3_Lerp", scope: !228, file: !228, line: 51, type: !875, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!875 = !DISubroutineType(types: !876)
!876 = !{null, !277, !277, !277, !22}
!877 = !DISubprogram(name: "Vec3_Normalize", scope: !228, file: !228, line: 45, type: !323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!878 = !DILocation(line: 0, scope: !853)
!879 = !DILocation(line: 779, column: 32, scope: !853)
!880 = !DILocation(line: 779, column: 12, scope: !853, atomGroup: 1, atomRank: 2)
!881 = !DILocation(line: 779, column: 5, scope: !853, atomGroup: 1, atomRank: 1)
!882 = distinct !DISubprogram(name: "EftStruggle_Term", scope: !228, file: !228, line: 521, type: !153, scopeLine: 521, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !883, keyInstructions: true)
!883 = !{!884, !885}
!884 = !DILocalVariable(name: "task", arg: 1, scope: !882, file: !228, line: 521, type: !155)
!885 = !DILocalVariable(name: "w", scope: !882, file: !228, line: 522, type: !9)
!886 = !DILocation(line: 0, scope: !882)
!887 = !DILocation(line: 522, column: 44, scope: !882)
!888 = !DILocation(line: 522, column: 44, scope: !882, atomGroup: 1, atomRank: 2)
!889 = !DILocation(line: 524, column: 27, scope: !882)
!890 = !DILocation(line: 524, column: 24, scope: !882)
!891 = !DILocalVariable(name: "task", arg: 1, scope: !892, file: !228, line: 783, type: !155)
!892 = distinct !DISubprogram(name: "EftClashSpark_Stop", scope: !228, file: !228, line: 783, type: !893, scopeLine: 783, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !895, keyInstructions: true)
!893 = !DISubroutineType(types: !894)
!894 = !{!34, !155}
!895 = !{!891, !896}
!896 = !DILocalVariable(name: "w", scope: !892, file: !228, line: 784, type: !897)
!897 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !898, size: 32)
!898 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftClashSpark", file: !11, line: 253, baseType: !899)
!899 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftClashSpark", file: !11, line: 237, size: 11008, elements: !900)
!900 = !{!901, !902, !903, !936, !952, !960, !961, !962, !963, !964, !965, !966, !967, !968, !969}
!901 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !899, file: !11, line: 238, baseType: !15, size: 128, align: 128)
!902 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !899, file: !11, line: 239, baseType: !15, size: 128, align: 128, offset: 128)
!903 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !899, file: !11, line: 240, baseType: !904, size: 32, offset: 256)
!904 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !905, size: 32)
!905 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRSet", file: !11, line: 105, baseType: !906)
!906 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRSet", file: !11, line: 99, size: 6400, elements: !907)
!907 = !{!908, !910, !911, !912, !932}
!908 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !906, file: !11, line: 100, baseType: !909, size: 32)
!909 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !253, size: 32)
!910 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !906, file: !11, line: 101, baseType: !34, size: 32, offset: 32)
!911 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !906, file: !11, line: 102, baseType: !34, size: 32, offset: 64)
!912 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !906, file: !11, line: 103, baseType: !913, size: 2432, offset: 96)
!913 = !DICompositeType(tag: DW_TAG_array_type, baseType: !914, size: 2432, elements: !930)
!914 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRPart", file: !11, line: 97, baseType: !915)
!915 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRPart", file: !11, line: 92, size: 128, elements: !916)
!916 = !{!917, !924, !925, !926}
!917 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !915, file: !11, line: 93, baseType: !918, size: 32)
!918 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !919, size: 32)
!919 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRPartDef", file: !11, line: 90, baseType: !920)
!920 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRPartDef", file: !11, line: 87, size: 16, elements: !921)
!921 = !{!922, !923}
!922 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !920, file: !11, line: 88, baseType: !5, size: 8)
!923 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !920, file: !11, line: 89, baseType: !5, size: 8, offset: 8)
!924 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !915, file: !11, line: 94, baseType: !34, size: 32, offset: 32)
!925 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !915, file: !11, line: 95, baseType: !5, size: 8, offset: 64)
!926 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !915, file: !11, line: 96, baseType: !927, size: 56, offset: 72)
!927 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 56, elements: !928)
!928 = !{!929}
!929 = !DISubrange(count: 7)
!930 = !{!931}
!931 = !DISubrange(count: 19)
!932 = !DIDerivedType(tag: DW_TAG_member, name: "unk13C", scope: !906, file: !11, line: 104, baseType: !933, size: 3872, offset: 2528)
!933 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 3872, elements: !934)
!934 = !{!935}
!935 = !DISubrange(count: 484)
!936 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !899, file: !11, line: 241, baseType: !937, size: 5728, offset: 288)
!937 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRState", file: !11, line: 117, baseType: !938)
!938 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRState", file: !11, line: 113, size: 5728, elements: !939)
!939 = !{!940, !944, !948}
!940 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !938, file: !11, line: 114, baseType: !941, size: 2560)
!941 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 2560, elements: !942)
!942 = !{!943}
!943 = !DISubrange(count: 320)
!944 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !938, file: !11, line: 115, baseType: !945, size: 320, offset: 2560)
!945 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 320, elements: !946)
!946 = !{!947}
!947 = !DISubrange(count: 40)
!948 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !938, file: !11, line: 116, baseType: !949, size: 2848, offset: 2880)
!949 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 2848, elements: !950)
!950 = !{!951}
!951 = !DISubrange(count: 356)
!952 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !899, file: !11, line: 242, baseType: !953, size: 4736, offset: 6016)
!953 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRNodes", file: !11, line: 121, baseType: !954)
!954 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRNodes", file: !11, line: 119, size: 4736, elements: !955)
!955 = !{!956}
!956 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !954, file: !11, line: 120, baseType: !957, size: 4736)
!957 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 4736, elements: !958)
!958 = !{!959}
!959 = !DISubrange(count: 592)
!960 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !899, file: !11, line: 243, baseType: !253, size: 32, offset: 10752)
!961 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !899, file: !11, line: 244, baseType: !5, size: 8, offset: 10784)
!962 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !899, file: !11, line: 245, baseType: !5, size: 8, offset: 10792)
!963 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !899, file: !11, line: 246, baseType: !5, size: 8, offset: 10800)
!964 = !DIDerivedType(tag: DW_TAG_member, name: "unk547", scope: !899, file: !11, line: 247, baseType: !5, size: 8, offset: 10808)
!965 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !899, file: !11, line: 248, baseType: !22, size: 32, offset: 10816)
!966 = !DIDerivedType(tag: DW_TAG_member, name: "unk54C", scope: !899, file: !11, line: 249, baseType: !22, size: 32, offset: 10848)
!967 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !899, file: !11, line: 250, baseType: !22, size: 32, offset: 10880)
!968 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !899, file: !11, line: 251, baseType: !22, size: 32, offset: 10912)
!969 = !DIDerivedType(tag: DW_TAG_member, name: "unk558", scope: !899, file: !11, line: 252, baseType: !78, size: 64, offset: 10944)
!970 = !DILocation(line: 0, scope: !892, inlinedAt: !971)
!971 = distinct !DILocation(line: 524, column: 5, scope: !882)
!972 = !DILocation(line: 786, column: 14, scope: !973, inlinedAt: !971, atomGroup: 1, atomRank: 2)
!973 = distinct !DILexicalBlock(scope: !892, file: !228, line: 786, column: 9)
!974 = !DILocation(line: 786, column: 14, scope: !973, inlinedAt: !971, atomGroup: 1, atomRank: 1)
!975 = !DILocation(line: 789, column: 15, scope: !976, inlinedAt: !971)
!976 = distinct !DILexicalBlock(scope: !892, file: !228, line: 789, column: 9)
!977 = !DILocation(line: 789, column: 20, scope: !976, inlinedAt: !971)
!978 = !DILocation(line: 789, column: 27, scope: !976, inlinedAt: !971, atomGroup: 3, atomRank: 2)
!979 = !DILocation(line: 789, column: 27, scope: !976, inlinedAt: !971, atomGroup: 3, atomRank: 1)
!980 = !DILocation(line: 792, column: 15, scope: !892, inlinedAt: !971)
!981 = !DILocation(line: 792, column: 15, scope: !892, inlinedAt: !971, atomGroup: 5, atomRank: 2)
!982 = !DILocation(line: 793, column: 14, scope: !983, inlinedAt: !971)
!983 = distinct !DILexicalBlock(scope: !892, file: !228, line: 793, column: 9)
!984 = !DILocation(line: 793, column: 20, scope: !983, inlinedAt: !971)
!985 = !DILocation(line: 793, column: 20, scope: !983, inlinedAt: !971, atomGroup: 6, atomRank: 2)
!986 = !DILocation(line: 793, column: 9, scope: !983, inlinedAt: !971, atomGroup: 6, atomRank: 1)
!987 = !DILocation(line: 796, column: 14, scope: !892, inlinedAt: !971, atomGroup: 8, atomRank: 2)
!988 = !DILocation(line: 796, column: 14, scope: !892, inlinedAt: !971, atomGroup: 8, atomRank: 1)
!989 = !DILocation(line: 797, column: 5, scope: !892, inlinedAt: !971, atomGroup: 9, atomRank: 1)
!990 = !DILocation(line: 525, column: 1, scope: !882, atomGroup: 2, atomRank: 1)
!991 = !DILocation(line: 0, scope: !892)
!992 = !DILocation(line: 786, column: 14, scope: !973, atomGroup: 1, atomRank: 2)
!993 = !DILocation(line: 786, column: 14, scope: !973, atomGroup: 1, atomRank: 1)
!994 = !DILocation(line: 789, column: 15, scope: !976)
!995 = !DILocation(line: 789, column: 20, scope: !976)
!996 = !DILocation(line: 789, column: 27, scope: !976, atomGroup: 3, atomRank: 2)
!997 = !DILocation(line: 789, column: 27, scope: !976, atomGroup: 3, atomRank: 1)
!998 = !DILocation(line: 792, column: 15, scope: !892)
!999 = !DILocation(line: 792, column: 15, scope: !892, atomGroup: 5, atomRank: 2)
!1000 = !DILocation(line: 793, column: 14, scope: !983)
!1001 = !DILocation(line: 793, column: 20, scope: !983)
!1002 = !DILocation(line: 793, column: 20, scope: !983, atomGroup: 6, atomRank: 2)
!1003 = !DILocation(line: 793, column: 9, scope: !983, atomGroup: 6, atomRank: 1)
!1004 = !DILocation(line: 796, column: 14, scope: !892, atomGroup: 8, atomRank: 2)
!1005 = !DILocation(line: 796, column: 14, scope: !892, atomGroup: 8, atomRank: 1)
!1006 = !DILocation(line: 797, column: 5, scope: !892, atomGroup: 9, atomRank: 1)
!1007 = !DILocation(line: 798, column: 1, scope: !892, atomGroup: 10, atomRank: 1)
!1008 = !DISubprogram(name: "Battle_GetWork", scope: !228, file: !228, line: 66, type: !1009, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1009 = !DISubroutineType(types: !1010)
!1010 = !{!1011}
!1011 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1012, size: 64)
!1012 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !658)
!1013 = distinct !DISubprogram(name: "EftStruggle_Step", scope: !228, file: !228, line: 557, type: !153, scopeLine: 557, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1014, keyInstructions: true)
!1014 = !{!1015, !1016, !1017, !1018, !1019, !1020, !1021, !1022, !1023, !1024, !1025}
!1015 = !DILocalVariable(name: "task", arg: 1, scope: !1013, file: !228, line: 557, type: !155)
!1016 = !DILocalVariable(name: "v", scope: !1013, file: !228, line: 558, type: !15)
!1017 = !DILocalVariable(name: "w", scope: !1013, file: !228, line: 559, type: !9)
!1018 = !DILocalVariable(name: "r0", scope: !1013, file: !228, line: 560, type: !763)
!1019 = !DILocalVariable(name: "r1", scope: !1013, file: !228, line: 561, type: !763)
!1020 = !DILocalVariable(name: "one", scope: !1013, file: !228, line: 562, type: !22)
!1021 = !DILocalVariable(name: "t", scope: !1013, file: !228, line: 563, type: !22)
!1022 = !DILocalVariable(name: "p0", scope: !1013, file: !228, line: 564, type: !22)
!1023 = !DILocalVariable(name: "p1", scope: !1013, file: !228, line: 565, type: !22)
!1024 = !DILocalVariable(name: "k", scope: !1013, file: !228, line: 566, type: !22)
!1025 = !DILocalVariable(name: "tmp", scope: !1013, file: !228, line: 567, type: !22)
!1026 = distinct !DIAssignID()
!1027 = !DILocation(line: 0, scope: !1013)
!1028 = !DILocation(line: 558, column: 5, scope: !1013)
!1029 = !DILocation(line: 559, column: 44, scope: !1013)
!1030 = !DILocation(line: 559, column: 44, scope: !1013, atomGroup: 1, atomRank: 2)
!1031 = !DILocation(line: 569, column: 8, scope: !1013)
!1032 = !DILocation(line: 569, column: 14, scope: !1013)
!1033 = !DILocation(line: 569, column: 14, scope: !1013, atomGroup: 2, atomRank: 2)
!1034 = !DILocation(line: 569, column: 14, scope: !1013, atomGroup: 2, atomRank: 1)
!1035 = !DILocation(line: 570, column: 32, scope: !1036)
!1036 = distinct !DILexicalBlock(scope: !1013, file: !228, line: 570, column: 9)
!1037 = !DILocation(line: 570, column: 10, scope: !1036)
!1038 = !DILocation(line: 570, column: 10, scope: !1036, atomGroup: 3, atomRank: 2)
!1039 = !DILocation(line: 570, column: 47, scope: !1036, atomGroup: 3, atomRank: 1)
!1040 = !DILocation(line: 570, column: 73, scope: !1036)
!1041 = !DILocation(line: 570, column: 51, scope: !1036)
!1042 = !DILocation(line: 570, column: 51, scope: !1036, atomGroup: 4, atomRank: 2)
!1043 = !DILocation(line: 570, column: 47, scope: !1036, atomGroup: 4, atomRank: 1)
!1044 = !DILocation(line: 571, column: 12, scope: !1045)
!1045 = distinct !DILexicalBlock(scope: !1036, file: !228, line: 570, column: 89)
!1046 = !DILocation(line: 571, column: 18, scope: !1045)
!1047 = !DILocation(line: 571, column: 18, scope: !1045, atomGroup: 5, atomRank: 2)
!1048 = !DILocation(line: 571, column: 18, scope: !1045, atomGroup: 5, atomRank: 1)
!1049 = !DILocation(line: 573, column: 18, scope: !1050, atomGroup: 6, atomRank: 1)
!1050 = distinct !DILexicalBlock(scope: !1013, file: !228, line: 573, column: 9)
!1051 = !DILocation(line: 573, column: 12, scope: !1050)
!1052 = !DILocation(line: 573, column: 18, scope: !1050)
!1053 = !DILocation(line: 573, column: 18, scope: !1050, atomGroup: 6, atomRank: 2)
!1054 = !DILocation(line: 574, column: 9, scope: !1055)
!1055 = distinct !DILexicalBlock(scope: !1050, file: !228, line: 573, column: 25)
!1056 = !DILocation(line: 575, column: 9, scope: !1055, atomGroup: 7, atomRank: 1)
!1057 = !DILocation(line: 578, column: 29, scope: !1013)
!1058 = !DILocation(line: 578, column: 26, scope: !1013)
!1059 = !DILocation(line: 578, column: 36, scope: !1013)
!1060 = !DILocalVariable(name: "task", arg: 1, scope: !1061, file: !228, line: 801, type: !155)
!1061 = distinct !DISubprogram(name: "EftClashSpark_SetPos", scope: !228, file: !228, line: 801, type: !1062, scopeLine: 801, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1064, keyInstructions: true)
!1062 = !DISubroutineType(types: !1063)
!1063 = !{!34, !155, !277}
!1064 = !{!1060, !1065, !1066}
!1065 = !DILocalVariable(name: "pos", arg: 2, scope: !1061, file: !228, line: 801, type: !277)
!1066 = !DILocalVariable(name: "w", scope: !1061, file: !228, line: 802, type: !897)
!1067 = !DILocation(line: 0, scope: !1061, inlinedAt: !1068)
!1068 = distinct !DILocation(line: 578, column: 5, scope: !1013)
!1069 = !DILocation(line: 804, column: 14, scope: !1070, inlinedAt: !1068, atomGroup: 1, atomRank: 2)
!1070 = distinct !DILexicalBlock(scope: !1061, file: !228, line: 804, column: 9)
!1071 = !DILocation(line: 804, column: 14, scope: !1070, inlinedAt: !1068, atomGroup: 1, atomRank: 1)
!1072 = !DILocation(line: 579, column: 18, scope: !1013)
!1073 = !DILocalVariable(name: "task", arg: 1, scope: !1074, file: !228, line: 819, type: !155)
!1074 = distinct !DISubprogram(name: "EftClashSpark_SetScale", scope: !228, file: !228, line: 819, type: !1075, scopeLine: 819, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1077, keyInstructions: true)
!1075 = !DISubroutineType(types: !1076)
!1076 = !{!34, !155, !22}
!1077 = !{!1073, !1078, !1079}
!1078 = !DILocalVariable(name: "scale", arg: 2, scope: !1074, file: !228, line: 819, type: !22)
!1079 = !DILocalVariable(name: "w", scope: !1074, file: !228, line: 820, type: !897)
!1080 = !DILocation(line: 0, scope: !1074, inlinedAt: !1081)
!1081 = distinct !DILocation(line: 580, column: 5, scope: !1013)
!1082 = !DILocation(line: 822, column: 14, scope: !1083, inlinedAt: !1081, atomGroup: 57, atomRank: 1)
!1083 = distinct !DILexicalBlock(scope: !1074, file: !228, line: 822, column: 9)
!1084 = !DILocation(line: 807, column: 15, scope: !1085, inlinedAt: !1068)
!1085 = distinct !DILexicalBlock(scope: !1061, file: !228, line: 807, column: 9)
!1086 = !DILocation(line: 807, column: 20, scope: !1085, inlinedAt: !1068)
!1087 = !DILocation(line: 807, column: 27, scope: !1085, inlinedAt: !1068, atomGroup: 3, atomRank: 2)
!1088 = !DILocation(line: 807, column: 27, scope: !1085, inlinedAt: !1068, atomGroup: 3, atomRank: 1)
!1089 = !DILocation(line: 810, column: 15, scope: !1061, inlinedAt: !1068)
!1090 = !DILocation(line: 810, column: 15, scope: !1061, inlinedAt: !1068, atomGroup: 5, atomRank: 2)
!1091 = !DILocation(line: 811, column: 14, scope: !1092, inlinedAt: !1068)
!1092 = distinct !DILexicalBlock(scope: !1061, file: !228, line: 811, column: 9)
!1093 = !DILocation(line: 811, column: 20, scope: !1092, inlinedAt: !1068)
!1094 = !DILocation(line: 811, column: 20, scope: !1092, inlinedAt: !1068, atomGroup: 6, atomRank: 2)
!1095 = !DILocation(line: 811, column: 9, scope: !1092, inlinedAt: !1068, atomGroup: 6, atomRank: 1)
!1096 = !DILocation(line: 822, column: 14, scope: !1083, inlinedAt: !1081, atomGroup: 56, atomRank: 1)
!1097 = !DILocation(line: 814, column: 19, scope: !1061, inlinedAt: !1068)
!1098 = !DILocation(line: 814, column: 15, scope: !1061, inlinedAt: !1068)
!1099 = !DILocation(line: 814, column: 5, scope: !1061, inlinedAt: !1068)
!1100 = !DILocation(line: 580, column: 31, scope: !1013)
!1101 = !DILocation(line: 580, column: 28, scope: !1013)
!1102 = !DILocation(line: 822, column: 14, scope: !1083, inlinedAt: !1081, atomGroup: 1, atomRank: 2)
!1103 = !DILocation(line: 822, column: 14, scope: !1083, inlinedAt: !1081, atomGroup: 1, atomRank: 1)
!1104 = !DILocation(line: 825, column: 15, scope: !1105, inlinedAt: !1081)
!1105 = distinct !DILexicalBlock(scope: !1074, file: !228, line: 825, column: 9)
!1106 = !DILocation(line: 825, column: 20, scope: !1105, inlinedAt: !1081)
!1107 = !DILocation(line: 825, column: 27, scope: !1105, inlinedAt: !1081, atomGroup: 3, atomRank: 2)
!1108 = !DILocation(line: 825, column: 27, scope: !1105, inlinedAt: !1081, atomGroup: 3, atomRank: 1)
!1109 = !DILocation(line: 828, column: 15, scope: !1074, inlinedAt: !1081)
!1110 = !DILocation(line: 828, column: 15, scope: !1074, inlinedAt: !1081, atomGroup: 5, atomRank: 2)
!1111 = !DILocation(line: 829, column: 14, scope: !1112, inlinedAt: !1081)
!1112 = distinct !DILexicalBlock(scope: !1074, file: !228, line: 829, column: 9)
!1113 = !DILocation(line: 829, column: 20, scope: !1112, inlinedAt: !1081)
!1114 = !DILocation(line: 829, column: 20, scope: !1112, inlinedAt: !1081, atomGroup: 6, atomRank: 2)
!1115 = !DILocation(line: 829, column: 9, scope: !1112, inlinedAt: !1081, atomGroup: 6, atomRank: 1)
!1116 = !DILocation(line: 832, column: 8, scope: !1074, inlinedAt: !1081)
!1117 = !DILocation(line: 832, column: 14, scope: !1074, inlinedAt: !1081, atomGroup: 8, atomRank: 1)
!1118 = !DILocation(line: 833, column: 5, scope: !1074, inlinedAt: !1081, atomGroup: 9, atomRank: 1)
!1119 = !DILocation(line: 583, column: 10, scope: !1013)
!1120 = !DILocation(line: 583, column: 24, scope: !1013)
!1121 = !DILocation(line: 583, column: 32, scope: !1013)
!1122 = !DILocation(line: 583, column: 32, scope: !1013, atomGroup: 12, atomRank: 2)
!1123 = !DILocation(line: 585, column: 32, scope: !1013)
!1124 = !DILocation(line: 585, column: 32, scope: !1013, atomGroup: 14, atomRank: 2)
!1125 = !DILocation(line: 587, column: 31, scope: !1126)
!1126 = distinct !DILexicalBlock(scope: !1013, file: !228, line: 587, column: 9)
!1127 = !DILocation(line: 587, column: 44, scope: !1126)
!1128 = !DILocation(line: 587, column: 37, scope: !1126, atomGroup: 16, atomRank: 2)
!1129 = !DILocation(line: 587, column: 37, scope: !1126, atomGroup: 16, atomRank: 1)
!1130 = !DILocation(line: 591, column: 16, scope: !1013)
!1131 = !DILocation(line: 591, column: 42, scope: !1013)
!1132 = !DILocation(line: 591, column: 47, scope: !1013, atomGroup: 19, atomRank: 2)
!1133 = !DILocation(line: 591, column: 8, scope: !1013)
!1134 = !DILocation(line: 592, column: 17, scope: !1135, atomGroup: 20, atomRank: 2)
!1135 = distinct !DILexicalBlock(scope: !1013, file: !228, line: 592, column: 9)
!1136 = !DILocation(line: 592, column: 17, scope: !1135, atomGroup: 20, atomRank: 1)
!1137 = !DILocation(line: 595, column: 17, scope: !1138, atomGroup: 22, atomRank: 2)
!1138 = distinct !DILexicalBlock(scope: !1013, file: !228, line: 595, column: 9)
!1139 = !DILocation(line: 595, column: 17, scope: !1138, atomGroup: 22, atomRank: 1)
!1140 = !DILocation(line: 598, column: 29, scope: !1013)
!1141 = !DILocation(line: 598, column: 24, scope: !1013)
!1142 = !DILocation(line: 598, column: 46, scope: !1013)
!1143 = !DILocation(line: 598, column: 41, scope: !1013)
!1144 = !DILocation(line: 598, column: 5, scope: !1013)
!1145 = !DILocation(line: 599, column: 12, scope: !1013)
!1146 = !DILocation(line: 599, column: 14, scope: !1013, atomGroup: 24, atomRank: 1)
!1147 = !DILocation(line: 600, column: 13, scope: !1013)
!1148 = !DILocation(line: 600, column: 18, scope: !1013)
!1149 = !DILocation(line: 600, column: 23, scope: !1013)
!1150 = !DILocation(line: 600, column: 23, scope: !1013, atomGroup: 25, atomRank: 2)
!1151 = !DILocation(line: 601, column: 12, scope: !1013)
!1152 = !DILocation(line: 601, column: 16, scope: !1013, atomGroup: 26, atomRank: 2)
!1153 = !DILocation(line: 602, column: 5, scope: !1013)
!1154 = !DILocation(line: 603, column: 5, scope: !1013)
!1155 = !DILocation(line: 604, column: 5, scope: !1013)
!1156 = !DILocation(line: 605, column: 19, scope: !1013)
!1157 = !DILocation(line: 605, column: 25, scope: !1013)
!1158 = !DILocation(line: 605, column: 14, scope: !1013)
!1159 = !DILocation(line: 605, column: 5, scope: !1013)
!1160 = !DILocation(line: 606, column: 13, scope: !1013)
!1161 = !DILocation(line: 606, column: 18, scope: !1013)
!1162 = !DILocation(line: 606, column: 23, scope: !1013)
!1163 = !DILocation(line: 606, column: 23, scope: !1013, atomGroup: 27, atomRank: 2)
!1164 = !DILocation(line: 607, column: 12, scope: !1013)
!1165 = !DILocation(line: 607, column: 16, scope: !1013, atomGroup: 28, atomRank: 2)
!1166 = !DILocation(line: 608, column: 5, scope: !1013)
!1167 = !DILocation(line: 609, column: 5, scope: !1013)
!1168 = !DILocation(line: 610, column: 5, scope: !1013)
!1169 = !DILocation(line: 611, column: 19, scope: !1013)
!1170 = !DILocation(line: 611, column: 25, scope: !1013)
!1171 = !DILocation(line: 611, column: 14, scope: !1013)
!1172 = !DILocation(line: 611, column: 5, scope: !1013)
!1173 = !DILocation(line: 612, column: 1, scope: !1013)
!1174 = !DILocation(line: 612, column: 1, scope: !1013, atomGroup: 29, atomRank: 1)
!1175 = distinct !DISubprogram(name: "EftStruggle_Reset", scope: !228, file: !228, line: 535, type: !153, scopeLine: 535, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1176, keyInstructions: true)
!1176 = !{!1177}
!1177 = !DILocalVariable(name: "task", arg: 1, scope: !1175, file: !228, line: 535, type: !155)
!1178 = !DILocation(line: 0, scope: !1175)
!1179 = !DILocation(line: 536, column: 5, scope: !1175)
!1180 = !DILocation(line: 537, column: 1, scope: !1175, atomGroup: 1, atomRank: 1)
!1181 = !DISubprogram(name: "BtlTask_SetDead", scope: !228, file: !228, line: 60, type: !153, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1182 = distinct !DISubprogram(name: "EftStruggle_Draw", scope: !228, file: !228, line: 540, type: !700, scopeLine: 540, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1183 = !DILocation(line: 541, column: 1, scope: !1182, atomGroup: 1, atomRank: 1)
!1184 = !DISubprogram(name: "BtlCharApi_IsInClashA", scope: !228, file: !228, line: 82, type: !238, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1185 = !DILocation(line: 0, scope: !1061)
!1186 = !DILocation(line: 804, column: 14, scope: !1070, atomGroup: 1, atomRank: 2)
!1187 = !DILocation(line: 804, column: 14, scope: !1070, atomGroup: 1, atomRank: 1)
!1188 = !DILocation(line: 807, column: 15, scope: !1085)
!1189 = !DILocation(line: 807, column: 20, scope: !1085)
!1190 = !DILocation(line: 807, column: 27, scope: !1085, atomGroup: 3, atomRank: 2)
!1191 = !DILocation(line: 807, column: 27, scope: !1085, atomGroup: 3, atomRank: 1)
!1192 = !DILocation(line: 810, column: 15, scope: !1061)
!1193 = !DILocation(line: 810, column: 15, scope: !1061, atomGroup: 5, atomRank: 2)
!1194 = !DILocation(line: 811, column: 14, scope: !1092)
!1195 = !DILocation(line: 811, column: 20, scope: !1092)
!1196 = !DILocation(line: 811, column: 20, scope: !1092, atomGroup: 6, atomRank: 2)
!1197 = !DILocation(line: 811, column: 9, scope: !1092, atomGroup: 6, atomRank: 1)
!1198 = !DILocation(line: 814, column: 19, scope: !1061)
!1199 = !DILocation(line: 814, column: 15, scope: !1061)
!1200 = !DILocation(line: 814, column: 5, scope: !1061)
!1201 = !DILocation(line: 815, column: 5, scope: !1061, atomGroup: 8, atomRank: 1)
!1202 = !DILocation(line: 816, column: 1, scope: !1061, atomGroup: 9, atomRank: 1)
!1203 = !DILocation(line: 0, scope: !1074)
!1204 = !DILocation(line: 822, column: 14, scope: !1083, atomGroup: 1, atomRank: 2)
!1205 = !DILocation(line: 822, column: 14, scope: !1083, atomGroup: 1, atomRank: 1)
!1206 = !DILocation(line: 825, column: 15, scope: !1105)
!1207 = !DILocation(line: 825, column: 20, scope: !1105)
!1208 = !DILocation(line: 825, column: 27, scope: !1105, atomGroup: 3, atomRank: 2)
!1209 = !DILocation(line: 825, column: 27, scope: !1105, atomGroup: 3, atomRank: 1)
!1210 = !DILocation(line: 828, column: 15, scope: !1074)
!1211 = !DILocation(line: 828, column: 15, scope: !1074, atomGroup: 5, atomRank: 2)
!1212 = !DILocation(line: 829, column: 14, scope: !1112)
!1213 = !DILocation(line: 829, column: 20, scope: !1112)
!1214 = !DILocation(line: 829, column: 20, scope: !1112, atomGroup: 6, atomRank: 2)
!1215 = !DILocation(line: 829, column: 9, scope: !1112, atomGroup: 6, atomRank: 1)
!1216 = !DILocation(line: 832, column: 8, scope: !1074)
!1217 = !DILocation(line: 832, column: 14, scope: !1074, atomGroup: 8, atomRank: 1)
!1218 = !DILocation(line: 833, column: 5, scope: !1074, atomGroup: 9, atomRank: 1)
!1219 = !DILocation(line: 834, column: 1, scope: !1074, atomGroup: 10, atomRank: 1)
!1220 = !DISubprogram(name: "Vec4_Sub", scope: !228, file: !228, line: 42, type: !1221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1221 = !DISubroutineType(types: !1222)
!1222 = !{null, !277, !277, !277}
!1223 = !DISubprogram(name: "Vec3_Scale", scope: !228, file: !228, line: 44, type: !1224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1224 = !DISubroutineType(types: !1225)
!1225 = !{null, !277, !277, !22}
!1226 = !DISubprogram(name: "Vec3_Add", scope: !228, file: !228, line: 43, type: !1221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1227 = distinct !DISubprogram(name: "EftClashSpark_SpawnParts", scope: !228, file: !228, line: 617, type: !1228, scopeLine: 617, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1231, keyInstructions: true)
!1228 = !DISubroutineType(types: !1229)
!1229 = !{null, !34, !155, !1230}
!1230 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !905, size: 64)
!1231 = !{!1232, !1233, !1234, !1235, !1236, !1237, !1238, !1243}
!1232 = !DILocalVariable(name: "objId", arg: 1, scope: !1227, file: !228, line: 617, type: !34)
!1233 = !DILocalVariable(name: "task", arg: 2, scope: !1227, file: !228, line: 617, type: !155)
!1234 = !DILocalVariable(name: "set", arg: 3, scope: !1227, file: !228, line: 617, type: !1230)
!1235 = !DILocalVariable(name: "w", scope: !1227, file: !228, line: 618, type: !897)
!1236 = !DILocalVariable(name: "part", scope: !1227, file: !228, line: 619, type: !34)
!1237 = !DILocalVariable(name: "sub", scope: !1227, file: !228, line: 620, type: !34)
!1238 = !DILocalVariable(name: "def", scope: !1239, file: !228, line: 624, type: !918)
!1239 = distinct !DILexicalBlock(scope: !1240, file: !228, line: 623, column: 39)
!1240 = distinct !DILexicalBlock(scope: !1241, file: !228, line: 623, column: 13)
!1241 = distinct !DILexicalBlock(scope: !1242, file: !228, line: 622, column: 41)
!1242 = distinct !DILexicalBlock(scope: !1227, file: !228, line: 622, column: 5)
!1243 = !DILocalVariable(name: "f", scope: !1244, file: !228, line: 627, type: !34)
!1244 = distinct !DILexicalBlock(scope: !1245, file: !228, line: 626, column: 52)
!1245 = distinct !DILexicalBlock(scope: !1239, file: !228, line: 626, column: 13)
!1246 = !DILocation(line: 0, scope: !1227)
!1247 = !DILocation(line: 618, column: 46, scope: !1227)
!1248 = !DILocation(line: 618, column: 46, scope: !1227, atomGroup: 1, atomRank: 2)
!1249 = !DILocation(line: 622, column: 5, scope: !1227, atomGroup: 54, atomRank: 1)
!1250 = !DILocation(line: 623, column: 19, scope: !1240)
!1251 = !DILocation(line: 623, column: 13, scope: !1240)
!1252 = !DILocation(line: 623, column: 29, scope: !1240)
!1253 = !DILocation(line: 623, column: 24, scope: !1240)
!1254 = !DILocation(line: 623, column: 24, scope: !1240, atomGroup: 5, atomRank: 2)
!1255 = !DILocation(line: 623, column: 24, scope: !1240, atomGroup: 5, atomRank: 1)
!1256 = !DILocation(line: 624, column: 48, scope: !1239)
!1257 = !DILocation(line: 624, column: 64, scope: !1239, atomGroup: 6, atomRank: 2)
!1258 = !DILocation(line: 0, scope: !1239)
!1259 = !DILocation(line: 626, column: 38, scope: !1245)
!1260 = !DILocation(line: 626, column: 31, scope: !1245, atomGroup: 51, atomRank: 1)
!1261 = !DILocation(line: 626, column: 13, scope: !1239, atomGroup: 52, atomRank: 1)
!1262 = !DILocation(line: 627, column: 87, scope: !1244)
!1263 = !DILocation(line: 627, column: 93, scope: !1244)
!1264 = !DILocation(line: 628, column: 59, scope: !1244)
!1265 = !DILocation(line: 628, column: 70, scope: !1244)
!1266 = !DILocation(line: 628, column: 67, scope: !1244)
!1267 = !DILocation(line: 627, column: 25, scope: !1244, atomGroup: 10, atomRank: 2)
!1268 = !DILocation(line: 0, scope: !1244)
!1269 = !DILocation(line: 630, column: 24, scope: !1270)
!1270 = distinct !DILexicalBlock(scope: !1244, file: !228, line: 630, column: 21)
!1271 = !DILocation(line: 630, column: 30, scope: !1270)
!1272 = !DILocation(line: 630, column: 30, scope: !1270, atomGroup: 11, atomRank: 2)
!1273 = !DILocation(line: 630, column: 30, scope: !1270, atomGroup: 11, atomRank: 1)
!1274 = !DILocation(line: 633, column: 23, scope: !1275, atomGroup: 13, atomRank: 2)
!1275 = distinct !DILexicalBlock(scope: !1244, file: !228, line: 633, column: 21)
!1276 = !DILocation(line: 633, column: 23, scope: !1275, atomGroup: 13, atomRank: 1)
!1277 = !DILocation(line: 634, column: 110, scope: !1278)
!1278 = distinct !DILexicalBlock(scope: !1275, file: !228, line: 633, column: 29)
!1279 = !DILocation(line: 634, column: 21, scope: !1278)
!1280 = !DILocation(line: 635, column: 17, scope: !1278)
!1281 = !DILocation(line: 626, column: 48, scope: !1245, atomGroup: 14, atomRank: 2)
!1282 = !DILocation(line: 626, column: 33, scope: !1245)
!1283 = !DILocation(line: 626, column: 31, scope: !1245, atomGroup: 8, atomRank: 1)
!1284 = !DILocation(line: 626, column: 13, scope: !1239, atomGroup: 9, atomRank: 1)
!1285 = distinct !{!1285, !1286, !1287}
!1286 = !DILocation(line: 626, column: 13, scope: !1239)
!1287 = !DILocation(line: 636, column: 13, scope: !1239)
!1288 = !DILocation(line: 622, column: 37, scope: !1242, atomGroup: 16, atomRank: 2)
!1289 = !DILocation(line: 622, column: 25, scope: !1242, atomGroup: 3, atomRank: 1)
!1290 = !DILocation(line: 622, column: 5, scope: !1227, atomGroup: 4, atomRank: 1)
!1291 = distinct !{!1291, !1292, !1293}
!1292 = !DILocation(line: 622, column: 5, scope: !1227)
!1293 = !DILocation(line: 638, column: 5, scope: !1227)
!1294 = !DILocation(line: 639, column: 1, scope: !1227, atomGroup: 18, atomRank: 1)
!1295 = !DISubprogram(name: "EftEmit_GetFlagsFromMask", scope: !228, file: !228, line: 108, type: !1296, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1296 = !DISubroutineType(types: !1297)
!1297 = !{!34, !1230, !1298, !34, !34, !34, !34, !34, !34}
!1298 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !937, size: 64)
!1299 = !DISubprogram(name: "EftEmit_Spawn", scope: !228, file: !228, line: 111, type: !1300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1300 = !DISubroutineType(types: !1301)
!1301 = !{null, !1230, !1298, !1302, !277, !277, !34, !34, !34, !34, !34, !34, !22}
!1302 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !953, size: 64)
!1303 = distinct !DISubprogram(name: "EftClashSpark_GetSet", scope: !228, file: !228, line: 642, type: !1304, scopeLine: 642, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1306, keyInstructions: true)
!1304 = !DISubroutineType(types: !1305)
!1305 = !{!1230, !34}
!1306 = !{!1307}
!1307 = !DILocalVariable(name: "kind", arg: 1, scope: !1303, file: !228, line: 642, type: !34)
!1308 = !DILocation(line: 0, scope: !1303)
!1309 = !DILocation(line: 643, column: 12, scope: !1303, atomGroup: 1, atomRank: 3)
!1310 = !DILocation(line: 643, column: 12, scope: !1303, atomGroup: 1, atomRank: 2)
!1311 = !DILocation(line: 643, column: 5, scope: !1303, atomGroup: 1, atomRank: 1)
!1312 = distinct !DISubprogram(name: "EftClashSpark_GetNodeMask", scope: !228, file: !228, line: 647, type: !238, scopeLine: 647, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1313, keyInstructions: true)
!1313 = !{!1314, !1315}
!1314 = !DILocalVariable(name: "kind", arg: 1, scope: !1312, file: !228, line: 647, type: !34)
!1315 = !DILocalVariable(name: "mask", scope: !1312, file: !228, line: 648, type: !1316)
!1316 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 8, elements: !1317)
!1317 = !{!1318}
!1318 = !DISubrange(count: 1)
!1319 = distinct !DIAssignID()
!1320 = !DILocation(line: 0, scope: !1312)
!1321 = distinct !DIAssignID()
!1322 = !DILocation(line: 651, column: 5, scope: !1312, atomGroup: 3, atomRank: 1)
!1323 = distinct !DISubprogram(name: "EftClashSpark_Init", scope: !228, file: !228, line: 655, type: !1324, scopeLine: 655, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1327, keyInstructions: true)
!1324 = !DISubroutineType(types: !1325)
!1325 = !{null, !155, !1326}
!1326 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !752, size: 64)
!1327 = !{!1328, !1329, !1330, !1331}
!1328 = !DILocalVariable(name: "task", arg: 1, scope: !1323, file: !228, line: 655, type: !155)
!1329 = !DILocalVariable(name: "arg", arg: 2, scope: !1323, file: !228, line: 655, type: !1326)
!1330 = !DILocalVariable(name: "w", scope: !1323, file: !228, line: 656, type: !897)
!1331 = !DILocalVariable(name: "i", scope: !1323, file: !228, line: 657, type: !34)
!1332 = !DILocation(line: 0, scope: !1323)
!1333 = !DILocation(line: 656, column: 46, scope: !1323)
!1334 = !DILocation(line: 656, column: 46, scope: !1323, atomGroup: 1, atomRank: 2)
!1335 = !DILocation(line: 659, column: 12, scope: !1323)
!1336 = !DILocation(line: 659, column: 5, scope: !1323)
!1337 = !DILocation(line: 660, column: 8, scope: !1323)
!1338 = !DILocation(line: 660, column: 14, scope: !1323)
!1339 = !DILocation(line: 660, column: 14, scope: !1323, atomGroup: 2, atomRank: 2)
!1340 = !DILocation(line: 660, column: 14, scope: !1323, atomGroup: 2, atomRank: 1)
!1341 = !DILocation(line: 661, column: 20, scope: !1323)
!1342 = !DILocation(line: 661, column: 20, scope: !1323, atomGroup: 3, atomRank: 3)
!1343 = !DILocation(line: 661, column: 15, scope: !1323, atomGroup: 3, atomRank: 2)
!1344 = !DILocation(line: 661, column: 8, scope: !1323)
!1345 = !DILocation(line: 661, column: 13, scope: !1323, atomGroup: 3, atomRank: 1)
!1346 = !DILocation(line: 662, column: 21, scope: !1323)
!1347 = !DILocation(line: 662, column: 21, scope: !1323, atomGroup: 4, atomRank: 3)
!1348 = !DILocation(line: 662, column: 16, scope: !1323, atomGroup: 4, atomRank: 2)
!1349 = !DILocation(line: 662, column: 8, scope: !1323)
!1350 = !DILocation(line: 662, column: 14, scope: !1323, atomGroup: 4, atomRank: 1)
!1351 = !DILocation(line: 663, column: 19, scope: !1323)
!1352 = !DILocation(line: 663, column: 15, scope: !1323)
!1353 = !DILocation(line: 663, column: 5, scope: !1323)
!1354 = !DILocation(line: 664, column: 30, scope: !1323)
!1355 = !DILocation(line: 664, column: 5, scope: !1323)
!1356 = !DILocation(line: 665, column: 12, scope: !1323)
!1357 = !DILocation(line: 665, column: 14, scope: !1323, atomGroup: 5, atomRank: 1)
!1358 = !DILocation(line: 666, column: 5, scope: !1323)
!1359 = !DILocation(line: 667, column: 21, scope: !1323)
!1360 = !DILocation(line: 667, column: 21, scope: !1323, atomGroup: 6, atomRank: 2)
!1361 = !DILocation(line: 667, column: 8, scope: !1323)
!1362 = !DILocation(line: 667, column: 14, scope: !1323, atomGroup: 6, atomRank: 1)
!1363 = !DILocation(line: 0, scope: !1303, inlinedAt: !1364)
!1364 = distinct !DILocation(line: 668, column: 14, scope: !1323)
!1365 = !DILocation(line: 643, column: 12, scope: !1303, inlinedAt: !1364, atomGroup: 1, atomRank: 3)
!1366 = !DILocation(line: 643, column: 12, scope: !1303, inlinedAt: !1364, atomGroup: 1, atomRank: 2)
!1367 = !DILocation(line: 668, column: 8, scope: !1323)
!1368 = !DILocation(line: 668, column: 12, scope: !1323, atomGroup: 7, atomRank: 1)
!1369 = !DILocation(line: 669, column: 35, scope: !1323)
!1370 = !DILocation(line: 669, column: 31, scope: !1323)
!1371 = !DILocation(line: 669, column: 5, scope: !1323)
!1372 = !DILocation(line: 670, column: 39, scope: !1323)
!1373 = !DILocation(line: 670, column: 36, scope: !1323)
!1374 = !DILocation(line: 670, column: 15, scope: !1323, atomGroup: 8, atomRank: 3)
!1375 = !DILocation(line: 670, column: 15, scope: !1323, atomGroup: 8, atomRank: 2)
!1376 = !DILocation(line: 670, column: 8, scope: !1323)
!1377 = !DILocation(line: 670, column: 13, scope: !1323, atomGroup: 8, atomRank: 1)
!1378 = !DILocation(line: 671, column: 8, scope: !1323)
!1379 = !DILocation(line: 671, column: 13, scope: !1323, atomGroup: 9, atomRank: 1)
!1380 = !DILocation(line: 674, column: 13, scope: !1381)
!1381 = distinct !DILexicalBlock(scope: !1382, file: !228, line: 673, column: 33)
!1382 = distinct !DILexicalBlock(scope: !1383, file: !228, line: 673, column: 13)
!1383 = distinct !DILexicalBlock(scope: !1384, file: !228, line: 672, column: 29)
!1384 = distinct !DILexicalBlock(scope: !1323, file: !228, line: 672, column: 5)
!1385 = !DILocation(line: 673, column: 17, scope: !1382)
!1386 = !DILocation(line: 673, column: 14, scope: !1382)
!1387 = !DILocation(line: 673, column: 28, scope: !1382, atomGroup: 60, atomRank: 2)
!1388 = !DILocation(line: 673, column: 28, scope: !1382, atomGroup: 60, atomRank: 1)
!1389 = !DILocation(line: 675, column: 9, scope: !1381)
!1390 = !DILocation(line: 673, column: 28, scope: !1382, atomGroup: 64, atomRank: 2)
!1391 = !DILocation(line: 673, column: 28, scope: !1382, atomGroup: 64, atomRank: 1)
!1392 = !DILocation(line: 673, column: 28, scope: !1382, atomGroup: 68, atomRank: 2)
!1393 = !DILocation(line: 673, column: 28, scope: !1382, atomGroup: 68, atomRank: 1)
!1394 = !DILocation(line: 673, column: 28, scope: !1382, atomGroup: 72, atomRank: 2)
!1395 = !DILocation(line: 673, column: 28, scope: !1382, atomGroup: 72, atomRank: 1)
!1396 = !DILocation(line: 673, column: 28, scope: !1382, atomGroup: 76, atomRank: 2)
!1397 = !DILocation(line: 673, column: 28, scope: !1382, atomGroup: 76, atomRank: 1)
!1398 = !DILocation(line: 677, column: 1, scope: !1323, atomGroup: 16, atomRank: 1)
!1399 = !DISubprogram(name: "EftEmit_InitState", scope: !228, file: !228, line: 106, type: !1400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1400 = !DISubroutineType(types: !1401)
!1401 = !{null, !1230, !1298}
!1402 = !DISubprogram(name: "EftEmit_GetEndFrames", scope: !228, file: !228, line: 105, type: !1403, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1403 = !DISubroutineType(types: !1404)
!1404 = !{!34, !1230}
!1405 = !DISubprogram(name: "EftEmit_SetNode", scope: !228, file: !228, line: 115, type: !1406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1406 = !DISubroutineType(types: !1407)
!1407 = !{null, !1302, !34, !34, !277}
!1408 = distinct !DISubprogram(name: "EftClashSpark_Term", scope: !228, file: !228, line: 680, type: !153, scopeLine: 680, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1409, keyInstructions: true)
!1409 = !{!1410, !1411}
!1410 = !DILocalVariable(name: "task", arg: 1, scope: !1408, file: !228, line: 680, type: !155)
!1411 = !DILocalVariable(name: "w", scope: !1408, file: !228, line: 681, type: !897)
!1412 = !DILocation(line: 0, scope: !1408)
!1413 = !DILocation(line: 681, column: 46, scope: !1408)
!1414 = !DILocation(line: 681, column: 46, scope: !1408, atomGroup: 1, atomRank: 2)
!1415 = !DILocation(line: 683, column: 26, scope: !1408)
!1416 = !DILocation(line: 683, column: 23, scope: !1408)
!1417 = !DILocation(line: 683, column: 35, scope: !1408)
!1418 = !DILocation(line: 683, column: 31, scope: !1408)
!1419 = !DILocation(line: 683, column: 5, scope: !1408)
!1420 = !DILocation(line: 684, column: 1, scope: !1408, atomGroup: 2, atomRank: 1)
!1421 = !DISubprogram(name: "EftEmit_TermState", scope: !228, file: !228, line: 107, type: !1400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1422 = distinct !DISubprogram(name: "EftClashSpark_Update", scope: !228, file: !228, line: 687, type: !153, scopeLine: 687, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1423, keyInstructions: true)
!1423 = !{!1424, !1425, !1426}
!1424 = !DILocalVariable(name: "task", arg: 1, scope: !1422, file: !228, line: 687, type: !155)
!1425 = !DILocalVariable(name: "w", scope: !1422, file: !228, line: 688, type: !897)
!1426 = !DILocalVariable(name: "dead", scope: !1422, file: !228, line: 689, type: !34)
!1427 = !DILocation(line: 0, scope: !1422)
!1428 = !DILocation(line: 688, column: 46, scope: !1422)
!1429 = !DILocation(line: 688, column: 46, scope: !1422, atomGroup: 1, atomRank: 2)
!1430 = !DILocation(line: 691, column: 38, scope: !1431)
!1431 = distinct !DILexicalBlock(scope: !1422, file: !228, line: 691, column: 9)
!1432 = !DILocation(line: 691, column: 35, scope: !1431)
!1433 = !DILocation(line: 691, column: 10, scope: !1431)
!1434 = !DILocation(line: 691, column: 10, scope: !1431, atomGroup: 2, atomRank: 2)
!1435 = !DILocation(line: 691, column: 9, scope: !1431, atomGroup: 2, atomRank: 1)
!1436 = !DILocation(line: 692, column: 38, scope: !1437)
!1437 = distinct !DILexicalBlock(scope: !1431, file: !228, line: 691, column: 49)
!1438 = !DILocation(line: 692, column: 35, scope: !1437)
!1439 = !DILocation(line: 692, column: 49, scope: !1437)
!1440 = !DILocation(line: 692, column: 45, scope: !1437)
!1441 = !DILocation(line: 692, column: 9, scope: !1437)
!1442 = !DILocation(line: 693, column: 37, scope: !1437)
!1443 = !DILocation(line: 693, column: 34, scope: !1437)
!1444 = !DILocation(line: 693, column: 53, scope: !1437)
!1445 = !DILocation(line: 693, column: 50, scope: !1437)
!1446 = !DILocation(line: 693, column: 9, scope: !1437)
!1447 = !DILocation(line: 694, column: 16, scope: !1448)
!1448 = distinct !DILexicalBlock(scope: !1437, file: !228, line: 694, column: 13)
!1449 = !DILocation(line: 694, column: 22, scope: !1448)
!1450 = !DILocation(line: 694, column: 22, scope: !1448, atomGroup: 3, atomRank: 2)
!1451 = !DILocation(line: 694, column: 22, scope: !1448, atomGroup: 3, atomRank: 1)
!1452 = !DILocation(line: 697, column: 22, scope: !1453)
!1453 = distinct !DILexicalBlock(scope: !1437, file: !228, line: 697, column: 13)
!1454 = !DILocation(line: 697, column: 22, scope: !1453, atomGroup: 5, atomRank: 2)
!1455 = !DILocation(line: 697, column: 22, scope: !1453, atomGroup: 5, atomRank: 1)
!1456 = !DILocation(line: 695, column: 16, scope: !1457)
!1457 = distinct !DILexicalBlock(scope: !1448, file: !228, line: 694, column: 30)
!1458 = !DILocation(line: 695, column: 22, scope: !1457)
!1459 = !DILocation(line: 695, column: 22, scope: !1457, atomGroup: 4, atomRank: 2)
!1460 = !DILocation(line: 695, column: 22, scope: !1457, atomGroup: 4, atomRank: 1)
!1461 = !DILocation(line: 697, column: 22, scope: !1453, atomGroup: 55, atomRank: 2)
!1462 = !DILocation(line: 697, column: 22, scope: !1453, atomGroup: 55, atomRank: 1)
!1463 = !DILocation(line: 698, column: 13, scope: !1464)
!1464 = distinct !DILexicalBlock(scope: !1453, file: !228, line: 697, column: 30)
!1465 = !DILocation(line: 700, column: 13, scope: !1464, atomGroup: 7, atomRank: 1)
!1466 = !DILocation(line: 703, column: 26, scope: !1467)
!1467 = distinct !DILexicalBlock(scope: !1468, file: !228, line: 703, column: 17)
!1468 = distinct !DILexicalBlock(scope: !1469, file: !228, line: 702, column: 30)
!1469 = distinct !DILexicalBlock(scope: !1437, file: !228, line: 702, column: 13)
!1470 = !DILocation(line: 703, column: 26, scope: !1467, atomGroup: 9, atomRank: 2)
!1471 = !DILocation(line: 703, column: 26, scope: !1467, atomGroup: 9, atomRank: 1)
!1472 = !DILocation(line: 704, column: 26, scope: !1473, atomGroup: 10, atomRank: 2)
!1473 = distinct !DILexicalBlock(scope: !1467, file: !228, line: 703, column: 34)
!1474 = !DILocation(line: 704, column: 26, scope: !1473, atomGroup: 10, atomRank: 1)
!1475 = !DILocation(line: 705, column: 13, scope: !1473)
!1476 = !DILocation(line: 705, column: 27, scope: !1477)
!1477 = distinct !DILexicalBlock(scope: !1467, file: !228, line: 705, column: 24)
!1478 = !DILocation(line: 705, column: 39, scope: !1477)
!1479 = !DILocation(line: 705, column: 33, scope: !1477, atomGroup: 11, atomRank: 2)
!1480 = !DILocation(line: 705, column: 33, scope: !1477, atomGroup: 11, atomRank: 1)
!1481 = !DILocation(line: 706, column: 26, scope: !1482, atomGroup: 12, atomRank: 2)
!1482 = distinct !DILexicalBlock(scope: !1477, file: !228, line: 705, column: 45)
!1483 = !DILocation(line: 706, column: 26, scope: !1482, atomGroup: 12, atomRank: 1)
!1484 = !DILocation(line: 707, column: 13, scope: !1482)
!1485 = !DILocation(line: 710, column: 1, scope: !1422, atomGroup: 13, atomRank: 1)
!1486 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !228, file: !228, line: 68, type: !1487, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1487 = !DISubroutineType(types: !1488)
!1488 = !{!34, !34, !34}
!1489 = !DISubprogram(name: "EftEmit_RefreshFixedNodes", scope: !228, file: !228, line: 116, type: !1490, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1490 = !DISubroutineType(types: !1491)
!1491 = !{null, !34, !1302}
!1492 = distinct !DISubprogram(name: "EftClashSpark_PostUpdate", scope: !228, file: !228, line: 713, type: !153, scopeLine: 713, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1493, keyInstructions: true)
!1493 = !{!1494, !1495}
!1494 = !DILocalVariable(name: "task", arg: 1, scope: !1492, file: !228, line: 713, type: !155)
!1495 = !DILocalVariable(name: "w", scope: !1492, file: !228, line: 714, type: !897)
!1496 = !DILocation(line: 0, scope: !1492)
!1497 = !DILocation(line: 714, column: 46, scope: !1492)
!1498 = !DILocation(line: 714, column: 46, scope: !1492, atomGroup: 1, atomRank: 2)
!1499 = !DILocation(line: 716, column: 38, scope: !1500)
!1500 = distinct !DILexicalBlock(scope: !1492, file: !228, line: 716, column: 9)
!1501 = !DILocation(line: 716, column: 35, scope: !1500)
!1502 = !DILocation(line: 716, column: 10, scope: !1500)
!1503 = !DILocation(line: 716, column: 10, scope: !1500, atomGroup: 2, atomRank: 2)
!1504 = !DILocation(line: 716, column: 9, scope: !1500, atomGroup: 2, atomRank: 1)
!1505 = !DILocation(line: 717, column: 16, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1507, file: !228, line: 717, column: 13)
!1507 = distinct !DILexicalBlock(scope: !1500, file: !228, line: 716, column: 49)
!1508 = !DILocation(line: 717, column: 22, scope: !1506)
!1509 = !DILocation(line: 717, column: 22, scope: !1506, atomGroup: 3, atomRank: 2)
!1510 = !DILocation(line: 717, column: 22, scope: !1506, atomGroup: 3, atomRank: 1)
!1511 = !DILocation(line: 718, column: 36, scope: !1512)
!1512 = distinct !DILexicalBlock(scope: !1506, file: !228, line: 717, column: 30)
!1513 = !DILocation(line: 718, column: 33, scope: !1512)
!1514 = !DILocation(line: 718, column: 45, scope: !1512)
!1515 = !DILocation(line: 718, column: 41, scope: !1512)
!1516 = !DILocation(line: 718, column: 13, scope: !1512)
!1517 = !DILocation(line: 719, column: 16, scope: !1512)
!1518 = !DILocation(line: 719, column: 21, scope: !1512, atomGroup: 4, atomRank: 1)
!1519 = !DILocation(line: 721, column: 18, scope: !1507)
!1520 = !DILocation(line: 720, column: 9, scope: !1512)
!1521 = !DILocation(line: 721, column: 18, scope: !1507, atomGroup: 5, atomRank: 2)
!1522 = !DILocation(line: 721, column: 18, scope: !1507, atomGroup: 5, atomRank: 1)
!1523 = !DILocation(line: 722, column: 5, scope: !1507)
!1524 = !DILocation(line: 723, column: 1, scope: !1492, atomGroup: 6, atomRank: 1)
!1525 = !DISubprogram(name: "EftEmit_UpdateAlive", scope: !228, file: !228, line: 114, type: !1526, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1526 = !DISubroutineType(types: !1527)
!1527 = !{!34, !1230, !1298}
!1528 = distinct !DISubprogram(name: "EftClashSpark_Reset", scope: !228, file: !228, line: 726, type: !153, scopeLine: 726, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1529, keyInstructions: true)
!1529 = !{!1530, !1531}
!1530 = !DILocalVariable(name: "task", arg: 1, scope: !1528, file: !228, line: 726, type: !155)
!1531 = !DILocalVariable(name: "w", scope: !1528, file: !228, line: 727, type: !897)
!1532 = !DILocation(line: 0, scope: !1528)
!1533 = !DILocation(line: 727, column: 46, scope: !1528)
!1534 = !DILocation(line: 727, column: 46, scope: !1528, atomGroup: 1, atomRank: 2)
!1535 = !DILocation(line: 729, column: 14, scope: !1536)
!1536 = distinct !DILexicalBlock(scope: !1528, file: !228, line: 729, column: 9)
!1537 = !DILocation(line: 729, column: 20, scope: !1536)
!1538 = !DILocation(line: 729, column: 20, scope: !1536, atomGroup: 2, atomRank: 2)
!1539 = !DILocation(line: 729, column: 9, scope: !1536, atomGroup: 2, atomRank: 1)
!1540 = !DILocation(line: 730, column: 18, scope: !1541, atomGroup: 3, atomRank: 2)
!1541 = distinct !DILexicalBlock(scope: !1536, file: !228, line: 729, column: 29)
!1542 = !DILocation(line: 730, column: 18, scope: !1541, atomGroup: 3, atomRank: 1)
!1543 = !DILocation(line: 731, column: 28, scope: !1541)
!1544 = !DILocation(line: 731, column: 25, scope: !1541)
!1545 = !DILocation(line: 731, column: 37, scope: !1541)
!1546 = !DILocation(line: 731, column: 33, scope: !1541)
!1547 = !DILocation(line: 731, column: 9, scope: !1541)
!1548 = !DILocation(line: 732, column: 5, scope: !1541)
!1549 = !DILocation(line: 733, column: 5, scope: !1528)
!1550 = !DILocation(line: 734, column: 1, scope: !1528, atomGroup: 4, atomRank: 1)
!1551 = !DISubprogram(name: "EftEmit_KillAll", scope: !228, file: !228, line: 113, type: !1400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1552 = distinct !DISubprogram(name: "EftClashSpark_Draw", scope: !228, file: !228, line: 737, type: !700, scopeLine: 737, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1553 = !DILocation(line: 738, column: 1, scope: !1552, atomGroup: 1, atomRank: 1)
!1554 = distinct !DISubprogram(name: "EftClashSparkMgr_Init", scope: !228, file: !228, line: 741, type: !153, scopeLine: 741, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1555, keyInstructions: true)
!1555 = !{!1556, !1557, !1558, !1560, !1561}
!1556 = !DILocalVariable(name: "task", arg: 1, scope: !1554, file: !228, line: 741, type: !155)
!1557 = !DILocalVariable(name: "i", scope: !1554, file: !228, line: 742, type: !34)
!1558 = !DILocalVariable(name: "__r2l5", scope: !1559, file: !228, line: 744, type: !658)
!1559 = distinct !DILexicalBlock(scope: !1554, file: !228, line: 744, column: 26)
!1560 = !DILocalVariable(name: "__r2l6", scope: !1559, file: !228, line: 744, type: !34)
!1561 = !DILocalVariable(name: "file", scope: !1562, file: !228, line: 748, type: !1563)
!1562 = distinct !DILexicalBlock(scope: !1554, file: !228, line: 747, column: 5)
!1563 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 32, elements: !1317)
!1564 = distinct !DIAssignID()
!1565 = !DILocation(line: 0, scope: !1562)
!1566 = !DILocation(line: 0, scope: !1554)
!1567 = !DILocation(line: 0, scope: !1559)
!1568 = !DILocation(line: 744, column: 90, scope: !1559, atomGroup: 3, atomRank: 2)
!1569 = !DILocation(line: 744, column: 113, scope: !1559, atomGroup: 1, atomRank: 2)
!1570 = !DILocation(line: 744, column: 25, scope: !1554, atomGroup: 1, atomRank: 2)
!1571 = !DILocation(line: 744, column: 23, scope: !1554, atomGroup: 1, atomRank: 1)
!1572 = !DILocation(line: 745, column: 5, scope: !1554)
!1573 = !DILocation(line: 746, column: 26, scope: !1554, atomGroup: 4, atomRank: 3)
!1574 = !DILocation(line: 746, column: 26, scope: !1554, atomGroup: 4, atomRank: 2)
!1575 = !DILocation(line: 746, column: 24, scope: !1554, atomGroup: 4, atomRank: 1)
!1576 = distinct !DIAssignID()
!1577 = !DILocation(line: 751, column: 33, scope: !1578)
!1578 = distinct !DILexicalBlock(scope: !1579, file: !228, line: 750, column: 33)
!1579 = distinct !DILexicalBlock(scope: !1562, file: !228, line: 750, column: 9)
!1580 = !DILocation(line: 751, column: 32, scope: !1578)
!1581 = !DILocation(line: 751, column: 13, scope: !1578)
!1582 = !DILocation(line: 754, column: 1, scope: !1554, atomGroup: 11, atomRank: 1)
!1583 = !DISubprogram(name: "EftEmit_LoadSet", scope: !228, file: !228, line: 102, type: !1584, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1584 = !DISubroutineType(types: !1585)
!1585 = !{null, !321, !321, !34, !1586, !34, !34}
!1586 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!1587 = distinct !DISubprogram(name: "EftClashSparkMgr_Term", scope: !228, file: !228, line: 757, type: !700, scopeLine: 757, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1588, keyInstructions: true)
!1588 = !{!1589, !1591}
!1589 = !DILocalVariable(name: "__r2l7", scope: !1590, file: !228, line: 759, type: !904)
!1590 = distinct !DILexicalBlock(scope: !1587, file: !228, line: 759, column: 6)
!1591 = !DILocalVariable(name: "__r2l8", scope: !1590, file: !228, line: 759, type: !34)
!1592 = !DILocation(line: 758, column: 21, scope: !1587)
!1593 = !DILocation(line: 758, column: 5, scope: !1587)
!1594 = !DILocation(line: 759, column: 30, scope: !1590, atomGroup: 1, atomRank: 2)
!1595 = !DILocation(line: 0, scope: !1590)
!1596 = !DILocation(line: 759, column: 72, scope: !1590, atomGroup: 2, atomRank: 2)
!1597 = !DILocation(line: 759, column: 116, scope: !1590)
!1598 = !DILocation(line: 759, column: 95, scope: !1590)
!1599 = !DILocation(line: 760, column: 23, scope: !1587, atomGroup: 3, atomRank: 1)
!1600 = !DILocation(line: 761, column: 1, scope: !1587, atomGroup: 4, atomRank: 1)
!1601 = !DISubprogram(name: "EftEmit_FreeSet", scope: !228, file: !228, line: 103, type: !1602, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1602 = !DISubroutineType(types: !1603)
!1603 = !{null, !321}
!1604 = distinct !DISubprogram(name: "EftClashSparkMgr_Update", scope: !228, file: !228, line: 764, type: !700, scopeLine: 764, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1605, keyInstructions: true)
!1605 = !{!1606, !1607}
!1606 = !DILocalVariable(name: "set", scope: !1604, file: !228, line: 765, type: !904)
!1607 = !DILocalVariable(name: "i", scope: !1604, file: !228, line: 766, type: !34)
!1608 = !DILocation(line: 765, column: 36, scope: !1604, atomGroup: 1, atomRank: 2)
!1609 = !DILocation(line: 0, scope: !1604)
!1610 = !DILocation(line: 769, column: 9, scope: !1611)
!1611 = distinct !DILexicalBlock(scope: !1612, file: !228, line: 768, column: 29)
!1612 = distinct !DILexicalBlock(scope: !1604, file: !228, line: 768, column: 5)
!1613 = !DILocation(line: 771, column: 1, scope: !1604, atomGroup: 7, atomRank: 1)
!1614 = !DISubprogram(name: "EftEmit_BeginFrame", scope: !228, file: !228, line: 104, type: !1602, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1615 = distinct !DISubprogram(name: "EftClashSparkMgr_Reset", scope: !228, file: !228, line: 774, type: !700, scopeLine: 774, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1616 = !DILocation(line: 775, column: 1, scope: !1615, atomGroup: 1, atomRank: 1)
!1617 = distinct !DISubprogram(name: "EftCharge_SpawnParts", scope: !228, file: !228, line: 839, type: !1228, scopeLine: 839, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1618, keyInstructions: true)
!1618 = !{!1619, !1620, !1621, !1622, !1623, !1640, !1641, !1642, !1647}
!1619 = !DILocalVariable(name: "objId", arg: 1, scope: !1617, file: !228, line: 839, type: !34)
!1620 = !DILocalVariable(name: "task", arg: 2, scope: !1617, file: !228, line: 839, type: !155)
!1621 = !DILocalVariable(name: "set", arg: 3, scope: !1617, file: !228, line: 839, type: !1230)
!1622 = !DILocalVariable(name: "dir", scope: !1617, file: !228, line: 840, type: !15)
!1623 = !DILocalVariable(name: "w", scope: !1617, file: !228, line: 841, type: !1624)
!1624 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1625, size: 32)
!1625 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftCharge", file: !11, line: 279, baseType: !1626)
!1626 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftCharge", file: !11, line: 266, size: 11008, elements: !1627)
!1627 = !{!1628, !1629, !1630, !1631, !1632, !1633, !1634, !1635, !1636, !1637, !1638, !1639}
!1628 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1626, file: !11, line: 267, baseType: !15, size: 128, align: 128)
!1629 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1626, file: !11, line: 268, baseType: !34, size: 32, offset: 128)
!1630 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1626, file: !11, line: 269, baseType: !904, size: 32, offset: 160)
!1631 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !1626, file: !11, line: 270, baseType: !937, size: 5728, offset: 192)
!1632 = !DIDerivedType(tag: DW_TAG_member, name: "unk2E4", scope: !1626, file: !11, line: 271, baseType: !45, size: 96, offset: 5920)
!1633 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !1626, file: !11, line: 272, baseType: !953, size: 4736, offset: 6016)
!1634 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1626, file: !11, line: 273, baseType: !253, size: 32, offset: 10752)
!1635 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !1626, file: !11, line: 274, baseType: !22, size: 32, offset: 10784)
!1636 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !1626, file: !11, line: 275, baseType: !253, size: 32, offset: 10816)
!1637 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !1626, file: !11, line: 276, baseType: !22, size: 32, offset: 10848)
!1638 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !1626, file: !11, line: 277, baseType: !22, size: 32, offset: 10880)
!1639 = !DIDerivedType(tag: DW_TAG_member, name: "unk554", scope: !1626, file: !11, line: 278, baseType: !45, size: 96, offset: 10912)
!1640 = !DILocalVariable(name: "part", scope: !1617, file: !228, line: 842, type: !34)
!1641 = !DILocalVariable(name: "sub", scope: !1617, file: !228, line: 843, type: !34)
!1642 = !DILocalVariable(name: "def", scope: !1643, file: !228, line: 848, type: !918)
!1643 = distinct !DILexicalBlock(scope: !1644, file: !228, line: 847, column: 39)
!1644 = distinct !DILexicalBlock(scope: !1645, file: !228, line: 847, column: 13)
!1645 = distinct !DILexicalBlock(scope: !1646, file: !228, line: 846, column: 41)
!1646 = distinct !DILexicalBlock(scope: !1617, file: !228, line: 846, column: 5)
!1647 = !DILocalVariable(name: "f", scope: !1648, file: !228, line: 851, type: !34)
!1648 = distinct !DILexicalBlock(scope: !1649, file: !228, line: 850, column: 52)
!1649 = distinct !DILexicalBlock(scope: !1643, file: !228, line: 850, column: 13)
!1650 = distinct !DIAssignID()
!1651 = !DILocation(line: 0, scope: !1617)
!1652 = !DILocation(line: 840, column: 5, scope: !1617)
!1653 = !DILocation(line: 841, column: 42, scope: !1617)
!1654 = !DILocation(line: 841, column: 42, scope: !1617, atomGroup: 1, atomRank: 2)
!1655 = !DILocation(line: 845, column: 5, scope: !1617)
!1656 = !DILocation(line: 846, column: 5, scope: !1617, atomGroup: 85, atomRank: 1)
!1657 = !DILocation(line: 847, column: 19, scope: !1644)
!1658 = !DILocation(line: 847, column: 13, scope: !1644)
!1659 = !DILocation(line: 847, column: 29, scope: !1644)
!1660 = !DILocation(line: 847, column: 24, scope: !1644)
!1661 = !DILocation(line: 847, column: 24, scope: !1644, atomGroup: 5, atomRank: 2)
!1662 = !DILocation(line: 847, column: 24, scope: !1644, atomGroup: 5, atomRank: 1)
!1663 = !DILocation(line: 848, column: 48, scope: !1643)
!1664 = !DILocation(line: 848, column: 64, scope: !1643, atomGroup: 6, atomRank: 2)
!1665 = !DILocation(line: 0, scope: !1643)
!1666 = !DILocation(line: 850, column: 38, scope: !1649)
!1667 = !DILocation(line: 850, column: 31, scope: !1649, atomGroup: 82, atomRank: 1)
!1668 = !DILocation(line: 850, column: 13, scope: !1643, atomGroup: 83, atomRank: 1)
!1669 = !DILocation(line: 851, column: 87, scope: !1648)
!1670 = !DILocation(line: 851, column: 93, scope: !1648)
!1671 = !DILocation(line: 852, column: 53, scope: !1648)
!1672 = !DILocation(line: 851, column: 25, scope: !1648, atomGroup: 10, atomRank: 2)
!1673 = !DILocation(line: 0, scope: !1648)
!1674 = !DILocation(line: 854, column: 23, scope: !1675, atomGroup: 11, atomRank: 2)
!1675 = distinct !DILexicalBlock(scope: !1648, file: !228, line: 854, column: 21)
!1676 = !DILocation(line: 854, column: 23, scope: !1675, atomGroup: 11, atomRank: 1)
!1677 = !DILocation(line: 855, column: 107, scope: !1678)
!1678 = distinct !DILexicalBlock(scope: !1675, file: !228, line: 854, column: 29)
!1679 = !DILocation(line: 855, column: 21, scope: !1678)
!1680 = !DILocation(line: 856, column: 17, scope: !1678)
!1681 = !DILocation(line: 850, column: 48, scope: !1649, atomGroup: 12, atomRank: 2)
!1682 = !DILocation(line: 850, column: 33, scope: !1649)
!1683 = !DILocation(line: 850, column: 31, scope: !1649, atomGroup: 8, atomRank: 1)
!1684 = !DILocation(line: 850, column: 13, scope: !1643, atomGroup: 9, atomRank: 1)
!1685 = distinct !{!1685, !1686, !1687}
!1686 = !DILocation(line: 850, column: 13, scope: !1643)
!1687 = !DILocation(line: 857, column: 13, scope: !1643)
!1688 = !DILocation(line: 846, column: 37, scope: !1646, atomGroup: 14, atomRank: 2)
!1689 = !DILocation(line: 846, column: 25, scope: !1646, atomGroup: 3, atomRank: 1)
!1690 = !DILocation(line: 846, column: 5, scope: !1617, atomGroup: 4, atomRank: 1)
!1691 = distinct !{!1691, !1692, !1693}
!1692 = !DILocation(line: 846, column: 5, scope: !1617)
!1693 = !DILocation(line: 859, column: 5, scope: !1617)
!1694 = !DILocation(line: 860, column: 1, scope: !1617)
!1695 = !DILocation(line: 860, column: 1, scope: !1617, atomGroup: 16, atomRank: 1)
!1696 = !DISubprogram(name: "Vec4_Set", scope: !228, file: !228, line: 40, type: !1697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1697 = !DISubroutineType(types: !1698)
!1698 = !{null, !277, !22, !22, !22, !22}
!1699 = distinct !DISubprogram(name: "EftCharge_Init", scope: !228, file: !228, line: 863, type: !1700, scopeLine: 863, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1702, keyInstructions: true)
!1700 = !DISubroutineType(types: !1701)
!1701 = !{null, !155, !1586}
!1702 = !{!1703, !1704, !1705, !1717, !1718, !1719}
!1703 = !DILocalVariable(name: "task", arg: 1, scope: !1699, file: !228, line: 863, type: !155)
!1704 = !DILocalVariable(name: "arg", arg: 2, scope: !1699, file: !228, line: 863, type: !1586)
!1705 = !DILocalVariable(name: "mgr", scope: !1699, file: !228, line: 864, type: !1706)
!1706 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1707, size: 32)
!1707 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRMgr", file: !11, line: 126, baseType: !1708)
!1708 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRMgr", file: !11, line: 124, size: 32, elements: !1709)
!1709 = !{!1710}
!1710 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1708, file: !11, line: 125, baseType: !1711, size: 32)
!1711 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1712, size: 32)
!1712 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRSetPack", file: !11, line: 111, baseType: !1713)
!1713 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRSetPack", file: !11, line: 108, size: 6432, elements: !1714)
!1714 = !{!1715, !1716}
!1715 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1713, file: !11, line: 109, baseType: !905, size: 6400)
!1716 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !1713, file: !11, line: 110, baseType: !173, size: 32, offset: 6400)
!1717 = !DILocalVariable(name: "w", scope: !1699, file: !228, line: 865, type: !1624)
!1718 = !DILocalVariable(name: "set", scope: !1699, file: !228, line: 866, type: !904)
!1719 = !DILocalVariable(name: "objId", scope: !1699, file: !228, line: 867, type: !34)
!1720 = !DILocation(line: 0, scope: !1699)
!1721 = !DILocation(line: 864, column: 36, scope: !1699)
!1722 = !DILocation(line: 864, column: 61, scope: !1699)
!1723 = !DILocation(line: 864, column: 61, scope: !1699, atomGroup: 1, atomRank: 2)
!1724 = !DILocation(line: 865, column: 42, scope: !1699)
!1725 = !DILocation(line: 865, column: 42, scope: !1699, atomGroup: 2, atomRank: 2)
!1726 = !DILocation(line: 866, column: 42, scope: !1699)
!1727 = !DILocation(line: 869, column: 12, scope: !1699)
!1728 = !DILocation(line: 869, column: 5, scope: !1699)
!1729 = !DILocation(line: 870, column: 13, scope: !1699, atomGroup: 4, atomRank: 2)
!1730 = !DILocation(line: 871, column: 8, scope: !1699)
!1731 = !DILocation(line: 871, column: 14, scope: !1699)
!1732 = !DILocation(line: 871, column: 14, scope: !1699, atomGroup: 5, atomRank: 2)
!1733 = !DILocation(line: 871, column: 14, scope: !1699, atomGroup: 5, atomRank: 1)
!1734 = !DILocation(line: 872, column: 8, scope: !1699)
!1735 = !DILocation(line: 872, column: 14, scope: !1699, atomGroup: 6, atomRank: 1)
!1736 = !DILocation(line: 873, column: 16, scope: !1699)
!1737 = !DILocation(line: 873, column: 44, scope: !1699, atomGroup: 7, atomRank: 2)
!1738 = !DILocation(line: 873, column: 8, scope: !1699)
!1739 = !DILocation(line: 874, column: 18, scope: !1740, atomGroup: 8, atomRank: 2)
!1740 = distinct !DILexicalBlock(scope: !1699, file: !228, line: 874, column: 9)
!1741 = !DILocation(line: 874, column: 18, scope: !1740, atomGroup: 8, atomRank: 1)
!1742 = !DILocation(line: 877, column: 30, scope: !1699)
!1743 = !DILocation(line: 877, column: 5, scope: !1699)
!1744 = !DILocation(line: 878, column: 8, scope: !1699)
!1745 = !DILocation(line: 878, column: 12, scope: !1699, atomGroup: 10, atomRank: 1)
!1746 = !DILocation(line: 879, column: 23, scope: !1699)
!1747 = !DILocation(line: 879, column: 32, scope: !1699)
!1748 = !DILocation(line: 879, column: 28, scope: !1699)
!1749 = !DILocation(line: 879, column: 5, scope: !1699)
!1750 = !DILocation(line: 880, column: 8, scope: !1699)
!1751 = !DILocation(line: 880, column: 13, scope: !1699)
!1752 = !DILocation(line: 880, column: 13, scope: !1699, atomGroup: 11, atomRank: 2)
!1753 = !DILocation(line: 880, column: 13, scope: !1699, atomGroup: 11, atomRank: 1)
!1754 = !DILocation(line: 881, column: 25, scope: !1699)
!1755 = !DILocation(line: 881, column: 21, scope: !1699)
!1756 = !DILocation(line: 881, column: 5, scope: !1699)
!1757 = !DILocation(line: 882, column: 14, scope: !1699)
!1758 = !DILocation(line: 882, column: 14, scope: !1699, atomGroup: 12, atomRank: 2)
!1759 = !DILocation(line: 882, column: 14, scope: !1699, atomGroup: 12, atomRank: 1)
!1760 = !DILocation(line: 883, column: 39, scope: !1699)
!1761 = !DILocation(line: 883, column: 36, scope: !1699)
!1762 = !DILocation(line: 883, column: 15, scope: !1699, atomGroup: 13, atomRank: 3)
!1763 = !DILocation(line: 883, column: 15, scope: !1699, atomGroup: 13, atomRank: 2)
!1764 = !DILocation(line: 883, column: 8, scope: !1699)
!1765 = !DILocation(line: 883, column: 13, scope: !1699, atomGroup: 13, atomRank: 1)
!1766 = !DILocation(line: 884, column: 33, scope: !1699)
!1767 = !DILocation(line: 884, column: 40, scope: !1699, atomGroup: 14, atomRank: 2)
!1768 = !DILocation(line: 884, column: 32, scope: !1699, atomGroup: 14, atomRank: 1)
!1769 = !DILocation(line: 884, column: 74, scope: !1699)
!1770 = !DILocation(line: 884, column: 76, scope: !1699, atomGroup: 15, atomRank: 2)
!1771 = !DILocation(line: 884, column: 55, scope: !1699, atomGroup: 15, atomRank: 1)
!1772 = !DILocation(line: 884, column: 106, scope: !1699)
!1773 = !DILocation(line: 884, column: 55, scope: !1699)
!1774 = !DILocation(line: 884, column: 32, scope: !1699)
!1775 = !DILocation(line: 884, column: 5, scope: !1699)
!1776 = !DILocation(line: 885, column: 1, scope: !1699, atomGroup: 16, atomRank: 1)
!1777 = !DISubprogram(name: "BtlTask_GetParent", scope: !228, file: !228, line: 62, type: !1778, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1778 = !DISubroutineType(types: !1779)
!1779 = !{!155, !155}
!1780 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !228, file: !228, line: 78, type: !600, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1781 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !228, file: !228, line: 76, type: !1782, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1782 = !DISubroutineType(types: !1783)
!1783 = !{null, !34, !34, !277}
!1784 = !DISubprogram(name: "BtlTask_SetOwnerTag", scope: !228, file: !228, line: 61, type: !1785, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1785 = !DISubroutineType(types: !1786)
!1786 = !{null, !155, !34}
!1787 = distinct !DISubprogram(name: "EftCharge_Term", scope: !228, file: !228, line: 888, type: !153, scopeLine: 888, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1788, keyInstructions: true)
!1788 = !{!1789, !1790, !1791}
!1789 = !DILocalVariable(name: "task", arg: 1, scope: !1787, file: !228, line: 888, type: !155)
!1790 = !DILocalVariable(name: "w", scope: !1787, file: !228, line: 889, type: !1624)
!1791 = !DILocalVariable(name: "owner", scope: !1787, file: !228, line: 890, type: !173)
!1792 = !DILocation(line: 0, scope: !1787)
!1793 = !DILocation(line: 889, column: 42, scope: !1787)
!1794 = !DILocation(line: 889, column: 42, scope: !1787, atomGroup: 1, atomRank: 2)
!1795 = !DILocation(line: 890, column: 38, scope: !1787, atomGroup: 2, atomRank: 2)
!1796 = !DILocation(line: 892, column: 26, scope: !1787)
!1797 = !DILocation(line: 892, column: 23, scope: !1787)
!1798 = !DILocation(line: 892, column: 35, scope: !1787)
!1799 = !DILocation(line: 892, column: 31, scope: !1787)
!1800 = !DILocation(line: 892, column: 5, scope: !1787)
!1801 = !DILocation(line: 893, column: 8, scope: !1787)
!1802 = !DILocation(line: 893, column: 14, scope: !1787, atomGroup: 3, atomRank: 1)
!1803 = !DILocation(line: 894, column: 24, scope: !1787)
!1804 = !DILocation(line: 894, column: 5, scope: !1787)
!1805 = !DILocation(line: 895, column: 1, scope: !1787, atomGroup: 4, atomRank: 1)
!1806 = !DISubprogram(name: "EftCharSlot_Clear0", scope: !228, file: !228, line: 131, type: !346, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1807 = distinct !DISubprogram(name: "EftCharge_Update", scope: !228, file: !228, line: 899, type: !153, scopeLine: 899, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1808, keyInstructions: true)
!1808 = !{!1809, !1810, !1811, !1812}
!1809 = !DILocalVariable(name: "task", arg: 1, scope: !1807, file: !228, line: 899, type: !155)
!1810 = !DILocalVariable(name: "w", scope: !1807, file: !228, line: 900, type: !1624)
!1811 = !DILocalVariable(name: "owner", scope: !1807, file: !228, line: 901, type: !173)
!1812 = !DILocalVariable(name: "nodes", scope: !1807, file: !228, line: 902, type: !1813)
!1813 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !953, size: 32)
!1814 = !DILocation(line: 0, scope: !1807)
!1815 = !DILocation(line: 900, column: 42, scope: !1807)
!1816 = !DILocation(line: 900, column: 42, scope: !1807, atomGroup: 1, atomRank: 2)
!1817 = !DILocation(line: 901, column: 38, scope: !1807, atomGroup: 2, atomRank: 2)
!1818 = !DILocation(line: 904, column: 35, scope: !1819)
!1819 = distinct !DILexicalBlock(scope: !1807, file: !228, line: 904, column: 9)
!1820 = !DILocation(line: 904, column: 10, scope: !1819)
!1821 = !DILocation(line: 904, column: 10, scope: !1819, atomGroup: 3, atomRank: 2)
!1822 = !DILocation(line: 904, column: 9, scope: !1819, atomGroup: 3, atomRank: 1)
!1823 = !DILocation(line: 928, column: 12, scope: !1824)
!1824 = distinct !DILexicalBlock(scope: !1807, file: !228, line: 928, column: 9)
!1825 = !DILocation(line: 905, column: 31, scope: !1826)
!1826 = distinct !DILexicalBlock(scope: !1819, file: !228, line: 904, column: 47)
!1827 = !DILocation(line: 905, column: 42, scope: !1826)
!1828 = !DILocation(line: 905, column: 9, scope: !1826)
!1829 = !DILocation(line: 906, column: 16, scope: !1830)
!1830 = distinct !DILexicalBlock(scope: !1826, file: !228, line: 906, column: 13)
!1831 = !DILocation(line: 906, column: 22, scope: !1830)
!1832 = !DILocation(line: 906, column: 22, scope: !1830, atomGroup: 4, atomRank: 2)
!1833 = !DILocation(line: 906, column: 22, scope: !1830, atomGroup: 4, atomRank: 1)
!1834 = !DILocation(line: 907, column: 28, scope: !1835)
!1835 = distinct !DILexicalBlock(scope: !1836, file: !228, line: 907, column: 17)
!1836 = distinct !DILexicalBlock(scope: !1830, file: !228, line: 906, column: 30)
!1837 = !DILocation(line: 907, column: 28, scope: !1835, atomGroup: 5, atomRank: 2)
!1838 = !DILocation(line: 907, column: 17, scope: !1835, atomGroup: 5, atomRank: 1)
!1839 = !DILocation(line: 908, column: 16, scope: !1840)
!1840 = distinct !DILexicalBlock(scope: !1835, file: !228, line: 907, column: 37)
!1841 = !DILocation(line: 908, column: 21, scope: !1840)
!1842 = !DILocation(line: 908, column: 21, scope: !1840, atomGroup: 6, atomRank: 2)
!1843 = !DILocation(line: 908, column: 21, scope: !1840, atomGroup: 6, atomRank: 1)
!1844 = !DILocation(line: 909, column: 25, scope: !1840, atomGroup: 7, atomRank: 2)
!1845 = !DILocation(line: 910, column: 29, scope: !1840)
!1846 = !DILocation(line: 910, column: 13, scope: !1840)
!1847 = !DILocation(line: 911, column: 27, scope: !1840)
!1848 = !DILocation(line: 911, column: 13, scope: !1840)
!1849 = !DILocation(line: 912, column: 22, scope: !1840)
!1850 = !DILocation(line: 912, column: 22, scope: !1840, atomGroup: 8, atomRank: 2)
!1851 = !DILocation(line: 912, column: 22, scope: !1840, atomGroup: 8, atomRank: 1)
!1852 = !DILocation(line: 913, column: 13, scope: !1840)
!1853 = !DILocation(line: 914, column: 14, scope: !1854, atomGroup: 9, atomRank: 2)
!1854 = distinct !DILexicalBlock(scope: !1835, file: !228, line: 913, column: 20)
!1855 = !DILocation(line: 917, column: 14, scope: !1856, atomGroup: 10, atomRank: 2)
!1856 = distinct !DILexicalBlock(scope: !1830, file: !228, line: 916, column: 16)
!1857 = !DILocation(line: 0, scope: !1830)
!1858 = !DILocation(line: 919, column: 38, scope: !1826)
!1859 = !DILocation(line: 919, column: 45, scope: !1826)
!1860 = !DILocation(line: 919, column: 9, scope: !1826)
!1861 = !DILocation(line: 920, column: 33, scope: !1826)
!1862 = !DILocation(line: 920, column: 49, scope: !1826)
!1863 = !DILocation(line: 920, column: 46, scope: !1826)
!1864 = !DILocation(line: 920, column: 9, scope: !1826)
!1865 = !DILocation(line: 921, column: 16, scope: !1866)
!1866 = distinct !DILexicalBlock(scope: !1826, file: !228, line: 921, column: 13)
!1867 = !DILocation(line: 921, column: 22, scope: !1866)
!1868 = !DILocation(line: 921, column: 22, scope: !1866, atomGroup: 11, atomRank: 2)
!1869 = !DILocation(line: 921, column: 22, scope: !1866, atomGroup: 11, atomRank: 1)
!1870 = !DILocation(line: 922, column: 16, scope: !1871)
!1871 = distinct !DILexicalBlock(scope: !1866, file: !228, line: 921, column: 30)
!1872 = !DILocation(line: 922, column: 22, scope: !1871)
!1873 = !DILocation(line: 922, column: 22, scope: !1871, atomGroup: 12, atomRank: 2)
!1874 = !DILocation(line: 922, column: 22, scope: !1871, atomGroup: 12, atomRank: 1)
!1875 = !DILocation(line: 923, column: 32, scope: !1876)
!1876 = distinct !DILexicalBlock(scope: !1871, file: !228, line: 923, column: 17)
!1877 = !DILocation(line: 923, column: 26, scope: !1876, atomGroup: 13, atomRank: 2)
!1878 = !DILocation(line: 923, column: 26, scope: !1876, atomGroup: 13, atomRank: 1)
!1879 = !DILocation(line: 924, column: 26, scope: !1880, atomGroup: 14, atomRank: 2)
!1880 = distinct !DILexicalBlock(scope: !1876, file: !228, line: 923, column: 38)
!1881 = !DILocation(line: 924, column: 26, scope: !1880, atomGroup: 14, atomRank: 1)
!1882 = !DILocation(line: 925, column: 13, scope: !1880)
!1883 = !DILocation(line: 928, column: 18, scope: !1824)
!1884 = !DILocation(line: 928, column: 18, scope: !1824, atomGroup: 15, atomRank: 2)
!1885 = !DILocation(line: 928, column: 18, scope: !1824, atomGroup: 15, atomRank: 1)
!1886 = !DILocation(line: 929, column: 9, scope: !1887)
!1887 = distinct !DILexicalBlock(scope: !1824, file: !228, line: 928, column: 26)
!1888 = !DILocation(line: 930, column: 5, scope: !1887)
!1889 = !DILocation(line: 931, column: 1, scope: !1807, atomGroup: 16, atomRank: 1)
!1890 = !DISubprogram(name: "ScrWarp_Spawn", scope: !228, file: !228, line: 88, type: !1891, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1891 = !DISubroutineType(types: !1892)
!1892 = !{!34, !34, !277, !22, !22, !22, !22, !22}
!1893 = distinct !DISubprogram(name: "EftCharge_Reset", scope: !228, file: !228, line: 934, type: !153, scopeLine: 934, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1894, keyInstructions: true)
!1894 = !{!1895, !1896}
!1895 = !DILocalVariable(name: "task", arg: 1, scope: !1893, file: !228, line: 934, type: !155)
!1896 = !DILocalVariable(name: "w", scope: !1893, file: !228, line: 935, type: !1624)
!1897 = !DILocation(line: 0, scope: !1893)
!1898 = !DILocation(line: 935, column: 42, scope: !1893)
!1899 = !DILocation(line: 935, column: 42, scope: !1893, atomGroup: 1, atomRank: 2)
!1900 = !DILocation(line: 937, column: 14, scope: !1901)
!1901 = distinct !DILexicalBlock(scope: !1893, file: !228, line: 937, column: 9)
!1902 = !DILocation(line: 937, column: 20, scope: !1901)
!1903 = !DILocation(line: 937, column: 20, scope: !1901, atomGroup: 2, atomRank: 2)
!1904 = !DILocation(line: 937, column: 9, scope: !1901, atomGroup: 2, atomRank: 1)
!1905 = !DILocation(line: 938, column: 18, scope: !1906, atomGroup: 3, atomRank: 2)
!1906 = distinct !DILexicalBlock(scope: !1901, file: !228, line: 937, column: 29)
!1907 = !DILocation(line: 938, column: 18, scope: !1906, atomGroup: 3, atomRank: 1)
!1908 = !DILocation(line: 939, column: 28, scope: !1906)
!1909 = !DILocation(line: 939, column: 25, scope: !1906)
!1910 = !DILocation(line: 939, column: 37, scope: !1906)
!1911 = !DILocation(line: 939, column: 33, scope: !1906)
!1912 = !DILocation(line: 939, column: 9, scope: !1906)
!1913 = !DILocation(line: 940, column: 5, scope: !1906)
!1914 = !DILocation(line: 941, column: 5, scope: !1893)
!1915 = !DILocation(line: 942, column: 1, scope: !1893, atomGroup: 4, atomRank: 1)
!1916 = distinct !DISubprogram(name: "EftCharge_PostUpdate", scope: !228, file: !228, line: 945, type: !153, scopeLine: 945, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1917, keyInstructions: true)
!1917 = !{!1918, !1919}
!1918 = !DILocalVariable(name: "task", arg: 1, scope: !1916, file: !228, line: 945, type: !155)
!1919 = !DILocalVariable(name: "w", scope: !1916, file: !228, line: 946, type: !1624)
!1920 = !DILocation(line: 0, scope: !1916)
!1921 = !DILocation(line: 946, column: 42, scope: !1916)
!1922 = !DILocation(line: 946, column: 42, scope: !1916, atomGroup: 1, atomRank: 2)
!1923 = !DILocation(line: 948, column: 12, scope: !1924)
!1924 = distinct !DILexicalBlock(scope: !1916, file: !228, line: 948, column: 9)
!1925 = !DILocation(line: 948, column: 18, scope: !1924)
!1926 = !DILocation(line: 948, column: 18, scope: !1924, atomGroup: 2, atomRank: 2)
!1927 = !DILocation(line: 948, column: 18, scope: !1924, atomGroup: 2, atomRank: 1)
!1928 = !DILocation(line: 949, column: 37, scope: !1929)
!1929 = distinct !DILexicalBlock(scope: !1930, file: !228, line: 949, column: 13)
!1930 = distinct !DILexicalBlock(scope: !1924, file: !228, line: 948, column: 26)
!1931 = !DILocation(line: 949, column: 34, scope: !1929)
!1932 = !DILocation(line: 949, column: 46, scope: !1929)
!1933 = !DILocation(line: 949, column: 42, scope: !1929)
!1934 = !DILocation(line: 949, column: 14, scope: !1929)
!1935 = !DILocation(line: 949, column: 14, scope: !1929, atomGroup: 3, atomRank: 2)
!1936 = !DILocation(line: 0, scope: !1929)
!1937 = !DILocation(line: 949, column: 13, scope: !1929, atomGroup: 3, atomRank: 1)
!1938 = !DILocation(line: 954, column: 12, scope: !1930)
!1939 = !DILocation(line: 954, column: 17, scope: !1930, atomGroup: 6, atomRank: 1)
!1940 = !DILocation(line: 955, column: 5, scope: !1930)
!1941 = !DILocation(line: 956, column: 14, scope: !1916)
!1942 = !DILocation(line: 956, column: 14, scope: !1916, atomGroup: 7, atomRank: 2)
!1943 = !DILocation(line: 956, column: 14, scope: !1916, atomGroup: 7, atomRank: 1)
!1944 = !DILocation(line: 957, column: 1, scope: !1916, atomGroup: 8, atomRank: 1)
!1945 = distinct !DISubprogram(name: "EftCharge_Draw", scope: !228, file: !228, line: 960, type: !700, scopeLine: 960, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1946 = !DILocation(line: 961, column: 1, scope: !1945, atomGroup: 1, atomRank: 1)
!1947 = distinct !DISubprogram(name: "EftChargeMgr_Init", scope: !228, file: !228, line: 964, type: !1700, scopeLine: 964, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1948, keyInstructions: true)
!1948 = !{!1949, !1950, !1951, !1952, !1953, !1954, !1955, !1957}
!1949 = !DILocalVariable(name: "task", arg: 1, scope: !1947, file: !228, line: 964, type: !155)
!1950 = !DILocalVariable(name: "arg", arg: 2, scope: !1947, file: !228, line: 964, type: !1586)
!1951 = !DILocalVariable(name: "mgr", scope: !1947, file: !228, line: 965, type: !1706)
!1952 = !DILocalVariable(name: "set", scope: !1947, file: !228, line: 966, type: !1711)
!1953 = !DILocalVariable(name: "pack", scope: !1947, file: !228, line: 967, type: !173)
!1954 = !DILocalVariable(name: "list", scope: !1947, file: !228, line: 968, type: !94)
!1955 = !DILocalVariable(name: "__r2l9", scope: !1956, file: !228, line: 970, type: !658)
!1956 = distinct !DILexicalBlock(scope: !1947, file: !228, line: 970, column: 17)
!1957 = !DILocalVariable(name: "__r2l10", scope: !1956, file: !228, line: 970, type: !34)
!1958 = !DILocation(line: 0, scope: !1947)
!1959 = !DILocation(line: 965, column: 42, scope: !1947)
!1960 = !DILocation(line: 965, column: 42, scope: !1947, atomGroup: 1, atomRank: 2)
!1961 = !DILocation(line: 0, scope: !1956)
!1962 = !DILocation(line: 970, column: 86, scope: !1956, atomGroup: 4, atomRank: 2)
!1963 = !DILocation(line: 970, column: 109, scope: !1956, atomGroup: 2, atomRank: 2)
!1964 = !DILocation(line: 970, column: 16, scope: !1947, atomGroup: 2, atomRank: 2)
!1965 = !DILocation(line: 970, column: 14, scope: !1947, atomGroup: 2, atomRank: 1)
!1966 = !DILocation(line: 971, column: 5, scope: !1947)
!1967 = !DILocation(line: 972, column: 16, scope: !1947, atomGroup: 5, atomRank: 2)
!1968 = !DILocation(line: 973, column: 38, scope: !1947)
!1969 = !DILocation(line: 973, column: 12, scope: !1947, atomGroup: 6, atomRank: 3)
!1970 = !DILocation(line: 973, column: 12, scope: !1947, atomGroup: 6, atomRank: 2)
!1971 = !DILocation(line: 974, column: 10, scope: !1947)
!1972 = !DILocation(line: 974, column: 15, scope: !1947, atomGroup: 7, atomRank: 1)
!1973 = !DILocation(line: 975, column: 14, scope: !1974, atomGroup: 8, atomRank: 2)
!1974 = distinct !DILexicalBlock(scope: !1947, file: !228, line: 975, column: 9)
!1975 = !DILocation(line: 975, column: 14, scope: !1974, atomGroup: 8, atomRank: 1)
!1976 = !DILocation(line: 976, column: 28, scope: !1977)
!1977 = distinct !DILexicalBlock(scope: !1974, file: !228, line: 975, column: 20)
!1978 = !DILocation(line: 976, column: 9, scope: !1977)
!1979 = !DILocation(line: 977, column: 5, scope: !1977)
!1980 = !DILocation(line: 978, column: 12, scope: !1947, atomGroup: 9, atomRank: 3)
!1981 = !DILocation(line: 979, column: 21, scope: !1947)
!1982 = !DILocation(line: 979, column: 29, scope: !1947)
!1983 = !DILocation(line: 979, column: 5, scope: !1947)
!1984 = !DILocation(line: 980, column: 1, scope: !1947, atomGroup: 10, atomRank: 1)
!1985 = !DISubprogram(name: "BtlScene_GetCharPackEntry", scope: !228, file: !228, line: 72, type: !1986, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1986 = !DISubroutineType(types: !1987)
!1987 = !{!1586, !34, !34}
!1988 = !DISubprogram(name: "EftChar_SetList", scope: !228, file: !228, line: 121, type: !1989, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1989 = !DISubroutineType(types: !1990)
!1990 = !{null, !34, !34, !321}
!1991 = distinct !DISubprogram(name: "EftChargeMgr_Term", scope: !228, file: !228, line: 983, type: !153, scopeLine: 983, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1992, keyInstructions: true)
!1992 = !{!1993, !1994, !1995, !1999}
!1993 = !DILocalVariable(name: "task", arg: 1, scope: !1991, file: !228, line: 983, type: !155)
!1994 = !DILocalVariable(name: "mgr", scope: !1991, file: !228, line: 984, type: !1706)
!1995 = !DILocalVariable(name: "__r2l11", scope: !1996, file: !228, line: 990, type: !1711)
!1996 = distinct !DILexicalBlock(scope: !1997, file: !228, line: 990, column: 10)
!1997 = distinct !DILexicalBlock(scope: !1998, file: !228, line: 989, column: 24)
!1998 = distinct !DILexicalBlock(scope: !1991, file: !228, line: 989, column: 9)
!1999 = !DILocalVariable(name: "__r2l12", scope: !1996, file: !228, line: 990, type: !34)
!2000 = !DILocation(line: 0, scope: !1991)
!2001 = !DILocation(line: 984, column: 42, scope: !1991)
!2002 = !DILocation(line: 984, column: 42, scope: !1991, atomGroup: 1, atomRank: 2)
!2003 = !DILocation(line: 986, column: 14, scope: !2004)
!2004 = distinct !DILexicalBlock(scope: !1991, file: !228, line: 986, column: 9)
!2005 = !DILocation(line: 986, column: 19, scope: !2004)
!2006 = !DILocation(line: 986, column: 24, scope: !2004, atomGroup: 2, atomRank: 2)
!2007 = !DILocation(line: 986, column: 24, scope: !2004, atomGroup: 2, atomRank: 1)
!2008 = !DILocation(line: 987, column: 25, scope: !2009)
!2009 = distinct !DILexicalBlock(scope: !2004, file: !228, line: 986, column: 30)
!2010 = !DILocation(line: 987, column: 9, scope: !2009)
!2011 = !DILocation(line: 989, column: 14, scope: !1998)
!2012 = !DILocation(line: 988, column: 5, scope: !2009)
!2013 = !DILocation(line: 989, column: 18, scope: !1998, atomGroup: 3, atomRank: 2)
!2014 = !DILocation(line: 989, column: 18, scope: !1998, atomGroup: 3, atomRank: 1)
!2015 = !DILocation(line: 0, scope: !1996)
!2016 = !DILocation(line: 990, column: 69, scope: !1996, atomGroup: 5, atomRank: 2)
!2017 = !DILocation(line: 990, column: 114, scope: !1996)
!2018 = !DILocation(line: 990, column: 92, scope: !1996)
!2019 = !DILocation(line: 991, column: 5, scope: !1997)
!2020 = !DILocation(line: 992, column: 1, scope: !1991, atomGroup: 6, atomRank: 1)
!2021 = distinct !DISubprogram(name: "EftChargeMgr_Update", scope: !228, file: !228, line: 995, type: !153, scopeLine: 995, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2022, keyInstructions: true)
!2022 = !{!2023, !2024}
!2023 = !DILocalVariable(name: "task", arg: 1, scope: !2021, file: !228, line: 995, type: !155)
!2024 = !DILocalVariable(name: "mgr", scope: !2021, file: !228, line: 996, type: !1706)
!2025 = !DILocation(line: 0, scope: !2021)
!2026 = !DILocation(line: 996, column: 42, scope: !2021)
!2027 = !DILocation(line: 996, column: 42, scope: !2021, atomGroup: 1, atomRank: 2)
!2028 = !DILocation(line: 998, column: 14, scope: !2029)
!2029 = distinct !DILexicalBlock(scope: !2021, file: !228, line: 998, column: 9)
!2030 = !DILocation(line: 998, column: 19, scope: !2029)
!2031 = !DILocation(line: 998, column: 24, scope: !2029, atomGroup: 2, atomRank: 2)
!2032 = !DILocation(line: 998, column: 24, scope: !2029, atomGroup: 2, atomRank: 1)
!2033 = !DILocation(line: 999, column: 28, scope: !2034)
!2034 = distinct !DILexicalBlock(scope: !2029, file: !228, line: 998, column: 30)
!2035 = !DILocation(line: 999, column: 9, scope: !2034)
!2036 = !DILocation(line: 1000, column: 5, scope: !2034)
!2037 = !DILocation(line: 1001, column: 1, scope: !2021, atomGroup: 3, atomRank: 1)
!2038 = distinct !DISubprogram(name: "EftCharge_Start", scope: !228, file: !228, line: 1004, type: !2039, scopeLine: 1004, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2041, keyInstructions: true)
!2039 = !DISubroutineType(types: !2040)
!2040 = !{!34, !1586}
!2041 = !{!2042, !2043, !2044, !2045}
!2042 = !DILocalVariable(name: "arg", arg: 1, scope: !2038, file: !228, line: 1004, type: !1586)
!2043 = !DILocalVariable(name: "objId", scope: !2038, file: !228, line: 1005, type: !34)
!2044 = !DILocalVariable(name: "list", scope: !2038, file: !228, line: 1006, type: !94)
!2045 = !DILocalVariable(name: "task", scope: !2038, file: !228, line: 1007, type: !70)
!2046 = distinct !DIAssignID()
!2047 = !DILocation(line: 0, scope: !2038)
!2048 = !DILocation(line: 1005, column: 5, scope: !2038)
!2049 = !DILocation(line: 1005, column: 17, scope: !2038, atomGroup: 1, atomRank: 2)
!2050 = !DILocation(line: 1005, column: 9, scope: !2038, atomGroup: 1, atomRank: 1)
!2051 = distinct !DIAssignID()
!2052 = !DILocation(line: 1009, column: 9, scope: !2053)
!2053 = distinct !DILexicalBlock(scope: !2038, file: !228, line: 1009, column: 9)
!2054 = !DILocation(line: 1009, column: 33, scope: !2053, atomGroup: 2, atomRank: 2)
!2055 = !DILocation(line: 1009, column: 33, scope: !2053, atomGroup: 2, atomRank: 1)
!2056 = !DILocation(line: 1012, column: 12, scope: !2038, atomGroup: 4, atomRank: 3)
!2057 = !DILocation(line: 1012, column: 12, scope: !2038, atomGroup: 4, atomRank: 2)
!2058 = !DILocation(line: 1013, column: 14, scope: !2059, atomGroup: 5, atomRank: 2)
!2059 = distinct !DILexicalBlock(scope: !2038, file: !228, line: 1013, column: 9)
!2060 = !DILocation(line: 1013, column: 14, scope: !2059, atomGroup: 5, atomRank: 1)
!2061 = !DILocation(line: 1016, column: 12, scope: !2038, atomGroup: 7, atomRank: 3)
!2062 = !DILocation(line: 1016, column: 12, scope: !2038, atomGroup: 7, atomRank: 2)
!2063 = !DILocation(line: 1017, column: 14, scope: !2064, atomGroup: 8, atomRank: 2)
!2064 = distinct !DILexicalBlock(scope: !2038, file: !228, line: 1017, column: 9)
!2065 = !DILocation(line: 1017, column: 14, scope: !2064, atomGroup: 8, atomRank: 1)
!2066 = !DILocation(line: 1020, column: 22, scope: !2038)
!2067 = !DILocation(line: 1020, column: 5, scope: !2038)
!2068 = !DILocation(line: 1021, column: 5, scope: !2038, atomGroup: 10, atomRank: 1)
!2069 = !DILocation(line: 1022, column: 1, scope: !2038)
!2070 = !DILocation(line: 1022, column: 1, scope: !2038, atomGroup: 11, atomRank: 1)
!2071 = !DISubprogram(name: "EftCharSlot_Get0", scope: !228, file: !228, line: 132, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2072 = !DISubprogram(name: "EftChar_GetList", scope: !228, file: !228, line: 122, type: !694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2073 = !DISubprogram(name: "EftCharSlot_Set0", scope: !228, file: !228, line: 130, type: !2074, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2074 = !DISubroutineType(types: !2075)
!2075 = !{null, !34, !155}
!2076 = distinct !DISubprogram(name: "EftCharge_Burst", scope: !228, file: !228, line: 1025, type: !238, scopeLine: 1025, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2077, keyInstructions: true)
!2077 = !{!2078, !2079, !2080}
!2078 = !DILocalVariable(name: "objId", arg: 1, scope: !2076, file: !228, line: 1025, type: !34)
!2079 = !DILocalVariable(name: "task", scope: !2076, file: !228, line: 1026, type: !70)
!2080 = !DILocalVariable(name: "w", scope: !2076, file: !228, line: 1027, type: !1624)
!2081 = !DILocation(line: 0, scope: !2076)
!2082 = !DILocation(line: 1026, column: 38, scope: !2076, atomGroup: 1, atomRank: 3)
!2083 = !DILocation(line: 1026, column: 38, scope: !2076, atomGroup: 1, atomRank: 2)
!2084 = !DILocation(line: 1029, column: 14, scope: !2085, atomGroup: 2, atomRank: 2)
!2085 = distinct !DILexicalBlock(scope: !2076, file: !228, line: 1029, column: 9)
!2086 = !DILocation(line: 1029, column: 14, scope: !2085, atomGroup: 2, atomRank: 1)
!2087 = !DILocation(line: 1032, column: 15, scope: !2076)
!2088 = !DILocation(line: 1032, column: 15, scope: !2076, atomGroup: 4, atomRank: 2)
!2089 = !DILocation(line: 1033, column: 14, scope: !2090)
!2090 = distinct !DILexicalBlock(scope: !2076, file: !228, line: 1033, column: 9)
!2091 = !DILocation(line: 1033, column: 20, scope: !2090)
!2092 = !DILocation(line: 1033, column: 20, scope: !2090, atomGroup: 5, atomRank: 2)
!2093 = !DILocation(line: 1033, column: 9, scope: !2090, atomGroup: 5, atomRank: 1)
!2094 = !DILocation(line: 1036, column: 14, scope: !2076, atomGroup: 7, atomRank: 2)
!2095 = !DILocation(line: 1036, column: 14, scope: !2076, atomGroup: 7, atomRank: 1)
!2096 = !DILocation(line: 1037, column: 5, scope: !2076, atomGroup: 8, atomRank: 1)
!2097 = !DILocation(line: 1038, column: 1, scope: !2076, atomGroup: 9, atomRank: 1)
!2098 = distinct !DISubprogram(name: "EftCharge_Stop", scope: !228, file: !228, line: 1041, type: !238, scopeLine: 1041, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2099, keyInstructions: true)
!2099 = !{!2100, !2101, !2102}
!2100 = !DILocalVariable(name: "objId", arg: 1, scope: !2098, file: !228, line: 1041, type: !34)
!2101 = !DILocalVariable(name: "task", scope: !2098, file: !228, line: 1042, type: !70)
!2102 = !DILocalVariable(name: "w", scope: !2098, file: !228, line: 1043, type: !1624)
!2103 = !DILocation(line: 0, scope: !2098)
!2104 = !DILocation(line: 1042, column: 38, scope: !2098, atomGroup: 1, atomRank: 3)
!2105 = !DILocation(line: 1042, column: 38, scope: !2098, atomGroup: 1, atomRank: 2)
!2106 = !DILocation(line: 1045, column: 14, scope: !2107, atomGroup: 2, atomRank: 2)
!2107 = distinct !DILexicalBlock(scope: !2098, file: !228, line: 1045, column: 9)
!2108 = !DILocation(line: 1045, column: 14, scope: !2107, atomGroup: 2, atomRank: 1)
!2109 = !DILocation(line: 1048, column: 15, scope: !2098)
!2110 = !DILocation(line: 1048, column: 15, scope: !2098, atomGroup: 4, atomRank: 2)
!2111 = !DILocation(line: 1049, column: 14, scope: !2112)
!2112 = distinct !DILexicalBlock(scope: !2098, file: !228, line: 1049, column: 9)
!2113 = !DILocation(line: 1049, column: 20, scope: !2112)
!2114 = !DILocation(line: 1049, column: 20, scope: !2112, atomGroup: 5, atomRank: 2)
!2115 = !DILocation(line: 1049, column: 9, scope: !2112, atomGroup: 5, atomRank: 1)
!2116 = !DILocation(line: 1052, column: 14, scope: !2098, atomGroup: 7, atomRank: 2)
!2117 = !DILocation(line: 1052, column: 14, scope: !2098, atomGroup: 7, atomRank: 1)
!2118 = !DILocation(line: 1053, column: 5, scope: !2098, atomGroup: 8, atomRank: 1)
!2119 = !DILocation(line: 1054, column: 1, scope: !2098, atomGroup: 9, atomRank: 1)
!2120 = distinct !DISubprogram(name: "EftCharge_IsActive", scope: !228, file: !228, line: 1057, type: !238, scopeLine: 1057, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2121, keyInstructions: true)
!2121 = !{!2122, !2123, !2124}
!2122 = !DILocalVariable(name: "objId", arg: 1, scope: !2120, file: !228, line: 1057, type: !34)
!2123 = !DILocalVariable(name: "task", scope: !2120, file: !228, line: 1058, type: !70)
!2124 = !DILocalVariable(name: "w", scope: !2120, file: !228, line: 1059, type: !1624)
!2125 = !DILocation(line: 0, scope: !2120)
!2126 = !DILocation(line: 1058, column: 38, scope: !2120, atomGroup: 1, atomRank: 3)
!2127 = !DILocation(line: 1058, column: 38, scope: !2120, atomGroup: 1, atomRank: 2)
!2128 = !DILocation(line: 1061, column: 14, scope: !2129, atomGroup: 2, atomRank: 2)
!2129 = distinct !DILexicalBlock(scope: !2120, file: !228, line: 1061, column: 9)
!2130 = !DILocation(line: 1061, column: 14, scope: !2129, atomGroup: 2, atomRank: 1)
!2131 = !DILocation(line: 1064, column: 15, scope: !2120)
!2132 = !DILocation(line: 1064, column: 15, scope: !2120, atomGroup: 4, atomRank: 2)
!2133 = !DILocation(line: 1065, column: 12, scope: !2134)
!2134 = distinct !DILexicalBlock(scope: !2120, file: !228, line: 1065, column: 9)
!2135 = !DILocation(line: 1065, column: 18, scope: !2134)
!2136 = !DILocation(line: 1069, column: 1, scope: !2120, atomGroup: 8, atomRank: 1)
!2137 = distinct !DISubprogram(name: "EftKiBlast_AddHitRecord", scope: !228, file: !228, line: 1077, type: !153, scopeLine: 1077, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2138, keyInstructions: true)
!2138 = !{!2139, !2140, !2160, !2161, !2162, !2163}
!2139 = !DILocalVariable(name: "task", arg: 1, scope: !2137, file: !228, line: 1077, type: !155)
!2140 = !DILocalVariable(name: "w", scope: !2137, file: !228, line: 1078, type: !2141)
!2141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2142, size: 32)
!2142 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftKiBlast", file: !11, line: 337, baseType: !2143)
!2143 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftKiBlast", file: !11, line: 321, size: 12032, elements: !2144)
!2144 = !{!2145, !2146, !2147, !2148, !2149, !2150, !2151, !2152, !2153, !2154, !2155, !2156, !2157, !2158, !2159}
!2145 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !2143, file: !11, line: 322, baseType: !56, size: 512)
!2146 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !2143, file: !11, line: 323, baseType: !179, size: 640, offset: 512)
!2147 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !2143, file: !11, line: 324, baseType: !904, size: 32, offset: 1152)
!2148 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !2143, file: !11, line: 325, baseType: !937, size: 5728, offset: 1184)
!2149 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !2143, file: !11, line: 326, baseType: !953, size: 4736, offset: 6912)
!2150 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2143, file: !11, line: 327, baseType: !34, size: 32, offset: 11648)
!2151 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !2143, file: !11, line: 328, baseType: !34, size: 32, offset: 11680)
!2152 = !DIDerivedType(tag: DW_TAG_member, name: "unk5B8", scope: !2143, file: !11, line: 329, baseType: !34, size: 32, offset: 11712)
!2153 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !2143, file: !11, line: 330, baseType: !22, size: 32, offset: 11744)
!2154 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C0", scope: !2143, file: !11, line: 331, baseType: !22, size: 32, offset: 11776)
!2155 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !2143, file: !11, line: 332, baseType: !253, size: 32, offset: 11808)
!2156 = !DIDerivedType(tag: DW_TAG_member, name: "endTimer", scope: !2143, file: !11, line: 333, baseType: !22, size: 32, offset: 11840)
!2157 = !DIDerivedType(tag: DW_TAG_member, name: "endFrames", scope: !2143, file: !11, line: 334, baseType: !22, size: 32, offset: 11872)
!2158 = !DIDerivedType(tag: DW_TAG_member, name: "endCount", scope: !2143, file: !11, line: 335, baseType: !34, size: 32, offset: 11904)
!2159 = !DIDerivedType(tag: DW_TAG_member, name: "unk5D4", scope: !2143, file: !11, line: 336, baseType: !45, size: 96, offset: 11936)
!2160 = !DILocalVariable(name: "rec", scope: !2137, file: !228, line: 1079, type: !763)
!2161 = !DILocalVariable(name: "a", scope: !2137, file: !228, line: 1080, type: !139)
!2162 = !DILocalVariable(name: "b", scope: !2137, file: !228, line: 1081, type: !139)
!2163 = !DILocalVariable(name: "radius", scope: !2137, file: !228, line: 1082, type: !22)
!2164 = !DILocation(line: 0, scope: !2137)
!2165 = !DILocation(line: 1078, column: 43, scope: !2137)
!2166 = !DILocation(line: 1078, column: 43, scope: !2137, atomGroup: 1, atomRank: 2)
!2167 = !DILocation(line: 1079, column: 36, scope: !2137, atomGroup: 2, atomRank: 3)
!2168 = !DILocation(line: 1079, column: 36, scope: !2137, atomGroup: 2, atomRank: 2)
!2169 = !DILocation(line: 1084, column: 17, scope: !2137, atomGroup: 3, atomRank: 2)
!2170 = !DILocation(line: 1084, column: 10, scope: !2137)
!2171 = !DILocation(line: 1084, column: 15, scope: !2137, atomGroup: 3, atomRank: 1)
!2172 = !DILocation(line: 1085, column: 10, scope: !2137)
!2173 = !DILocation(line: 1085, column: 20, scope: !2137, atomGroup: 4, atomRank: 1)
!2174 = !DILocation(line: 1086, column: 10, scope: !2137)
!2175 = !DILocation(line: 1086, column: 16, scope: !2137, atomGroup: 5, atomRank: 1)
!2176 = !DILocation(line: 1087, column: 22, scope: !2137)
!2177 = !DILocation(line: 1087, column: 28, scope: !2137)
!2178 = !DILocation(line: 1087, column: 18, scope: !2137, atomGroup: 6, atomRank: 2)
!2179 = !DILocation(line: 1087, column: 10, scope: !2137)
!2180 = !DILocation(line: 1087, column: 16, scope: !2137, atomGroup: 6, atomRank: 1)
!2181 = !DILocation(line: 1088, column: 20, scope: !2137, atomGroup: 7, atomRank: 2)
!2182 = !DILocation(line: 1088, column: 10, scope: !2137)
!2183 = !DILocation(line: 1088, column: 14, scope: !2137, atomGroup: 7, atomRank: 1)
!2184 = !DILocation(line: 1089, column: 17, scope: !2137)
!2185 = !DILocation(line: 1089, column: 52, scope: !2137)
!2186 = !DILocation(line: 1089, column: 48, scope: !2137)
!2187 = !DILocation(line: 1089, column: 26, scope: !2137)
!2188 = !DILocation(line: 1089, column: 24, scope: !2137, atomGroup: 8, atomRank: 2)
!2189 = !DILocation(line: 1090, column: 9, scope: !2137, atomGroup: 9, atomRank: 3)
!2190 = !DILocation(line: 1091, column: 9, scope: !2137, atomGroup: 10, atomRank: 3)
!2191 = !DILocation(line: 1092, column: 31, scope: !2137)
!2192 = !DILocation(line: 1092, column: 22, scope: !2137)
!2193 = !DILocation(line: 1092, column: 5, scope: !2137)
!2194 = !DILocation(line: 1093, column: 31, scope: !2137)
!2195 = !DILocation(line: 1093, column: 22, scope: !2137)
!2196 = !DILocation(line: 1093, column: 5, scope: !2137)
!2197 = !DILocation(line: 1094, column: 5, scope: !2137)
!2198 = !DILocation(line: 1095, column: 5, scope: !2137)
!2199 = !DILocation(line: 1096, column: 1, scope: !2137, atomGroup: 11, atomRank: 1)
!2200 = !DISubprogram(name: "EftHit_GetNew", scope: !228, file: !228, line: 96, type: !2201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2201 = !DISubroutineType(types: !2202)
!2202 = !{!278}
!2203 = !DISubprogram(name: "EftEmit_GetTrailWidth", scope: !228, file: !228, line: 117, type: !2204, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2204 = !DISubroutineType(types: !2205)
!2205 = !{!22, !1298}
!2206 = !DISubprogram(name: "EftHitArena_AllocSphere", scope: !228, file: !228, line: 98, type: !2207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2207 = !DISubroutineType(types: !2208)
!2208 = !{!2209}
!2209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64)
!2210 = !DISubprogram(name: "ColSphere_Set", scope: !228, file: !228, line: 100, type: !2211, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2211 = !DISubroutineType(types: !2212)
!2212 = !{null, !2209, !277, !22}
!2213 = !DISubprogram(name: "EftHit_SetShapeSpheres", scope: !228, file: !228, line: 99, type: !2214, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2214 = !DISubroutineType(types: !2215)
!2215 = !{null, !278, !2209, !2209}
!2216 = !DISubprogram(name: "EftHit_Add", scope: !228, file: !228, line: 97, type: !2217, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2217 = !DISubroutineType(types: !2218)
!2218 = !{null, !278}
!2219 = distinct !DISubprogram(name: "EftKiBlast_Turn", scope: !228, file: !228, line: 1102, type: !2220, scopeLine: 1102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2223, keyInstructions: true)
!2220 = !DISubroutineType(types: !2221)
!2221 = !{null, !155, !2222}
!2222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2142, size: 64)
!2223 = !{!2224, !2225, !2226, !2227, !2230}
!2224 = !DILocalVariable(name: "task", arg: 1, scope: !2219, file: !228, line: 1102, type: !155)
!2225 = !DILocalVariable(name: "w", arg: 2, scope: !2219, file: !228, line: 1102, type: !2222)
!2226 = !DILocalVariable(name: "dir", scope: !2219, file: !228, line: 1103, type: !15)
!2227 = !DILocalVariable(name: "id", scope: !2219, file: !228, line: 1104, type: !2228)
!2228 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !2229)
!2229 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!2230 = !DILocalVariable(name: "life", scope: !2219, file: !228, line: 1105, type: !34)
!2231 = distinct !DIAssignID()
!2232 = !DILocation(line: 0, scope: !2219)
!2233 = !DILocation(line: 1103, column: 5, scope: !2219)
!2234 = !DILocation(line: 1107, column: 24, scope: !2219)
!2235 = !DILocation(line: 1107, column: 36, scope: !2219)
!2236 = !DILocation(line: 1107, column: 50, scope: !2219)
!2237 = !DILocation(line: 1107, column: 5, scope: !2219)
!2238 = !DILocation(line: 1108, column: 15, scope: !2239)
!2239 = distinct !DILexicalBlock(scope: !2219, file: !228, line: 1108, column: 9)
!2240 = !DILocation(line: 1108, column: 19, scope: !2239)
!2241 = !DILocation(line: 1108, column: 19, scope: !2239, atomGroup: 1, atomRank: 2)
!2242 = !DILocation(line: 1108, column: 19, scope: !2239, atomGroup: 1, atomRank: 1)
!2243 = !DILocation(line: 1109, column: 47, scope: !2244)
!2244 = distinct !DILexicalBlock(scope: !2239, file: !228, line: 1108, column: 27)
!2245 = !DILocation(line: 1109, column: 53, scope: !2244)
!2246 = !DILocation(line: 1109, column: 34, scope: !2244)
!2247 = !DILocation(line: 1109, column: 9, scope: !2244)
!2248 = !DILocation(line: 1110, column: 28, scope: !2244)
!2249 = !DILocation(line: 1110, column: 9, scope: !2244)
!2250 = !DILocation(line: 1111, column: 22, scope: !2244)
!2251 = !DILocation(line: 1111, column: 22, scope: !2244, atomGroup: 2, atomRank: 3)
!2252 = !DILocation(line: 1111, column: 22, scope: !2244, atomGroup: 2, atomRank: 1)
!2253 = !DILocation(line: 1112, column: 24, scope: !2244)
!2254 = !DILocation(line: 1112, column: 30, scope: !2244)
!2255 = !DILocation(line: 1112, column: 41, scope: !2244, atomGroup: 3, atomRank: 2)
!2256 = !DILocation(line: 1112, column: 18, scope: !2244, atomGroup: 3, atomRank: 1)
!2257 = !DILocation(line: 1113, column: 5, scope: !2244)
!2258 = !DILocation(line: 1113, column: 26, scope: !2259)
!2259 = distinct !DILexicalBlock(scope: !2239, file: !228, line: 1113, column: 16)
!2260 = !DILocation(line: 1113, column: 26, scope: !2259, atomGroup: 4, atomRank: 2)
!2261 = !DILocation(line: 1113, column: 26, scope: !2259, atomGroup: 4, atomRank: 1)
!2262 = !DILocation(line: 1114, column: 47, scope: !2263)
!2263 = distinct !DILexicalBlock(scope: !2259, file: !228, line: 1113, column: 34)
!2264 = !DILocation(line: 1114, column: 53, scope: !2263)
!2265 = !DILocation(line: 1114, column: 34, scope: !2263)
!2266 = !DILocation(line: 1114, column: 9, scope: !2263)
!2267 = !DILocation(line: 1115, column: 28, scope: !2263)
!2268 = !DILocation(line: 1115, column: 9, scope: !2263)
!2269 = !DILocation(line: 1116, column: 22, scope: !2263)
!2270 = !DILocation(line: 1116, column: 22, scope: !2263, atomGroup: 5, atomRank: 3)
!2271 = !DILocation(line: 1116, column: 22, scope: !2263, atomGroup: 5, atomRank: 1)
!2272 = !DILocation(line: 1117, column: 26, scope: !2263)
!2273 = !DILocation(line: 1117, column: 26, scope: !2263, atomGroup: 6, atomRank: 3)
!2274 = !DILocation(line: 1117, column: 19, scope: !2263, atomGroup: 6, atomRank: 2)
!2275 = !DILocation(line: 1117, column: 12, scope: !2263)
!2276 = !DILocation(line: 1117, column: 17, scope: !2263, atomGroup: 6, atomRank: 1)
!2277 = !DILocation(line: 1118, column: 5, scope: !2263)
!2278 = !DILocation(line: 1119, column: 1, scope: !2219)
!2279 = !DILocation(line: 1119, column: 1, scope: !2219, atomGroup: 7, atomRank: 1)
!2280 = !DISubprogram(name: "BtlCharApi_GetDeflectDir", scope: !228, file: !228, line: 84, type: !2281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2281 = !DISubroutineType(types: !2282)
!2282 = !{null, !34, !277}
!2283 = distinct !DISubprogram(name: "EftKiBlast_SpawnParts", scope: !228, file: !228, line: 1122, type: !2284, scopeLine: 1122, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2286, keyInstructions: true)
!2284 = !DISubroutineType(types: !2285)
!2285 = !{null, !34, !155, !1230, !34}
!2286 = !{!2287, !2288, !2289, !2290, !2291, !2292, !2293, !2294, !2299}
!2287 = !DILocalVariable(name: "objId", arg: 1, scope: !2283, file: !228, line: 1122, type: !34)
!2288 = !DILocalVariable(name: "task", arg: 2, scope: !2283, file: !228, line: 1122, type: !155)
!2289 = !DILocalVariable(name: "set", arg: 3, scope: !2283, file: !228, line: 1122, type: !1230)
!2290 = !DILocalVariable(name: "reset", arg: 4, scope: !2283, file: !228, line: 1122, type: !34)
!2291 = !DILocalVariable(name: "w", scope: !2283, file: !228, line: 1123, type: !2141)
!2292 = !DILocalVariable(name: "part", scope: !2283, file: !228, line: 1124, type: !34)
!2293 = !DILocalVariable(name: "sub", scope: !2283, file: !228, line: 1125, type: !34)
!2294 = !DILocalVariable(name: "def", scope: !2295, file: !228, line: 1129, type: !918)
!2295 = distinct !DILexicalBlock(scope: !2296, file: !228, line: 1128, column: 39)
!2296 = distinct !DILexicalBlock(scope: !2297, file: !228, line: 1128, column: 13)
!2297 = distinct !DILexicalBlock(scope: !2298, file: !228, line: 1127, column: 41)
!2298 = distinct !DILexicalBlock(scope: !2283, file: !228, line: 1127, column: 5)
!2299 = !DILocalVariable(name: "f", scope: !2300, file: !228, line: 1132, type: !34)
!2300 = distinct !DILexicalBlock(scope: !2301, file: !228, line: 1131, column: 52)
!2301 = distinct !DILexicalBlock(scope: !2295, file: !228, line: 1131, column: 13)
!2302 = !DILocation(line: 0, scope: !2283)
!2303 = !DILocation(line: 1123, column: 43, scope: !2283)
!2304 = !DILocation(line: 1123, column: 43, scope: !2283, atomGroup: 1, atomRank: 2)
!2305 = !DILocation(line: 1127, column: 5, scope: !2283, atomGroup: 89, atomRank: 1)
!2306 = !DILocation(line: 1128, column: 19, scope: !2296)
!2307 = !DILocation(line: 1128, column: 13, scope: !2296)
!2308 = !DILocation(line: 1128, column: 29, scope: !2296)
!2309 = !DILocation(line: 1128, column: 24, scope: !2296)
!2310 = !DILocation(line: 1128, column: 24, scope: !2296, atomGroup: 5, atomRank: 2)
!2311 = !DILocation(line: 1128, column: 24, scope: !2296, atomGroup: 5, atomRank: 1)
!2312 = !DILocation(line: 1129, column: 48, scope: !2295)
!2313 = !DILocation(line: 1129, column: 64, scope: !2295, atomGroup: 6, atomRank: 2)
!2314 = !DILocation(line: 0, scope: !2295)
!2315 = !DILocation(line: 1131, column: 38, scope: !2301)
!2316 = !DILocation(line: 1131, column: 31, scope: !2301, atomGroup: 86, atomRank: 1)
!2317 = !DILocation(line: 1131, column: 13, scope: !2295, atomGroup: 87, atomRank: 1)
!2318 = !DILocation(line: 1134, column: 27, scope: !2319, atomGroup: 10, atomRank: 1)
!2319 = distinct !DILexicalBlock(scope: !2300, file: !228, line: 1134, column: 21)
!2320 = !DILocation(line: 1135, column: 87, scope: !2321)
!2321 = distinct !DILexicalBlock(scope: !2319, file: !228, line: 1134, column: 33)
!2322 = !DILocation(line: 1135, column: 93, scope: !2321)
!2323 = !DILocation(line: 1136, column: 53, scope: !2321)
!2324 = !DILocation(line: 1135, column: 25, scope: !2321, atomGroup: 11, atomRank: 2)
!2325 = !DILocation(line: 0, scope: !2300)
!2326 = !DILocation(line: 1137, column: 17, scope: !2321)
!2327 = !DILocation(line: 1138, column: 25, scope: !2328, atomGroup: 12, atomRank: 2)
!2328 = distinct !DILexicalBlock(scope: !2319, file: !228, line: 1137, column: 24)
!2329 = !DILocation(line: 0, scope: !2319)
!2330 = !DILocation(line: 1140, column: 23, scope: !2331, atomGroup: 13, atomRank: 2)
!2331 = distinct !DILexicalBlock(scope: !2300, file: !228, line: 1140, column: 21)
!2332 = !DILocation(line: 1140, column: 23, scope: !2331, atomGroup: 13, atomRank: 1)
!2333 = !DILocation(line: 1142, column: 38, scope: !2334)
!2334 = distinct !DILexicalBlock(scope: !2331, file: !228, line: 1140, column: 29)
!2335 = !DILocation(line: 1141, column: 21, scope: !2334)
!2336 = !DILocation(line: 1143, column: 17, scope: !2334)
!2337 = !DILocation(line: 1131, column: 48, scope: !2301, atomGroup: 14, atomRank: 2)
!2338 = !DILocation(line: 1131, column: 33, scope: !2301)
!2339 = !DILocation(line: 1131, column: 31, scope: !2301, atomGroup: 8, atomRank: 1)
!2340 = !DILocation(line: 1131, column: 13, scope: !2295, atomGroup: 9, atomRank: 1)
!2341 = distinct !{!2341, !2342, !2343}
!2342 = !DILocation(line: 1131, column: 13, scope: !2295)
!2343 = !DILocation(line: 1144, column: 13, scope: !2295)
!2344 = !DILocation(line: 1127, column: 37, scope: !2298, atomGroup: 16, atomRank: 2)
!2345 = !DILocation(line: 1127, column: 25, scope: !2298, atomGroup: 3, atomRank: 1)
!2346 = !DILocation(line: 1127, column: 5, scope: !2283, atomGroup: 4, atomRank: 1)
!2347 = distinct !{!2347, !2348, !2349}
!2348 = !DILocation(line: 1127, column: 5, scope: !2283)
!2349 = !DILocation(line: 1146, column: 5, scope: !2283)
!2350 = !DILocation(line: 1147, column: 1, scope: !2283, atomGroup: 18, atomRank: 1)
!2351 = !DISubprogram(name: "EftEmit_GetResetFlags", scope: !228, file: !228, line: 110, type: !2352, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2352 = !DISubroutineType(types: !2353)
!2353 = !{!34, !1230, !1298, !34, !34}
!2354 = distinct !DISubprogram(name: "EftKiBlast_EndTrail", scope: !228, file: !228, line: 1150, type: !1228, scopeLine: 1150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2355, keyInstructions: true)
!2355 = !{!2356, !2357, !2358, !2359, !2360, !2361, !2365}
!2356 = !DILocalVariable(name: "objId", arg: 1, scope: !2354, file: !228, line: 1150, type: !34)
!2357 = !DILocalVariable(name: "task", arg: 2, scope: !2354, file: !228, line: 1150, type: !155)
!2358 = !DILocalVariable(name: "set", arg: 3, scope: !2354, file: !228, line: 1150, type: !1230)
!2359 = !DILocalVariable(name: "w", scope: !2354, file: !228, line: 1151, type: !2141)
!2360 = !DILocalVariable(name: "i", scope: !2354, file: !228, line: 1152, type: !34)
!2361 = !DILocalVariable(name: "part", scope: !2362, file: !228, line: 1155, type: !2364)
!2362 = distinct !DILexicalBlock(scope: !2363, file: !228, line: 1154, column: 31)
!2363 = distinct !DILexicalBlock(scope: !2354, file: !228, line: 1154, column: 9)
!2364 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !914, size: 32)
!2365 = !DILocalVariable(name: "def", scope: !2362, file: !228, line: 1156, type: !918)
!2366 = !DILocation(line: 0, scope: !2354)
!2367 = !DILocation(line: 1151, column: 43, scope: !2354)
!2368 = !DILocation(line: 1151, column: 43, scope: !2354, atomGroup: 1, atomRank: 2)
!2369 = !DILocation(line: 1154, column: 15, scope: !2363)
!2370 = !DILocation(line: 1154, column: 9, scope: !2363)
!2371 = !DILocation(line: 1154, column: 20, scope: !2363)
!2372 = !DILocation(line: 1154, column: 20, scope: !2363, atomGroup: 2, atomRank: 2)
!2373 = !DILocation(line: 1154, column: 20, scope: !2363, atomGroup: 2, atomRank: 1)
!2374 = !DILocation(line: 1155, column: 43, scope: !2362, atomGroup: 3, atomRank: 3)
!2375 = !DILocation(line: 1155, column: 42, scope: !2362, atomGroup: 3, atomRank: 2)
!2376 = !DILocation(line: 0, scope: !2362)
!2377 = !DILocation(line: 1156, column: 50, scope: !2362, atomGroup: 4, atomRank: 2)
!2378 = !DILocation(line: 1158, column: 30, scope: !2379)
!2379 = distinct !DILexicalBlock(scope: !2362, file: !228, line: 1158, column: 9)
!2380 = !DILocation(line: 1158, column: 23, scope: !2379, atomGroup: 90, atomRank: 1)
!2381 = !DILocation(line: 1158, column: 9, scope: !2362, atomGroup: 91, atomRank: 1)
!2382 = !DILocation(line: 1159, column: 34, scope: !2383)
!2383 = distinct !DILexicalBlock(scope: !2379, file: !228, line: 1158, column: 42)
!2384 = !DILocation(line: 1159, column: 28, scope: !2383)
!2385 = !DILocation(line: 1159, column: 13, scope: !2383)
!2386 = !DILocation(line: 1159, column: 45, scope: !2383)
!2387 = !DILocation(line: 1159, column: 45, scope: !2383, atomGroup: 8, atomRank: 3)
!2388 = !DILocation(line: 1159, column: 45, scope: !2383, atomGroup: 8, atomRank: 1)
!2389 = !DILocation(line: 1158, column: 38, scope: !2379, atomGroup: 9, atomRank: 2)
!2390 = !DILocation(line: 1158, column: 25, scope: !2379)
!2391 = !DILocation(line: 1158, column: 23, scope: !2379, atomGroup: 6, atomRank: 1)
!2392 = !DILocation(line: 1158, column: 9, scope: !2362, atomGroup: 7, atomRank: 1)
!2393 = distinct !{!2393, !2394, !2395}
!2394 = !DILocation(line: 1158, column: 9, scope: !2362)
!2395 = !DILocation(line: 1160, column: 9, scope: !2362)
!2396 = !DILocation(line: 1162, column: 1, scope: !2354, atomGroup: 11, atomRank: 1)
!2397 = distinct !DISubprogram(name: "EftKiBlast_Init", scope: !228, file: !228, line: 1169, type: !2398, scopeLine: 1169, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2401, keyInstructions: true)
!2398 = !DISubroutineType(types: !2399)
!2399 = !{null, !155, !2400}
!2400 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !179, size: 64)
!2401 = !{!2402, !2403, !2404, !2405, !2406}
!2402 = !DILocalVariable(name: "task", arg: 1, scope: !2397, file: !228, line: 1169, type: !155)
!2403 = !DILocalVariable(name: "arg", arg: 2, scope: !2397, file: !228, line: 1169, type: !2400)
!2404 = !DILocalVariable(name: "mgr", scope: !2397, file: !228, line: 1170, type: !1706)
!2405 = !DILocalVariable(name: "w", scope: !2397, file: !228, line: 1171, type: !2141)
!2406 = !DILocalVariable(name: "set", scope: !2397, file: !228, line: 1172, type: !904)
!2407 = !DILocation(line: 0, scope: !2397)
!2408 = !DILocation(line: 1170, column: 36, scope: !2397)
!2409 = !DILocation(line: 1170, column: 61, scope: !2397)
!2410 = !DILocation(line: 1170, column: 61, scope: !2397, atomGroup: 1, atomRank: 2)
!2411 = !DILocation(line: 1171, column: 43, scope: !2397)
!2412 = !DILocation(line: 1171, column: 43, scope: !2397, atomGroup: 2, atomRank: 2)
!2413 = !DILocation(line: 1172, column: 42, scope: !2397)
!2414 = !DILocation(line: 1174, column: 12, scope: !2397)
!2415 = !DILocation(line: 1174, column: 5, scope: !2397)
!2416 = !DILocation(line: 1175, column: 8, scope: !2397)
!2417 = !DILocation(line: 1175, column: 14, scope: !2397, atomGroup: 4, atomRank: 1)
!2418 = !DILocation(line: 1176, column: 25, scope: !2397)
!2419 = !DILocation(line: 1176, column: 25, scope: !2397, atomGroup: 5, atomRank: 2)
!2420 = !DILocation(line: 1176, column: 12, scope: !2397)
!2421 = !DILocation(line: 1176, column: 18, scope: !2397, atomGroup: 5, atomRank: 1)
!2422 = !DILocation(line: 1177, column: 14, scope: !2423)
!2423 = distinct !DILexicalBlock(scope: !2397, file: !228, line: 1177, column: 9)
!2424 = !DILocation(line: 1177, column: 19, scope: !2423, atomGroup: 6, atomRank: 2)
!2425 = !DILocation(line: 1177, column: 19, scope: !2423, atomGroup: 6, atomRank: 1)
!2426 = !DILocation(line: 1178, column: 12, scope: !2427)
!2427 = distinct !DILexicalBlock(scope: !2423, file: !228, line: 1177, column: 25)
!2428 = !DILocation(line: 1178, column: 18, scope: !2427)
!2429 = !DILocation(line: 1178, column: 18, scope: !2427, atomGroup: 7, atomRank: 2)
!2430 = !DILocation(line: 1178, column: 18, scope: !2427, atomGroup: 7, atomRank: 1)
!2431 = !DILocation(line: 1180, column: 32, scope: !2397)
!2432 = !DILocation(line: 1179, column: 5, scope: !2427)
!2433 = !DILocation(line: 1180, column: 27, scope: !2397)
!2434 = !DILocation(line: 1180, column: 44, scope: !2397)
!2435 = !DILocation(line: 1180, column: 39, scope: !2397)
!2436 = !DILocation(line: 1180, column: 5, scope: !2397)
!2437 = !DILocation(line: 1181, column: 32, scope: !2397)
!2438 = !DILocation(line: 1181, column: 27, scope: !2397)
!2439 = !DILocation(line: 1181, column: 44, scope: !2397)
!2440 = !DILocation(line: 1181, column: 39, scope: !2397)
!2441 = !DILocation(line: 1181, column: 59, scope: !2397)
!2442 = !DILocation(line: 1181, column: 50, scope: !2397)
!2443 = !DILocation(line: 1181, column: 5, scope: !2397)
!2444 = !DILocation(line: 1182, column: 32, scope: !2397)
!2445 = !DILocation(line: 1182, column: 27, scope: !2397)
!2446 = !DILocation(line: 1182, column: 54, scope: !2397)
!2447 = !DILocation(line: 1182, column: 45, scope: !2397)
!2448 = !DILocation(line: 1182, column: 5, scope: !2397)
!2449 = !DILocation(line: 1183, column: 24, scope: !2397)
!2450 = !DILocation(line: 1183, column: 15, scope: !2397)
!2451 = !DILocation(line: 1183, column: 5, scope: !2397)
!2452 = !DILocation(line: 1184, column: 22, scope: !2397)
!2453 = !DILocation(line: 1184, column: 22, scope: !2397, atomGroup: 8, atomRank: 2)
!2454 = !DILocation(line: 1184, column: 8, scope: !2397)
!2455 = !DILocation(line: 1184, column: 15, scope: !2397, atomGroup: 8, atomRank: 1)
!2456 = !DILocation(line: 1185, column: 22, scope: !2397)
!2457 = !DILocation(line: 1185, column: 22, scope: !2397, atomGroup: 9, atomRank: 2)
!2458 = !DILocation(line: 1185, column: 8, scope: !2397)
!2459 = !DILocation(line: 1185, column: 15, scope: !2397, atomGroup: 9, atomRank: 1)
!2460 = !DILocation(line: 1186, column: 20, scope: !2397)
!2461 = !DILocation(line: 1186, column: 20, scope: !2397, atomGroup: 10, atomRank: 3)
!2462 = !DILocation(line: 1186, column: 15, scope: !2397, atomGroup: 10, atomRank: 2)
!2463 = !DILocation(line: 1186, column: 8, scope: !2397)
!2464 = !DILocation(line: 1186, column: 13, scope: !2397, atomGroup: 10, atomRank: 1)
!2465 = !DILocation(line: 1187, column: 22, scope: !2397)
!2466 = !DILocation(line: 1187, column: 22, scope: !2397, atomGroup: 11, atomRank: 3)
!2467 = !DILocation(line: 1187, column: 17, scope: !2397, atomGroup: 11, atomRank: 2)
!2468 = !DILocation(line: 1187, column: 8, scope: !2397)
!2469 = !DILocation(line: 1187, column: 15, scope: !2397, atomGroup: 11, atomRank: 1)
!2470 = !DILocation(line: 1188, column: 8, scope: !2397)
!2471 = !DILocation(line: 1188, column: 12, scope: !2397, atomGroup: 12, atomRank: 1)
!2472 = !DILocation(line: 1189, column: 27, scope: !2473)
!2473 = distinct !DILexicalBlock(scope: !2397, file: !228, line: 1189, column: 9)
!2474 = !DILocation(line: 1189, column: 9, scope: !2473)
!2475 = !DILocation(line: 1189, column: 9, scope: !2473, atomGroup: 13, atomRank: 2)
!2476 = !DILocation(line: 1189, column: 9, scope: !2473, atomGroup: 13, atomRank: 1)
!2477 = !DILocation(line: 1190, column: 46, scope: !2478)
!2478 = distinct !DILexicalBlock(scope: !2473, file: !228, line: 1189, column: 33)
!2479 = !DILocation(line: 1190, column: 42, scope: !2478)
!2480 = !DILocation(line: 1190, column: 24, scope: !2478, atomGroup: 14, atomRank: 2)
!2481 = !DILocation(line: 1190, column: 16, scope: !2478)
!2482 = !DILocation(line: 1190, column: 22, scope: !2478, atomGroup: 14, atomRank: 1)
!2483 = !DILocation(line: 1191, column: 12, scope: !2478)
!2484 = !DILocation(line: 1191, column: 18, scope: !2478)
!2485 = !DILocation(line: 1191, column: 18, scope: !2478, atomGroup: 15, atomRank: 2)
!2486 = !DILocation(line: 1191, column: 18, scope: !2478, atomGroup: 15, atomRank: 1)
!2487 = !DILocation(line: 1192, column: 5, scope: !2478)
!2488 = !DILocation(line: 1193, column: 26, scope: !2397)
!2489 = !DILocation(line: 1193, column: 23, scope: !2397)
!2490 = !DILocation(line: 1193, column: 35, scope: !2397)
!2491 = !DILocation(line: 1193, column: 31, scope: !2397)
!2492 = !DILocation(line: 1193, column: 5, scope: !2397)
!2493 = !DILocation(line: 1194, column: 8, scope: !2397)
!2494 = !DILocation(line: 1194, column: 13, scope: !2397)
!2495 = !DILocation(line: 1194, column: 13, scope: !2397, atomGroup: 16, atomRank: 2)
!2496 = !DILocation(line: 1194, column: 13, scope: !2397, atomGroup: 16, atomRank: 1)
!2497 = !DILocation(line: 1195, column: 25, scope: !2397)
!2498 = !DILocation(line: 1195, column: 21, scope: !2397)
!2499 = !DILocation(line: 1195, column: 40, scope: !2397)
!2500 = !DILocation(line: 1195, column: 35, scope: !2397)
!2501 = !DILocation(line: 1195, column: 5, scope: !2397)
!2502 = !DILocation(line: 1196, column: 36, scope: !2397)
!2503 = !DILocation(line: 1196, column: 31, scope: !2397)
!2504 = !DILocation(line: 1196, column: 5, scope: !2397)
!2505 = !DILocation(line: 1197, column: 44, scope: !2397)
!2506 = !DILocation(line: 1197, column: 41, scope: !2397)
!2507 = !DILocation(line: 1197, column: 20, scope: !2397, atomGroup: 17, atomRank: 3)
!2508 = !DILocation(line: 1197, column: 20, scope: !2397, atomGroup: 17, atomRank: 2)
!2509 = !DILocation(line: 1197, column: 8, scope: !2397)
!2510 = !DILocation(line: 1197, column: 18, scope: !2397, atomGroup: 17, atomRank: 1)
!2511 = !DILocation(line: 1198, column: 14, scope: !2512)
!2512 = distinct !DILexicalBlock(scope: !2397, file: !228, line: 1198, column: 9)
!2513 = !DILocation(line: 1198, column: 9, scope: !2512, atomGroup: 18, atomRank: 2)
!2514 = !DILocation(line: 1198, column: 21, scope: !2512, atomGroup: 18, atomRank: 1)
!2515 = !DILocation(line: 1198, column: 51, scope: !2512)
!2516 = !DILocation(line: 1198, column: 46, scope: !2512)
!2517 = !DILocation(line: 1198, column: 24, scope: !2512)
!2518 = !DILocation(line: 1198, column: 24, scope: !2512, atomGroup: 19, atomRank: 2)
!2519 = !DILocation(line: 1198, column: 21, scope: !2512, atomGroup: 19, atomRank: 1)
!2520 = !DILocation(line: 1199, column: 12, scope: !2521)
!2521 = distinct !DILexicalBlock(scope: !2512, file: !228, line: 1198, column: 59)
!2522 = !DILocation(line: 1199, column: 18, scope: !2521)
!2523 = !DILocation(line: 1199, column: 18, scope: !2521, atomGroup: 20, atomRank: 2)
!2524 = !DILocation(line: 1199, column: 18, scope: !2521, atomGroup: 20, atomRank: 1)
!2525 = !DILocation(line: 1200, column: 5, scope: !2521)
!2526 = !DILocation(line: 1201, column: 38, scope: !2397)
!2527 = !DILocation(line: 1201, column: 32, scope: !2397)
!2528 = !DILocation(line: 1201, column: 44, scope: !2397, atomGroup: 21, atomRank: 2)
!2529 = !DILocation(line: 1201, column: 32, scope: !2397, atomGroup: 21, atomRank: 1)
!2530 = !DILocation(line: 1201, column: 82, scope: !2397)
!2531 = !DILocation(line: 1201, column: 84, scope: !2397, atomGroup: 22, atomRank: 2)
!2532 = !DILocation(line: 1201, column: 59, scope: !2397, atomGroup: 22, atomRank: 1)
!2533 = !DILocation(line: 1201, column: 118, scope: !2397)
!2534 = !DILocation(line: 1201, column: 59, scope: !2397)
!2535 = !DILocation(line: 1201, column: 5, scope: !2397)
!2536 = !DILocation(line: 1202, column: 1, scope: !2397, atomGroup: 23, atomRank: 1)
!2537 = !DISubprogram(name: "EftEmit_HasWidth2", scope: !228, file: !228, line: 118, type: !1403, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2538 = !DISubprogram(name: "EftEmit_GetWidth2", scope: !228, file: !228, line: 119, type: !2204, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2539 = !DISubprogram(name: "BtlCharApi_IsLockedOn", scope: !228, file: !228, line: 80, type: !238, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2540 = distinct !DISubprogram(name: "EftKiBlast_Term", scope: !228, file: !228, line: 1205, type: !153, scopeLine: 1205, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2541, keyInstructions: true)
!2541 = !{!2542, !2543}
!2542 = !DILocalVariable(name: "task", arg: 1, scope: !2540, file: !228, line: 1205, type: !155)
!2543 = !DILocalVariable(name: "w", scope: !2540, file: !228, line: 1206, type: !2141)
!2544 = !DILocation(line: 0, scope: !2540)
!2545 = !DILocation(line: 1206, column: 43, scope: !2540)
!2546 = !DILocation(line: 1206, column: 43, scope: !2540, atomGroup: 1, atomRank: 2)
!2547 = !DILocation(line: 1208, column: 26, scope: !2540)
!2548 = !DILocation(line: 1208, column: 23, scope: !2540)
!2549 = !DILocation(line: 1208, column: 35, scope: !2540)
!2550 = !DILocation(line: 1208, column: 31, scope: !2540)
!2551 = !DILocation(line: 1208, column: 5, scope: !2540)
!2552 = !DILocation(line: 1209, column: 1, scope: !2540, atomGroup: 2, atomRank: 1)
!2553 = distinct !DISubprogram(name: "EftKiBlast_Update", scope: !228, file: !228, line: 1216, type: !153, scopeLine: 1216, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2554, keyInstructions: true)
!2554 = !{!2555, !2556, !2557, !2558, !2559}
!2555 = !DILocalVariable(name: "task", arg: 1, scope: !2553, file: !228, line: 1216, type: !155)
!2556 = !DILocalVariable(name: "dir", scope: !2553, file: !228, line: 1217, type: !15)
!2557 = !DILocalVariable(name: "step", scope: !2553, file: !228, line: 1218, type: !15)
!2558 = !DILocalVariable(name: "w", scope: !2553, file: !228, line: 1219, type: !2141)
!2559 = !DILocalVariable(name: "arg", scope: !2553, file: !228, line: 1220, type: !2560)
!2560 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !179, size: 32)
!2561 = distinct !DIAssignID()
!2562 = !DILocation(line: 0, scope: !2553)
!2563 = distinct !DIAssignID()
!2564 = !DILocation(line: 1217, column: 5, scope: !2553)
!2565 = !DILocation(line: 1218, column: 5, scope: !2553)
!2566 = !DILocation(line: 1219, column: 43, scope: !2553)
!2567 = !DILocation(line: 1219, column: 43, scope: !2553, atomGroup: 1, atomRank: 2)
!2568 = !DILocation(line: 1222, column: 15, scope: !2569)
!2569 = distinct !DILexicalBlock(scope: !2553, file: !228, line: 1222, column: 9)
!2570 = !DILocation(line: 1222, column: 10, scope: !2569, atomGroup: 3, atomRank: 2)
!2571 = !DILocation(line: 1222, column: 22, scope: !2569, atomGroup: 3, atomRank: 1)
!2572 = !DILocation(line: 1222, column: 56, scope: !2569)
!2573 = !DILocation(line: 1222, column: 51, scope: !2569)
!2574 = !DILocation(line: 1222, column: 26, scope: !2569)
!2575 = !DILocation(line: 1222, column: 26, scope: !2569, atomGroup: 4, atomRank: 2)
!2576 = !DILocation(line: 1222, column: 22, scope: !2569, atomGroup: 4, atomRank: 1)
!2577 = !DILocation(line: 1223, column: 18, scope: !2578)
!2578 = distinct !DILexicalBlock(scope: !2579, file: !228, line: 1223, column: 13)
!2579 = distinct !DILexicalBlock(scope: !2569, file: !228, line: 1222, column: 67)
!2580 = !DILocation(line: 1223, column: 24, scope: !2578)
!2581 = !DILocation(line: 1223, column: 24, scope: !2578, atomGroup: 5, atomRank: 2)
!2582 = !DILocation(line: 1223, column: 13, scope: !2578, atomGroup: 5, atomRank: 1)
!2583 = !DILocation(line: 1224, column: 26, scope: !2584)
!2584 = distinct !DILexicalBlock(scope: !2585, file: !228, line: 1224, column: 17)
!2585 = distinct !DILexicalBlock(scope: !2578, file: !228, line: 1223, column: 35)
!2586 = !DILocation(line: 1224, column: 26, scope: !2584, atomGroup: 6, atomRank: 2)
!2587 = !DILocation(line: 1224, column: 26, scope: !2584, atomGroup: 6, atomRank: 1)
!2588 = !DILocation(line: 1225, column: 44, scope: !2589)
!2589 = distinct !DILexicalBlock(scope: !2584, file: !228, line: 1224, column: 36)
!2590 = !DILocation(line: 1225, column: 35, scope: !2589)
!2591 = !DILocation(line: 1225, column: 58, scope: !2589)
!2592 = !DILocation(line: 1225, column: 49, scope: !2589)
!2593 = !DILocation(line: 1225, column: 68, scope: !2589)
!2594 = !DILocation(line: 1225, column: 63, scope: !2589)
!2595 = !DILocation(line: 1225, column: 80, scope: !2589)
!2596 = !DILocation(line: 1225, column: 92, scope: !2589)
!2597 = !DILocation(line: 1225, column: 17, scope: !2589)
!2598 = !DILocation(line: 1226, column: 17, scope: !2589)
!2599 = !DILocation(line: 1228, column: 20, scope: !2600)
!2600 = distinct !DILexicalBlock(scope: !2585, file: !228, line: 1228, column: 17)
!2601 = !DILocation(line: 1227, column: 13, scope: !2589)
!2602 = !DILocation(line: 1228, column: 26, scope: !2600)
!2603 = !DILocation(line: 1228, column: 26, scope: !2600, atomGroup: 7, atomRank: 2)
!2604 = !DILocation(line: 1228, column: 26, scope: !2600, atomGroup: 7, atomRank: 1)
!2605 = !DILocation(line: 1229, column: 30, scope: !2606)
!2606 = distinct !DILexicalBlock(scope: !2607, file: !228, line: 1229, column: 21)
!2607 = distinct !DILexicalBlock(scope: !2600, file: !228, line: 1228, column: 36)
!2608 = !DILocation(line: 1229, column: 30, scope: !2606, atomGroup: 8, atomRank: 2)
!2609 = !DILocation(line: 1229, column: 30, scope: !2606, atomGroup: 8, atomRank: 1)
!2610 = !DILocation(line: 1230, column: 40, scope: !2611)
!2611 = distinct !DILexicalBlock(scope: !2606, file: !228, line: 1229, column: 40)
!2612 = !DILocation(line: 1230, column: 31, scope: !2611)
!2613 = !DILocation(line: 1230, column: 55, scope: !2611)
!2614 = !DILocation(line: 1230, column: 46, scope: !2611)
!2615 = !DILocation(line: 1230, column: 21, scope: !2611)
!2616 = !DILocation(line: 1232, column: 26, scope: !2617)
!2617 = distinct !DILexicalBlock(scope: !2607, file: !228, line: 1232, column: 21)
!2618 = !DILocation(line: 1231, column: 17, scope: !2611)
!2619 = !DILocation(line: 1232, column: 32, scope: !2617)
!2620 = !DILocation(line: 1232, column: 32, scope: !2617, atomGroup: 9, atomRank: 2)
!2621 = !DILocation(line: 1232, column: 21, scope: !2617, atomGroup: 9, atomRank: 1)
!2622 = !DILocation(line: 1233, column: 48, scope: !2623)
!2623 = distinct !DILexicalBlock(scope: !2617, file: !228, line: 1232, column: 43)
!2624 = !DILocation(line: 1233, column: 39, scope: !2623)
!2625 = !DILocation(line: 1233, column: 58, scope: !2623)
!2626 = !DILocation(line: 1233, column: 21, scope: !2623)
!2627 = !DILocation(line: 1234, column: 39, scope: !2623)
!2628 = !DILocation(line: 1234, column: 30, scope: !2623)
!2629 = !DILocation(line: 1234, column: 21, scope: !2623)
!2630 = !DILocation(line: 1236, column: 26, scope: !2607)
!2631 = !DILocation(line: 1235, column: 17, scope: !2623)
!2632 = !DILocation(line: 1236, column: 26, scope: !2607, atomGroup: 10, atomRank: 2)
!2633 = !DILocation(line: 1237, column: 13, scope: !2607)
!2634 = !DILocation(line: 1238, column: 22, scope: !2585)
!2635 = !DILocation(line: 1238, column: 22, scope: !2585, atomGroup: 11, atomRank: 2)
!2636 = !DILocation(line: 1238, column: 22, scope: !2585, atomGroup: 11, atomRank: 1)
!2637 = !DILocation(line: 1239, column: 9, scope: !2585)
!2638 = !DILocation(line: 1240, column: 12, scope: !2579)
!2639 = !DILocation(line: 1240, column: 16, scope: !2579)
!2640 = !DILocation(line: 1240, column: 16, scope: !2579, atomGroup: 12, atomRank: 2)
!2641 = !DILocation(line: 1240, column: 16, scope: !2579, atomGroup: 12, atomRank: 1)
!2642 = !DILocation(line: 1241, column: 21, scope: !2643, atomGroup: 13, atomRank: 2)
!2643 = distinct !DILexicalBlock(scope: !2579, file: !228, line: 1241, column: 13)
!2644 = !DILocation(line: 1241, column: 21, scope: !2643, atomGroup: 13, atomRank: 1)
!2645 = !DILocation(line: 1242, column: 22, scope: !2646, atomGroup: 14, atomRank: 2)
!2646 = distinct !DILexicalBlock(scope: !2643, file: !228, line: 1241, column: 27)
!2647 = !DILocation(line: 1242, column: 22, scope: !2646, atomGroup: 14, atomRank: 1)
!2648 = !DILocation(line: 1243, column: 9, scope: !2646)
!2649 = !DILocation(line: 1244, column: 38, scope: !2579)
!2650 = !DILocation(line: 1244, column: 31, scope: !2579)
!2651 = !DILocation(line: 1244, column: 54, scope: !2579)
!2652 = !DILocation(line: 1244, column: 51, scope: !2579)
!2653 = !DILocation(line: 1244, column: 9, scope: !2579)
!2654 = !DILocation(line: 1245, column: 16, scope: !2655)
!2655 = distinct !DILexicalBlock(scope: !2579, file: !228, line: 1245, column: 13)
!2656 = !DILocation(line: 1245, column: 22, scope: !2655)
!2657 = !DILocation(line: 1245, column: 22, scope: !2655, atomGroup: 15, atomRank: 2)
!2658 = !DILocation(line: 1245, column: 22, scope: !2655, atomGroup: 15, atomRank: 1)
!2659 = !DILocation(line: 1246, column: 22, scope: !2660, atomGroup: 16, atomRank: 2)
!2660 = distinct !DILexicalBlock(scope: !2655, file: !228, line: 1245, column: 32)
!2661 = !DILocation(line: 1246, column: 22, scope: !2660, atomGroup: 16, atomRank: 1)
!2662 = !DILocation(line: 1247, column: 9, scope: !2660)
!2663 = !DILocation(line: 1247, column: 29, scope: !2664)
!2664 = distinct !DILexicalBlock(scope: !2655, file: !228, line: 1247, column: 20)
!2665 = !DILocation(line: 1247, column: 29, scope: !2664, atomGroup: 17, atomRank: 2)
!2666 = !DILocation(line: 1247, column: 29, scope: !2664, atomGroup: 17, atomRank: 1)
!2667 = !DILocation(line: 1248, column: 20, scope: !2668)
!2668 = distinct !DILexicalBlock(scope: !2669, file: !228, line: 1248, column: 17)
!2669 = distinct !DILexicalBlock(scope: !2664, file: !228, line: 1247, column: 39)
!2670 = !DILocation(line: 1248, column: 35, scope: !2668)
!2671 = !DILocation(line: 1248, column: 29, scope: !2668, atomGroup: 18, atomRank: 2)
!2672 = !DILocation(line: 1248, column: 29, scope: !2668, atomGroup: 18, atomRank: 1)
!2673 = !DILocation(line: 1249, column: 26, scope: !2674, atomGroup: 19, atomRank: 2)
!2674 = distinct !DILexicalBlock(scope: !2668, file: !228, line: 1248, column: 46)
!2675 = !DILocation(line: 1249, column: 26, scope: !2674, atomGroup: 19, atomRank: 1)
!2676 = !DILocation(line: 1250, column: 13, scope: !2674)
!2677 = !DILocation(line: 1251, column: 25, scope: !2669, atomGroup: 20, atomRank: 2)
!2678 = !DILocation(line: 1251, column: 25, scope: !2669, atomGroup: 20, atomRank: 1)
!2679 = !DILocation(line: 1252, column: 9, scope: !2669)
!2680 = !DILocation(line: 1252, column: 25, scope: !2681)
!2681 = distinct !DILexicalBlock(scope: !2664, file: !228, line: 1252, column: 20)
!2682 = !DILocation(line: 1252, column: 32, scope: !2681, atomGroup: 21, atomRank: 2)
!2683 = !DILocation(line: 1252, column: 32, scope: !2681, atomGroup: 21, atomRank: 1)
!2684 = !DILocation(line: 1253, column: 13, scope: !2685)
!2685 = distinct !DILexicalBlock(scope: !2681, file: !228, line: 1252, column: 38)
!2686 = !DILocation(line: 1254, column: 9, scope: !2685)
!2687 = !DILocation(line: 1256, column: 12, scope: !2688)
!2688 = distinct !DILexicalBlock(scope: !2553, file: !228, line: 1256, column: 9)
!2689 = !DILocation(line: 1256, column: 18, scope: !2688)
!2690 = !DILocation(line: 1256, column: 18, scope: !2688, atomGroup: 22, atomRank: 2)
!2691 = !DILocation(line: 1256, column: 18, scope: !2688, atomGroup: 22, atomRank: 1)
!2692 = !DILocation(line: 1257, column: 9, scope: !2693)
!2693 = distinct !DILexicalBlock(scope: !2688, file: !228, line: 1256, column: 28)
!2694 = !DILocation(line: 1259, column: 12, scope: !2695)
!2695 = distinct !DILexicalBlock(scope: !2553, file: !228, line: 1259, column: 9)
!2696 = !DILocation(line: 1258, column: 5, scope: !2693)
!2697 = !DILocation(line: 1259, column: 18, scope: !2695)
!2698 = !DILocation(line: 1259, column: 18, scope: !2695, atomGroup: 23, atomRank: 2)
!2699 = !DILocation(line: 1259, column: 18, scope: !2695, atomGroup: 23, atomRank: 1)
!2700 = !DILocation(line: 1260, column: 12, scope: !2701)
!2701 = distinct !DILexicalBlock(scope: !2695, file: !228, line: 1259, column: 28)
!2702 = !DILocation(line: 1260, column: 20, scope: !2701)
!2703 = !DILocation(line: 1260, column: 20, scope: !2701, atomGroup: 24, atomRank: 2)
!2704 = !DILocation(line: 1260, column: 20, scope: !2701, atomGroup: 24, atomRank: 1)
!2705 = !DILocation(line: 1261, column: 5, scope: !2701)
!2706 = !DILocation(line: 1262, column: 1, scope: !2553)
!2707 = !DILocation(line: 1262, column: 1, scope: !2553, atomGroup: 25, atomRank: 1)
!2708 = !DISubprogram(name: "EftAim_Home", scope: !228, file: !228, line: 91, type: !2709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2709 = !DISubroutineType(types: !2710)
!2710 = !{null, !277, !277, !277, !34, !22, !22}
!2711 = distinct !DISubprogram(name: "EftKiBlast_Reset", scope: !228, file: !228, line: 1265, type: !153, scopeLine: 1265, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2712, keyInstructions: true)
!2712 = !{!2713, !2714}
!2713 = !DILocalVariable(name: "task", arg: 1, scope: !2711, file: !228, line: 1265, type: !155)
!2714 = !DILocalVariable(name: "w", scope: !2711, file: !228, line: 1266, type: !2141)
!2715 = !DILocation(line: 0, scope: !2711)
!2716 = !DILocation(line: 1266, column: 43, scope: !2711)
!2717 = !DILocation(line: 1266, column: 43, scope: !2711, atomGroup: 1, atomRank: 2)
!2718 = !DILocation(line: 1268, column: 14, scope: !2719)
!2719 = distinct !DILexicalBlock(scope: !2711, file: !228, line: 1268, column: 9)
!2720 = !DILocation(line: 1268, column: 20, scope: !2719)
!2721 = !DILocation(line: 1268, column: 20, scope: !2719, atomGroup: 2, atomRank: 2)
!2722 = !DILocation(line: 1268, column: 9, scope: !2719, atomGroup: 2, atomRank: 1)
!2723 = !DILocation(line: 1269, column: 18, scope: !2724, atomGroup: 3, atomRank: 2)
!2724 = distinct !DILexicalBlock(scope: !2719, file: !228, line: 1268, column: 31)
!2725 = !DILocation(line: 1269, column: 18, scope: !2724, atomGroup: 3, atomRank: 1)
!2726 = !DILocation(line: 1270, column: 28, scope: !2724)
!2727 = !DILocation(line: 1270, column: 25, scope: !2724)
!2728 = !DILocation(line: 1270, column: 37, scope: !2724)
!2729 = !DILocation(line: 1270, column: 33, scope: !2724)
!2730 = !DILocation(line: 1270, column: 9, scope: !2724)
!2731 = !DILocation(line: 1271, column: 5, scope: !2724)
!2732 = !DILocation(line: 1272, column: 5, scope: !2711)
!2733 = !DILocation(line: 1273, column: 1, scope: !2711, atomGroup: 4, atomRank: 1)
!2734 = distinct !DISubprogram(name: "EftKiBlast_PostUpdate", scope: !228, file: !228, line: 1278, type: !153, scopeLine: 1278, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2735, keyInstructions: true)
!2735 = !{!2736, !2737, !2738}
!2736 = !DILocalVariable(name: "task", arg: 1, scope: !2734, file: !228, line: 1278, type: !155)
!2737 = !DILocalVariable(name: "w", scope: !2734, file: !228, line: 1279, type: !2141)
!2738 = !DILocalVariable(name: "arg", scope: !2734, file: !228, line: 1280, type: !2560)
!2739 = !DILocation(line: 0, scope: !2734)
!2740 = !DILocation(line: 1279, column: 43, scope: !2734)
!2741 = !DILocation(line: 1279, column: 43, scope: !2734, atomGroup: 1, atomRank: 2)
!2742 = !DILocation(line: 1282, column: 28, scope: !2734)
!2743 = !DILocation(line: 1282, column: 25, scope: !2734)
!2744 = !DILocation(line: 1282, column: 37, scope: !2734)
!2745 = !DILocation(line: 1282, column: 33, scope: !2734)
!2746 = !DILocation(line: 1282, column: 5, scope: !2734)
!2747 = !DILocation(line: 1283, column: 8, scope: !2734)
!2748 = !DILocation(line: 1283, column: 13, scope: !2734, atomGroup: 3, atomRank: 1)
!2749 = !DILocation(line: 1284, column: 15, scope: !2750)
!2750 = distinct !DILexicalBlock(scope: !2734, file: !228, line: 1284, column: 9)
!2751 = !DILocation(line: 1284, column: 19, scope: !2750)
!2752 = !DILocation(line: 1284, column: 19, scope: !2750, atomGroup: 4, atomRank: 2)
!2753 = !DILocation(line: 1284, column: 19, scope: !2750, atomGroup: 4, atomRank: 1)
!2754 = !DILocation(line: 1285, column: 12, scope: !2755)
!2755 = distinct !DILexicalBlock(scope: !2750, file: !228, line: 1284, column: 27)
!2756 = !DILocation(line: 1285, column: 17, scope: !2755, atomGroup: 5, atomRank: 1)
!2757 = !DILocation(line: 1286, column: 12, scope: !2755)
!2758 = !DILocation(line: 1286, column: 18, scope: !2755)
!2759 = !DILocation(line: 1286, column: 18, scope: !2755, atomGroup: 6, atomRank: 2)
!2760 = !DILocation(line: 1286, column: 18, scope: !2755, atomGroup: 6, atomRank: 1)
!2761 = !DILocation(line: 1287, column: 24, scope: !2762)
!2762 = distinct !DILexicalBlock(scope: !2755, file: !228, line: 1287, column: 13)
!2763 = !DILocation(line: 1287, column: 24, scope: !2762, atomGroup: 7, atomRank: 2)
!2764 = !DILocation(line: 1287, column: 13, scope: !2762, atomGroup: 7, atomRank: 1)
!2765 = !DILocation(line: 1288, column: 32, scope: !2766)
!2766 = distinct !DILexicalBlock(scope: !2762, file: !228, line: 1287, column: 35)
!2767 = !DILocation(line: 1288, column: 23, scope: !2766)
!2768 = !DILocation(line: 1288, column: 44, scope: !2766)
!2769 = !DILocation(line: 1288, column: 13, scope: !2766)
!2770 = !DILocation(line: 1289, column: 9, scope: !2766)
!2771 = !DILocation(line: 1290, column: 36, scope: !2755)
!2772 = !DILocation(line: 1290, column: 31, scope: !2755)
!2773 = !DILocation(line: 1290, column: 52, scope: !2755)
!2774 = !DILocation(line: 1290, column: 49, scope: !2755)
!2775 = !DILocation(line: 0, scope: !2283, inlinedAt: !2776)
!2776 = distinct !DILocation(line: 1290, column: 9, scope: !2755)
!2777 = !DILocation(line: 1123, column: 43, scope: !2283, inlinedAt: !2776, atomGroup: 1, atomRank: 2)
!2778 = !DILocation(line: 1127, column: 5, scope: !2283, inlinedAt: !2776, atomGroup: 89, atomRank: 1)
!2779 = !DILocation(line: 1128, column: 19, scope: !2296, inlinedAt: !2776)
!2780 = !DILocation(line: 1128, column: 13, scope: !2296, inlinedAt: !2776)
!2781 = !DILocation(line: 1128, column: 29, scope: !2296, inlinedAt: !2776)
!2782 = !DILocation(line: 1128, column: 24, scope: !2296, inlinedAt: !2776)
!2783 = !DILocation(line: 1128, column: 24, scope: !2296, inlinedAt: !2776, atomGroup: 5, atomRank: 2)
!2784 = !DILocation(line: 1128, column: 24, scope: !2296, inlinedAt: !2776, atomGroup: 5, atomRank: 1)
!2785 = !DILocation(line: 1129, column: 48, scope: !2295, inlinedAt: !2776)
!2786 = !DILocation(line: 1129, column: 64, scope: !2295, inlinedAt: !2776, atomGroup: 6, atomRank: 2)
!2787 = !DILocation(line: 0, scope: !2295, inlinedAt: !2776)
!2788 = !DILocation(line: 1131, column: 38, scope: !2301, inlinedAt: !2776)
!2789 = !DILocation(line: 1131, column: 31, scope: !2301, inlinedAt: !2776, atomGroup: 86, atomRank: 1)
!2790 = !DILocation(line: 1131, column: 13, scope: !2295, inlinedAt: !2776, atomGroup: 87, atomRank: 1)
!2791 = !DILocation(line: 1138, column: 25, scope: !2328, inlinedAt: !2776, atomGroup: 12, atomRank: 2)
!2792 = !DILocation(line: 0, scope: !2300, inlinedAt: !2776)
!2793 = !DILocation(line: 1140, column: 23, scope: !2331, inlinedAt: !2776, atomGroup: 13, atomRank: 2)
!2794 = !DILocation(line: 1140, column: 23, scope: !2331, inlinedAt: !2776, atomGroup: 13, atomRank: 1)
!2795 = !DILocation(line: 1142, column: 38, scope: !2334, inlinedAt: !2776)
!2796 = !DILocation(line: 1141, column: 21, scope: !2334, inlinedAt: !2776)
!2797 = !DILocation(line: 1143, column: 17, scope: !2334, inlinedAt: !2776)
!2798 = !DILocation(line: 1131, column: 48, scope: !2301, inlinedAt: !2776, atomGroup: 14, atomRank: 2)
!2799 = !DILocation(line: 1131, column: 33, scope: !2301, inlinedAt: !2776)
!2800 = !DILocation(line: 1131, column: 31, scope: !2301, inlinedAt: !2776, atomGroup: 8, atomRank: 1)
!2801 = !DILocation(line: 1131, column: 13, scope: !2295, inlinedAt: !2776, atomGroup: 9, atomRank: 1)
!2802 = distinct !{!2802, !2803, !2804}
!2803 = !DILocation(line: 1131, column: 13, scope: !2295, inlinedAt: !2776)
!2804 = !DILocation(line: 1144, column: 13, scope: !2295, inlinedAt: !2776)
!2805 = !DILocation(line: 1127, column: 37, scope: !2298, inlinedAt: !2776, atomGroup: 16, atomRank: 2)
!2806 = !DILocation(line: 1127, column: 25, scope: !2298, inlinedAt: !2776, atomGroup: 3, atomRank: 1)
!2807 = !DILocation(line: 1127, column: 5, scope: !2283, inlinedAt: !2776, atomGroup: 4, atomRank: 1)
!2808 = distinct !{!2808, !2809, !2810}
!2809 = !DILocation(line: 1127, column: 5, scope: !2283, inlinedAt: !2776)
!2810 = !DILocation(line: 1146, column: 5, scope: !2283, inlinedAt: !2776)
!2811 = !DILocation(line: 1291, column: 18, scope: !2812)
!2812 = distinct !DILexicalBlock(scope: !2755, file: !228, line: 1291, column: 13)
!2813 = !DILocation(line: 1291, column: 24, scope: !2812)
!2814 = !DILocation(line: 1291, column: 24, scope: !2812, atomGroup: 8, atomRank: 2)
!2815 = !DILocation(line: 1291, column: 13, scope: !2812, atomGroup: 8, atomRank: 1)
!2816 = !DILocation(line: 1292, column: 54, scope: !2817)
!2817 = distinct !DILexicalBlock(scope: !2812, file: !228, line: 1291, column: 35)
!2818 = !DILocation(line: 1292, column: 51, scope: !2817)
!2819 = !DILocation(line: 0, scope: !2354, inlinedAt: !2820)
!2820 = distinct !DILocation(line: 1292, column: 13, scope: !2817)
!2821 = !DILocation(line: 1151, column: 43, scope: !2354, inlinedAt: !2820, atomGroup: 1, atomRank: 2)
!2822 = !DILocation(line: 1154, column: 15, scope: !2363, inlinedAt: !2820)
!2823 = !DILocation(line: 1154, column: 9, scope: !2363, inlinedAt: !2820)
!2824 = !DILocation(line: 1154, column: 20, scope: !2363, inlinedAt: !2820)
!2825 = !DILocation(line: 1154, column: 20, scope: !2363, inlinedAt: !2820, atomGroup: 2, atomRank: 2)
!2826 = !DILocation(line: 1154, column: 20, scope: !2363, inlinedAt: !2820, atomGroup: 2, atomRank: 1)
!2827 = !DILocation(line: 1155, column: 43, scope: !2362, inlinedAt: !2820, atomGroup: 3, atomRank: 3)
!2828 = !DILocation(line: 1155, column: 42, scope: !2362, inlinedAt: !2820, atomGroup: 3, atomRank: 2)
!2829 = !DILocation(line: 0, scope: !2362, inlinedAt: !2820)
!2830 = !DILocation(line: 1156, column: 50, scope: !2362, inlinedAt: !2820, atomGroup: 4, atomRank: 2)
!2831 = !DILocation(line: 1158, column: 30, scope: !2379, inlinedAt: !2820)
!2832 = !DILocation(line: 1158, column: 23, scope: !2379, inlinedAt: !2820, atomGroup: 90, atomRank: 1)
!2833 = !DILocation(line: 1158, column: 9, scope: !2362, inlinedAt: !2820, atomGroup: 91, atomRank: 1)
!2834 = !DILocation(line: 1159, column: 34, scope: !2383, inlinedAt: !2820)
!2835 = !DILocation(line: 1159, column: 28, scope: !2383, inlinedAt: !2820)
!2836 = !DILocation(line: 1159, column: 13, scope: !2383, inlinedAt: !2820)
!2837 = !DILocation(line: 1159, column: 45, scope: !2383, inlinedAt: !2820)
!2838 = !DILocation(line: 1159, column: 45, scope: !2383, inlinedAt: !2820, atomGroup: 8, atomRank: 3)
!2839 = !DILocation(line: 1159, column: 45, scope: !2383, inlinedAt: !2820, atomGroup: 8, atomRank: 1)
!2840 = !DILocation(line: 1158, column: 38, scope: !2379, inlinedAt: !2820, atomGroup: 9, atomRank: 2)
!2841 = !DILocation(line: 1158, column: 25, scope: !2379, inlinedAt: !2820)
!2842 = !DILocation(line: 1158, column: 23, scope: !2379, inlinedAt: !2820, atomGroup: 6, atomRank: 1)
!2843 = !DILocation(line: 1158, column: 9, scope: !2362, inlinedAt: !2820, atomGroup: 7, atomRank: 1)
!2844 = distinct !{!2844, !2845, !2846}
!2845 = !DILocation(line: 1158, column: 9, scope: !2362, inlinedAt: !2820)
!2846 = !DILocation(line: 1160, column: 9, scope: !2362, inlinedAt: !2820)
!2847 = !DILocation(line: 1294, column: 18, scope: !2755)
!2848 = !DILocation(line: 1294, column: 18, scope: !2755, atomGroup: 9, atomRank: 2)
!2849 = !DILocation(line: 1294, column: 18, scope: !2755, atomGroup: 9, atomRank: 1)
!2850 = !DILocation(line: 1295, column: 5, scope: !2755)
!2851 = !DILocation(line: 1295, column: 26, scope: !2852)
!2852 = distinct !DILexicalBlock(scope: !2750, file: !228, line: 1295, column: 16)
!2853 = !DILocation(line: 1295, column: 26, scope: !2852, atomGroup: 10, atomRank: 2)
!2854 = !DILocation(line: 1295, column: 26, scope: !2852, atomGroup: 10, atomRank: 1)
!2855 = !DILocation(line: 1296, column: 18, scope: !2856)
!2856 = distinct !DILexicalBlock(scope: !2857, file: !228, line: 1296, column: 13)
!2857 = distinct !DILexicalBlock(scope: !2852, file: !228, line: 1295, column: 34)
!2858 = !DILocation(line: 1296, column: 24, scope: !2856)
!2859 = !DILocation(line: 1296, column: 24, scope: !2856, atomGroup: 11, atomRank: 2)
!2860 = !DILocation(line: 1296, column: 13, scope: !2856, atomGroup: 11, atomRank: 1)
!2861 = !DILocation(line: 1297, column: 35, scope: !2862)
!2862 = distinct !DILexicalBlock(scope: !2856, file: !228, line: 1296, column: 35)
!2863 = !DILocation(line: 1297, column: 13, scope: !2862)
!2864 = !DILocation(line: 1298, column: 35, scope: !2862)
!2865 = !DILocation(line: 1298, column: 39, scope: !2862, atomGroup: 12, atomRank: 2)
!2866 = !DILocation(line: 1298, column: 21, scope: !2862)
!2867 = !DILocation(line: 1298, column: 27, scope: !2862, atomGroup: 12, atomRank: 1)
!2868 = !DILocation(line: 1299, column: 39, scope: !2862)
!2869 = !DILocation(line: 1299, column: 39, scope: !2862, atomGroup: 13, atomRank: 2)
!2870 = !DILocation(line: 1299, column: 25, scope: !2862)
!2871 = !DILocation(line: 1299, column: 27, scope: !2862, atomGroup: 13, atomRank: 1)
!2872 = !DILocation(line: 1300, column: 39, scope: !2862)
!2873 = !DILocation(line: 1300, column: 39, scope: !2862, atomGroup: 14, atomRank: 2)
!2874 = !DILocation(line: 1300, column: 25, scope: !2862)
!2875 = !DILocation(line: 1300, column: 27, scope: !2862, atomGroup: 14, atomRank: 1)
!2876 = !DILocation(line: 1301, column: 40, scope: !2862)
!2877 = !DILocation(line: 1301, column: 35, scope: !2862)
!2878 = !DILocation(line: 1301, column: 56, scope: !2862)
!2879 = !DILocation(line: 1301, column: 53, scope: !2862)
!2880 = !DILocation(line: 0, scope: !2283, inlinedAt: !2881)
!2881 = distinct !DILocation(line: 1301, column: 13, scope: !2862)
!2882 = !DILocation(line: 1123, column: 43, scope: !2283, inlinedAt: !2881, atomGroup: 1, atomRank: 2)
!2883 = !DILocation(line: 1127, column: 5, scope: !2283, inlinedAt: !2881, atomGroup: 89, atomRank: 1)
!2884 = !DILocation(line: 1128, column: 19, scope: !2296, inlinedAt: !2881)
!2885 = !DILocation(line: 1128, column: 13, scope: !2296, inlinedAt: !2881)
!2886 = !DILocation(line: 1128, column: 29, scope: !2296, inlinedAt: !2881)
!2887 = !DILocation(line: 1128, column: 24, scope: !2296, inlinedAt: !2881)
!2888 = !DILocation(line: 1128, column: 24, scope: !2296, inlinedAt: !2881, atomGroup: 5, atomRank: 2)
!2889 = !DILocation(line: 1128, column: 24, scope: !2296, inlinedAt: !2881, atomGroup: 5, atomRank: 1)
!2890 = !DILocation(line: 1129, column: 48, scope: !2295, inlinedAt: !2881)
!2891 = !DILocation(line: 1129, column: 64, scope: !2295, inlinedAt: !2881, atomGroup: 6, atomRank: 2)
!2892 = !DILocation(line: 0, scope: !2295, inlinedAt: !2881)
!2893 = !DILocation(line: 1131, column: 38, scope: !2301, inlinedAt: !2881)
!2894 = !DILocation(line: 1131, column: 31, scope: !2301, inlinedAt: !2881, atomGroup: 86, atomRank: 1)
!2895 = !DILocation(line: 1131, column: 13, scope: !2295, inlinedAt: !2881, atomGroup: 87, atomRank: 1)
!2896 = !DILocation(line: 1138, column: 25, scope: !2328, inlinedAt: !2881, atomGroup: 12, atomRank: 2)
!2897 = !DILocation(line: 0, scope: !2300, inlinedAt: !2881)
!2898 = !DILocation(line: 1140, column: 23, scope: !2331, inlinedAt: !2881, atomGroup: 13, atomRank: 2)
!2899 = !DILocation(line: 1140, column: 23, scope: !2331, inlinedAt: !2881, atomGroup: 13, atomRank: 1)
!2900 = !DILocation(line: 1142, column: 38, scope: !2334, inlinedAt: !2881)
!2901 = !DILocation(line: 1141, column: 21, scope: !2334, inlinedAt: !2881)
!2902 = !DILocation(line: 1143, column: 17, scope: !2334, inlinedAt: !2881)
!2903 = !DILocation(line: 1131, column: 48, scope: !2301, inlinedAt: !2881, atomGroup: 14, atomRank: 2)
!2904 = !DILocation(line: 1131, column: 33, scope: !2301, inlinedAt: !2881)
!2905 = !DILocation(line: 1131, column: 31, scope: !2301, inlinedAt: !2881, atomGroup: 8, atomRank: 1)
!2906 = !DILocation(line: 1131, column: 13, scope: !2295, inlinedAt: !2881, atomGroup: 9, atomRank: 1)
!2907 = distinct !{!2907, !2908, !2909}
!2908 = !DILocation(line: 1131, column: 13, scope: !2295, inlinedAt: !2881)
!2909 = !DILocation(line: 1144, column: 13, scope: !2295, inlinedAt: !2881)
!2910 = !DILocation(line: 1127, column: 37, scope: !2298, inlinedAt: !2881, atomGroup: 16, atomRank: 2)
!2911 = !DILocation(line: 1127, column: 25, scope: !2298, inlinedAt: !2881, atomGroup: 3, atomRank: 1)
!2912 = !DILocation(line: 1127, column: 5, scope: !2283, inlinedAt: !2881, atomGroup: 4, atomRank: 1)
!2913 = distinct !{!2913, !2914, !2915}
!2914 = !DILocation(line: 1127, column: 5, scope: !2283, inlinedAt: !2881)
!2915 = !DILocation(line: 1146, column: 5, scope: !2283, inlinedAt: !2881)
!2916 = !DILocation(line: 1302, column: 54, scope: !2862)
!2917 = !DILocation(line: 1302, column: 51, scope: !2862)
!2918 = !DILocation(line: 0, scope: !2354, inlinedAt: !2919)
!2919 = distinct !DILocation(line: 1302, column: 13, scope: !2862)
!2920 = !DILocation(line: 1151, column: 43, scope: !2354, inlinedAt: !2919, atomGroup: 1, atomRank: 2)
!2921 = !DILocation(line: 1154, column: 15, scope: !2363, inlinedAt: !2919)
!2922 = !DILocation(line: 1154, column: 9, scope: !2363, inlinedAt: !2919)
!2923 = !DILocation(line: 1154, column: 20, scope: !2363, inlinedAt: !2919)
!2924 = !DILocation(line: 1154, column: 20, scope: !2363, inlinedAt: !2919, atomGroup: 2, atomRank: 2)
!2925 = !DILocation(line: 1154, column: 20, scope: !2363, inlinedAt: !2919, atomGroup: 2, atomRank: 1)
!2926 = !DILocation(line: 1155, column: 43, scope: !2362, inlinedAt: !2919, atomGroup: 3, atomRank: 3)
!2927 = !DILocation(line: 1155, column: 42, scope: !2362, inlinedAt: !2919, atomGroup: 3, atomRank: 2)
!2928 = !DILocation(line: 0, scope: !2362, inlinedAt: !2919)
!2929 = !DILocation(line: 1156, column: 50, scope: !2362, inlinedAt: !2919, atomGroup: 4, atomRank: 2)
!2930 = !DILocation(line: 1158, column: 30, scope: !2379, inlinedAt: !2919)
!2931 = !DILocation(line: 1158, column: 23, scope: !2379, inlinedAt: !2919, atomGroup: 90, atomRank: 1)
!2932 = !DILocation(line: 1158, column: 9, scope: !2362, inlinedAt: !2919, atomGroup: 91, atomRank: 1)
!2933 = !DILocation(line: 1159, column: 34, scope: !2383, inlinedAt: !2919)
!2934 = !DILocation(line: 1159, column: 28, scope: !2383, inlinedAt: !2919)
!2935 = !DILocation(line: 1159, column: 13, scope: !2383, inlinedAt: !2919)
!2936 = !DILocation(line: 1159, column: 45, scope: !2383, inlinedAt: !2919)
!2937 = !DILocation(line: 1159, column: 45, scope: !2383, inlinedAt: !2919, atomGroup: 8, atomRank: 3)
!2938 = !DILocation(line: 1159, column: 45, scope: !2383, inlinedAt: !2919, atomGroup: 8, atomRank: 1)
!2939 = !DILocation(line: 1158, column: 38, scope: !2379, inlinedAt: !2919, atomGroup: 9, atomRank: 2)
!2940 = !DILocation(line: 1158, column: 25, scope: !2379, inlinedAt: !2919)
!2941 = !DILocation(line: 1158, column: 23, scope: !2379, inlinedAt: !2919, atomGroup: 6, atomRank: 1)
!2942 = !DILocation(line: 1158, column: 9, scope: !2362, inlinedAt: !2919, atomGroup: 7, atomRank: 1)
!2943 = distinct !{!2943, !2944, !2945}
!2944 = !DILocation(line: 1158, column: 9, scope: !2362, inlinedAt: !2919)
!2945 = !DILocation(line: 1160, column: 9, scope: !2362, inlinedAt: !2919)
!2946 = !DILocation(line: 1303, column: 22, scope: !2862)
!2947 = !DILocation(line: 1303, column: 22, scope: !2862, atomGroup: 15, atomRank: 2)
!2948 = !DILocation(line: 1303, column: 22, scope: !2862, atomGroup: 15, atomRank: 1)
!2949 = !DILocation(line: 1304, column: 23, scope: !2862)
!2950 = !DILocation(line: 1304, column: 23, scope: !2862, atomGroup: 16, atomRank: 2)
!2951 = !DILocation(line: 1304, column: 23, scope: !2862, atomGroup: 16, atomRank: 1)
!2952 = !DILocation(line: 1305, column: 9, scope: !2862)
!2953 = !DILocation(line: 1307, column: 1, scope: !2734, atomGroup: 17, atomRank: 1)
!2954 = !DISubprogram(name: "Vec3_Copy", scope: !228, file: !228, line: 50, type: !323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2955 = distinct !DISubprogram(name: "EftKiBlast_Draw", scope: !228, file: !228, line: 1310, type: !153, scopeLine: 1310, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2956, keyInstructions: true)
!2956 = !{!2957, !2958}
!2957 = !DILocalVariable(name: "task", arg: 1, scope: !2955, file: !228, line: 1310, type: !155)
!2958 = !DILocalVariable(name: "w", scope: !2955, file: !228, line: 1311, type: !2141)
!2959 = !DILocation(line: 0, scope: !2955)
!2960 = !DILocation(line: 1311, column: 43, scope: !2955)
!2961 = !DILocation(line: 1311, column: 43, scope: !2955, atomGroup: 1, atomRank: 2)
!2962 = !DILocation(line: 1313, column: 40, scope: !2963)
!2963 = distinct !DILexicalBlock(scope: !2955, file: !228, line: 1313, column: 9)
!2964 = !DILocation(line: 1313, column: 33, scope: !2963)
!2965 = !DILocation(line: 1313, column: 9, scope: !2963)
!2966 = !DILocation(line: 1316, column: 1, scope: !2955, atomGroup: 4, atomRank: 1)
!2967 = !DISubprogram(name: "BtlScene_IsEffectHidden", scope: !228, file: !228, line: 69, type: !1487, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2968 = distinct !DISubprogram(name: "EftKiBlastMgr_Init", scope: !228, file: !228, line: 1320, type: !1700, scopeLine: 1320, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2969, keyInstructions: true)
!2969 = !{!2970, !2971, !2972, !2973, !2974, !2975, !2976, !2977, !2978, !2980}
!2970 = !DILocalVariable(name: "task", arg: 1, scope: !2968, file: !228, line: 1320, type: !155)
!2971 = !DILocalVariable(name: "arg", arg: 2, scope: !2968, file: !228, line: 1320, type: !1586)
!2972 = !DILocalVariable(name: "mgr", scope: !2968, file: !228, line: 1321, type: !1706)
!2973 = !DILocalVariable(name: "set", scope: !2968, file: !228, line: 1322, type: !1711)
!2974 = !DILocalVariable(name: "pack", scope: !2968, file: !228, line: 1323, type: !173)
!2975 = !DILocalVariable(name: "idx", scope: !2968, file: !228, line: 1324, type: !34)
!2976 = !DILocalVariable(name: "count", scope: !2968, file: !228, line: 1325, type: !34)
!2977 = !DILocalVariable(name: "list", scope: !2968, file: !228, line: 1326, type: !94)
!2978 = !DILocalVariable(name: "__r2l13", scope: !2979, file: !228, line: 1328, type: !658)
!2979 = distinct !DILexicalBlock(scope: !2968, file: !228, line: 1328, column: 17)
!2980 = !DILocalVariable(name: "__r2l14", scope: !2979, file: !228, line: 1328, type: !34)
!2981 = !DILocation(line: 0, scope: !2968)
!2982 = !DILocation(line: 1321, column: 42, scope: !2968)
!2983 = !DILocation(line: 1321, column: 42, scope: !2968, atomGroup: 1, atomRank: 2)
!2984 = !DILocation(line: 0, scope: !2979)
!2985 = !DILocation(line: 1328, column: 87, scope: !2979, atomGroup: 4, atomRank: 2)
!2986 = !DILocation(line: 1328, column: 110, scope: !2979, atomGroup: 2, atomRank: 2)
!2987 = !DILocation(line: 1328, column: 16, scope: !2968, atomGroup: 2, atomRank: 2)
!2988 = !DILocation(line: 1328, column: 14, scope: !2968, atomGroup: 2, atomRank: 1)
!2989 = !DILocation(line: 1329, column: 5, scope: !2968)
!2990 = !DILocation(line: 1331, column: 16, scope: !2968, atomGroup: 6, atomRank: 2)
!2991 = !DILocation(line: 1332, column: 9, scope: !2992)
!2992 = distinct !DILexicalBlock(scope: !2968, file: !228, line: 1332, column: 9)
!2993 = !DILocation(line: 1332, column: 16, scope: !2992, atomGroup: 7, atomRank: 2)
!2994 = !DILocation(line: 1338, column: 38, scope: !2968)
!2995 = !DILocation(line: 1338, column: 12, scope: !2968, atomGroup: 11, atomRank: 3)
!2996 = !DILocation(line: 1338, column: 12, scope: !2968, atomGroup: 11, atomRank: 2)
!2997 = !DILocation(line: 1339, column: 10, scope: !2968)
!2998 = !DILocation(line: 1339, column: 15, scope: !2968, atomGroup: 12, atomRank: 1)
!2999 = !DILocation(line: 1340, column: 14, scope: !3000, atomGroup: 13, atomRank: 2)
!3000 = distinct !DILexicalBlock(scope: !2968, file: !228, line: 1340, column: 9)
!3001 = !DILocation(line: 1340, column: 14, scope: !3000, atomGroup: 13, atomRank: 1)
!3002 = !DILocation(line: 1341, column: 28, scope: !3003)
!3003 = distinct !DILexicalBlock(scope: !3000, file: !228, line: 1340, column: 20)
!3004 = !DILocation(line: 1341, column: 9, scope: !3003)
!3005 = !DILocation(line: 1342, column: 5, scope: !3003)
!3006 = !DILocation(line: 1343, column: 12, scope: !2968, atomGroup: 14, atomRank: 3)
!3007 = !DILocation(line: 1344, column: 21, scope: !2968)
!3008 = !DILocation(line: 1344, column: 29, scope: !2968)
!3009 = !DILocation(line: 1344, column: 5, scope: !2968)
!3010 = !DILocation(line: 1345, column: 1, scope: !2968, atomGroup: 15, atomRank: 1)
!3011 = distinct !DISubprogram(name: "EftKiBlastMgr_Term", scope: !228, file: !228, line: 1348, type: !153, scopeLine: 1348, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3012, keyInstructions: true)
!3012 = !{!3013, !3014, !3015, !3019}
!3013 = !DILocalVariable(name: "task", arg: 1, scope: !3011, file: !228, line: 1348, type: !155)
!3014 = !DILocalVariable(name: "mgr", scope: !3011, file: !228, line: 1349, type: !1706)
!3015 = !DILocalVariable(name: "__r2l15", scope: !3016, file: !228, line: 1355, type: !1711)
!3016 = distinct !DILexicalBlock(scope: !3017, file: !228, line: 1355, column: 10)
!3017 = distinct !DILexicalBlock(scope: !3018, file: !228, line: 1354, column: 24)
!3018 = distinct !DILexicalBlock(scope: !3011, file: !228, line: 1354, column: 9)
!3019 = !DILocalVariable(name: "__r2l16", scope: !3016, file: !228, line: 1355, type: !34)
!3020 = !DILocation(line: 0, scope: !3011)
!3021 = !DILocation(line: 1349, column: 42, scope: !3011)
!3022 = !DILocation(line: 1349, column: 42, scope: !3011, atomGroup: 1, atomRank: 2)
!3023 = !DILocation(line: 1351, column: 14, scope: !3024)
!3024 = distinct !DILexicalBlock(scope: !3011, file: !228, line: 1351, column: 9)
!3025 = !DILocation(line: 1351, column: 19, scope: !3024)
!3026 = !DILocation(line: 1351, column: 24, scope: !3024, atomGroup: 2, atomRank: 2)
!3027 = !DILocation(line: 1351, column: 24, scope: !3024, atomGroup: 2, atomRank: 1)
!3028 = !DILocation(line: 1352, column: 25, scope: !3029)
!3029 = distinct !DILexicalBlock(scope: !3024, file: !228, line: 1351, column: 30)
!3030 = !DILocation(line: 1352, column: 9, scope: !3029)
!3031 = !DILocation(line: 1354, column: 14, scope: !3018)
!3032 = !DILocation(line: 1353, column: 5, scope: !3029)
!3033 = !DILocation(line: 1354, column: 18, scope: !3018, atomGroup: 3, atomRank: 2)
!3034 = !DILocation(line: 1354, column: 18, scope: !3018, atomGroup: 3, atomRank: 1)
!3035 = !DILocation(line: 0, scope: !3016)
!3036 = !DILocation(line: 1355, column: 69, scope: !3016, atomGroup: 5, atomRank: 2)
!3037 = !DILocation(line: 1355, column: 114, scope: !3016)
!3038 = !DILocation(line: 1355, column: 92, scope: !3016)
!3039 = !DILocation(line: 1356, column: 5, scope: !3017)
!3040 = !DILocation(line: 1357, column: 1, scope: !3011, atomGroup: 6, atomRank: 1)
!3041 = distinct !DISubprogram(name: "EftKiBlastMgr_Update", scope: !228, file: !228, line: 1360, type: !153, scopeLine: 1360, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3042, keyInstructions: true)
!3042 = !{!3043, !3044}
!3043 = !DILocalVariable(name: "task", arg: 1, scope: !3041, file: !228, line: 1360, type: !155)
!3044 = !DILocalVariable(name: "mgr", scope: !3041, file: !228, line: 1361, type: !1706)
!3045 = !DILocation(line: 0, scope: !3041)
!3046 = !DILocation(line: 1361, column: 42, scope: !3041)
!3047 = !DILocation(line: 1361, column: 42, scope: !3041, atomGroup: 1, atomRank: 2)
!3048 = !DILocation(line: 1363, column: 14, scope: !3049)
!3049 = distinct !DILexicalBlock(scope: !3041, file: !228, line: 1363, column: 9)
!3050 = !DILocation(line: 1363, column: 19, scope: !3049)
!3051 = !DILocation(line: 1363, column: 24, scope: !3049, atomGroup: 2, atomRank: 2)
!3052 = !DILocation(line: 1363, column: 24, scope: !3049, atomGroup: 2, atomRank: 1)
!3053 = !DILocation(line: 1364, column: 28, scope: !3054)
!3054 = distinct !DILexicalBlock(scope: !3049, file: !228, line: 1363, column: 30)
!3055 = !DILocation(line: 1364, column: 9, scope: !3054)
!3056 = !DILocation(line: 1365, column: 5, scope: !3054)
!3057 = !DILocation(line: 1366, column: 1, scope: !3041, atomGroup: 3, atomRank: 1)
!3058 = distinct !DISubprogram(name: "EftKiBlast_Fire", scope: !228, file: !228, line: 1370, type: !3059, scopeLine: 1370, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3061, keyInstructions: true)
!3059 = !DISubroutineType(types: !3060)
!3060 = !{null, !179}
!3061 = !{!3062, !3063}
!3062 = !DILocalVariable(name: "arg", arg: 1, scope: !3058, file: !228, line: 1370, type: !179)
!3063 = !DILocalVariable(name: "list", scope: !3058, file: !228, line: 1371, type: !94)
!3064 = !DILocation(line: 0, scope: !3058)
!3065 = !DILocation(line: 1371, column: 54, scope: !3058)
!3066 = !DILocation(line: 1371, column: 50, scope: !3058)
!3067 = !DILocation(line: 1371, column: 65, scope: !3058)
!3068 = !DILocation(line: 1371, column: 70, scope: !3058)
!3069 = !DILocation(line: 1371, column: 61, scope: !3058)
!3070 = !DILocation(line: 1371, column: 34, scope: !3058, atomGroup: 1, atomRank: 3)
!3071 = !DILocation(line: 1371, column: 34, scope: !3058, atomGroup: 1, atomRank: 2)
!3072 = !DILocation(line: 1373, column: 14, scope: !3073, atomGroup: 2, atomRank: 2)
!3073 = distinct !DILexicalBlock(scope: !3058, file: !228, line: 1373, column: 9)
!3074 = !DILocation(line: 1373, column: 14, scope: !3073, atomGroup: 2, atomRank: 1)
!3075 = !DILocation(line: 1374, column: 9, scope: !3076)
!3076 = distinct !DILexicalBlock(scope: !3073, file: !228, line: 1373, column: 20)
!3077 = !DILocation(line: 1375, column: 5, scope: !3076)
!3078 = !DILocation(line: 1376, column: 1, scope: !3058, atomGroup: 3, atomRank: 1)
!3079 = distinct !DISubprogram(name: "EftKiBlast_Ret1A", scope: !228, file: !228, line: 1379, type: !332, scopeLine: 1379, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3080 = !DILocation(line: 1380, column: 5, scope: !3079, atomGroup: 1, atomRank: 1)
!3081 = distinct !DISubprogram(name: "EftKiBlast_Ret1B", scope: !228, file: !228, line: 1384, type: !332, scopeLine: 1384, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3082 = !DILocation(line: 1385, column: 5, scope: !3081, atomGroup: 1, atomRank: 1)
!3083 = distinct !DISubprogram(name: "EftBlastCharge_SpawnParts", scope: !228, file: !228, line: 1391, type: !1228, scopeLine: 1391, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3084, keyInstructions: true)
!3084 = !{!3085, !3086, !3087, !3088, !3114, !3115, !3116, !3121}
!3085 = !DILocalVariable(name: "objId", arg: 1, scope: !3083, file: !228, line: 1391, type: !34)
!3086 = !DILocalVariable(name: "task", arg: 2, scope: !3083, file: !228, line: 1391, type: !155)
!3087 = !DILocalVariable(name: "set", arg: 3, scope: !3083, file: !228, line: 1391, type: !1230)
!3088 = !DILocalVariable(name: "w", scope: !3083, file: !228, line: 1392, type: !3089)
!3089 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3090, size: 32)
!3090 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBlastCharge", file: !11, line: 369, baseType: !3091)
!3091 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBlastCharge", file: !11, line: 355, size: 11264, elements: !3092)
!3092 = !{!3093, !3094, !3095, !3104, !3105, !3106, !3107, !3108, !3109, !3110, !3111, !3112, !3113}
!3093 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3091, file: !11, line: 356, baseType: !15, size: 128, align: 128)
!3094 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !3091, file: !11, line: 357, baseType: !15, size: 128, align: 128, offset: 128)
!3095 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !3091, file: !11, line: 358, baseType: !3096, size: 256, offset: 256)
!3096 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBlastChargeArg", file: !11, line: 348, baseType: !3097)
!3097 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBlastChargeArg", file: !11, line: 342, size: 256, elements: !3098)
!3098 = !{!3099, !3100, !3101, !3102, !3103}
!3099 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3097, file: !11, line: 343, baseType: !15, size: 128, align: 128)
!3100 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !3097, file: !11, line: 344, baseType: !34, size: 32, offset: 128)
!3101 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !3097, file: !11, line: 345, baseType: !34, size: 32, offset: 160)
!3102 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !3097, file: !11, line: 346, baseType: !34, size: 32, offset: 192)
!3103 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !3097, file: !11, line: 347, baseType: !34, size: 32, offset: 224)
!3104 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !3091, file: !11, line: 359, baseType: !904, size: 32, offset: 512)
!3105 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !3091, file: !11, line: 360, baseType: !937, size: 5728, offset: 544)
!3106 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !3091, file: !11, line: 361, baseType: !953, size: 4736, offset: 6272)
!3107 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3091, file: !11, line: 362, baseType: !253, size: 32, offset: 11008)
!3108 = !DIDerivedType(tag: DW_TAG_member, name: "unk564", scope: !3091, file: !11, line: 363, baseType: !34, size: 32, offset: 11040)
!3109 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !3091, file: !11, line: 364, baseType: !22, size: 32, offset: 11072)
!3110 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !3091, file: !11, line: 365, baseType: !253, size: 32, offset: 11104)
!3111 = !DIDerivedType(tag: DW_TAG_member, name: "unk570", scope: !3091, file: !11, line: 366, baseType: !22, size: 32, offset: 11136)
!3112 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !3091, file: !11, line: 367, baseType: !22, size: 32, offset: 11168)
!3113 = !DIDerivedType(tag: DW_TAG_member, name: "unk578", scope: !3091, file: !11, line: 368, baseType: !78, size: 64, offset: 11200)
!3114 = !DILocalVariable(name: "part", scope: !3083, file: !228, line: 1393, type: !34)
!3115 = !DILocalVariable(name: "sub", scope: !3083, file: !228, line: 1394, type: !34)
!3116 = !DILocalVariable(name: "def", scope: !3117, file: !228, line: 1398, type: !918)
!3117 = distinct !DILexicalBlock(scope: !3118, file: !228, line: 1397, column: 39)
!3118 = distinct !DILexicalBlock(scope: !3119, file: !228, line: 1397, column: 13)
!3119 = distinct !DILexicalBlock(scope: !3120, file: !228, line: 1396, column: 41)
!3120 = distinct !DILexicalBlock(scope: !3083, file: !228, line: 1396, column: 5)
!3121 = !DILocalVariable(name: "f", scope: !3122, file: !228, line: 1401, type: !34)
!3122 = distinct !DILexicalBlock(scope: !3123, file: !228, line: 1400, column: 52)
!3123 = distinct !DILexicalBlock(scope: !3117, file: !228, line: 1400, column: 13)
!3124 = !DILocation(line: 0, scope: !3083)
!3125 = !DILocation(line: 1392, column: 47, scope: !3083)
!3126 = !DILocation(line: 1392, column: 47, scope: !3083, atomGroup: 1, atomRank: 2)
!3127 = !DILocation(line: 1396, column: 5, scope: !3083, atomGroup: 95, atomRank: 1)
!3128 = !DILocation(line: 1397, column: 19, scope: !3118)
!3129 = !DILocation(line: 1397, column: 13, scope: !3118)
!3130 = !DILocation(line: 1397, column: 29, scope: !3118)
!3131 = !DILocation(line: 1397, column: 24, scope: !3118)
!3132 = !DILocation(line: 1397, column: 24, scope: !3118, atomGroup: 5, atomRank: 2)
!3133 = !DILocation(line: 1397, column: 24, scope: !3118, atomGroup: 5, atomRank: 1)
!3134 = !DILocation(line: 1398, column: 48, scope: !3117)
!3135 = !DILocation(line: 1398, column: 64, scope: !3117, atomGroup: 6, atomRank: 2)
!3136 = !DILocation(line: 0, scope: !3117)
!3137 = !DILocation(line: 1400, column: 38, scope: !3123)
!3138 = !DILocation(line: 1400, column: 31, scope: !3123, atomGroup: 92, atomRank: 1)
!3139 = !DILocation(line: 1400, column: 13, scope: !3117, atomGroup: 93, atomRank: 1)
!3140 = !DILocation(line: 1401, column: 87, scope: !3122)
!3141 = !DILocation(line: 1401, column: 93, scope: !3122)
!3142 = !DILocation(line: 1402, column: 53, scope: !3122)
!3143 = !DILocation(line: 1401, column: 25, scope: !3122, atomGroup: 10, atomRank: 2)
!3144 = !DILocation(line: 0, scope: !3122)
!3145 = !DILocation(line: 1404, column: 23, scope: !3146, atomGroup: 11, atomRank: 2)
!3146 = distinct !DILexicalBlock(scope: !3122, file: !228, line: 1404, column: 21)
!3147 = !DILocation(line: 1404, column: 23, scope: !3146, atomGroup: 11, atomRank: 1)
!3148 = !DILocation(line: 1405, column: 110, scope: !3149)
!3149 = distinct !DILexicalBlock(scope: !3146, file: !228, line: 1404, column: 29)
!3150 = !DILocation(line: 1405, column: 21, scope: !3149)
!3151 = !DILocation(line: 1406, column: 17, scope: !3149)
!3152 = !DILocation(line: 1400, column: 48, scope: !3123, atomGroup: 12, atomRank: 2)
!3153 = !DILocation(line: 1400, column: 33, scope: !3123)
!3154 = !DILocation(line: 1400, column: 31, scope: !3123, atomGroup: 8, atomRank: 1)
!3155 = !DILocation(line: 1400, column: 13, scope: !3117, atomGroup: 9, atomRank: 1)
!3156 = distinct !{!3156, !3157, !3158}
!3157 = !DILocation(line: 1400, column: 13, scope: !3117)
!3158 = !DILocation(line: 1407, column: 13, scope: !3117)
!3159 = !DILocation(line: 1396, column: 37, scope: !3120, atomGroup: 14, atomRank: 2)
!3160 = !DILocation(line: 1396, column: 25, scope: !3120, atomGroup: 3, atomRank: 1)
!3161 = !DILocation(line: 1396, column: 5, scope: !3083, atomGroup: 4, atomRank: 1)
!3162 = distinct !{!3162, !3163, !3164}
!3163 = !DILocation(line: 1396, column: 5, scope: !3083)
!3164 = !DILocation(line: 1409, column: 5, scope: !3083)
!3165 = !DILocation(line: 1410, column: 1, scope: !3083, atomGroup: 16, atomRank: 1)
!3166 = distinct !DISubprogram(name: "EftBlastCharge_Init", scope: !228, file: !228, line: 1413, type: !3167, scopeLine: 1413, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3170, keyInstructions: true)
!3167 = !DISubroutineType(types: !3168)
!3168 = !{null, !155, !3169}
!3169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3096, size: 64)
!3170 = !{!3171, !3172, !3173, !3174, !3175}
!3171 = !DILocalVariable(name: "task", arg: 1, scope: !3166, file: !228, line: 1413, type: !155)
!3172 = !DILocalVariable(name: "arg", arg: 2, scope: !3166, file: !228, line: 1413, type: !3169)
!3173 = !DILocalVariable(name: "mgr", scope: !3166, file: !228, line: 1414, type: !1706)
!3174 = !DILocalVariable(name: "w", scope: !3166, file: !228, line: 1415, type: !3089)
!3175 = !DILocalVariable(name: "set", scope: !3166, file: !228, line: 1416, type: !904)
!3176 = !DILocation(line: 0, scope: !3166)
!3177 = !DILocation(line: 1414, column: 36, scope: !3166)
!3178 = !DILocation(line: 1414, column: 61, scope: !3166)
!3179 = !DILocation(line: 1414, column: 61, scope: !3166, atomGroup: 1, atomRank: 2)
!3180 = !DILocation(line: 1415, column: 47, scope: !3166)
!3181 = !DILocation(line: 1415, column: 47, scope: !3166, atomGroup: 2, atomRank: 2)
!3182 = !DILocation(line: 1416, column: 42, scope: !3166)
!3183 = !DILocation(line: 1418, column: 12, scope: !3166)
!3184 = !DILocation(line: 1418, column: 5, scope: !3166)
!3185 = !DILocation(line: 1419, column: 8, scope: !3166)
!3186 = !DILocation(line: 1419, column: 14, scope: !3166, atomGroup: 4, atomRank: 1)
!3187 = !DILocation(line: 1420, column: 32, scope: !3166)
!3188 = !DILocation(line: 1420, column: 44, scope: !3166)
!3189 = !DILocation(line: 1420, column: 5, scope: !3166)
!3190 = !DILocation(line: 1421, column: 19, scope: !3166)
!3191 = !DILocation(line: 1421, column: 15, scope: !3166)
!3192 = !DILocation(line: 1421, column: 24, scope: !3166)
!3193 = !DILocation(line: 1421, column: 5, scope: !3166)
!3194 = !DILocation(line: 1422, column: 8, scope: !3166)
!3195 = !DILocation(line: 1422, column: 14, scope: !3166)
!3196 = !DILocation(line: 1422, column: 14, scope: !3166, atomGroup: 5, atomRank: 2)
!3197 = !DILocation(line: 1422, column: 14, scope: !3166, atomGroup: 5, atomRank: 1)
!3198 = !DILocation(line: 1423, column: 42, scope: !3166)
!3199 = !DILocation(line: 1423, column: 16, scope: !3166)
!3200 = !DILocation(line: 1423, column: 49, scope: !3166, atomGroup: 6, atomRank: 2)
!3201 = !DILocation(line: 1423, column: 8, scope: !3166)
!3202 = !DILocation(line: 1424, column: 18, scope: !3203, atomGroup: 7, atomRank: 2)
!3203 = distinct !DILexicalBlock(scope: !3166, file: !228, line: 1424, column: 9)
!3204 = !DILocation(line: 1424, column: 18, scope: !3203, atomGroup: 7, atomRank: 1)
!3205 = !DILocation(line: 1427, column: 24, scope: !3166)
!3206 = !DILocation(line: 1427, column: 24, scope: !3166, atomGroup: 9, atomRank: 2)
!3207 = !DILocation(line: 1427, column: 8, scope: !3166)
!3208 = !DILocation(line: 1427, column: 15, scope: !3166, atomGroup: 9, atomRank: 1)
!3209 = !DILocation(line: 1428, column: 8, scope: !3166)
!3210 = !DILocation(line: 1428, column: 12, scope: !3166, atomGroup: 10, atomRank: 1)
!3211 = !DILocation(line: 1429, column: 13, scope: !3212, atomGroup: 11, atomRank: 2)
!3212 = distinct !DILexicalBlock(scope: !3166, file: !228, line: 1429, column: 9)
!3213 = !DILocation(line: 1429, column: 13, scope: !3212, atomGroup: 11, atomRank: 1)
!3214 = !DILocation(line: 1430, column: 9, scope: !3215)
!3215 = distinct !DILexicalBlock(scope: !3212, file: !228, line: 1429, column: 19)
!3216 = !DILocation(line: 1431, column: 9, scope: !3215, atomGroup: 12, atomRank: 1)
!3217 = !DILocation(line: 1433, column: 23, scope: !3166)
!3218 = !DILocation(line: 1433, column: 32, scope: !3166)
!3219 = !DILocation(line: 1433, column: 28, scope: !3166)
!3220 = !DILocation(line: 1433, column: 5, scope: !3166)
!3221 = !DILocation(line: 1434, column: 8, scope: !3166)
!3222 = !DILocation(line: 1434, column: 13, scope: !3166)
!3223 = !DILocation(line: 1434, column: 13, scope: !3166, atomGroup: 13, atomRank: 2)
!3224 = !DILocation(line: 1434, column: 13, scope: !3166, atomGroup: 13, atomRank: 1)
!3225 = !DILocation(line: 1435, column: 25, scope: !3166)
!3226 = !DILocation(line: 1435, column: 21, scope: !3166)
!3227 = !DILocation(line: 1435, column: 40, scope: !3166)
!3228 = !DILocation(line: 1435, column: 5, scope: !3166)
!3229 = !DILocation(line: 1436, column: 39, scope: !3166)
!3230 = !DILocation(line: 1436, column: 36, scope: !3166)
!3231 = !DILocation(line: 1436, column: 15, scope: !3166, atomGroup: 14, atomRank: 3)
!3232 = !DILocation(line: 1436, column: 15, scope: !3166, atomGroup: 14, atomRank: 2)
!3233 = !DILocation(line: 1436, column: 8, scope: !3166)
!3234 = !DILocation(line: 1436, column: 13, scope: !3166, atomGroup: 14, atomRank: 1)
!3235 = !DILocation(line: 1437, column: 38, scope: !3166)
!3236 = !DILocation(line: 1437, column: 44, scope: !3166, atomGroup: 15, atomRank: 2)
!3237 = !DILocation(line: 1437, column: 32, scope: !3166, atomGroup: 15, atomRank: 1)
!3238 = !DILocation(line: 1437, column: 82, scope: !3166)
!3239 = !DILocation(line: 1437, column: 84, scope: !3166, atomGroup: 16, atomRank: 2)
!3240 = !DILocation(line: 1437, column: 59, scope: !3166, atomGroup: 16, atomRank: 1)
!3241 = !DILocation(line: 1437, column: 118, scope: !3166)
!3242 = !DILocation(line: 1437, column: 59, scope: !3166)
!3243 = !DILocation(line: 1437, column: 32, scope: !3166)
!3244 = !DILocation(line: 1437, column: 5, scope: !3166)
!3245 = !DILocation(line: 1438, column: 1, scope: !3166)
!3246 = !DILocation(line: 1438, column: 1, scope: !3166, atomGroup: 17, atomRank: 1)
!3247 = distinct !DISubprogram(name: "EftBlastCharge_Term", scope: !228, file: !228, line: 1441, type: !153, scopeLine: 1441, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3248, keyInstructions: true)
!3248 = !{!3249, !3250, !3251}
!3249 = !DILocalVariable(name: "task", arg: 1, scope: !3247, file: !228, line: 1441, type: !155)
!3250 = !DILocalVariable(name: "w", scope: !3247, file: !228, line: 1442, type: !3089)
!3251 = !DILocalVariable(name: "arg", scope: !3247, file: !228, line: 1443, type: !3252)
!3252 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3096, size: 32)
!3253 = !DILocation(line: 0, scope: !3247)
!3254 = !DILocation(line: 1442, column: 47, scope: !3247)
!3255 = !DILocation(line: 1442, column: 47, scope: !3247, atomGroup: 1, atomRank: 2)
!3256 = !DILocation(line: 1445, column: 12, scope: !3257)
!3257 = distinct !DILexicalBlock(scope: !3247, file: !228, line: 1445, column: 9)
!3258 = !DILocation(line: 1445, column: 16, scope: !3257, atomGroup: 3, atomRank: 2)
!3259 = !DILocation(line: 1445, column: 16, scope: !3257, atomGroup: 3, atomRank: 1)
!3260 = !DILocation(line: 1446, column: 27, scope: !3261)
!3261 = distinct !DILexicalBlock(scope: !3257, file: !228, line: 1445, column: 22)
!3262 = !DILocation(line: 1446, column: 39, scope: !3261)
!3263 = !DILocation(line: 1446, column: 35, scope: !3261)
!3264 = !DILocation(line: 1446, column: 9, scope: !3261)
!3265 = !DILocation(line: 1447, column: 5, scope: !3261)
!3266 = !DILocation(line: 1448, column: 29, scope: !3247)
!3267 = !DILocation(line: 1448, column: 5, scope: !3247)
!3268 = !DILocation(line: 1449, column: 1, scope: !3247, atomGroup: 4, atomRank: 1)
!3269 = !DISubprogram(name: "EftCharSlot_Clear1", scope: !228, file: !228, line: 134, type: !346, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3270 = distinct !DISubprogram(name: "EftBlastCharge_Update", scope: !228, file: !228, line: 1453, type: !153, scopeLine: 1453, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3271, keyInstructions: true)
!3271 = !{!3272, !3273, !3274, !3275}
!3272 = !DILocalVariable(name: "task", arg: 1, scope: !3270, file: !228, line: 1453, type: !155)
!3273 = !DILocalVariable(name: "w", scope: !3270, file: !228, line: 1454, type: !3089)
!3274 = !DILocalVariable(name: "arg", scope: !3270, file: !228, line: 1455, type: !3252)
!3275 = !DILocalVariable(name: "dead", scope: !3270, file: !228, line: 1456, type: !34)
!3276 = !DILocation(line: 0, scope: !3270)
!3277 = !DILocation(line: 1454, column: 47, scope: !3270)
!3278 = !DILocation(line: 1454, column: 47, scope: !3270, atomGroup: 1, atomRank: 2)
!3279 = !DILocation(line: 1458, column: 12, scope: !3280)
!3280 = distinct !DILexicalBlock(scope: !3270, file: !228, line: 1458, column: 9)
!3281 = !DILocation(line: 1458, column: 16, scope: !3280, atomGroup: 3, atomRank: 2)
!3282 = !DILocation(line: 1458, column: 16, scope: !3280, atomGroup: 3, atomRank: 1)
!3283 = !DILocation(line: 1459, column: 9, scope: !3284)
!3284 = distinct !DILexicalBlock(scope: !3280, file: !228, line: 1458, column: 22)
!3285 = !DILocation(line: 1460, column: 9, scope: !3284, atomGroup: 4, atomRank: 1)
!3286 = !DILocation(line: 1462, column: 40, scope: !3287)
!3287 = distinct !DILexicalBlock(scope: !3270, file: !228, line: 1462, column: 9)
!3288 = !DILocation(line: 1462, column: 10, scope: !3287)
!3289 = !DILocation(line: 1462, column: 10, scope: !3287, atomGroup: 5, atomRank: 2)
!3290 = !DILocation(line: 1464, column: 9, scope: !3287, atomGroup: 5, atomRank: 1)
!3291 = !DILocation(line: 1464, column: 44, scope: !3287)
!3292 = !DILocation(line: 1464, column: 12, scope: !3287)
!3293 = !DILocation(line: 1464, column: 12, scope: !3287, atomGroup: 6, atomRank: 2)
!3294 = !DILocation(line: 1464, column: 9, scope: !3287, atomGroup: 6, atomRank: 1)
!3295 = !DILocation(line: 1467, column: 36, scope: !3296)
!3296 = distinct !DILexicalBlock(scope: !3287, file: !228, line: 1466, column: 7)
!3297 = !DILocation(line: 1467, column: 48, scope: !3296)
!3298 = !DILocation(line: 1467, column: 54, scope: !3296)
!3299 = !DILocation(line: 1467, column: 9, scope: !3296)
!3300 = !DILocation(line: 1468, column: 42, scope: !3296)
!3301 = !DILocation(line: 1468, column: 53, scope: !3296)
!3302 = !DILocation(line: 1468, column: 49, scope: !3296)
!3303 = !DILocation(line: 1468, column: 9, scope: !3296)
!3304 = !DILocation(line: 1469, column: 42, scope: !3296)
!3305 = !DILocation(line: 1469, column: 58, scope: !3296)
!3306 = !DILocation(line: 1469, column: 55, scope: !3296)
!3307 = !DILocation(line: 1469, column: 9, scope: !3296)
!3308 = !DILocation(line: 1470, column: 48, scope: !3309)
!3309 = distinct !DILexicalBlock(scope: !3296, file: !228, line: 1470, column: 13)
!3310 = !DILocation(line: 1470, column: 14, scope: !3309)
!3311 = !DILocation(line: 1470, column: 14, scope: !3309, atomGroup: 7, atomRank: 2)
!3312 = !DILocation(line: 1472, column: 13, scope: !3309, atomGroup: 7, atomRank: 1)
!3313 = !DILocation(line: 1472, column: 49, scope: !3309)
!3314 = !DILocation(line: 1472, column: 17, scope: !3309)
!3315 = !DILocation(line: 1472, column: 17, scope: !3309, atomGroup: 8, atomRank: 2)
!3316 = !DILocation(line: 1472, column: 13, scope: !3309, atomGroup: 8, atomRank: 1)
!3317 = !DILocation(line: 1475, column: 16, scope: !3318)
!3318 = distinct !DILexicalBlock(scope: !3309, file: !228, line: 1474, column: 11)
!3319 = !DILocation(line: 1475, column: 22, scope: !3318)
!3320 = !DILocation(line: 1475, column: 22, scope: !3318, atomGroup: 9, atomRank: 2)
!3321 = !DILocation(line: 1475, column: 22, scope: !3318, atomGroup: 9, atomRank: 1)
!3322 = !DILocation(line: 1476, column: 9, scope: !3318)
!3323 = !DILocation(line: 1478, column: 12, scope: !3324)
!3324 = distinct !DILexicalBlock(scope: !3270, file: !228, line: 1478, column: 9)
!3325 = !DILocation(line: 1478, column: 18, scope: !3324)
!3326 = !DILocation(line: 1478, column: 18, scope: !3324, atomGroup: 10, atomRank: 2)
!3327 = !DILocation(line: 1478, column: 18, scope: !3324, atomGroup: 10, atomRank: 1)
!3328 = !DILocation(line: 1479, column: 9, scope: !3329)
!3329 = distinct !DILexicalBlock(scope: !3324, file: !228, line: 1478, column: 25)
!3330 = !DILocation(line: 1481, column: 5, scope: !3329)
!3331 = !DILocation(line: 1481, column: 25, scope: !3332)
!3332 = distinct !DILexicalBlock(scope: !3324, file: !228, line: 1481, column: 16)
!3333 = !DILocation(line: 1481, column: 25, scope: !3332, atomGroup: 12, atomRank: 2)
!3334 = !DILocation(line: 1481, column: 25, scope: !3332, atomGroup: 12, atomRank: 1)
!3335 = !DILocation(line: 1482, column: 42, scope: !3336)
!3336 = distinct !DILexicalBlock(scope: !3332, file: !228, line: 1481, column: 32)
!3337 = !DILocation(line: 1482, column: 58, scope: !3336)
!3338 = !DILocation(line: 1482, column: 55, scope: !3336)
!3339 = !DILocation(line: 1482, column: 9, scope: !3336)
!3340 = !DILocation(line: 1483, column: 18, scope: !3336)
!3341 = !DILocation(line: 1483, column: 18, scope: !3336, atomGroup: 13, atomRank: 2)
!3342 = !DILocation(line: 1483, column: 18, scope: !3336, atomGroup: 13, atomRank: 1)
!3343 = !DILocation(line: 1484, column: 5, scope: !3336)
!3344 = !DILocation(line: 1485, column: 1, scope: !3270, atomGroup: 14, atomRank: 1)
!3345 = !DISubprogram(name: "Port_StoryChargeHandActive", scope: !228, file: !228, line: 3, type: !3346, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3346 = !DISubroutineType(types: !3347)
!3347 = !{!35, !35}
!3348 = !DISubprogram(name: "BtlCharApi_IsChargingKiBlast", scope: !228, file: !228, line: 81, type: !238, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3349 = distinct !DISubprogram(name: "EftBlastCharge_Reset", scope: !228, file: !228, line: 1488, type: !153, scopeLine: 1488, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3350, keyInstructions: true)
!3350 = !{!3351}
!3351 = !DILocalVariable(name: "task", arg: 1, scope: !3349, file: !228, line: 1488, type: !155)
!3352 = !DILocation(line: 0, scope: !3349)
!3353 = !DILocation(line: 1489, column: 5, scope: !3349)
!3354 = !DILocation(line: 1490, column: 1, scope: !3349, atomGroup: 1, atomRank: 1)
!3355 = distinct !DISubprogram(name: "EftBlastCharge_PostUpdate", scope: !228, file: !228, line: 1493, type: !153, scopeLine: 1493, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3356, keyInstructions: true)
!3356 = !{!3357, !3358}
!3357 = !DILocalVariable(name: "task", arg: 1, scope: !3355, file: !228, line: 1493, type: !155)
!3358 = !DILocalVariable(name: "w", scope: !3355, file: !228, line: 1494, type: !3089)
!3359 = !DILocation(line: 0, scope: !3355)
!3360 = !DILocation(line: 1494, column: 47, scope: !3355)
!3361 = !DILocation(line: 1494, column: 47, scope: !3355, atomGroup: 1, atomRank: 2)
!3362 = !DILocation(line: 1496, column: 12, scope: !3363)
!3363 = distinct !DILexicalBlock(scope: !3355, file: !228, line: 1496, column: 9)
!3364 = !DILocation(line: 1496, column: 18, scope: !3363)
!3365 = !DILocation(line: 1496, column: 18, scope: !3363, atomGroup: 2, atomRank: 2)
!3366 = !DILocation(line: 1496, column: 18, scope: !3363, atomGroup: 2, atomRank: 1)
!3367 = !DILocation(line: 1497, column: 32, scope: !3368)
!3368 = distinct !DILexicalBlock(scope: !3363, file: !228, line: 1496, column: 25)
!3369 = !DILocation(line: 1497, column: 29, scope: !3368)
!3370 = !DILocation(line: 1497, column: 41, scope: !3368)
!3371 = !DILocation(line: 1497, column: 37, scope: !3368)
!3372 = !DILocation(line: 1497, column: 9, scope: !3368)
!3373 = !DILocation(line: 1498, column: 12, scope: !3368)
!3374 = !DILocation(line: 1498, column: 17, scope: !3368, atomGroup: 3, atomRank: 1)
!3375 = !DILocation(line: 1500, column: 14, scope: !3355)
!3376 = !DILocation(line: 1499, column: 5, scope: !3368)
!3377 = !DILocation(line: 1500, column: 14, scope: !3355, atomGroup: 4, atomRank: 2)
!3378 = !DILocation(line: 1500, column: 14, scope: !3355, atomGroup: 4, atomRank: 1)
!3379 = !DILocation(line: 1501, column: 1, scope: !3355, atomGroup: 5, atomRank: 1)
!3380 = distinct !DISubprogram(name: "EftBlastCharge_Draw", scope: !228, file: !228, line: 1504, type: !700, scopeLine: 1504, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3381 = !DILocation(line: 1505, column: 1, scope: !3380, atomGroup: 1, atomRank: 1)
!3382 = distinct !DISubprogram(name: "EftBlastChargeMgr_Init", scope: !228, file: !228, line: 1508, type: !1700, scopeLine: 1508, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3383, keyInstructions: true)
!3383 = !{!3384, !3385, !3386, !3387, !3388, !3389, !3390, !3392}
!3384 = !DILocalVariable(name: "task", arg: 1, scope: !3382, file: !228, line: 1508, type: !155)
!3385 = !DILocalVariable(name: "arg", arg: 2, scope: !3382, file: !228, line: 1508, type: !1586)
!3386 = !DILocalVariable(name: "mgr", scope: !3382, file: !228, line: 1509, type: !1706)
!3387 = !DILocalVariable(name: "set", scope: !3382, file: !228, line: 1510, type: !1711)
!3388 = !DILocalVariable(name: "pack", scope: !3382, file: !228, line: 1511, type: !173)
!3389 = !DILocalVariable(name: "list", scope: !3382, file: !228, line: 1512, type: !94)
!3390 = !DILocalVariable(name: "__r2l17", scope: !3391, file: !228, line: 1514, type: !658)
!3391 = distinct !DILexicalBlock(scope: !3382, file: !228, line: 1514, column: 17)
!3392 = !DILocalVariable(name: "__r2l18", scope: !3391, file: !228, line: 1514, type: !34)
!3393 = !DILocation(line: 0, scope: !3382)
!3394 = !DILocation(line: 1509, column: 42, scope: !3382)
!3395 = !DILocation(line: 1509, column: 42, scope: !3382, atomGroup: 1, atomRank: 2)
!3396 = !DILocation(line: 0, scope: !3391)
!3397 = !DILocation(line: 1514, column: 87, scope: !3391, atomGroup: 4, atomRank: 2)
!3398 = !DILocation(line: 1514, column: 110, scope: !3391, atomGroup: 2, atomRank: 2)
!3399 = !DILocation(line: 1514, column: 16, scope: !3382, atomGroup: 2, atomRank: 2)
!3400 = !DILocation(line: 1514, column: 14, scope: !3382, atomGroup: 2, atomRank: 1)
!3401 = !DILocation(line: 1515, column: 5, scope: !3382)
!3402 = !DILocation(line: 1516, column: 16, scope: !3382, atomGroup: 5, atomRank: 2)
!3403 = !DILocation(line: 1517, column: 38, scope: !3382)
!3404 = !DILocation(line: 1517, column: 12, scope: !3382, atomGroup: 6, atomRank: 3)
!3405 = !DILocation(line: 1517, column: 12, scope: !3382, atomGroup: 6, atomRank: 2)
!3406 = !DILocation(line: 1518, column: 10, scope: !3382)
!3407 = !DILocation(line: 1518, column: 15, scope: !3382, atomGroup: 7, atomRank: 1)
!3408 = !DILocation(line: 1519, column: 14, scope: !3409, atomGroup: 8, atomRank: 2)
!3409 = distinct !DILexicalBlock(scope: !3382, file: !228, line: 1519, column: 9)
!3410 = !DILocation(line: 1519, column: 14, scope: !3409, atomGroup: 8, atomRank: 1)
!3411 = !DILocation(line: 1520, column: 28, scope: !3412)
!3412 = distinct !DILexicalBlock(scope: !3409, file: !228, line: 1519, column: 20)
!3413 = !DILocation(line: 1520, column: 9, scope: !3412)
!3414 = !DILocation(line: 1521, column: 5, scope: !3412)
!3415 = !DILocation(line: 1522, column: 12, scope: !3382, atomGroup: 9, atomRank: 3)
!3416 = !DILocation(line: 1523, column: 21, scope: !3382)
!3417 = !DILocation(line: 1523, column: 5, scope: !3382)
!3418 = !DILocation(line: 1524, column: 1, scope: !3382, atomGroup: 10, atomRank: 1)
!3419 = distinct !DISubprogram(name: "EftBlastChargeMgr_Term", scope: !228, file: !228, line: 1527, type: !153, scopeLine: 1527, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3420, keyInstructions: true)
!3420 = !{!3421, !3422, !3423, !3427}
!3421 = !DILocalVariable(name: "task", arg: 1, scope: !3419, file: !228, line: 1527, type: !155)
!3422 = !DILocalVariable(name: "mgr", scope: !3419, file: !228, line: 1528, type: !1706)
!3423 = !DILocalVariable(name: "__r2l19", scope: !3424, file: !228, line: 1534, type: !1711)
!3424 = distinct !DILexicalBlock(scope: !3425, file: !228, line: 1534, column: 10)
!3425 = distinct !DILexicalBlock(scope: !3426, file: !228, line: 1533, column: 24)
!3426 = distinct !DILexicalBlock(scope: !3419, file: !228, line: 1533, column: 9)
!3427 = !DILocalVariable(name: "__r2l20", scope: !3424, file: !228, line: 1534, type: !34)
!3428 = !DILocation(line: 0, scope: !3419)
!3429 = !DILocation(line: 1528, column: 42, scope: !3419)
!3430 = !DILocation(line: 1528, column: 42, scope: !3419, atomGroup: 1, atomRank: 2)
!3431 = !DILocation(line: 1530, column: 14, scope: !3432)
!3432 = distinct !DILexicalBlock(scope: !3419, file: !228, line: 1530, column: 9)
!3433 = !DILocation(line: 1530, column: 19, scope: !3432)
!3434 = !DILocation(line: 1530, column: 24, scope: !3432, atomGroup: 2, atomRank: 2)
!3435 = !DILocation(line: 1530, column: 24, scope: !3432, atomGroup: 2, atomRank: 1)
!3436 = !DILocation(line: 1531, column: 25, scope: !3437)
!3437 = distinct !DILexicalBlock(scope: !3432, file: !228, line: 1530, column: 30)
!3438 = !DILocation(line: 1531, column: 9, scope: !3437)
!3439 = !DILocation(line: 1533, column: 14, scope: !3426)
!3440 = !DILocation(line: 1532, column: 5, scope: !3437)
!3441 = !DILocation(line: 1533, column: 18, scope: !3426, atomGroup: 3, atomRank: 2)
!3442 = !DILocation(line: 1533, column: 18, scope: !3426, atomGroup: 3, atomRank: 1)
!3443 = !DILocation(line: 0, scope: !3424)
!3444 = !DILocation(line: 1534, column: 69, scope: !3424, atomGroup: 5, atomRank: 2)
!3445 = !DILocation(line: 1534, column: 114, scope: !3424)
!3446 = !DILocation(line: 1534, column: 92, scope: !3424)
!3447 = !DILocation(line: 1535, column: 5, scope: !3425)
!3448 = !DILocation(line: 1536, column: 1, scope: !3419, atomGroup: 6, atomRank: 1)
!3449 = distinct !DISubprogram(name: "EftBlastChargeMgr_Update", scope: !228, file: !228, line: 1539, type: !153, scopeLine: 1539, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3450, keyInstructions: true)
!3450 = !{!3451, !3452}
!3451 = !DILocalVariable(name: "task", arg: 1, scope: !3449, file: !228, line: 1539, type: !155)
!3452 = !DILocalVariable(name: "mgr", scope: !3449, file: !228, line: 1540, type: !1706)
!3453 = !DILocation(line: 0, scope: !3449)
!3454 = !DILocation(line: 1540, column: 42, scope: !3449)
!3455 = !DILocation(line: 1540, column: 42, scope: !3449, atomGroup: 1, atomRank: 2)
!3456 = !DILocation(line: 1542, column: 14, scope: !3457)
!3457 = distinct !DILexicalBlock(scope: !3449, file: !228, line: 1542, column: 9)
!3458 = !DILocation(line: 1542, column: 19, scope: !3457)
!3459 = !DILocation(line: 1542, column: 24, scope: !3457, atomGroup: 2, atomRank: 2)
!3460 = !DILocation(line: 1542, column: 24, scope: !3457, atomGroup: 2, atomRank: 1)
!3461 = !DILocation(line: 1543, column: 28, scope: !3462)
!3462 = distinct !DILexicalBlock(scope: !3457, file: !228, line: 1542, column: 30)
!3463 = !DILocation(line: 1543, column: 9, scope: !3462)
!3464 = !DILocation(line: 1544, column: 5, scope: !3462)
!3465 = !DILocation(line: 1545, column: 1, scope: !3449, atomGroup: 3, atomRank: 1)
!3466 = distinct !DISubprogram(name: "EftBlastCharge_Start", scope: !228, file: !228, line: 1548, type: !3467, scopeLine: 1548, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3469, keyInstructions: true)
!3467 = !DISubroutineType(types: !3468)
!3468 = !{!34, !3169}
!3469 = !{!3470, !3471, !3472, !3473}
!3470 = !DILocalVariable(name: "arg", arg: 1, scope: !3466, file: !228, line: 1548, type: !3169)
!3471 = !DILocalVariable(name: "a", scope: !3466, file: !228, line: 1549, type: !3096)
!3472 = !DILocalVariable(name: "list", scope: !3466, file: !228, line: 1550, type: !94)
!3473 = !DILocalVariable(name: "task", scope: !3466, file: !228, line: 1551, type: !70)
!3474 = distinct !DIAssignID()
!3475 = !DILocation(line: 0, scope: !3466)
!3476 = !DILocation(line: 1549, column: 5, scope: !3466)
!3477 = !DILocation(line: 1553, column: 13, scope: !3478, atomGroup: 1, atomRank: 2)
!3478 = distinct !DILexicalBlock(scope: !3466, file: !228, line: 1553, column: 9)
!3479 = !DILocation(line: 1553, column: 13, scope: !3478, atomGroup: 1, atomRank: 1)
!3480 = !DILocation(line: 1556, column: 9, scope: !3466, atomGroup: 3, atomRank: 1)
!3481 = distinct !DIAssignID()
!3482 = !DILocation(line: 1557, column: 30, scope: !3466)
!3483 = !DILocation(line: 1557, column: 12, scope: !3466, atomGroup: 4, atomRank: 3)
!3484 = !DILocation(line: 1557, column: 12, scope: !3466, atomGroup: 4, atomRank: 2)
!3485 = !DILocation(line: 1558, column: 14, scope: !3486, atomGroup: 5, atomRank: 2)
!3486 = distinct !DILexicalBlock(scope: !3466, file: !228, line: 1558, column: 9)
!3487 = !DILocation(line: 1558, column: 14, scope: !3486, atomGroup: 5, atomRank: 1)
!3488 = !DILocation(line: 1561, column: 12, scope: !3466, atomGroup: 7, atomRank: 3)
!3489 = !DILocation(line: 1561, column: 12, scope: !3466, atomGroup: 7, atomRank: 2)
!3490 = !DILocation(line: 1562, column: 14, scope: !3491, atomGroup: 8, atomRank: 2)
!3491 = distinct !DILexicalBlock(scope: !3466, file: !228, line: 1562, column: 9)
!3492 = !DILocation(line: 1562, column: 14, scope: !3491, atomGroup: 8, atomRank: 1)
!3493 = !DILocation(line: 1565, column: 24, scope: !3466)
!3494 = !DILocation(line: 1565, column: 5, scope: !3466)
!3495 = !DILocation(line: 1566, column: 5, scope: !3466, atomGroup: 10, atomRank: 1)
!3496 = !DILocation(line: 1567, column: 1, scope: !3466)
!3497 = !DILocation(line: 1567, column: 1, scope: !3466, atomGroup: 11, atomRank: 1)
!3498 = !DISubprogram(name: "EftCharSlot_Set1", scope: !228, file: !228, line: 133, type: !2074, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3499 = distinct !DISubprogram(name: "EftBlastCharge_Stop", scope: !228, file: !228, line: 1570, type: !238, scopeLine: 1570, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3500, keyInstructions: true)
!3500 = !{!3501, !3502, !3503}
!3501 = !DILocalVariable(name: "objId", arg: 1, scope: !3499, file: !228, line: 1570, type: !34)
!3502 = !DILocalVariable(name: "task", scope: !3499, file: !228, line: 1571, type: !70)
!3503 = !DILocalVariable(name: "w", scope: !3499, file: !228, line: 1572, type: !3089)
!3504 = !DILocation(line: 0, scope: !3499)
!3505 = !DILocation(line: 1571, column: 38, scope: !3499, atomGroup: 1, atomRank: 3)
!3506 = !DILocation(line: 1571, column: 38, scope: !3499, atomGroup: 1, atomRank: 2)
!3507 = !DILocation(line: 1574, column: 14, scope: !3508, atomGroup: 2, atomRank: 2)
!3508 = distinct !DILexicalBlock(scope: !3499, file: !228, line: 1574, column: 9)
!3509 = !DILocation(line: 1574, column: 14, scope: !3508, atomGroup: 2, atomRank: 1)
!3510 = !DILocation(line: 1577, column: 15, scope: !3499)
!3511 = !DILocation(line: 1577, column: 15, scope: !3499, atomGroup: 4, atomRank: 2)
!3512 = !DILocation(line: 1578, column: 14, scope: !3513)
!3513 = distinct !DILexicalBlock(scope: !3499, file: !228, line: 1578, column: 9)
!3514 = !DILocation(line: 1578, column: 20, scope: !3513)
!3515 = !DILocation(line: 1578, column: 20, scope: !3513, atomGroup: 5, atomRank: 2)
!3516 = !DILocation(line: 1578, column: 9, scope: !3513, atomGroup: 5, atomRank: 1)
!3517 = !DILocation(line: 1581, column: 14, scope: !3499, atomGroup: 7, atomRank: 2)
!3518 = !DILocation(line: 1581, column: 14, scope: !3499, atomGroup: 7, atomRank: 1)
!3519 = !DILocation(line: 1582, column: 5, scope: !3499, atomGroup: 8, atomRank: 1)
!3520 = !DILocation(line: 1583, column: 1, scope: !3499, atomGroup: 9, atomRank: 1)
!3521 = !DISubprogram(name: "EftCharSlot_Get1", scope: !228, file: !228, line: 135, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3522 = distinct !DISubprogram(name: "EftKiBomb_AddHitRecord", scope: !228, file: !228, line: 1588, type: !153, scopeLine: 1588, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3523, keyInstructions: true)
!3523 = !{!3524, !3525, !3526, !3527, !3528, !3529}
!3524 = !DILocalVariable(name: "task", arg: 1, scope: !3522, file: !228, line: 1588, type: !155)
!3525 = !DILocalVariable(name: "w", scope: !3522, file: !228, line: 1589, type: !174)
!3526 = !DILocalVariable(name: "rec", scope: !3522, file: !228, line: 1590, type: !763)
!3527 = !DILocalVariable(name: "a", scope: !3522, file: !228, line: 1591, type: !139)
!3528 = !DILocalVariable(name: "b", scope: !3522, file: !228, line: 1592, type: !139)
!3529 = !DILocalVariable(name: "radius", scope: !3522, file: !228, line: 1593, type: !22)
!3530 = !DILocation(line: 0, scope: !3522)
!3531 = !DILocation(line: 1589, column: 42, scope: !3522)
!3532 = !DILocation(line: 1589, column: 42, scope: !3522, atomGroup: 1, atomRank: 2)
!3533 = !DILocation(line: 1590, column: 36, scope: !3522, atomGroup: 2, atomRank: 3)
!3534 = !DILocation(line: 1590, column: 36, scope: !3522, atomGroup: 2, atomRank: 2)
!3535 = !DILocation(line: 1595, column: 17, scope: !3522, atomGroup: 3, atomRank: 2)
!3536 = !DILocation(line: 1595, column: 10, scope: !3522)
!3537 = !DILocation(line: 1595, column: 15, scope: !3522, atomGroup: 3, atomRank: 1)
!3538 = !DILocation(line: 1596, column: 10, scope: !3522)
!3539 = !DILocation(line: 1596, column: 20, scope: !3522)
!3540 = !DILocation(line: 1596, column: 20, scope: !3522, atomGroup: 4, atomRank: 1)
!3541 = !DILocation(line: 1597, column: 10, scope: !3522)
!3542 = !DILocation(line: 1597, column: 16, scope: !3522, atomGroup: 5, atomRank: 1)
!3543 = !DILocation(line: 1598, column: 22, scope: !3522)
!3544 = !DILocation(line: 1598, column: 18, scope: !3522, atomGroup: 6, atomRank: 2)
!3545 = !DILocation(line: 1598, column: 10, scope: !3522)
!3546 = !DILocation(line: 1598, column: 16, scope: !3522, atomGroup: 6, atomRank: 1)
!3547 = !DILocation(line: 1599, column: 10, scope: !3522)
!3548 = !DILocation(line: 1599, column: 16, scope: !3522)
!3549 = !DILocation(line: 1599, column: 16, scope: !3522, atomGroup: 7, atomRank: 2)
!3550 = !DILocation(line: 1599, column: 16, scope: !3522, atomGroup: 7, atomRank: 1)
!3551 = !DILocation(line: 1600, column: 22, scope: !3522)
!3552 = !DILocation(line: 1600, column: 28, scope: !3522)
!3553 = !DILocation(line: 1600, column: 34, scope: !3522, atomGroup: 8, atomRank: 2)
!3554 = !DILocation(line: 1600, column: 16, scope: !3522, atomGroup: 8, atomRank: 1)
!3555 = !DILocation(line: 1601, column: 10, scope: !3522)
!3556 = !DILocation(line: 1601, column: 14, scope: !3522, atomGroup: 9, atomRank: 1)
!3557 = !DILocation(line: 1602, column: 17, scope: !3522)
!3558 = !DILocation(line: 1602, column: 17, scope: !3522, atomGroup: 10, atomRank: 2)
!3559 = !DILocation(line: 1603, column: 9, scope: !3522, atomGroup: 11, atomRank: 3)
!3560 = !DILocation(line: 1604, column: 9, scope: !3522, atomGroup: 12, atomRank: 3)
!3561 = !DILocation(line: 1605, column: 31, scope: !3522)
!3562 = !DILocation(line: 1605, column: 22, scope: !3522)
!3563 = !DILocation(line: 1605, column: 5, scope: !3522)
!3564 = !DILocation(line: 1606, column: 31, scope: !3522)
!3565 = !DILocation(line: 1606, column: 22, scope: !3522)
!3566 = !DILocation(line: 1606, column: 5, scope: !3522)
!3567 = !DILocation(line: 1607, column: 5, scope: !3522)
!3568 = !DILocation(line: 1608, column: 5, scope: !3522)
!3569 = !DILocation(line: 1609, column: 1, scope: !3522, atomGroup: 13, atomRank: 1)
!3570 = distinct !DISubprogram(name: "EftKiBomb_Launch", scope: !228, file: !228, line: 1614, type: !153, scopeLine: 1614, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3571, keyInstructions: true)
!3571 = !{!3572, !3573, !3574, !3575, !3576}
!3572 = !DILocalVariable(name: "task", arg: 1, scope: !3570, file: !228, line: 1614, type: !155)
!3573 = !DILocalVariable(name: "m", scope: !3570, file: !228, line: 1615, type: !206)
!3574 = !DILocalVariable(name: "w", scope: !3570, file: !228, line: 1616, type: !174)
!3575 = !DILocalVariable(name: "res", scope: !3570, file: !228, line: 1617, type: !163)
!3576 = !DILocalVariable(name: "spin", scope: !3570, file: !228, line: 1618, type: !22)
!3577 = distinct !DIAssignID()
!3578 = !DILocation(line: 0, scope: !3570)
!3579 = !DILocation(line: 1615, column: 5, scope: !3570)
!3580 = !DILocation(line: 1616, column: 42, scope: !3570)
!3581 = !DILocation(line: 1616, column: 42, scope: !3570, atomGroup: 1, atomRank: 2)
!3582 = !DILocation(line: 1620, column: 34, scope: !3570)
!3583 = !DILocation(line: 1620, column: 27, scope: !3570)
!3584 = !DILocation(line: 1620, column: 48, scope: !3570)
!3585 = !DILocation(line: 1620, column: 41, scope: !3570)
!3586 = !DILocation(line: 1620, column: 58, scope: !3570)
!3587 = !DILocation(line: 1620, column: 54, scope: !3570)
!3588 = !DILocation(line: 1620, column: 5, scope: !3570)
!3589 = !DILocation(line: 1621, column: 34, scope: !3570)
!3590 = !DILocation(line: 1621, column: 27, scope: !3570)
!3591 = !DILocation(line: 1621, column: 48, scope: !3570)
!3592 = !DILocation(line: 1621, column: 41, scope: !3570)
!3593 = !DILocation(line: 1621, column: 63, scope: !3570)
!3594 = !DILocation(line: 1621, column: 54, scope: !3570)
!3595 = !DILocation(line: 1621, column: 5, scope: !3570)
!3596 = !DILocation(line: 1622, column: 34, scope: !3570)
!3597 = !DILocation(line: 1622, column: 27, scope: !3570)
!3598 = !DILocation(line: 1622, column: 56, scope: !3570)
!3599 = !DILocation(line: 1622, column: 47, scope: !3570)
!3600 = !DILocation(line: 1622, column: 5, scope: !3570)
!3601 = !DILocation(line: 1623, column: 24, scope: !3570)
!3602 = !DILocation(line: 1623, column: 15, scope: !3570)
!3603 = !DILocation(line: 1623, column: 29, scope: !3570)
!3604 = !DILocation(line: 1623, column: 5, scope: !3570)
!3605 = !DILocation(line: 1624, column: 22, scope: !3570)
!3606 = !DILocation(line: 1624, column: 19, scope: !3570)
!3607 = !DILocation(line: 1624, column: 19, scope: !3570, atomGroup: 2, atomRank: 2)
!3608 = !DILocation(line: 1624, column: 19, scope: !3570, atomGroup: 2, atomRank: 1)
!3609 = !DILocation(line: 1625, column: 22, scope: !3570)
!3610 = !DILocation(line: 1625, column: 17, scope: !3570)
!3611 = !DILocation(line: 1625, column: 19, scope: !3570)
!3612 = !DILocation(line: 1625, column: 19, scope: !3570, atomGroup: 3, atomRank: 2)
!3613 = !DILocation(line: 1625, column: 19, scope: !3570, atomGroup: 3, atomRank: 1)
!3614 = !DILocation(line: 1626, column: 22, scope: !3570)
!3615 = !DILocation(line: 1626, column: 17, scope: !3570)
!3616 = !DILocation(line: 1626, column: 19, scope: !3570)
!3617 = !DILocation(line: 1626, column: 19, scope: !3570, atomGroup: 4, atomRank: 2)
!3618 = !DILocation(line: 1626, column: 19, scope: !3570, atomGroup: 4, atomRank: 1)
!3619 = !DILocation(line: 1627, column: 5, scope: !3570)
!3620 = !DILocation(line: 1628, column: 22, scope: !3570)
!3621 = !DILocation(line: 1628, column: 22, scope: !3570, atomGroup: 5, atomRank: 2)
!3622 = !DILocation(line: 1628, column: 8, scope: !3570)
!3623 = !DILocation(line: 1628, column: 13, scope: !3570, atomGroup: 5, atomRank: 1)
!3624 = !DILocation(line: 1629, column: 22, scope: !3570)
!3625 = !DILocation(line: 1629, column: 22, scope: !3570, atomGroup: 6, atomRank: 3)
!3626 = !DILocation(line: 1629, column: 15, scope: !3570, atomGroup: 6, atomRank: 2)
!3627 = !DILocation(line: 1629, column: 8, scope: !3570)
!3628 = !DILocation(line: 1629, column: 13, scope: !3570, atomGroup: 6, atomRank: 1)
!3629 = !DILocation(line: 1630, column: 23, scope: !3570)
!3630 = !DILocation(line: 1630, column: 23, scope: !3570, atomGroup: 7, atomRank: 2)
!3631 = !DILocation(line: 1630, column: 8, scope: !3570)
!3632 = !DILocation(line: 1630, column: 14, scope: !3570, atomGroup: 7, atomRank: 1)
!3633 = !DILocation(line: 1631, column: 8, scope: !3570)
!3634 = !DILocation(line: 1631, column: 14, scope: !3570, atomGroup: 8, atomRank: 1)
!3635 = !DILocation(line: 1632, column: 8, scope: !3570)
!3636 = !DILocation(line: 1632, column: 16, scope: !3570, atomGroup: 9, atomRank: 1)
!3637 = !DILocation(line: 1633, column: 8, scope: !3570)
!3638 = !DILocation(line: 1633, column: 14, scope: !3570, atomGroup: 10, atomRank: 1)
!3639 = !DILocation(line: 1634, column: 8, scope: !3570)
!3640 = !DILocation(line: 1634, column: 16, scope: !3570, atomGroup: 11, atomRank: 1)
!3641 = !DILocation(line: 1635, column: 8, scope: !3570)
!3642 = !DILocation(line: 1635, column: 15, scope: !3570, atomGroup: 12, atomRank: 1)
!3643 = !DILocation(line: 1636, column: 17, scope: !3570)
!3644 = !DILocation(line: 1636, column: 12, scope: !3570)
!3645 = !DILocation(line: 1636, column: 29, scope: !3570)
!3646 = !DILocation(line: 1636, column: 43, scope: !3570)
!3647 = !DILocation(line: 1636, column: 59, scope: !3570)
!3648 = !DILocation(line: 1636, column: 75, scope: !3570, atomGroup: 13, atomRank: 2)
!3649 = !DILocation(line: 1637, column: 8, scope: !3570)
!3650 = !DILocation(line: 1637, column: 13, scope: !3570, atomGroup: 14, atomRank: 1)
!3651 = !DILocation(line: 1638, column: 21, scope: !3570)
!3652 = !DILocation(line: 1638, column: 16, scope: !3570)
!3653 = !DILocation(line: 1638, column: 33, scope: !3570)
!3654 = !DILocation(line: 1638, column: 47, scope: !3570, atomGroup: 16, atomRank: 2)
!3655 = !DILocation(line: 1638, column: 15, scope: !3570, atomGroup: 16, atomRank: 1)
!3656 = !DILocation(line: 1638, column: 13, scope: !3570, atomGroup: 15, atomRank: 1)
!3657 = !DILocation(line: 1639, column: 47, scope: !3570)
!3658 = !DILocation(line: 1639, column: 5, scope: !3570)
!3659 = !DILocation(line: 1640, column: 44, scope: !3570)
!3660 = !DILocation(line: 1640, column: 69, scope: !3570)
!3661 = !DILocation(line: 1640, column: 76, scope: !3570, atomGroup: 17, atomRank: 2)
!3662 = !DILocation(line: 1641, column: 5, scope: !3570)
!3663 = !DILocation(line: 1642, column: 34, scope: !3570)
!3664 = !DILocation(line: 1642, column: 31, scope: !3570)
!3665 = !DILocation(line: 1642, column: 50, scope: !3570)
!3666 = !DILocation(line: 1642, column: 45, scope: !3570)
!3667 = !DILocation(line: 1642, column: 17, scope: !3570, atomGroup: 18, atomRank: 2)
!3668 = !DILocation(line: 1642, column: 8, scope: !3570)
!3669 = !DILocation(line: 1642, column: 15, scope: !3570, atomGroup: 18, atomRank: 1)
!3670 = !DILocation(line: 1643, column: 19, scope: !3671, atomGroup: 19, atomRank: 2)
!3671 = distinct !DILexicalBlock(scope: !3570, file: !228, line: 1643, column: 9)
!3672 = !DILocation(line: 1643, column: 19, scope: !3671, atomGroup: 19, atomRank: 1)
!3673 = !DILocation(line: 1644, column: 9, scope: !3674)
!3674 = distinct !DILexicalBlock(scope: !3671, file: !228, line: 1643, column: 26)
!3675 = !DILocation(line: 1645, column: 26, scope: !3674)
!3676 = !DILocation(line: 1645, column: 9, scope: !3674)
!3677 = !DILocation(line: 1646, column: 5, scope: !3674)
!3678 = !DILocation(line: 1647, column: 1, scope: !3570)
!3679 = !DILocation(line: 1647, column: 1, scope: !3570, atomGroup: 20, atomRank: 1)
!3680 = !DISubprogram(name: "Rand_FloatRange", scope: !228, file: !228, line: 53, type: !3681, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3681 = !DISubroutineType(types: !3682)
!3682 = !{!22, !22, !22}
!3683 = !DISubprogram(name: "Port_Rand", scope: !228, file: !228, line: 37, type: !332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3684 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !228, file: !228, line: 46, type: !3685, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3685 = !DISubroutineType(types: !3686)
!3686 = !{null, !3687}
!3687 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !206, size: 64)
!3688 = !DISubprogram(name: "EftObj_Create", scope: !228, file: !228, line: 137, type: !3689, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3689 = !DISubroutineType(types: !3690)
!3690 = !{!34, !321, !321}
!3691 = !DISubprogram(name: "Mtx_SetTrans", scope: !228, file: !228, line: 47, type: !3692, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3692 = !DISubroutineType(types: !3693)
!3693 = !{null, !3687, !277}
!3694 = !DISubprogram(name: "EftObj_SetMtx", scope: !228, file: !228, line: 139, type: !3695, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3695 = !DISubroutineType(types: !3696)
!3696 = !{null, !34, !3687}
!3697 = distinct !DISubprogram(name: "EftKiBomb_Init", scope: !228, file: !228, line: 1650, type: !2398, scopeLine: 1650, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3698, keyInstructions: true)
!3698 = !{!3699, !3700, !3701}
!3699 = !DILocalVariable(name: "task", arg: 1, scope: !3697, file: !228, line: 1650, type: !155)
!3700 = !DILocalVariable(name: "arg", arg: 2, scope: !3697, file: !228, line: 1650, type: !2400)
!3701 = !DILocalVariable(name: "w", scope: !3697, file: !228, line: 1651, type: !174)
!3702 = !DILocation(line: 0, scope: !3697)
!3703 = !DILocation(line: 1651, column: 42, scope: !3697)
!3704 = !DILocation(line: 1651, column: 42, scope: !3697, atomGroup: 1, atomRank: 2)
!3705 = !DILocation(line: 1653, column: 12, scope: !3697)
!3706 = !DILocation(line: 1653, column: 5, scope: !3697)
!3707 = !DILocation(line: 1654, column: 14, scope: !3697, atomGroup: 2, atomRank: 1)
!3708 = !DILocation(line: 1655, column: 25, scope: !3697)
!3709 = !DILocation(line: 1655, column: 25, scope: !3697, atomGroup: 3, atomRank: 2)
!3710 = !DILocation(line: 1655, column: 12, scope: !3697)
!3711 = !DILocation(line: 1655, column: 18, scope: !3697, atomGroup: 3, atomRank: 1)
!3712 = !DILocation(line: 1656, column: 5, scope: !3697)
!3713 = !DILocation(line: 1657, column: 8, scope: !3697)
!3714 = !DILocation(line: 1657, column: 14, scope: !3697)
!3715 = !DILocation(line: 1657, column: 14, scope: !3697, atomGroup: 4, atomRank: 2)
!3716 = !DILocation(line: 1657, column: 14, scope: !3697, atomGroup: 4, atomRank: 1)
!3717 = !DILocation(line: 1658, column: 38, scope: !3697)
!3718 = !DILocation(line: 1658, column: 32, scope: !3697)
!3719 = !DILocation(line: 1658, column: 44, scope: !3697, atomGroup: 5, atomRank: 2)
!3720 = !DILocation(line: 1658, column: 32, scope: !3697, atomGroup: 5, atomRank: 1)
!3721 = !DILocation(line: 1658, column: 82, scope: !3697)
!3722 = !DILocation(line: 1658, column: 84, scope: !3697, atomGroup: 6, atomRank: 2)
!3723 = !DILocation(line: 1658, column: 59, scope: !3697, atomGroup: 6, atomRank: 1)
!3724 = !DILocation(line: 1658, column: 118, scope: !3697)
!3725 = !DILocation(line: 1658, column: 59, scope: !3697)
!3726 = !DILocation(line: 1658, column: 5, scope: !3697)
!3727 = !DILocation(line: 1659, column: 1, scope: !3697, atomGroup: 7, atomRank: 1)
!3728 = distinct !DISubprogram(name: "EftKiBomb_Term", scope: !228, file: !228, line: 1662, type: !153, scopeLine: 1662, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3729, keyInstructions: true)
!3729 = !{!3730, !3731}
!3730 = !DILocalVariable(name: "task", arg: 1, scope: !3728, file: !228, line: 1662, type: !155)
!3731 = !DILocalVariable(name: "w", scope: !3728, file: !228, line: 1663, type: !174)
!3732 = !DILocation(line: 0, scope: !3728)
!3733 = !DILocation(line: 1663, column: 42, scope: !3728)
!3734 = !DILocation(line: 1663, column: 42, scope: !3728, atomGroup: 1, atomRank: 2)
!3735 = !DILocation(line: 1665, column: 12, scope: !3736)
!3736 = distinct !DILexicalBlock(scope: !3728, file: !228, line: 1665, column: 9)
!3737 = !DILocation(line: 1665, column: 19, scope: !3736, atomGroup: 2, atomRank: 2)
!3738 = !DILocation(line: 1665, column: 19, scope: !3736, atomGroup: 2, atomRank: 1)
!3739 = !DILocation(line: 1666, column: 9, scope: !3740)
!3740 = distinct !DILexicalBlock(scope: !3736, file: !228, line: 1665, column: 26)
!3741 = !DILocation(line: 1667, column: 5, scope: !3740)
!3742 = !DILocation(line: 1668, column: 1, scope: !3728, atomGroup: 3, atomRank: 1)
!3743 = !DISubprogram(name: "EftObj_Destroy", scope: !228, file: !228, line: 138, type: !346, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3744 = distinct !DISubprogram(name: "EftKiBomb_Update", scope: !228, file: !228, line: 1671, type: !153, scopeLine: 1671, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3745, keyInstructions: true)
!3745 = !{!3746, !3747, !3748}
!3746 = !DILocalVariable(name: "task", arg: 1, scope: !3744, file: !228, line: 1671, type: !155)
!3747 = !DILocalVariable(name: "w", scope: !3744, file: !228, line: 1672, type: !174)
!3748 = !DILocalVariable(name: "dead", scope: !3744, file: !228, line: 1673, type: !34)
!3749 = !DILocation(line: 0, scope: !3744)
!3750 = !DILocation(line: 1672, column: 42, scope: !3744)
!3751 = !DILocation(line: 1672, column: 42, scope: !3744, atomGroup: 1, atomRank: 2)
!3752 = !DILocation(line: 1675, column: 10, scope: !3753)
!3753 = distinct !DILexicalBlock(scope: !3744, file: !228, line: 1675, column: 9)
!3754 = !DILocation(line: 1675, column: 10, scope: !3753, atomGroup: 2, atomRank: 2)
!3755 = !DILocation(line: 1675, column: 9, scope: !3753, atomGroup: 2, atomRank: 1)
!3756 = !DILocation(line: 1676, column: 9, scope: !3757)
!3757 = distinct !DILexicalBlock(scope: !3753, file: !228, line: 1675, column: 39)
!3758 = !DILocation(line: 1677, column: 16, scope: !3759)
!3759 = distinct !DILexicalBlock(scope: !3757, file: !228, line: 1677, column: 13)
!3760 = !DILocation(line: 1677, column: 22, scope: !3759)
!3761 = !DILocation(line: 1677, column: 22, scope: !3759, atomGroup: 3, atomRank: 2)
!3762 = !DILocation(line: 1677, column: 22, scope: !3759, atomGroup: 3, atomRank: 1)
!3763 = !DILocation(line: 0, scope: !3522, inlinedAt: !3764)
!3764 = distinct !DILocation(line: 1678, column: 13, scope: !3765)
!3765 = distinct !DILexicalBlock(scope: !3759, file: !228, line: 1677, column: 31)
!3766 = !DILocation(line: 1589, column: 42, scope: !3522, inlinedAt: !3764, atomGroup: 1, atomRank: 2)
!3767 = !DILocation(line: 1590, column: 36, scope: !3522, inlinedAt: !3764, atomGroup: 2, atomRank: 3)
!3768 = !DILocation(line: 1590, column: 36, scope: !3522, inlinedAt: !3764, atomGroup: 2, atomRank: 2)
!3769 = !DILocation(line: 1595, column: 17, scope: !3522, inlinedAt: !3764, atomGroup: 3, atomRank: 2)
!3770 = !DILocation(line: 1595, column: 10, scope: !3522, inlinedAt: !3764)
!3771 = !DILocation(line: 1595, column: 15, scope: !3522, inlinedAt: !3764, atomGroup: 3, atomRank: 1)
!3772 = !DILocation(line: 1596, column: 10, scope: !3522, inlinedAt: !3764)
!3773 = !DILocation(line: 1596, column: 20, scope: !3522, inlinedAt: !3764)
!3774 = !DILocation(line: 1596, column: 20, scope: !3522, inlinedAt: !3764, atomGroup: 4, atomRank: 1)
!3775 = !DILocation(line: 1597, column: 10, scope: !3522, inlinedAt: !3764)
!3776 = !DILocation(line: 1597, column: 16, scope: !3522, inlinedAt: !3764, atomGroup: 5, atomRank: 1)
!3777 = !DILocation(line: 1598, column: 22, scope: !3522, inlinedAt: !3764)
!3778 = !DILocation(line: 1598, column: 18, scope: !3522, inlinedAt: !3764, atomGroup: 6, atomRank: 2)
!3779 = !DILocation(line: 1598, column: 10, scope: !3522, inlinedAt: !3764)
!3780 = !DILocation(line: 1598, column: 16, scope: !3522, inlinedAt: !3764, atomGroup: 6, atomRank: 1)
!3781 = !DILocation(line: 1599, column: 10, scope: !3522, inlinedAt: !3764)
!3782 = !DILocation(line: 1599, column: 16, scope: !3522, inlinedAt: !3764)
!3783 = !DILocation(line: 1599, column: 16, scope: !3522, inlinedAt: !3764, atomGroup: 7, atomRank: 2)
!3784 = !DILocation(line: 1599, column: 16, scope: !3522, inlinedAt: !3764, atomGroup: 7, atomRank: 1)
!3785 = !DILocation(line: 1600, column: 22, scope: !3522, inlinedAt: !3764)
!3786 = !DILocation(line: 1600, column: 28, scope: !3522, inlinedAt: !3764)
!3787 = !DILocation(line: 1600, column: 34, scope: !3522, inlinedAt: !3764, atomGroup: 8, atomRank: 2)
!3788 = !DILocation(line: 1600, column: 16, scope: !3522, inlinedAt: !3764, atomGroup: 8, atomRank: 1)
!3789 = !DILocation(line: 1601, column: 10, scope: !3522, inlinedAt: !3764)
!3790 = !DILocation(line: 1601, column: 14, scope: !3522, inlinedAt: !3764, atomGroup: 9, atomRank: 1)
!3791 = !DILocation(line: 1602, column: 17, scope: !3522, inlinedAt: !3764)
!3792 = !DILocation(line: 1602, column: 17, scope: !3522, inlinedAt: !3764, atomGroup: 10, atomRank: 2)
!3793 = !DILocation(line: 1603, column: 9, scope: !3522, inlinedAt: !3764, atomGroup: 11, atomRank: 3)
!3794 = !DILocation(line: 1604, column: 9, scope: !3522, inlinedAt: !3764, atomGroup: 12, atomRank: 3)
!3795 = !DILocation(line: 1605, column: 31, scope: !3522, inlinedAt: !3764)
!3796 = !DILocation(line: 1605, column: 22, scope: !3522, inlinedAt: !3764)
!3797 = !DILocation(line: 1605, column: 5, scope: !3522, inlinedAt: !3764)
!3798 = !DILocation(line: 1606, column: 31, scope: !3522, inlinedAt: !3764)
!3799 = !DILocation(line: 1606, column: 22, scope: !3522, inlinedAt: !3764)
!3800 = !DILocation(line: 1606, column: 5, scope: !3522, inlinedAt: !3764)
!3801 = !DILocation(line: 1607, column: 5, scope: !3522, inlinedAt: !3764)
!3802 = !DILocation(line: 1608, column: 5, scope: !3522, inlinedAt: !3764)
!3803 = !DILocation(line: 1680, column: 16, scope: !3804)
!3804 = distinct !DILexicalBlock(scope: !3757, file: !228, line: 1680, column: 13)
!3805 = !DILocation(line: 1679, column: 9, scope: !3765)
!3806 = !DILocation(line: 1680, column: 22, scope: !3804)
!3807 = !DILocation(line: 1680, column: 22, scope: !3804, atomGroup: 4, atomRank: 2)
!3808 = !DILocation(line: 1680, column: 22, scope: !3804, atomGroup: 4, atomRank: 1)
!3809 = !DILocation(line: 1681, column: 13, scope: !3810)
!3810 = distinct !DILexicalBlock(scope: !3804, file: !228, line: 1680, column: 31)
!3811 = !DILocation(line: 1683, column: 9, scope: !3810)
!3812 = !DILocation(line: 1685, column: 1, scope: !3744, atomGroup: 6, atomRank: 1)
!3813 = !DISubprogram(name: "BtlScene_IsAnyCharStopped", scope: !228, file: !228, line: 70, type: !332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3814 = distinct !DISubprogram(name: "EftKiBomb_Move", scope: !228, file: !228, line: 1770, type: !893, scopeLine: 1770, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3815, keyInstructions: true)
!3815 = !{!3816, !3817, !3818, !3819, !3828, !3829, !3831, !3832, !3833, !3834, !3836, !3837, !3843, !3844, !3845}
!3816 = !DILocalVariable(name: "task", arg: 1, scope: !3814, file: !228, line: 1770, type: !155)
!3817 = !DILocalVariable(name: "d", scope: !3814, file: !228, line: 1771, type: !15)
!3818 = !DILocalVariable(name: "opp", scope: !3814, file: !228, line: 1772, type: !15)
!3819 = !DILocalVariable(name: "arg", scope: !3814, file: !228, line: 1773, type: !3820)
!3820 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRBlastFx", file: !11, line: 432, baseType: !3821)
!3821 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRBlastFx", file: !11, line: 426, size: 384, elements: !3822)
!3822 = !{!3823, !3824, !3825, !3826, !3827}
!3823 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3821, file: !11, line: 427, baseType: !15, size: 128, align: 128)
!3824 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !3821, file: !11, line: 428, baseType: !15, size: 128, align: 128, offset: 128)
!3825 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !3821, file: !11, line: 429, baseType: !34, size: 32, offset: 256)
!3826 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !3821, file: !11, line: 430, baseType: !34, size: 32, offset: 288)
!3827 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !3821, file: !11, line: 431, baseType: !34, size: 32, offset: 320)
!3828 = !DILocalVariable(name: "w", scope: !3814, file: !228, line: 1774, type: !174)
!3829 = !DILocalVariable(name: "pos", scope: !3814, file: !228, line: 1775, type: !3830)
!3830 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!3831 = !DILocalVariable(name: "dist", scope: !3814, file: !228, line: 1776, type: !22)
!3832 = !DILocalVariable(name: "r", scope: !3814, file: !228, line: 1777, type: !22)
!3833 = !DILocalVariable(name: "snd", scope: !3814, file: !228, line: 1778, type: !34)
!3834 = !DILocalVariable(name: "__r2l25", scope: !3835, file: !228, line: 1798, type: !277)
!3835 = distinct !DILexicalBlock(scope: !3814, file: !228, line: 1798, column: 6)
!3836 = !DILocalVariable(name: "__r2l26", scope: !3835, file: !228, line: 1798, type: !34)
!3837 = !DILocalVariable(name: "__r2l27", scope: !3838, file: !228, line: 1818, type: !23)
!3838 = distinct !DILexicalBlock(scope: !3839, file: !228, line: 1818, column: 14)
!3839 = distinct !DILexicalBlock(scope: !3840, file: !228, line: 1813, column: 59)
!3840 = distinct !DILexicalBlock(scope: !3841, file: !228, line: 1813, column: 13)
!3841 = distinct !DILexicalBlock(scope: !3842, file: !228, line: 1812, column: 30)
!3842 = distinct !DILexicalBlock(scope: !3814, file: !228, line: 1812, column: 9)
!3843 = !DILocalVariable(name: "__r2l28", scope: !3838, file: !228, line: 1818, type: !23)
!3844 = !DILocalVariable(name: "__r2l29", scope: !3838, file: !228, line: 1818, type: !35)
!3845 = !DILocalVariable(name: "__r2l30", scope: !3838, file: !228, line: 1818, type: !3830)
!3846 = distinct !DIAssignID()
!3847 = !DILocation(line: 0, scope: !3814)
!3848 = distinct !DIAssignID()
!3849 = !DILocation(line: 1772, column: 5, scope: !3814)
!3850 = !DILocation(line: 1773, column: 5, scope: !3814)
!3851 = !DILocation(line: 1774, column: 42, scope: !3814)
!3852 = !DILocation(line: 1774, column: 42, scope: !3814, atomGroup: 1, atomRank: 2)
!3853 = !DILocation(line: 1780, column: 8, scope: !3814)
!3854 = !DILocation(line: 1780, column: 13, scope: !3814)
!3855 = !DILocation(line: 1780, column: 13, scope: !3814, atomGroup: 2, atomRank: 2)
!3856 = !DILocation(line: 1780, column: 13, scope: !3814, atomGroup: 2, atomRank: 1)
!3857 = !DILocation(line: 1781, column: 12, scope: !3858)
!3858 = distinct !DILexicalBlock(scope: !3814, file: !228, line: 1781, column: 9)
!3859 = !DILocation(line: 1781, column: 19, scope: !3858, atomGroup: 3, atomRank: 2)
!3860 = !DILocation(line: 1781, column: 19, scope: !3858, atomGroup: 3, atomRank: 1)
!3861 = !DILocation(line: 1782, column: 18, scope: !3862, atomGroup: 4, atomRank: 2)
!3862 = distinct !DILexicalBlock(scope: !3858, file: !228, line: 1781, column: 26)
!3863 = !DILocation(line: 1782, column: 18, scope: !3862, atomGroup: 4, atomRank: 1)
!3864 = !DILocation(line: 1783, column: 5, scope: !3862)
!3865 = !DILocation(line: 1785, column: 12, scope: !3866)
!3866 = distinct !DILexicalBlock(scope: !3814, file: !228, line: 1785, column: 9)
!3867 = !DILocation(line: 1784, column: 20, scope: !3814, atomGroup: 5, atomRank: 2)
!3868 = !DILocation(line: 1785, column: 18, scope: !3866)
!3869 = !DILocation(line: 1785, column: 18, scope: !3866, atomGroup: 6, atomRank: 2)
!3870 = !DILocation(line: 1785, column: 18, scope: !3866, atomGroup: 6, atomRank: 1)
!3871 = !DILocation(line: 1786, column: 28, scope: !3872)
!3872 = distinct !DILexicalBlock(scope: !3866, file: !228, line: 1785, column: 27)
!3873 = !DILocation(line: 1786, column: 19, scope: !3872)
!3874 = !DILocation(line: 1786, column: 34, scope: !3872)
!3875 = !DILocation(line: 1786, column: 9, scope: !3872)
!3876 = !DILocation(line: 1788, column: 14, scope: !3814)
!3877 = !DILocation(line: 1787, column: 5, scope: !3872)
!3878 = !DILocation(line: 1789, column: 14, scope: !3814)
!3879 = !DILocation(line: 1788, column: 14, scope: !3814, atomGroup: 7, atomRank: 2)
!3880 = !DILocation(line: 1788, column: 14, scope: !3814, atomGroup: 7, atomRank: 1)
!3881 = !DILocation(line: 1789, column: 33, scope: !3814)
!3882 = !DILocation(line: 1789, column: 24, scope: !3814)
!3883 = !DILocation(line: 1789, column: 5, scope: !3814)
!3884 = !DILocation(line: 1790, column: 25, scope: !3814)
!3885 = !DILocation(line: 1790, column: 17, scope: !3814)
!3886 = !DILocation(line: 1790, column: 19, scope: !3814)
!3887 = !DILocation(line: 1790, column: 19, scope: !3814, atomGroup: 8, atomRank: 2)
!3888 = !DILocation(line: 1790, column: 19, scope: !3814, atomGroup: 8, atomRank: 1)
!3889 = !DILocation(line: 1791, column: 8, scope: !3814)
!3890 = !DILocation(line: 1791, column: 15, scope: !3814)
!3891 = !DILocation(line: 1791, column: 15, scope: !3814, atomGroup: 9, atomRank: 2)
!3892 = !DILocation(line: 1791, column: 15, scope: !3814, atomGroup: 9, atomRank: 1)
!3893 = !DILocation(line: 1792, column: 20, scope: !3894, atomGroup: 10, atomRank: 2)
!3894 = distinct !DILexicalBlock(scope: !3814, file: !228, line: 1792, column: 9)
!3895 = !DILocation(line: 1792, column: 20, scope: !3894, atomGroup: 10, atomRank: 1)
!3896 = !DILocation(line: 1793, column: 18, scope: !3897)
!3897 = distinct !DILexicalBlock(scope: !3894, file: !228, line: 1792, column: 26)
!3898 = !DILocation(line: 1793, column: 18, scope: !3897, atomGroup: 11, atomRank: 2)
!3899 = !DILocation(line: 1793, column: 18, scope: !3897, atomGroup: 11, atomRank: 1)
!3900 = !DILocation(line: 1794, column: 5, scope: !3897)
!3901 = !DILocation(line: 1795, column: 9, scope: !3902)
!3902 = distinct !DILexicalBlock(scope: !3814, file: !228, line: 1795, column: 9)
!3903 = !DILocation(line: 1795, column: 44, scope: !3902)
!3904 = !DILocation(line: 1795, column: 30, scope: !3902, atomGroup: 12, atomRank: 2)
!3905 = !DILocation(line: 1795, column: 30, scope: !3902, atomGroup: 12, atomRank: 1)
!3906 = !DILocation(line: 1796, column: 18, scope: !3907)
!3907 = distinct !DILexicalBlock(scope: !3902, file: !228, line: 1795, column: 47)
!3908 = !DILocation(line: 1796, column: 18, scope: !3907, atomGroup: 13, atomRank: 2)
!3909 = !DILocation(line: 1796, column: 18, scope: !3907, atomGroup: 13, atomRank: 1)
!3910 = !DILocation(line: 1797, column: 5, scope: !3907)
!3911 = !DILocation(line: 0, scope: !3835)
!3912 = !DILocation(line: 1798, column: 96, scope: !3835)
!3913 = !DILocation(line: 1798, column: 89, scope: !3835)
!3914 = !DILocation(line: 1798, column: 61, scope: !3835, atomGroup: 15, atomRank: 2)
!3915 = !DILocation(line: 1798, column: 105, scope: !3835)
!3916 = !DILocation(line: 1799, column: 15, scope: !3814)
!3917 = !DILocation(line: 1799, column: 24, scope: !3814)
!3918 = !DILocation(line: 1799, column: 17, scope: !3814, atomGroup: 16, atomRank: 2)
!3919 = !DILocation(line: 1800, column: 15, scope: !3814)
!3920 = !DILocation(line: 1800, column: 31, scope: !3814)
!3921 = !DILocation(line: 1800, column: 17, scope: !3814, atomGroup: 17, atomRank: 2)
!3922 = !DILocation(line: 1801, column: 15, scope: !3814)
!3923 = !DILocation(line: 1801, column: 31, scope: !3814)
!3924 = !DILocation(line: 1801, column: 17, scope: !3814, atomGroup: 18, atomRank: 2)
!3925 = !DILocation(line: 1802, column: 27, scope: !3814)
!3926 = !DILocation(line: 1802, column: 39, scope: !3814)
!3927 = !DILocation(line: 1802, column: 33, scope: !3814)
!3928 = !DILocation(line: 1802, column: 51, scope: !3814)
!3929 = !DILocation(line: 1802, column: 45, scope: !3814)
!3930 = !DILocation(line: 1802, column: 12, scope: !3814, atomGroup: 19, atomRank: 2)
!3931 = !DILocation(line: 1803, column: 14, scope: !3932, atomGroup: 20, atomRank: 2)
!3932 = distinct !DILexicalBlock(scope: !3814, file: !228, line: 1803, column: 9)
!3933 = !DILocation(line: 1806, column: 14, scope: !3934)
!3934 = distinct !DILexicalBlock(scope: !3814, file: !228, line: 1806, column: 9)
!3935 = !DILocation(line: 1803, column: 14, scope: !3932, atomGroup: 20, atomRank: 1)
!3936 = !DILocation(line: 1804, column: 18, scope: !3937, atomGroup: 21, atomRank: 2)
!3937 = distinct !DILexicalBlock(scope: !3932, file: !228, line: 1803, column: 31)
!3938 = !DILocation(line: 1804, column: 18, scope: !3937, atomGroup: 21, atomRank: 1)
!3939 = !DILocation(line: 1805, column: 5, scope: !3937)
!3940 = !DILocation(line: 1806, column: 20, scope: !3934)
!3941 = !DILocation(line: 1806, column: 20, scope: !3934, atomGroup: 22, atomRank: 2)
!3942 = !DILocation(line: 1806, column: 9, scope: !3934, atomGroup: 22, atomRank: 1)
!3943 = !DILocation(line: 1807, column: 48, scope: !3944)
!3944 = distinct !DILexicalBlock(scope: !3934, file: !228, line: 1806, column: 30)
!3945 = !DILocation(line: 1807, column: 45, scope: !3944)
!3946 = !DILocation(line: 1807, column: 64, scope: !3944)
!3947 = !DILocation(line: 1807, column: 56, scope: !3944)
!3948 = !DILocation(line: 1807, column: 54, scope: !3944)
!3949 = !DILocation(line: 1807, column: 70, scope: !3944)
!3950 = !DILocation(line: 1807, column: 38, scope: !3944)
!3951 = !DILocation(line: 1807, column: 77, scope: !3944)
!3952 = !DILocation(line: 1807, column: 93, scope: !3944)
!3953 = !DILocation(line: 1807, column: 20, scope: !3944, atomGroup: 23, atomRank: 2)
!3954 = !DILocation(line: 1807, column: 12, scope: !3944)
!3955 = !DILocation(line: 1807, column: 18, scope: !3944, atomGroup: 23, atomRank: 1)
!3956 = !DILocation(line: 1809, column: 12, scope: !3957)
!3957 = distinct !DILexicalBlock(scope: !3814, file: !228, line: 1809, column: 9)
!3958 = !DILocation(line: 1809, column: 18, scope: !3957)
!3959 = !DILocation(line: 1809, column: 18, scope: !3957, atomGroup: 24, atomRank: 2)
!3960 = !DILocation(line: 1809, column: 18, scope: !3957, atomGroup: 24, atomRank: 1)
!3961 = !DILocation(line: 1810, column: 27, scope: !3962)
!3962 = distinct !DILexicalBlock(scope: !3957, file: !228, line: 1809, column: 27)
!3963 = !DILocation(line: 1810, column: 19, scope: !3962)
!3964 = !DILocation(line: 1810, column: 32, scope: !3962, atomGroup: 25, atomRank: 3)
!3965 = !DILocation(line: 1810, column: 19, scope: !3962, atomGroup: 25, atomRank: 2)
!3966 = !DILocation(line: 1810, column: 17, scope: !3962, atomGroup: 25, atomRank: 1)
!3967 = !DILocation(line: 1811, column: 5, scope: !3962)
!3968 = !DILocation(line: 1812, column: 20, scope: !3842)
!3969 = !DILocation(line: 1812, column: 20, scope: !3842, atomGroup: 26, atomRank: 2)
!3970 = !DILocation(line: 1812, column: 9, scope: !3842, atomGroup: 26, atomRank: 1)
!3971 = !DILocation(line: 1813, column: 21, scope: !3840)
!3972 = !DILocation(line: 1813, column: 26, scope: !3840, atomGroup: 27, atomRank: 2)
!3973 = !DILocation(line: 1813, column: 36, scope: !3840, atomGroup: 27, atomRank: 1)
!3974 = !DILocation(line: 1814, column: 21, scope: !3839, atomGroup: 29, atomRank: 1)
!3975 = !DILocation(line: 1815, column: 42, scope: !3839, atomGroup: 30, atomRank: 1)
!3976 = !DILocation(line: 1815, column: 114, scope: !3839, atomGroup: 30, atomRank: 3)
!3977 = !DILocation(line: 1815, column: 107, scope: !3839, atomGroup: 30, atomRank: 2)
!3978 = !DILocation(line: 1815, column: 19, scope: !3839, atomGroup: 30, atomRank: 1)
!3979 = distinct !DIAssignID()
!3980 = distinct !DIAssignID()
!3981 = distinct !DIAssignID()
!3982 = distinct !DIAssignID()
!3983 = distinct !DIAssignID()
!3984 = distinct !DIAssignID()
!3985 = distinct !DIAssignID()
!3986 = distinct !DIAssignID()
!3987 = distinct !DIAssignID()
!3988 = !DILocation(line: 1816, column: 13, scope: !3839)
!3989 = !DILocation(line: 0, scope: !3838)
!3990 = !DILocation(line: 1818, column: 118, scope: !3838)
!3991 = !DILocation(line: 1818, column: 130, scope: !3838)
!3992 = !DILocation(line: 1818, column: 117, scope: !3838)
!3993 = !DILocation(line: 1818, column: 117, scope: !3838, atomGroup: 34, atomRank: 2)
!3994 = !DILocation(line: 1818, column: 180, scope: !3838)
!3995 = !DILocation(line: 1819, column: 16, scope: !3839)
!3996 = !DILocation(line: 1819, column: 23, scope: !3839, atomGroup: 36, atomRank: 1)
!3997 = !DILocation(line: 1820, column: 28, scope: !3839)
!3998 = !DILocation(line: 1820, column: 34, scope: !3839)
!3999 = !DILocation(line: 1820, column: 44, scope: !3839, atomGroup: 37, atomRank: 2)
!4000 = !DILocation(line: 1820, column: 22, scope: !3839, atomGroup: 37, atomRank: 1)
!4001 = !DILocation(line: 1821, column: 9, scope: !3839)
!4002 = !DILocation(line: 1824, column: 28, scope: !4003)
!4003 = distinct !DILexicalBlock(scope: !4004, file: !228, line: 1823, column: 27)
!4004 = distinct !DILexicalBlock(scope: !3814, file: !228, line: 1823, column: 9)
!4005 = !DILocation(line: 1824, column: 34, scope: !4003, atomGroup: 39, atomRank: 3)
!4006 = !DILocation(line: 1824, column: 18, scope: !4003, atomGroup: 39, atomRank: 1)
!4007 = !DILocation(line: 1825, column: 27, scope: !4008, atomGroup: 40, atomRank: 2)
!4008 = distinct !DILexicalBlock(scope: !4003, file: !228, line: 1825, column: 13)
!4009 = !DILocation(line: 1825, column: 27, scope: !4008, atomGroup: 40, atomRank: 1)
!4010 = !DILocation(line: 1826, column: 22, scope: !4011, atomGroup: 41, atomRank: 1)
!4011 = distinct !DILexicalBlock(scope: !4008, file: !228, line: 1825, column: 38)
!4012 = !DILocation(line: 1827, column: 22, scope: !4011, atomGroup: 42, atomRank: 2)
!4013 = !DILocation(line: 1827, column: 22, scope: !4011, atomGroup: 42, atomRank: 1)
!4014 = !DILocation(line: 1828, column: 13, scope: !4011, atomGroup: 43, atomRank: 1)
!4015 = !DILocation(line: 1832, column: 1, scope: !3814)
!4016 = !DILocation(line: 1832, column: 1, scope: !3814, atomGroup: 45, atomRank: 1)
!4017 = distinct !DISubprogram(name: "EftKiBomb_Reset", scope: !228, file: !228, line: 1688, type: !153, scopeLine: 1688, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4018, keyInstructions: true)
!4018 = !{!4019}
!4019 = !DILocalVariable(name: "task", arg: 1, scope: !4017, file: !228, line: 1688, type: !155)
!4020 = !DILocation(line: 0, scope: !4017)
!4021 = !DILocation(line: 1689, column: 5, scope: !4017)
!4022 = !DILocation(line: 1690, column: 1, scope: !4017, atomGroup: 1, atomRank: 1)
!4023 = distinct !DISubprogram(name: "EftKiBomb_PostUpdate", scope: !228, file: !228, line: 1693, type: !153, scopeLine: 1693, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4024, keyInstructions: true)
!4024 = !{!4025}
!4025 = !DILocalVariable(name: "task", arg: 1, scope: !4023, file: !228, line: 1693, type: !155)
!4026 = !DILocation(line: 0, scope: !4023)
!4027 = !DILocation(line: 1694, column: 5, scope: !4023)
!4028 = !DILocation(line: 1695, column: 1, scope: !4023, atomGroup: 1, atomRank: 1)
!4029 = distinct !DISubprogram(name: "EftKiBomb_HandleHits", scope: !228, file: !228, line: 1838, type: !153, scopeLine: 1838, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4030, keyInstructions: true)
!4030 = !{!4031, !4032, !4033, !4035, !4036, !4037, !4038, !4039, !4040}
!4031 = !DILocalVariable(name: "task", arg: 1, scope: !4029, file: !228, line: 1838, type: !155)
!4032 = !DILocalVariable(name: "n", scope: !4029, file: !228, line: 1839, type: !15)
!4033 = !DILocalVariable(name: "angles", scope: !4029, file: !228, line: 1840, type: !4034)
!4034 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !46)
!4035 = !DILocalVariable(name: "refl", scope: !4029, file: !228, line: 1841, type: !15)
!4036 = !DILocalVariable(name: "w", scope: !4029, file: !228, line: 1842, type: !174)
!4037 = !DILocalVariable(name: "vel", scope: !4029, file: !228, line: 1843, type: !3830)
!4038 = !DILocalVariable(name: "r", scope: !4029, file: !228, line: 1844, type: !22)
!4039 = !DILocalVariable(name: "speed", scope: !4029, file: !228, line: 1845, type: !22)
!4040 = !DILocalVariable(name: "spin", scope: !4029, file: !228, line: 1846, type: !22)
!4041 = distinct !DIAssignID()
!4042 = !DILocation(line: 0, scope: !4029)
!4043 = distinct !DIAssignID()
!4044 = distinct !DIAssignID()
!4045 = !DILocation(line: 1839, column: 5, scope: !4029)
!4046 = !DILocation(line: 1839, column: 13, scope: !4029, atomGroup: 1, atomRank: 1)
!4047 = distinct !DIAssignID()
!4048 = distinct !DIAssignID()
!4049 = !DILocation(line: 1841, column: 5, scope: !4029)
!4050 = !DILocation(line: 1842, column: 42, scope: !4029)
!4051 = !DILocation(line: 1842, column: 42, scope: !4029, atomGroup: 3, atomRank: 2)
!4052 = !DILocation(line: 1848, column: 12, scope: !4053)
!4053 = distinct !DILexicalBlock(scope: !4029, file: !228, line: 1848, column: 9)
!4054 = !DILocation(line: 1848, column: 19, scope: !4053, atomGroup: 4, atomRank: 2)
!4055 = !DILocation(line: 1848, column: 19, scope: !4053, atomGroup: 4, atomRank: 1)
!4056 = !DILocation(line: 1851, column: 12, scope: !4057)
!4057 = distinct !DILexicalBlock(scope: !4029, file: !228, line: 1851, column: 9)
!4058 = !DILocation(line: 1851, column: 18, scope: !4057)
!4059 = !DILocation(line: 1851, column: 18, scope: !4057, atomGroup: 6, atomRank: 2)
!4060 = !DILocation(line: 1851, column: 18, scope: !4057, atomGroup: 6, atomRank: 1)
!4061 = !DILocation(line: 1852, column: 45, scope: !4062)
!4062 = distinct !DILexicalBlock(scope: !4063, file: !228, line: 1852, column: 13)
!4063 = distinct !DILexicalBlock(scope: !4057, file: !228, line: 1851, column: 27)
!4064 = !DILocation(line: 1852, column: 38, scope: !4062)
!4065 = !DILocation(line: 1852, column: 14, scope: !4062)
!4066 = !DILocation(line: 1852, column: 14, scope: !4062, atomGroup: 7, atomRank: 2)
!4067 = !DILocation(line: 0, scope: !4062)
!4068 = !DILocation(line: 1852, column: 13, scope: !4062, atomGroup: 7, atomRank: 1)
!4069 = !DILocation(line: 1853, column: 13, scope: !4070)
!4070 = distinct !DILexicalBlock(scope: !4062, file: !228, line: 1852, column: 56)
!4071 = !DILocation(line: 1854, column: 9, scope: !4070)
!4072 = !DILocation(line: 1855, column: 13, scope: !4073)
!4073 = distinct !DILexicalBlock(scope: !4062, file: !228, line: 1854, column: 16)
!4074 = !DILocation(line: 1858, column: 9, scope: !4075)
!4075 = distinct !DILexicalBlock(scope: !4057, file: !228, line: 1857, column: 12)
!4076 = !DILocation(line: 1860, column: 15, scope: !4077)
!4077 = distinct !DILexicalBlock(scope: !4029, file: !228, line: 1860, column: 9)
!4078 = !DILocation(line: 1860, column: 19, scope: !4077)
!4079 = !DILocation(line: 1860, column: 19, scope: !4077, atomGroup: 8, atomRank: 2)
!4080 = !DILocation(line: 1860, column: 19, scope: !4077, atomGroup: 8, atomRank: 1)
!4081 = !DILocation(line: 1861, column: 28, scope: !4082)
!4082 = distinct !DILexicalBlock(scope: !4077, file: !228, line: 1860, column: 27)
!4083 = !DILocation(line: 1861, column: 19, scope: !4082)
!4084 = !DILocation(line: 1861, column: 40, scope: !4082)
!4085 = !DILocation(line: 1861, column: 9, scope: !4082)
!4086 = !DILocation(line: 1862, column: 24, scope: !4082)
!4087 = !DILocation(line: 1862, column: 39, scope: !4082, atomGroup: 9, atomRank: 2)
!4088 = !DILocation(line: 1862, column: 18, scope: !4082, atomGroup: 9, atomRank: 1)
!4089 = !DILocation(line: 1863, column: 5, scope: !4082)
!4090 = !DILocation(line: 1863, column: 26, scope: !4091)
!4091 = distinct !DILexicalBlock(scope: !4077, file: !228, line: 1863, column: 16)
!4092 = !DILocation(line: 1863, column: 26, scope: !4091, atomGroup: 10, atomRank: 2)
!4093 = !DILocation(line: 1863, column: 26, scope: !4091, atomGroup: 10, atomRank: 1)
!4094 = !DILocation(line: 1864, column: 28, scope: !4095)
!4095 = distinct !DILexicalBlock(scope: !4091, file: !228, line: 1863, column: 34)
!4096 = !DILocation(line: 1864, column: 19, scope: !4095)
!4097 = !DILocation(line: 1864, column: 40, scope: !4095)
!4098 = !DILocation(line: 1864, column: 9, scope: !4095)
!4099 = !DILocation(line: 1865, column: 18, scope: !4095)
!4100 = !DILocation(line: 1865, column: 18, scope: !4095, atomGroup: 11, atomRank: 2)
!4101 = !DILocation(line: 1865, column: 18, scope: !4095, atomGroup: 11, atomRank: 1)
!4102 = !DILocation(line: 1866, column: 5, scope: !4095)
!4103 = !DILocation(line: 1866, column: 26, scope: !4104)
!4104 = distinct !DILexicalBlock(scope: !4091, file: !228, line: 1866, column: 16)
!4105 = !DILocation(line: 1866, column: 26, scope: !4104, atomGroup: 12, atomRank: 2)
!4106 = !DILocation(line: 1866, column: 26, scope: !4104, atomGroup: 12, atomRank: 1)
!4107 = !DILocation(line: 1867, column: 24, scope: !4108, atomGroup: 13, atomRank: 2)
!4108 = distinct !DILexicalBlock(scope: !4104, file: !228, line: 1866, column: 43)
!4109 = !DILocation(line: 1868, column: 24, scope: !4108)
!4110 = !DILocation(line: 1868, column: 9, scope: !4108)
!4111 = !DILocation(line: 1869, column: 31, scope: !4108)
!4112 = !DILocation(line: 1869, column: 35, scope: !4108)
!4113 = !DILocation(line: 1869, column: 45, scope: !4108)
!4114 = !DILocation(line: 1869, column: 52, scope: !4108)
!4115 = !DILocation(line: 1869, column: 37, scope: !4108, atomGroup: 14, atomRank: 2)
!4116 = !DILocation(line: 1869, column: 17, scope: !4108)
!4117 = !DILocation(line: 1869, column: 23, scope: !4108, atomGroup: 14, atomRank: 1)
!4118 = !DILocation(line: 1870, column: 35, scope: !4108)
!4119 = !DILocation(line: 1870, column: 52, scope: !4108)
!4120 = !DILocation(line: 1870, column: 37, scope: !4108, atomGroup: 15, atomRank: 2)
!4121 = !DILocation(line: 1870, column: 21, scope: !4108)
!4122 = !DILocation(line: 1870, column: 23, scope: !4108, atomGroup: 15, atomRank: 1)
!4123 = !DILocation(line: 1871, column: 35, scope: !4108)
!4124 = !DILocation(line: 1871, column: 52, scope: !4108)
!4125 = !DILocation(line: 1871, column: 37, scope: !4108, atomGroup: 16, atomRank: 2)
!4126 = !DILocation(line: 1871, column: 21, scope: !4108)
!4127 = !DILocation(line: 1871, column: 23, scope: !4108, atomGroup: 16, atomRank: 1)
!4128 = !DILocation(line: 1872, column: 19, scope: !4129)
!4129 = distinct !DILexicalBlock(scope: !4108, file: !228, line: 1872, column: 13)
!4130 = !DILocation(line: 1872, column: 23, scope: !4129)
!4131 = !DILocation(line: 1872, column: 23, scope: !4129, atomGroup: 17, atomRank: 2)
!4132 = !DILocation(line: 1872, column: 23, scope: !4129, atomGroup: 17, atomRank: 1)
!4133 = !DILocation(line: 1873, column: 43, scope: !4134)
!4134 = distinct !DILexicalBlock(scope: !4129, file: !228, line: 1872, column: 31)
!4135 = !DILocation(line: 1873, column: 36, scope: !4134)
!4136 = !DILocation(line: 1873, column: 50, scope: !4134)
!4137 = !DILocation(line: 1873, column: 13, scope: !4134)
!4138 = !DILocation(line: 1874, column: 9, scope: !4134)
!4139 = !DILocation(line: 1875, column: 16, scope: !4140)
!4140 = distinct !DILexicalBlock(scope: !4108, file: !228, line: 1875, column: 13)
!4141 = !DILocation(line: 1875, column: 24, scope: !4140, atomGroup: 18, atomRank: 2)
!4142 = !DILocation(line: 1875, column: 24, scope: !4140, atomGroup: 18, atomRank: 1)
!4143 = !DILocation(line: 1876, column: 23, scope: !4144)
!4144 = distinct !DILexicalBlock(scope: !4145, file: !228, line: 1876, column: 17)
!4145 = distinct !DILexicalBlock(scope: !4140, file: !228, line: 1875, column: 29)
!4146 = !DILocation(line: 1876, column: 27, scope: !4144)
!4147 = !DILocation(line: 1876, column: 27, scope: !4144, atomGroup: 19, atomRank: 2)
!4148 = !DILocation(line: 1876, column: 27, scope: !4144, atomGroup: 19, atomRank: 1)
!4149 = !DILocation(line: 1877, column: 32, scope: !4150)
!4150 = distinct !DILexicalBlock(scope: !4144, file: !228, line: 1876, column: 35)
!4151 = !DILocation(line: 1877, column: 17, scope: !4150)
!4152 = !DILocation(line: 1878, column: 17, scope: !4150)
!4153 = !DILocation(line: 1879, column: 13, scope: !4150)
!4154 = !DILocation(line: 1880, column: 32, scope: !4155)
!4155 = distinct !DILexicalBlock(scope: !4144, file: !228, line: 1879, column: 20)
!4156 = !DILocation(line: 1880, column: 31, scope: !4155)
!4157 = !DILocation(line: 1880, column: 17, scope: !4155)
!4158 = !DILocation(line: 1882, column: 13, scope: !4145)
!4159 = !DILocation(line: 1883, column: 24, scope: !4145)
!4160 = !DILocation(line: 1883, column: 30, scope: !4145, atomGroup: 20, atomRank: 2)
!4161 = !DILocation(line: 1884, column: 16, scope: !4145)
!4162 = !DILocation(line: 1884, column: 21, scope: !4145)
!4163 = !DILocation(line: 1884, column: 21, scope: !4145, atomGroup: 21, atomRank: 2)
!4164 = !DILocation(line: 1884, column: 21, scope: !4145, atomGroup: 21, atomRank: 1)
!4165 = !DILocation(line: 1885, column: 20, scope: !4145)
!4166 = !DILocation(line: 1885, column: 27, scope: !4145, atomGroup: 22, atomRank: 2)
!4167 = !DILocation(line: 1886, column: 22, scope: !4145, atomGroup: 23, atomRank: 1)
!4168 = !DILocation(line: 1887, column: 39, scope: !4145)
!4169 = !DILocation(line: 1887, column: 45, scope: !4145)
!4170 = !DILocation(line: 1887, column: 47, scope: !4145)
!4171 = !DILocation(line: 1887, column: 41, scope: !4145, atomGroup: 24, atomRank: 2)
!4172 = !DILocation(line: 1887, column: 27, scope: !4145, atomGroup: 24, atomRank: 1)
!4173 = !DILocation(line: 1888, column: 39, scope: !4145)
!4174 = !DILocation(line: 1888, column: 45, scope: !4145)
!4175 = !DILocation(line: 1888, column: 47, scope: !4145)
!4176 = !DILocation(line: 1888, column: 41, scope: !4145, atomGroup: 25, atomRank: 2)
!4177 = !DILocation(line: 1888, column: 27, scope: !4145, atomGroup: 25, atomRank: 1)
!4178 = !DILocation(line: 1889, column: 39, scope: !4145)
!4179 = !DILocation(line: 1889, column: 45, scope: !4145)
!4180 = !DILocation(line: 1889, column: 47, scope: !4145)
!4181 = !DILocation(line: 1889, column: 41, scope: !4145, atomGroup: 26, atomRank: 2)
!4182 = !DILocation(line: 1889, column: 27, scope: !4145, atomGroup: 26, atomRank: 1)
!4183 = !DILocation(line: 1890, column: 27, scope: !4145)
!4184 = !DILocation(line: 1890, column: 29, scope: !4145, atomGroup: 27, atomRank: 2)
!4185 = !DILocation(line: 1890, column: 20, scope: !4145, atomGroup: 27, atomRank: 1)
!4186 = !DILocation(line: 1891, column: 34, scope: !4145)
!4187 = !DILocation(line: 1891, column: 36, scope: !4145, atomGroup: 28, atomRank: 2)
!4188 = !DILocation(line: 1891, column: 27, scope: !4145, atomGroup: 28, atomRank: 1)
!4189 = !DILocation(line: 1892, column: 34, scope: !4145)
!4190 = !DILocation(line: 1892, column: 36, scope: !4145, atomGroup: 29, atomRank: 2)
!4191 = !DILocation(line: 1892, column: 27, scope: !4145, atomGroup: 29, atomRank: 1)
!4192 = !DILocation(line: 1893, column: 23, scope: !4145)
!4193 = !DILocation(line: 1893, column: 23, scope: !4145, atomGroup: 30, atomRank: 2)
!4194 = !DILocation(line: 1893, column: 23, scope: !4145, atomGroup: 30, atomRank: 1)
!4195 = !DILocation(line: 1894, column: 23, scope: !4196)
!4196 = distinct !DILexicalBlock(scope: !4145, file: !228, line: 1894, column: 17)
!4197 = !DILocation(line: 1920, column: 1, scope: !4029)
!4198 = !DILocation(line: 1901, column: 20, scope: !4199, atomGroup: 35, atomRank: 1)
!4199 = distinct !DILexicalBlock(scope: !4140, file: !228, line: 1900, column: 16)
!4200 = !DILocation(line: 1902, column: 27, scope: !4199, atomGroup: 36, atomRank: 1)
!4201 = !DILocation(line: 1903, column: 27, scope: !4199, atomGroup: 37, atomRank: 1)
!4202 = !DILocation(line: 1904, column: 16, scope: !4199)
!4203 = !DILocation(line: 1904, column: 24, scope: !4199, atomGroup: 38, atomRank: 1)
!4204 = !DILocation(line: 1905, column: 16, scope: !4199)
!4205 = !DILocation(line: 1905, column: 21, scope: !4199, atomGroup: 39, atomRank: 1)
!4206 = !DILocation(line: 1906, column: 39, scope: !4199, atomGroup: 40, atomRank: 2)
!4207 = !DILocation(line: 1906, column: 27, scope: !4199, atomGroup: 40, atomRank: 1)
!4208 = !DILocation(line: 1907, column: 39, scope: !4199)
!4209 = !DILocation(line: 1907, column: 46, scope: !4199)
!4210 = !DILocation(line: 1907, column: 41, scope: !4199, atomGroup: 41, atomRank: 2)
!4211 = !DILocation(line: 1907, column: 27, scope: !4199, atomGroup: 41, atomRank: 1)
!4212 = !DILocation(line: 1908, column: 39, scope: !4199, atomGroup: 42, atomRank: 2)
!4213 = !DILocation(line: 1908, column: 27, scope: !4199, atomGroup: 42, atomRank: 1)
!4214 = !DILocation(line: 1909, column: 28, scope: !4199)
!4215 = !DILocation(line: 1909, column: 27, scope: !4199)
!4216 = !DILocation(line: 1909, column: 13, scope: !4199)
!4217 = !DILocation(line: 1910, column: 39, scope: !4199)
!4218 = !DILocation(line: 1910, column: 45, scope: !4199)
!4219 = !DILocation(line: 1910, column: 52, scope: !4199)
!4220 = !DILocation(line: 1910, column: 47, scope: !4199)
!4221 = !DILocation(line: 1910, column: 41, scope: !4199, atomGroup: 43, atomRank: 2)
!4222 = !DILocation(line: 1910, column: 27, scope: !4199, atomGroup: 43, atomRank: 1)
!4223 = !DILocation(line: 1911, column: 39, scope: !4199)
!4224 = !DILocation(line: 1911, column: 45, scope: !4199)
!4225 = !DILocation(line: 1911, column: 47, scope: !4199)
!4226 = !DILocation(line: 1911, column: 41, scope: !4199, atomGroup: 44, atomRank: 2)
!4227 = !DILocation(line: 1911, column: 27, scope: !4199, atomGroup: 44, atomRank: 1)
!4228 = !DILocation(line: 1912, column: 39, scope: !4199)
!4229 = !DILocation(line: 1912, column: 45, scope: !4199)
!4230 = !DILocation(line: 1912, column: 47, scope: !4199)
!4231 = !DILocation(line: 1912, column: 41, scope: !4199, atomGroup: 45, atomRank: 2)
!4232 = !DILocation(line: 1912, column: 27, scope: !4199, atomGroup: 45, atomRank: 1)
!4233 = !DILocation(line: 1913, column: 22, scope: !4234)
!4234 = distinct !DILexicalBlock(scope: !4199, file: !228, line: 1913, column: 17)
!4235 = !DILocation(line: 1913, column: 28, scope: !4234)
!4236 = !DILocation(line: 1913, column: 28, scope: !4234, atomGroup: 46, atomRank: 2)
!4237 = !DILocation(line: 1913, column: 17, scope: !4234, atomGroup: 46, atomRank: 1)
!4238 = !DILocation(line: 1914, column: 53, scope: !4239)
!4239 = distinct !DILexicalBlock(scope: !4234, file: !228, line: 1913, column: 38)
!4240 = !DILocation(line: 1914, column: 65, scope: !4239)
!4241 = !DILocation(line: 1914, column: 46, scope: !4239)
!4242 = !DILocation(line: 1914, column: 70, scope: !4239)
!4243 = !DILocation(line: 1914, column: 86, scope: !4239)
!4244 = !DILocation(line: 1914, column: 28, scope: !4239, atomGroup: 47, atomRank: 2)
!4245 = !DILocation(line: 1914, column: 20, scope: !4239)
!4246 = !DILocation(line: 1914, column: 26, scope: !4239, atomGroup: 47, atomRank: 1)
!4247 = !DILocation(line: 1915, column: 27, scope: !4239)
!4248 = !DILocation(line: 1915, column: 27, scope: !4239, atomGroup: 48, atomRank: 2)
!4249 = !DILocation(line: 1915, column: 27, scope: !4239, atomGroup: 48, atomRank: 1)
!4250 = !DILocation(line: 1917, column: 22, scope: !4199)
!4251 = !DILocation(line: 1916, column: 13, scope: !4239)
!4252 = !DILocation(line: 1917, column: 22, scope: !4199, atomGroup: 49, atomRank: 2)
!4253 = !DILocation(line: 1917, column: 22, scope: !4199, atomGroup: 49, atomRank: 1)
!4254 = !DILocation(line: 1897, column: 27, scope: !4255, atomGroup: 33, atomRank: 1)
!4255 = distinct !DILexicalBlock(scope: !4145, file: !228, line: 1897, column: 17)
!4256 = !DILocation(line: 1920, column: 1, scope: !4029, atomGroup: 50, atomRank: 1)
!4257 = distinct !DISubprogram(name: "EftKiBomb_Draw", scope: !228, file: !228, line: 1698, type: !153, scopeLine: 1698, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4258, keyInstructions: true)
!4258 = !{!4259}
!4259 = !DILocalVariable(name: "task", arg: 1, scope: !4257, file: !228, line: 1698, type: !155)
!4260 = !DILocation(line: 0, scope: !4257)
!4261 = !DILocation(line: 1699, column: 5, scope: !4257)
!4262 = !DILocation(line: 1700, column: 1, scope: !4257, atomGroup: 1, atomRank: 1)
!4263 = distinct !DISubprogram(name: "EftKiBomb_UpdateModel", scope: !228, file: !228, line: 1923, type: !153, scopeLine: 1923, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4264, keyInstructions: true)
!4264 = !{!4265, !4266, !4267, !4268, !4269, !4270, !4274, !4275}
!4265 = !DILocalVariable(name: "task", arg: 1, scope: !4263, file: !228, line: 1923, type: !155)
!4266 = !DILocalVariable(name: "m", scope: !4263, file: !228, line: 1924, type: !206)
!4267 = !DILocalVariable(name: "s", scope: !4263, file: !228, line: 1925, type: !206)
!4268 = !DILocalVariable(name: "pos", scope: !4263, file: !228, line: 1926, type: !15)
!4269 = !DILocalVariable(name: "w", scope: !4263, file: !228, line: 1927, type: !174)
!4270 = !DILocalVariable(name: "__r2l31", scope: !4271, file: !228, line: 1936, type: !22)
!4271 = distinct !DILexicalBlock(scope: !4272, file: !228, line: 1936, column: 10)
!4272 = distinct !DILexicalBlock(scope: !4273, file: !228, line: 1929, column: 26)
!4273 = distinct !DILexicalBlock(scope: !4263, file: !228, line: 1929, column: 9)
!4274 = !DILocalVariable(name: "__r2l32", scope: !4271, file: !228, line: 1936, type: !3687)
!4275 = !DILocalVariable(name: "__r2l33", scope: !4271, file: !228, line: 1936, type: !3687)
!4276 = distinct !DIAssignID()
!4277 = !DILocation(line: 0, scope: !4263)
!4278 = distinct !DIAssignID()
!4279 = distinct !DIAssignID()
!4280 = !DILocation(line: 1924, column: 5, scope: !4263)
!4281 = !DILocation(line: 1925, column: 5, scope: !4263)
!4282 = !DILocation(line: 1926, column: 5, scope: !4263)
!4283 = !DILocation(line: 1927, column: 42, scope: !4263)
!4284 = !DILocation(line: 1927, column: 42, scope: !4263, atomGroup: 1, atomRank: 2)
!4285 = !DILocation(line: 1929, column: 12, scope: !4273)
!4286 = !DILocation(line: 1929, column: 19, scope: !4273, atomGroup: 2, atomRank: 2)
!4287 = !DILocation(line: 1929, column: 19, scope: !4273, atomGroup: 2, atomRank: 1)
!4288 = !DILocation(line: 1930, column: 9, scope: !4272)
!4289 = !DILocation(line: 1931, column: 9, scope: !4272)
!4290 = !DILocation(line: 1932, column: 25, scope: !4272)
!4291 = !DILocation(line: 1932, column: 30, scope: !4272, atomGroup: 3, atomRank: 2)
!4292 = !DILocation(line: 1932, column: 20, scope: !4272, atomGroup: 3, atomRank: 1)
!4293 = distinct !DIAssignID()
!4294 = !DILocation(line: 1933, column: 18, scope: !4272)
!4295 = !DILocation(line: 1933, column: 20, scope: !4272, atomGroup: 4, atomRank: 1)
!4296 = distinct !DIAssignID()
!4297 = !DILocation(line: 1934, column: 18, scope: !4272)
!4298 = !DILocation(line: 1934, column: 20, scope: !4272, atomGroup: 5, atomRank: 1)
!4299 = distinct !DIAssignID()
!4300 = !DILocation(line: 1935, column: 9, scope: !4272)
!4301 = !DILocation(line: 1936, column: 57, scope: !4271)
!4302 = !DILocation(line: 1936, column: 53, scope: !4271)
!4303 = !DILocation(line: 1936, column: 35, scope: !4271, atomGroup: 6, atomRank: 2)
!4304 = !DILocation(line: 0, scope: !4271)
!4305 = !DILocation(line: 1936, column: 122, scope: !4271)
!4306 = !DILocation(line: 1937, column: 32, scope: !4272)
!4307 = !DILocation(line: 1937, column: 36, scope: !4272)
!4308 = !DILocation(line: 1937, column: 51, scope: !4272)
!4309 = !DILocation(line: 1937, column: 53, scope: !4272)
!4310 = !DILocation(line: 1937, column: 82, scope: !4272)
!4311 = !DILocation(line: 1937, column: 9, scope: !4272)
!4312 = !DILocation(line: 1938, column: 9, scope: !4272)
!4313 = !DILocation(line: 1939, column: 26, scope: !4272)
!4314 = !DILocation(line: 1939, column: 9, scope: !4272)
!4315 = !DILocation(line: 1940, column: 5, scope: !4272)
!4316 = !DILocation(line: 1941, column: 1, scope: !4263)
!4317 = !DILocation(line: 1941, column: 1, scope: !4263, atomGroup: 9, atomRank: 1)
!4318 = distinct !DISubprogram(name: "EftKiBombMgr_Init", scope: !228, file: !228, line: 1704, type: !1700, scopeLine: 1704, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4319, keyInstructions: true)
!4319 = !{!4320, !4321, !4322, !4323, !4324, !4325, !4327}
!4320 = !DILocalVariable(name: "task", arg: 1, scope: !4318, file: !228, line: 1704, type: !155)
!4321 = !DILocalVariable(name: "arg", arg: 2, scope: !4318, file: !228, line: 1704, type: !1586)
!4322 = !DILocalVariable(name: "mgr", scope: !4318, file: !228, line: 1705, type: !158)
!4323 = !DILocalVariable(name: "res", scope: !4318, file: !228, line: 1706, type: !163)
!4324 = !DILocalVariable(name: "list", scope: !4318, file: !228, line: 1707, type: !94)
!4325 = !DILocalVariable(name: "__r2l21", scope: !4326, file: !228, line: 1710, type: !658)
!4326 = distinct !DILexicalBlock(scope: !4318, file: !228, line: 1710, column: 17)
!4327 = !DILocalVariable(name: "__r2l22", scope: !4326, file: !228, line: 1710, type: !34)
!4328 = !DILocation(line: 0, scope: !4318)
!4329 = !DILocation(line: 1705, column: 47, scope: !4318)
!4330 = !DILocation(line: 1705, column: 47, scope: !4318, atomGroup: 1, atomRank: 2)
!4331 = !DILocation(line: 1709, column: 14, scope: !4318, atomGroup: 2, atomRank: 1)
!4332 = !DILocation(line: 0, scope: !4326)
!4333 = !DILocation(line: 1710, column: 88, scope: !4326, atomGroup: 5, atomRank: 2)
!4334 = !DILocation(line: 1710, column: 111, scope: !4326, atomGroup: 3, atomRank: 2)
!4335 = !DILocation(line: 1710, column: 16, scope: !4318, atomGroup: 3, atomRank: 2)
!4336 = !DILocation(line: 1710, column: 14, scope: !4318, atomGroup: 3, atomRank: 1)
!4337 = !DILocation(line: 1711, column: 5, scope: !4318)
!4338 = !DILocation(line: 1712, column: 16, scope: !4318, atomGroup: 6, atomRank: 2)
!4339 = !DILocation(line: 1713, column: 43, scope: !4318)
!4340 = !DILocation(line: 1713, column: 17, scope: !4318, atomGroup: 7, atomRank: 3)
!4341 = !DILocation(line: 1713, column: 17, scope: !4318, atomGroup: 7, atomRank: 2)
!4342 = !DILocation(line: 1713, column: 10, scope: !4318)
!4343 = !DILocation(line: 1713, column: 15, scope: !4318, atomGroup: 7, atomRank: 1)
!4344 = !DILocation(line: 1714, column: 18, scope: !4318, atomGroup: 8, atomRank: 3)
!4345 = !DILocation(line: 1714, column: 18, scope: !4318, atomGroup: 8, atomRank: 2)
!4346 = !DILocation(line: 1714, column: 10, scope: !4318)
!4347 = !DILocation(line: 1714, column: 16, scope: !4318, atomGroup: 8, atomRank: 1)
!4348 = !DILocation(line: 1715, column: 12, scope: !4318, atomGroup: 9, atomRank: 3)
!4349 = !DILocation(line: 1716, column: 21, scope: !4318)
!4350 = !DILocation(line: 1716, column: 29, scope: !4318)
!4351 = !DILocation(line: 1716, column: 5, scope: !4318)
!4352 = !DILocation(line: 1717, column: 1, scope: !4318, atomGroup: 10, atomRank: 1)
!4353 = !DISubprogram(name: "BtlScene_GetPackEntry", scope: !228, file: !228, line: 73, type: !4354, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4354 = !DISubroutineType(types: !4355)
!4355 = !{!321, !1586, !34}
!4356 = distinct !DISubprogram(name: "EftKiBombMgr_Term", scope: !228, file: !228, line: 1720, type: !153, scopeLine: 1720, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4357, keyInstructions: true)
!4357 = !{!4358, !4359, !4360, !4364}
!4358 = !DILocalVariable(name: "task", arg: 1, scope: !4356, file: !228, line: 1720, type: !155)
!4359 = !DILocalVariable(name: "mgr", scope: !4356, file: !228, line: 1721, type: !158)
!4360 = !DILocalVariable(name: "__r2l23", scope: !4361, file: !228, line: 1724, type: !163)
!4361 = distinct !DILexicalBlock(scope: !4362, file: !228, line: 1724, column: 10)
!4362 = distinct !DILexicalBlock(scope: !4363, file: !228, line: 1723, column: 24)
!4363 = distinct !DILexicalBlock(scope: !4356, file: !228, line: 1723, column: 9)
!4364 = !DILocalVariable(name: "__r2l24", scope: !4361, file: !228, line: 1724, type: !34)
!4365 = !DILocation(line: 0, scope: !4356)
!4366 = !DILocation(line: 1721, column: 47, scope: !4356)
!4367 = !DILocation(line: 1721, column: 47, scope: !4356, atomGroup: 1, atomRank: 2)
!4368 = !DILocation(line: 1723, column: 14, scope: !4363)
!4369 = !DILocation(line: 1723, column: 18, scope: !4363, atomGroup: 2, atomRank: 2)
!4370 = !DILocation(line: 1723, column: 18, scope: !4363, atomGroup: 2, atomRank: 1)
!4371 = !DILocation(line: 0, scope: !4361)
!4372 = !DILocation(line: 1724, column: 69, scope: !4361, atomGroup: 4, atomRank: 2)
!4373 = !DILocation(line: 1724, column: 114, scope: !4361)
!4374 = !DILocation(line: 1724, column: 92, scope: !4361)
!4375 = !DILocation(line: 1725, column: 18, scope: !4362, atomGroup: 5, atomRank: 1)
!4376 = !DILocation(line: 1726, column: 5, scope: !4362)
!4377 = !DILocation(line: 1727, column: 1, scope: !4356, atomGroup: 6, atomRank: 1)
!4378 = distinct !DISubprogram(name: "EftKiBombMgr_Update", scope: !228, file: !228, line: 1730, type: !700, scopeLine: 1730, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4379 = !DILocation(line: 1731, column: 1, scope: !4378, atomGroup: 1, atomRank: 1)
!4380 = distinct !DISubprogram(name: "EftKiBomb_Fire", scope: !228, file: !228, line: 1734, type: !3059, scopeLine: 1734, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4381, keyInstructions: true)
!4381 = !{!4382, !4383}
!4382 = !DILocalVariable(name: "arg", arg: 1, scope: !4380, file: !228, line: 1734, type: !179)
!4383 = !DILocalVariable(name: "list", scope: !4380, file: !228, line: 1735, type: !94)
!4384 = !DILocation(line: 0, scope: !4380)
!4385 = !DILocation(line: 1735, column: 54, scope: !4380)
!4386 = !DILocation(line: 1735, column: 50, scope: !4380)
!4387 = !DILocation(line: 1735, column: 34, scope: !4380, atomGroup: 1, atomRank: 3)
!4388 = !DILocation(line: 1735, column: 34, scope: !4380, atomGroup: 1, atomRank: 2)
!4389 = !DILocation(line: 1737, column: 14, scope: !4390, atomGroup: 2, atomRank: 2)
!4390 = distinct !DILexicalBlock(scope: !4380, file: !228, line: 1737, column: 9)
!4391 = !DILocation(line: 1737, column: 14, scope: !4390, atomGroup: 2, atomRank: 1)
!4392 = !DILocation(line: 1738, column: 9, scope: !4393)
!4393 = distinct !DILexicalBlock(scope: !4390, file: !228, line: 1737, column: 20)
!4394 = !DILocation(line: 1739, column: 9, scope: !4393)
!4395 = !DILocation(line: 1740, column: 5, scope: !4393)
!4396 = !DILocation(line: 1741, column: 1, scope: !4380, atomGroup: 3, atomRank: 1)
!4397 = distinct !DISubprogram(name: "EftKiBomb_SetContact", scope: !228, file: !228, line: 1745, type: !4398, scopeLine: 1745, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4400, keyInstructions: true)
!4398 = !DISubroutineType(types: !4399)
!4399 = !{null, !155, !3687}
!4400 = !{!4401, !4402}
!4401 = !DILocalVariable(name: "task", arg: 1, scope: !4397, file: !228, line: 1745, type: !155)
!4402 = !DILocalVariable(name: "mtx", arg: 2, scope: !4397, file: !228, line: 1745, type: !3687)
!4403 = !DILocation(line: 0, scope: !4397)
!4404 = !DILocation(line: 1746, column: 14, scope: !4405, atomGroup: 1, atomRank: 2)
!4405 = distinct !DILexicalBlock(scope: !4397, file: !228, line: 1746, column: 9)
!4406 = !DILocation(line: 1746, column: 19, scope: !4405, atomGroup: 1, atomRank: 1)
!4407 = !DILocation(line: 1746, column: 37, scope: !4405)
!4408 = !DILocation(line: 1746, column: 43, scope: !4405)
!4409 = !DILocation(line: 1746, column: 24, scope: !4405, atomGroup: 2, atomRank: 2)
!4410 = !DILocation(line: 1746, column: 49, scope: !4405, atomGroup: 2, atomRank: 1)
!4411 = !DILocation(line: 1746, column: 58, scope: !4405)
!4412 = !DILocation(line: 1746, column: 63, scope: !4405)
!4413 = !DILocation(line: 1746, column: 70, scope: !4405, atomGroup: 3, atomRank: 2)
!4414 = !DILocation(line: 1746, column: 49, scope: !4405, atomGroup: 3, atomRank: 1)
!4415 = !DILocation(line: 1747, column: 45, scope: !4416)
!4416 = distinct !DILexicalBlock(scope: !4405, file: !228, line: 1746, column: 91)
!4417 = !DILocation(line: 1747, column: 52, scope: !4416)
!4418 = !DILocation(line: 1747, column: 62, scope: !4416, atomGroup: 4, atomRank: 1)
!4419 = !DILocation(line: 1748, column: 5, scope: !4416)
!4420 = !DILocation(line: 1749, column: 1, scope: !4397, atomGroup: 5, atomRank: 1)
!4421 = distinct !DISubprogram(name: "EftKiBomb_Reflect", scope: !228, file: !228, line: 1752, type: !1221, scopeLine: 1752, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4422, keyInstructions: true)
!4422 = !{!4423, !4424, !4425, !4426, !4427}
!4423 = !DILocalVariable(name: "out", arg: 1, scope: !4421, file: !228, line: 1752, type: !277)
!4424 = !DILocalVariable(name: "v", arg: 2, scope: !4421, file: !228, line: 1752, type: !277)
!4425 = !DILocalVariable(name: "normal", arg: 3, scope: !4421, file: !228, line: 1752, type: !277)
!4426 = !DILocalVariable(name: "n", scope: !4421, file: !228, line: 1753, type: !15)
!4427 = !DILocalVariable(name: "d", scope: !4421, file: !228, line: 1754, type: !22)
!4428 = !DILocation(line: 0, scope: !4421)
!4429 = !DILocation(line: 1756, column: 20, scope: !4421)
!4430 = !DILocation(line: 1757, column: 20, scope: !4421)
!4431 = !DILocation(line: 1757, column: 11, scope: !4421, atomGroup: 2, atomRank: 2)
!4432 = !DILocation(line: 1758, column: 20, scope: !4421)
!4433 = !DILocation(line: 1759, column: 13, scope: !4421)
!4434 = !DILocation(line: 1759, column: 26, scope: !4421)
!4435 = !DILocation(line: 1759, column: 28, scope: !4421)
!4436 = !DILocation(line: 1759, column: 21, scope: !4421)
!4437 = !DILocation(line: 1759, column: 39, scope: !4421)
!4438 = !DILocation(line: 1759, column: 34, scope: !4421)
!4439 = !DILocation(line: 1759, column: 48, scope: !4421, atomGroup: 4, atomRank: 2)
!4440 = !DILocation(line: 1760, column: 19, scope: !4421, atomGroup: 5, atomRank: 2)
!4441 = !DILocation(line: 1760, column: 12, scope: !4421, atomGroup: 5, atomRank: 1)
!4442 = !DILocation(line: 1761, column: 17, scope: !4421)
!4443 = !DILocation(line: 1761, column: 19, scope: !4421, atomGroup: 6, atomRank: 2)
!4444 = !DILocation(line: 1761, column: 10, scope: !4421)
!4445 = !DILocation(line: 1761, column: 12, scope: !4421, atomGroup: 6, atomRank: 1)
!4446 = !DILocation(line: 1762, column: 17, scope: !4421)
!4447 = !DILocation(line: 1762, column: 19, scope: !4421, atomGroup: 7, atomRank: 2)
!4448 = !DILocation(line: 1762, column: 10, scope: !4421)
!4449 = !DILocation(line: 1762, column: 12, scope: !4421, atomGroup: 7, atomRank: 1)
!4450 = !DILocation(line: 1763, column: 10, scope: !4421)
!4451 = !DILocation(line: 1763, column: 12, scope: !4421, atomGroup: 8, atomRank: 1)
!4452 = !DILocation(line: 1764, column: 5, scope: !4421)
!4453 = !DILocation(line: 1765, column: 1, scope: !4421, atomGroup: 9, atomRank: 1)
!4454 = !DISubprogram(name: "BtlStage_GetBottom", scope: !228, file: !228, line: 74, type: !463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4455 = !DISubprogram(name: "BtlCharApi_GetOpponentObjId", scope: !228, file: !228, line: 79, type: !238, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4456 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !228, file: !228, line: 77, type: !2281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4457 = !DISubprogram(name: "Port_sqrtf", scope: !228, file: !228, line: 38, type: !4458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4458 = !DISubroutineType(types: !4459)
!4459 = !{!23, !22}
!4460 = !DISubprogram(name: "EftMath_WrapAngle", scope: !228, file: !228, line: 89, type: !4461, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4461 = !DISubroutineType(types: !4462)
!4462 = !{!22, !22}
!4463 = !DISubprogram(name: "EftImpact_SpawnBlast", scope: !228, file: !228, line: 124, type: !4464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4464 = !DISubroutineType(types: !4465)
!4465 = !{!34, !4466, !22, !22}
!4466 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3820, size: 64)
!4467 = !DISubprogram(name: "BtlCharApi_PlaySoundAt", scope: !228, file: !228, line: 85, type: !4468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4468 = !DISubroutineType(types: !4469)
!4469 = !{null, !277, !34, !34, !22, !22}
!4470 = !DISubprogram(name: "EftObj_SetVisible", scope: !228, file: !228, line: 140, type: !4471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4471 = !DISubroutineType(types: !4472)
!4472 = !{null, !34, !34}
!4473 = !DISubprogram(name: "EftGndDust_SpawnImpact", scope: !228, file: !228, line: 129, type: !4474, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4474 = !DISubroutineType(types: !4475)
!4475 = !{null, !34, !277, !22}
!4476 = !DISubprogram(name: "Mtx_Mul", scope: !228, file: !228, line: 48, type: !4477, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4477 = !DISubroutineType(types: !4478)
!4478 = !{null, !3687, !3687, !3687}
!4479 = !DISubprogram(name: "Mtx_RotateX", scope: !228, file: !228, line: 49, type: !4480, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4480 = !DISubroutineType(types: !4481)
!4481 = !{null, !3687, !3687, !22}
!4482 = distinct !DISubprogram(name: "EftKiObj_AddHitRecord", scope: !228, file: !228, line: 1946, type: !153, scopeLine: 1946, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4483, keyInstructions: true)
!4483 = !{!4484, !4485, !4499, !4500, !4501, !4502}
!4484 = !DILocalVariable(name: "task", arg: 1, scope: !4482, file: !228, line: 1946, type: !155)
!4485 = !DILocalVariable(name: "w", scope: !4482, file: !228, line: 1947, type: !4486)
!4486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4487, size: 32)
!4487 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftKiObj", file: !11, line: 423, baseType: !4488)
!4488 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftKiObj", file: !11, line: 416, size: 3840, elements: !4489)
!4489 = !{!4490, !4491, !4495, !4496, !4497, !4498}
!4490 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !4488, file: !11, line: 417, baseType: !175, size: 2432)
!4491 = !DIDerivedType(tag: DW_TAG_member, name: "unk130", scope: !4488, file: !11, line: 418, baseType: !4492, size: 1280, offset: 2432)
!4492 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 1280, elements: !4493)
!4493 = !{!4494}
!4494 = !DISubrange(count: 160)
!4495 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !4488, file: !11, line: 419, baseType: !94, size: 32, offset: 3712)
!4496 = !DIDerivedType(tag: DW_TAG_member, name: "unk1D4", scope: !4488, file: !11, line: 420, baseType: !156, size: 16, offset: 3744)
!4497 = !DIDerivedType(tag: DW_TAG_member, name: "unk1D6", scope: !4488, file: !11, line: 421, baseType: !156, size: 16, offset: 3760)
!4498 = !DIDerivedType(tag: DW_TAG_member, name: "unk1D8", scope: !4488, file: !11, line: 422, baseType: !78, size: 64, offset: 3776)
!4499 = !DILocalVariable(name: "rec", scope: !4482, file: !228, line: 1948, type: !763)
!4500 = !DILocalVariable(name: "a", scope: !4482, file: !228, line: 1949, type: !139)
!4501 = !DILocalVariable(name: "b", scope: !4482, file: !228, line: 1950, type: !139)
!4502 = !DILocalVariable(name: "radius", scope: !4482, file: !228, line: 1951, type: !22)
!4503 = !DILocation(line: 0, scope: !4482)
!4504 = !DILocation(line: 1947, column: 41, scope: !4482)
!4505 = !DILocation(line: 1947, column: 41, scope: !4482, atomGroup: 1, atomRank: 2)
!4506 = !DILocation(line: 1948, column: 36, scope: !4482, atomGroup: 2, atomRank: 3)
!4507 = !DILocation(line: 1948, column: 36, scope: !4482, atomGroup: 2, atomRank: 2)
!4508 = !DILocation(line: 1953, column: 17, scope: !4482, atomGroup: 3, atomRank: 2)
!4509 = !DILocation(line: 1953, column: 10, scope: !4482)
!4510 = !DILocation(line: 1953, column: 15, scope: !4482, atomGroup: 3, atomRank: 1)
!4511 = !DILocation(line: 1954, column: 10, scope: !4482)
!4512 = !DILocation(line: 1954, column: 22, scope: !4482)
!4513 = !DILocation(line: 1954, column: 22, scope: !4482, atomGroup: 4, atomRank: 1)
!4514 = !DILocation(line: 1955, column: 10, scope: !4482)
!4515 = !DILocation(line: 1955, column: 16, scope: !4482, atomGroup: 5, atomRank: 1)
!4516 = !DILocation(line: 1956, column: 24, scope: !4482)
!4517 = !DILocation(line: 1956, column: 18, scope: !4482, atomGroup: 6, atomRank: 2)
!4518 = !DILocation(line: 1956, column: 10, scope: !4482)
!4519 = !DILocation(line: 1956, column: 16, scope: !4482, atomGroup: 6, atomRank: 1)
!4520 = !DILocation(line: 1957, column: 10, scope: !4482)
!4521 = !DILocation(line: 1957, column: 16, scope: !4482)
!4522 = !DILocation(line: 1957, column: 16, scope: !4482, atomGroup: 7, atomRank: 2)
!4523 = !DILocation(line: 1957, column: 16, scope: !4482, atomGroup: 7, atomRank: 1)
!4524 = !DILocation(line: 1958, column: 10, scope: !4482)
!4525 = !DILocation(line: 1958, column: 14, scope: !4482, atomGroup: 8, atomRank: 1)
!4526 = !DILocation(line: 1959, column: 19, scope: !4482)
!4527 = !DILocation(line: 1959, column: 19, scope: !4482, atomGroup: 9, atomRank: 2)
!4528 = !DILocation(line: 1960, column: 9, scope: !4482, atomGroup: 10, atomRank: 3)
!4529 = !DILocation(line: 1961, column: 9, scope: !4482, atomGroup: 11, atomRank: 3)
!4530 = !DILocation(line: 1962, column: 33, scope: !4482)
!4531 = !DILocation(line: 1962, column: 22, scope: !4482)
!4532 = !DILocation(line: 1962, column: 5, scope: !4482)
!4533 = !DILocation(line: 1963, column: 33, scope: !4482)
!4534 = !DILocation(line: 1963, column: 22, scope: !4482)
!4535 = !DILocation(line: 1963, column: 5, scope: !4482)
!4536 = !DILocation(line: 1964, column: 5, scope: !4482)
!4537 = !DILocation(line: 1965, column: 5, scope: !4482)
!4538 = !DILocation(line: 1966, column: 1, scope: !4482, atomGroup: 12, atomRank: 1)
!4539 = distinct !DISubprogram(name: "EftKiObj_Turn", scope: !228, file: !228, line: 1970, type: !4540, scopeLine: 1970, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4543, keyInstructions: true)
!4540 = !DISubroutineType(types: !4541)
!4541 = !{null, !155, !4542}
!4542 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4487, size: 64)
!4543 = !{!4544, !4545, !4546}
!4544 = !DILocalVariable(name: "task", arg: 1, scope: !4539, file: !228, line: 1970, type: !155)
!4545 = !DILocalVariable(name: "w", arg: 2, scope: !4539, file: !228, line: 1970, type: !4542)
!4546 = !DILocalVariable(name: "dir", scope: !4539, file: !228, line: 1971, type: !15)
!4547 = distinct !DIAssignID()
!4548 = !DILocation(line: 0, scope: !4539)
!4549 = !DILocation(line: 1971, column: 5, scope: !4539)
!4550 = !DILocation(line: 1973, column: 26, scope: !4539)
!4551 = !DILocation(line: 1973, column: 38, scope: !4539)
!4552 = !DILocation(line: 1973, column: 54, scope: !4539)
!4553 = !DILocation(line: 1973, column: 5, scope: !4539)
!4554 = !DILocation(line: 1974, column: 15, scope: !4555)
!4555 = distinct !DILexicalBlock(scope: !4539, file: !228, line: 1974, column: 9)
!4556 = !DILocation(line: 1974, column: 19, scope: !4555)
!4557 = !DILocation(line: 1974, column: 19, scope: !4555, atomGroup: 1, atomRank: 2)
!4558 = !DILocation(line: 1974, column: 19, scope: !4555, atomGroup: 1, atomRank: 1)
!4559 = !DILocation(line: 1975, column: 49, scope: !4560)
!4560 = distinct !DILexicalBlock(scope: !4555, file: !228, line: 1974, column: 27)
!4561 = !DILocation(line: 1975, column: 55, scope: !4560)
!4562 = !DILocation(line: 1975, column: 34, scope: !4560)
!4563 = !DILocation(line: 1975, column: 9, scope: !4560)
!4564 = !DILocation(line: 1976, column: 30, scope: !4560)
!4565 = !DILocation(line: 1976, column: 9, scope: !4560)
!4566 = !DILocation(line: 1977, column: 24, scope: !4560)
!4567 = !DILocation(line: 1977, column: 24, scope: !4560, atomGroup: 2, atomRank: 3)
!4568 = !DILocation(line: 1977, column: 24, scope: !4560, atomGroup: 2, atomRank: 1)
!4569 = !DILocation(line: 1978, column: 14, scope: !4560)
!4570 = !DILocation(line: 1978, column: 20, scope: !4560)
!4571 = !DILocation(line: 1978, column: 20, scope: !4560, atomGroup: 3, atomRank: 2)
!4572 = !DILocation(line: 1978, column: 20, scope: !4560, atomGroup: 3, atomRank: 1)
!4573 = !DILocation(line: 1979, column: 5, scope: !4560)
!4574 = !DILocation(line: 1979, column: 26, scope: !4575)
!4575 = distinct !DILexicalBlock(scope: !4555, file: !228, line: 1979, column: 16)
!4576 = !DILocation(line: 1979, column: 26, scope: !4575, atomGroup: 4, atomRank: 2)
!4577 = !DILocation(line: 1979, column: 26, scope: !4575, atomGroup: 4, atomRank: 1)
!4578 = !DILocation(line: 1980, column: 49, scope: !4579)
!4579 = distinct !DILexicalBlock(scope: !4575, file: !228, line: 1979, column: 34)
!4580 = !DILocation(line: 1980, column: 55, scope: !4579)
!4581 = !DILocation(line: 1980, column: 34, scope: !4579)
!4582 = !DILocation(line: 1980, column: 9, scope: !4579)
!4583 = !DILocation(line: 1981, column: 30, scope: !4579)
!4584 = !DILocation(line: 1981, column: 9, scope: !4579)
!4585 = !DILocation(line: 1982, column: 24, scope: !4579)
!4586 = !DILocation(line: 1982, column: 24, scope: !4579, atomGroup: 5, atomRank: 3)
!4587 = !DILocation(line: 1982, column: 24, scope: !4579, atomGroup: 5, atomRank: 1)
!4588 = !DILocation(line: 1983, column: 30, scope: !4579)
!4589 = !DILocation(line: 1983, column: 30, scope: !4579, atomGroup: 6, atomRank: 3)
!4590 = !DILocation(line: 1983, column: 21, scope: !4579, atomGroup: 6, atomRank: 2)
!4591 = !DILocation(line: 1983, column: 14, scope: !4579)
!4592 = !DILocation(line: 1983, column: 19, scope: !4579, atomGroup: 6, atomRank: 1)
!4593 = !DILocation(line: 1984, column: 5, scope: !4579)
!4594 = !DILocation(line: 1985, column: 1, scope: !4539)
!4595 = !DILocation(line: 1985, column: 1, scope: !4539, atomGroup: 7, atomRank: 1)
!4596 = distinct !DISubprogram(name: "EftKiObj_Launch", scope: !228, file: !228, line: 1989, type: !153, scopeLine: 1989, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4597, keyInstructions: true)
!4597 = !{!4598, !4599, !4600, !4601, !4602}
!4598 = !DILocalVariable(name: "task", arg: 1, scope: !4596, file: !228, line: 1989, type: !155)
!4599 = !DILocalVariable(name: "m", scope: !4596, file: !228, line: 1990, type: !206)
!4600 = !DILocalVariable(name: "w", scope: !4596, file: !228, line: 1991, type: !4486)
!4601 = !DILocalVariable(name: "res", scope: !4596, file: !228, line: 1992, type: !163)
!4602 = !DILocalVariable(name: "spin", scope: !4596, file: !228, line: 1993, type: !22)
!4603 = distinct !DIAssignID()
!4604 = !DILocation(line: 0, scope: !4596)
!4605 = !DILocation(line: 1990, column: 5, scope: !4596)
!4606 = !DILocation(line: 1991, column: 41, scope: !4596)
!4607 = !DILocation(line: 1991, column: 41, scope: !4596, atomGroup: 1, atomRank: 2)
!4608 = !DILocation(line: 1995, column: 36, scope: !4596)
!4609 = !DILocation(line: 1995, column: 27, scope: !4596)
!4610 = !DILocation(line: 1995, column: 52, scope: !4596)
!4611 = !DILocation(line: 1995, column: 43, scope: !4596)
!4612 = !DILocation(line: 1995, column: 64, scope: !4596)
!4613 = !DILocation(line: 1995, column: 58, scope: !4596)
!4614 = !DILocation(line: 1995, column: 5, scope: !4596)
!4615 = !DILocation(line: 1996, column: 36, scope: !4596)
!4616 = !DILocation(line: 1996, column: 27, scope: !4596)
!4617 = !DILocation(line: 1996, column: 52, scope: !4596)
!4618 = !DILocation(line: 1996, column: 43, scope: !4596)
!4619 = !DILocation(line: 1996, column: 69, scope: !4596)
!4620 = !DILocation(line: 1996, column: 58, scope: !4596)
!4621 = !DILocation(line: 1996, column: 5, scope: !4596)
!4622 = !DILocation(line: 1997, column: 36, scope: !4596)
!4623 = !DILocation(line: 1997, column: 27, scope: !4596)
!4624 = !DILocation(line: 1997, column: 60, scope: !4596)
!4625 = !DILocation(line: 1997, column: 49, scope: !4596)
!4626 = !DILocation(line: 1997, column: 5, scope: !4596)
!4627 = !DILocation(line: 1998, column: 26, scope: !4596)
!4628 = !DILocation(line: 1998, column: 15, scope: !4596)
!4629 = !DILocation(line: 1998, column: 31, scope: !4596)
!4630 = !DILocation(line: 1998, column: 5, scope: !4596)
!4631 = !DILocation(line: 1999, column: 26, scope: !4596)
!4632 = !DILocation(line: 1999, column: 26, scope: !4596, atomGroup: 2, atomRank: 2)
!4633 = !DILocation(line: 1999, column: 10, scope: !4596)
!4634 = !DILocation(line: 1999, column: 15, scope: !4596, atomGroup: 2, atomRank: 1)
!4635 = !DILocation(line: 2000, column: 27, scope: !4596)
!4636 = !DILocation(line: 2000, column: 27, scope: !4596, atomGroup: 3, atomRank: 2)
!4637 = !DILocation(line: 2000, column: 10, scope: !4596)
!4638 = !DILocation(line: 2000, column: 16, scope: !4596, atomGroup: 3, atomRank: 1)
!4639 = !DILocation(line: 2001, column: 26, scope: !4596)
!4640 = !DILocation(line: 2001, column: 26, scope: !4596, atomGroup: 4, atomRank: 3)
!4641 = !DILocation(line: 2001, column: 17, scope: !4596, atomGroup: 4, atomRank: 2)
!4642 = !DILocation(line: 2001, column: 10, scope: !4596)
!4643 = !DILocation(line: 2001, column: 15, scope: !4596, atomGroup: 4, atomRank: 1)
!4644 = !DILocation(line: 2002, column: 35, scope: !4596, atomGroup: 5, atomRank: 2)
!4645 = !DILocation(line: 2002, column: 10, scope: !4596)
!4646 = !DILocation(line: 2002, column: 17, scope: !4596, atomGroup: 5, atomRank: 1)
!4647 = !DILocation(line: 2003, column: 10, scope: !4596)
!4648 = !DILocation(line: 2003, column: 18, scope: !4596, atomGroup: 6, atomRank: 1)
!4649 = !DILocation(line: 2004, column: 10, scope: !4596)
!4650 = !DILocation(line: 2004, column: 16, scope: !4596, atomGroup: 7, atomRank: 1)
!4651 = !DILocation(line: 2005, column: 10, scope: !4596)
!4652 = !DILocation(line: 2005, column: 18, scope: !4596, atomGroup: 8, atomRank: 1)
!4653 = !DILocation(line: 2006, column: 17, scope: !4596)
!4654 = !DILocation(line: 2006, column: 12, scope: !4596)
!4655 = !DILocation(line: 2006, column: 29, scope: !4596)
!4656 = !DILocation(line: 2006, column: 43, scope: !4596)
!4657 = !DILocation(line: 2006, column: 59, scope: !4596)
!4658 = !DILocation(line: 2006, column: 75, scope: !4596, atomGroup: 9, atomRank: 2)
!4659 = !DILocation(line: 2007, column: 10, scope: !4596)
!4660 = !DILocation(line: 2007, column: 15, scope: !4596, atomGroup: 10, atomRank: 1)
!4661 = !DILocation(line: 2008, column: 23, scope: !4596)
!4662 = !DILocation(line: 2008, column: 18, scope: !4596)
!4663 = !DILocation(line: 2008, column: 35, scope: !4596)
!4664 = !DILocation(line: 2008, column: 49, scope: !4596, atomGroup: 12, atomRank: 2)
!4665 = !DILocation(line: 2008, column: 17, scope: !4596, atomGroup: 12, atomRank: 1)
!4666 = !DILocation(line: 2008, column: 15, scope: !4596, atomGroup: 11, atomRank: 1)
!4667 = !DILocation(line: 2009, column: 53, scope: !4596)
!4668 = !DILocation(line: 2009, column: 5, scope: !4596)
!4669 = !DILocation(line: 2010, column: 10, scope: !4596)
!4670 = !DILocation(line: 2010, column: 16, scope: !4596, atomGroup: 13, atomRank: 1)
!4671 = !DILocation(line: 2011, column: 8, scope: !4596)
!4672 = !DILocation(line: 2011, column: 15, scope: !4596, atomGroup: 14, atomRank: 1)
!4673 = !DILocation(line: 2012, column: 44, scope: !4596)
!4674 = !DILocation(line: 2012, column: 69, scope: !4596)
!4675 = !DILocation(line: 2012, column: 76, scope: !4596, atomGroup: 15, atomRank: 2)
!4676 = !DILocation(line: 2013, column: 5, scope: !4596)
!4677 = !DILocation(line: 2014, column: 38, scope: !4596)
!4678 = !DILocation(line: 2014, column: 33, scope: !4596)
!4679 = !DILocation(line: 2014, column: 54, scope: !4596)
!4680 = !DILocation(line: 2014, column: 49, scope: !4596)
!4681 = !DILocation(line: 2014, column: 19, scope: !4596, atomGroup: 16, atomRank: 2)
!4682 = !DILocation(line: 2014, column: 10, scope: !4596)
!4683 = !DILocation(line: 2014, column: 17, scope: !4596, atomGroup: 16, atomRank: 1)
!4684 = !DILocation(line: 2015, column: 21, scope: !4685, atomGroup: 17, atomRank: 2)
!4685 = distinct !DILexicalBlock(scope: !4596, file: !228, line: 2015, column: 9)
!4686 = !DILocation(line: 2015, column: 21, scope: !4685, atomGroup: 17, atomRank: 1)
!4687 = !DILocation(line: 2016, column: 9, scope: !4688)
!4688 = distinct !DILexicalBlock(scope: !4685, file: !228, line: 2015, column: 28)
!4689 = !DILocation(line: 2017, column: 28, scope: !4688)
!4690 = !DILocation(line: 2017, column: 9, scope: !4688)
!4691 = !DILocation(line: 2018, column: 5, scope: !4688)
!4692 = !DILocation(line: 2019, column: 40, scope: !4596, atomGroup: 18, atomRank: 2)
!4693 = !DILocation(line: 2019, column: 8, scope: !4596)
!4694 = !DILocation(line: 2019, column: 12, scope: !4596, atomGroup: 18, atomRank: 1)
!4695 = !DILocation(line: 2020, column: 1, scope: !4596)
!4696 = !DILocation(line: 2020, column: 1, scope: !4596, atomGroup: 19, atomRank: 1)
!4697 = distinct !DISubprogram(name: "EftKiObj_StepTex", scope: !228, file: !228, line: 2023, type: !4698, scopeLine: 2023, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4710, keyInstructions: true)
!4698 = !DISubroutineType(types: !4699)
!4699 = !{null, !4700}
!4700 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4701, size: 64)
!4701 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRTexAnim", file: !11, line: 439, baseType: !4702)
!4702 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRTexAnim", file: !11, line: 435, size: 576, elements: !4703)
!4703 = !{!4704, !4705, !4709}
!4704 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !4702, file: !11, line: 436, baseType: !1012, size: 64)
!4705 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !4702, file: !11, line: 437, baseType: !4706, size: 480, offset: 64)
!4706 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 480, elements: !4707)
!4707 = !{!4708}
!4708 = !DISubrange(count: 60)
!4709 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4702, file: !11, line: 438, baseType: !34, size: 32, offset: 544)
!4710 = !{!4711, !4712, !4715}
!4711 = !DILocalVariable(name: "tex", arg: 1, scope: !4697, file: !228, line: 2023, type: !4700)
!4712 = !DILocalVariable(name: "a", scope: !4713, file: !228, line: 2025, type: !1012)
!4713 = distinct !DILexicalBlock(scope: !4714, file: !228, line: 2024, column: 40)
!4714 = distinct !DILexicalBlock(scope: !4697, file: !228, line: 2024, column: 9)
!4715 = !DILocalVariable(name: "b", scope: !4713, file: !228, line: 2026, type: !1012)
!4716 = !DILocation(line: 0, scope: !4697)
!4717 = !DILocation(line: 2024, column: 13, scope: !4714, atomGroup: 1, atomRank: 2)
!4718 = !DILocation(line: 2024, column: 18, scope: !4714, atomGroup: 1, atomRank: 1)
!4719 = !DILocation(line: 2024, column: 28, scope: !4714)
!4720 = !DILocation(line: 2024, column: 34, scope: !4714)
!4721 = !DILocation(line: 2024, column: 34, scope: !4714, atomGroup: 2, atomRank: 2)
!4722 = !DILocation(line: 2024, column: 18, scope: !4714, atomGroup: 2, atomRank: 1)
!4723 = !DILocation(line: 2025, column: 17, scope: !4713, atomGroup: 3, atomRank: 2)
!4724 = !DILocation(line: 0, scope: !4713)
!4725 = !DILocation(line: 2026, column: 17, scope: !4713, atomGroup: 4, atomRank: 2)
!4726 = !DILocation(line: 2028, column: 28, scope: !4713)
!4727 = !DILocation(line: 2028, column: 23, scope: !4713, atomGroup: 5, atomRank: 2)
!4728 = !DILocation(line: 2028, column: 19, scope: !4713, atomGroup: 5, atomRank: 1)
!4729 = !DILocation(line: 2029, column: 20, scope: !4713)
!4730 = !DILocation(line: 2029, column: 20, scope: !4713, atomGroup: 6, atomRank: 2)
!4731 = !DILocation(line: 2029, column: 20, scope: !4713, atomGroup: 6, atomRank: 1)
!4732 = !DILocation(line: 2030, column: 5, scope: !4713)
!4733 = !DILocation(line: 2031, column: 1, scope: !4697, atomGroup: 7, atomRank: 1)
!4734 = !DISubprogram(name: "EftVram_AddImage", scope: !228, file: !228, line: 63, type: !4735, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4735 = !DISubroutineType(types: !4736)
!4736 = !{!4737, !4700, !34, !34}
!4737 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !6, line: 19, baseType: !4738)
!4738 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!4739 = !DISubprogram(name: "EftVram_AddClut", scope: !228, file: !228, line: 64, type: !4740, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4740 = !DISubroutineType(types: !4741)
!4741 = !{!4737, !4700}
!4742 = distinct !DISubprogram(name: "EftKiObj_Init", scope: !228, file: !228, line: 2034, type: !2398, scopeLine: 2034, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4743, keyInstructions: true)
!4743 = !{!4744, !4745, !4746}
!4744 = !DILocalVariable(name: "task", arg: 1, scope: !4742, file: !228, line: 2034, type: !155)
!4745 = !DILocalVariable(name: "arg", arg: 2, scope: !4742, file: !228, line: 2034, type: !2400)
!4746 = !DILocalVariable(name: "w", scope: !4742, file: !228, line: 2035, type: !4486)
!4747 = !DILocation(line: 0, scope: !4742)
!4748 = !DILocation(line: 2035, column: 41, scope: !4742)
!4749 = !DILocation(line: 2035, column: 41, scope: !4742, atomGroup: 1, atomRank: 2)
!4750 = !DILocation(line: 2037, column: 12, scope: !4742)
!4751 = !DILocation(line: 2037, column: 5, scope: !4742)
!4752 = !DILocation(line: 2038, column: 16, scope: !4742, atomGroup: 2, atomRank: 1)
!4753 = !DILocation(line: 2039, column: 27, scope: !4742)
!4754 = !DILocation(line: 2039, column: 27, scope: !4742, atomGroup: 3, atomRank: 2)
!4755 = !DILocation(line: 2039, column: 14, scope: !4742)
!4756 = !DILocation(line: 2039, column: 20, scope: !4742, atomGroup: 3, atomRank: 1)
!4757 = !DILocation(line: 2040, column: 5, scope: !4742)
!4758 = !DILocation(line: 2041, column: 10, scope: !4742)
!4759 = !DILocation(line: 2041, column: 16, scope: !4742)
!4760 = !DILocation(line: 2041, column: 16, scope: !4742, atomGroup: 4, atomRank: 2)
!4761 = !DILocation(line: 2041, column: 16, scope: !4742, atomGroup: 4, atomRank: 1)
!4762 = !DILocation(line: 2042, column: 38, scope: !4742)
!4763 = !DILocation(line: 2042, column: 32, scope: !4742)
!4764 = !DILocation(line: 2042, column: 44, scope: !4742, atomGroup: 5, atomRank: 2)
!4765 = !DILocation(line: 2042, column: 32, scope: !4742, atomGroup: 5, atomRank: 1)
!4766 = !DILocation(line: 2042, column: 82, scope: !4742)
!4767 = !DILocation(line: 2042, column: 84, scope: !4742, atomGroup: 6, atomRank: 2)
!4768 = !DILocation(line: 2042, column: 59, scope: !4742, atomGroup: 6, atomRank: 1)
!4769 = !DILocation(line: 2042, column: 118, scope: !4742)
!4770 = !DILocation(line: 2042, column: 59, scope: !4742)
!4771 = !DILocation(line: 2042, column: 5, scope: !4742)
!4772 = !DILocation(line: 2043, column: 1, scope: !4742, atomGroup: 7, atomRank: 1)
!4773 = distinct !DISubprogram(name: "EftKiObj_Term", scope: !228, file: !228, line: 2046, type: !153, scopeLine: 2046, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4774, keyInstructions: true)
!4774 = !{!4775, !4776}
!4775 = !DILocalVariable(name: "task", arg: 1, scope: !4773, file: !228, line: 2046, type: !155)
!4776 = !DILocalVariable(name: "w", scope: !4773, file: !228, line: 2047, type: !4486)
!4777 = !DILocation(line: 0, scope: !4773)
!4778 = !DILocation(line: 2047, column: 41, scope: !4773)
!4779 = !DILocation(line: 2047, column: 41, scope: !4773, atomGroup: 1, atomRank: 2)
!4780 = !DILocation(line: 2049, column: 14, scope: !4781)
!4781 = distinct !DILexicalBlock(scope: !4773, file: !228, line: 2049, column: 9)
!4782 = !DILocation(line: 2049, column: 21, scope: !4781, atomGroup: 2, atomRank: 2)
!4783 = !DILocation(line: 2049, column: 21, scope: !4781, atomGroup: 2, atomRank: 1)
!4784 = !DILocation(line: 2050, column: 9, scope: !4785)
!4785 = distinct !DILexicalBlock(scope: !4781, file: !228, line: 2049, column: 28)
!4786 = !DILocation(line: 2051, column: 5, scope: !4785)
!4787 = !DILocation(line: 2052, column: 1, scope: !4773, atomGroup: 3, atomRank: 1)
!4788 = distinct !DISubprogram(name: "EftKiObj_Update", scope: !228, file: !228, line: 2056, type: !153, scopeLine: 2056, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4789, keyInstructions: true)
!4789 = !{!4790, !4791, !4792}
!4790 = !DILocalVariable(name: "task", arg: 1, scope: !4788, file: !228, line: 2056, type: !155)
!4791 = !DILocalVariable(name: "w", scope: !4788, file: !228, line: 2057, type: !4486)
!4792 = !DILocalVariable(name: "dead", scope: !4788, file: !228, line: 2058, type: !34)
!4793 = !DILocation(line: 0, scope: !4788)
!4794 = !DILocation(line: 2057, column: 41, scope: !4788)
!4795 = !DILocation(line: 2057, column: 41, scope: !4788, atomGroup: 1, atomRank: 2)
!4796 = !DILocation(line: 2060, column: 10, scope: !4797)
!4797 = distinct !DILexicalBlock(scope: !4788, file: !228, line: 2060, column: 9)
!4798 = !DILocation(line: 2060, column: 10, scope: !4797, atomGroup: 2, atomRank: 2)
!4799 = !DILocation(line: 2060, column: 9, scope: !4797, atomGroup: 2, atomRank: 1)
!4800 = !DILocation(line: 2061, column: 9, scope: !4801)
!4801 = distinct !DILexicalBlock(scope: !4797, file: !228, line: 2060, column: 39)
!4802 = !DILocation(line: 2062, column: 18, scope: !4803)
!4803 = distinct !DILexicalBlock(scope: !4801, file: !228, line: 2062, column: 13)
!4804 = !DILocation(line: 2062, column: 24, scope: !4803)
!4805 = !DILocation(line: 2062, column: 24, scope: !4803, atomGroup: 3, atomRank: 2)
!4806 = !DILocation(line: 2062, column: 24, scope: !4803, atomGroup: 3, atomRank: 1)
!4807 = !DILocation(line: 0, scope: !4482, inlinedAt: !4808)
!4808 = distinct !DILocation(line: 2063, column: 13, scope: !4809)
!4809 = distinct !DILexicalBlock(scope: !4803, file: !228, line: 2062, column: 33)
!4810 = !DILocation(line: 1947, column: 41, scope: !4482, inlinedAt: !4808, atomGroup: 1, atomRank: 2)
!4811 = !DILocation(line: 1948, column: 36, scope: !4482, inlinedAt: !4808, atomGroup: 2, atomRank: 3)
!4812 = !DILocation(line: 1948, column: 36, scope: !4482, inlinedAt: !4808, atomGroup: 2, atomRank: 2)
!4813 = !DILocation(line: 1953, column: 17, scope: !4482, inlinedAt: !4808, atomGroup: 3, atomRank: 2)
!4814 = !DILocation(line: 1953, column: 10, scope: !4482, inlinedAt: !4808)
!4815 = !DILocation(line: 1953, column: 15, scope: !4482, inlinedAt: !4808, atomGroup: 3, atomRank: 1)
!4816 = !DILocation(line: 1954, column: 10, scope: !4482, inlinedAt: !4808)
!4817 = !DILocation(line: 1954, column: 22, scope: !4482, inlinedAt: !4808)
!4818 = !DILocation(line: 1954, column: 22, scope: !4482, inlinedAt: !4808, atomGroup: 4, atomRank: 1)
!4819 = !DILocation(line: 1955, column: 10, scope: !4482, inlinedAt: !4808)
!4820 = !DILocation(line: 1955, column: 16, scope: !4482, inlinedAt: !4808, atomGroup: 5, atomRank: 1)
!4821 = !DILocation(line: 1956, column: 24, scope: !4482, inlinedAt: !4808)
!4822 = !DILocation(line: 1956, column: 18, scope: !4482, inlinedAt: !4808, atomGroup: 6, atomRank: 2)
!4823 = !DILocation(line: 1956, column: 10, scope: !4482, inlinedAt: !4808)
!4824 = !DILocation(line: 1956, column: 16, scope: !4482, inlinedAt: !4808, atomGroup: 6, atomRank: 1)
!4825 = !DILocation(line: 1957, column: 10, scope: !4482, inlinedAt: !4808)
!4826 = !DILocation(line: 1957, column: 16, scope: !4482, inlinedAt: !4808)
!4827 = !DILocation(line: 1957, column: 16, scope: !4482, inlinedAt: !4808, atomGroup: 7, atomRank: 2)
!4828 = !DILocation(line: 1957, column: 16, scope: !4482, inlinedAt: !4808, atomGroup: 7, atomRank: 1)
!4829 = !DILocation(line: 1958, column: 10, scope: !4482, inlinedAt: !4808)
!4830 = !DILocation(line: 1958, column: 14, scope: !4482, inlinedAt: !4808, atomGroup: 8, atomRank: 1)
!4831 = !DILocation(line: 1959, column: 19, scope: !4482, inlinedAt: !4808)
!4832 = !DILocation(line: 1959, column: 19, scope: !4482, inlinedAt: !4808, atomGroup: 9, atomRank: 2)
!4833 = !DILocation(line: 1960, column: 9, scope: !4482, inlinedAt: !4808, atomGroup: 10, atomRank: 3)
!4834 = !DILocation(line: 1961, column: 9, scope: !4482, inlinedAt: !4808, atomGroup: 11, atomRank: 3)
!4835 = !DILocation(line: 1962, column: 33, scope: !4482, inlinedAt: !4808)
!4836 = !DILocation(line: 1962, column: 22, scope: !4482, inlinedAt: !4808)
!4837 = !DILocation(line: 1962, column: 5, scope: !4482, inlinedAt: !4808)
!4838 = !DILocation(line: 1963, column: 33, scope: !4482, inlinedAt: !4808)
!4839 = !DILocation(line: 1963, column: 22, scope: !4482, inlinedAt: !4808)
!4840 = !DILocation(line: 1963, column: 5, scope: !4482, inlinedAt: !4808)
!4841 = !DILocation(line: 1964, column: 5, scope: !4482, inlinedAt: !4808)
!4842 = !DILocation(line: 1965, column: 5, scope: !4482, inlinedAt: !4808)
!4843 = !DILocation(line: 2065, column: 18, scope: !4844)
!4844 = distinct !DILexicalBlock(scope: !4801, file: !228, line: 2065, column: 13)
!4845 = !DILocation(line: 2064, column: 9, scope: !4809)
!4846 = !DILocation(line: 2065, column: 24, scope: !4844)
!4847 = !DILocation(line: 2065, column: 24, scope: !4844, atomGroup: 4, atomRank: 2)
!4848 = !DILocation(line: 2065, column: 24, scope: !4844, atomGroup: 4, atomRank: 1)
!4849 = !DILocation(line: 2066, column: 13, scope: !4850)
!4850 = distinct !DILexicalBlock(scope: !4844, file: !228, line: 2065, column: 33)
!4851 = !DILocation(line: 2068, column: 9, scope: !4850)
!4852 = !DILocation(line: 2069, column: 33, scope: !4853)
!4853 = distinct !DILexicalBlock(scope: !4844, file: !228, line: 2068, column: 16)
!4854 = !DILocation(line: 2069, column: 30, scope: !4853)
!4855 = !DILocation(line: 0, scope: !4697, inlinedAt: !4856)
!4856 = distinct !DILocation(line: 2069, column: 13, scope: !4853)
!4857 = !DILocation(line: 2024, column: 13, scope: !4714, inlinedAt: !4856, atomGroup: 1, atomRank: 2)
!4858 = !DILocation(line: 2024, column: 18, scope: !4714, inlinedAt: !4856, atomGroup: 1, atomRank: 1)
!4859 = !DILocation(line: 2024, column: 28, scope: !4714, inlinedAt: !4856)
!4860 = !DILocation(line: 2024, column: 34, scope: !4714, inlinedAt: !4856)
!4861 = !DILocation(line: 2024, column: 34, scope: !4714, inlinedAt: !4856, atomGroup: 2, atomRank: 2)
!4862 = !DILocation(line: 2024, column: 18, scope: !4714, inlinedAt: !4856, atomGroup: 2, atomRank: 1)
!4863 = !DILocation(line: 2025, column: 17, scope: !4713, inlinedAt: !4856, atomGroup: 3, atomRank: 2)
!4864 = !DILocation(line: 0, scope: !4713, inlinedAt: !4856)
!4865 = !DILocation(line: 2026, column: 17, scope: !4713, inlinedAt: !4856, atomGroup: 4, atomRank: 2)
!4866 = !DILocation(line: 2028, column: 28, scope: !4713, inlinedAt: !4856)
!4867 = !DILocation(line: 2028, column: 23, scope: !4713, inlinedAt: !4856, atomGroup: 5, atomRank: 2)
!4868 = !DILocation(line: 2028, column: 19, scope: !4713, inlinedAt: !4856, atomGroup: 5, atomRank: 1)
!4869 = !DILocation(line: 2029, column: 20, scope: !4713, inlinedAt: !4856)
!4870 = !DILocation(line: 2029, column: 20, scope: !4713, inlinedAt: !4856, atomGroup: 6, atomRank: 2)
!4871 = !DILocation(line: 2029, column: 20, scope: !4713, inlinedAt: !4856, atomGroup: 6, atomRank: 1)
!4872 = !DILocation(line: 2030, column: 5, scope: !4713, inlinedAt: !4856)
!4873 = !DILocation(line: 2073, column: 1, scope: !4788, atomGroup: 7, atomRank: 1)
!4874 = !DISubprogram(name: "EftKiObj_Step", scope: !228, file: !228, line: 141, type: !893, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4875 = distinct !DISubprogram(name: "Port_TerrainBeamStruggle", scope: !228, file: !228, line: 2078, type: !700, scopeLine: 2078, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4876, keyInstructions: true)
!4876 = !{!4877, !4878, !4879, !4880, !4881, !4899, !4901}
!4877 = !DILocalVariable(name: "t", scope: !4875, file: !228, line: 2078, type: !70)
!4878 = !DILocalVariable(name: "w", scope: !4875, file: !228, line: 2078, type: !9)
!4879 = !DILocalVariable(name: "r", scope: !4875, file: !228, line: 2078, type: !23)
!4880 = !DILocalVariable(name: "p", scope: !4875, file: !228, line: 2078, type: !23)
!4881 = !DILocalVariable(name: "e", scope: !4875, file: !228, line: 2078, type: !4882)
!4882 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdEvent", file: !4883, line: 28, baseType: !4884)
!4883 = !DIFile(filename: "port/include/mod_terrain_dynamic.h", directory: "/src")
!4884 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !4883, line: 28, size: 416, elements: !4885)
!4885 = !{!4886, !4887, !4888, !4889, !4890, !4891, !4892, !4893, !4894, !4895, !4896, !4897, !4898}
!4886 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !4884, file: !4883, line: 28, baseType: !35, size: 32)
!4887 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !4884, file: !4883, line: 28, baseType: !35, size: 32, offset: 32)
!4888 = !DIDerivedType(tag: DW_TAG_member, name: "fx", scope: !4884, file: !4883, line: 28, baseType: !35, size: 32, offset: 64)
!4889 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !4884, file: !4883, line: 28, baseType: !35, size: 32, offset: 96)
!4890 = !DIDerivedType(tag: DW_TAG_member, name: "ax", scope: !4884, file: !4883, line: 28, baseType: !23, size: 32, offset: 128)
!4891 = !DIDerivedType(tag: DW_TAG_member, name: "ay", scope: !4884, file: !4883, line: 28, baseType: !23, size: 32, offset: 160)
!4892 = !DIDerivedType(tag: DW_TAG_member, name: "az", scope: !4884, file: !4883, line: 28, baseType: !23, size: 32, offset: 192)
!4893 = !DIDerivedType(tag: DW_TAG_member, name: "bx", scope: !4884, file: !4883, line: 28, baseType: !23, size: 32, offset: 224)
!4894 = !DIDerivedType(tag: DW_TAG_member, name: "bz", scope: !4884, file: !4883, line: 28, baseType: !23, size: 32, offset: 256)
!4895 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !4884, file: !4883, line: 28, baseType: !23, size: 32, offset: 288)
!4896 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !4884, file: !4883, line: 28, baseType: !23, size: 32, offset: 320)
!4897 = !DIDerivedType(tag: DW_TAG_member, name: "sx", scope: !4884, file: !4883, line: 28, baseType: !23, size: 32, offset: 352)
!4898 = !DIDerivedType(tag: DW_TAG_member, name: "sz", scope: !4884, file: !4883, line: 28, baseType: !23, size: 32, offset: 384)
!4899 = !DILocalVariable(name: "__r2l35", scope: !4900, file: !228, line: 2078, type: !23)
!4900 = distinct !DILexicalBlock(scope: !4875, file: !228, line: 2078, column: 809)
!4901 = !DILocalVariable(name: "__r2l34", scope: !4902, file: !228, line: 2078, type: !23)
!4902 = distinct !DILexicalBlock(scope: !4900, file: !228, line: 2078, column: 851)
!4903 = distinct !DIAssignID()
!4904 = !DILocation(line: 0, scope: !4875)
!4905 = !DILocation(line: 2078, column: 104, scope: !4875)
!4906 = !DILocation(line: 2078, column: 171, scope: !4907)
!4907 = distinct !DILexicalBlock(scope: !4875, file: !228, line: 2078, column: 170)
!4908 = !DILocation(line: 2078, column: 171, scope: !4907, atomGroup: 1, atomRank: 2)
!4909 = !DILocation(line: 2078, column: 183, scope: !4907, atomGroup: 1, atomRank: 1)
!4910 = !DILocation(line: 2078, column: 200, scope: !4907)
!4911 = !DILocation(line: 2078, column: 186, scope: !4907, atomGroup: 2, atomRank: 2)
!4912 = !DILocation(line: 2078, column: 204, scope: !4907, atomGroup: 2, atomRank: 1)
!4913 = !DILocation(line: 2078, column: 229, scope: !4907)
!4914 = !DILocation(line: 2078, column: 229, scope: !4907, atomGroup: 3, atomRank: 2)
!4915 = !DILocation(line: 2078, column: 235, scope: !4907, atomGroup: 4, atomRank: 2)
!4916 = !DILocation(line: 2078, column: 238, scope: !4907, atomGroup: 4, atomRank: 1)
!4917 = !DILocation(line: 2078, column: 251, scope: !4907)
!4918 = !DILocation(line: 2078, column: 257, scope: !4907)
!4919 = !DILocation(line: 2078, column: 240, scope: !4907, atomGroup: 5, atomRank: 2)
!4920 = !DILocation(line: 2078, column: 262, scope: !4907, atomGroup: 5, atomRank: 1)
!4921 = !DILocation(line: 2078, column: 267, scope: !4907)
!4922 = !DILocation(line: 2078, column: 272, scope: !4907)
!4923 = !DILocation(line: 2078, column: 278, scope: !4907, atomGroup: 6, atomRank: 2)
!4924 = !DILocation(line: 2078, column: 262, scope: !4907, atomGroup: 6, atomRank: 1)
!4925 = !DILocation(line: 2078, column: 311, scope: !4875)
!4926 = !DILocation(line: 2078, column: 311, scope: !4875, atomGroup: 8, atomRank: 2)
!4927 = !DILocation(line: 2078, column: 318, scope: !4875, atomGroup: 9, atomRank: 2)
!4928 = !DILocation(line: 2078, column: 361, scope: !4875)
!4929 = !DILocation(line: 2078, column: 389, scope: !4875)
!4930 = !DILocation(line: 2078, column: 590, scope: !4931)
!4931 = distinct !DILexicalBlock(scope: !4875, file: !228, line: 2078, column: 413)
!4932 = !DILocation(line: 2078, column: 734, scope: !4931)
!4933 = !DILocation(line: 2078, column: 744, scope: !4931, atomGroup: 11, atomRank: 2)
!4934 = !DILocation(line: 2078, column: 749, scope: !4931, atomGroup: 11, atomRank: 1)
!4935 = !DILocation(line: 2078, column: 366, scope: !4875)
!4936 = !DILocation(line: 2078, column: 395, scope: !4875, atomGroup: 10, atomRank: 2)
!4937 = !DILocation(line: 2078, column: 763, scope: !4875)
!4938 = !DILocation(line: 2078, column: 788, scope: !4875)
!4939 = !DILocation(line: 2078, column: 793, scope: !4875, atomGroup: 14, atomRank: 1)
!4940 = distinct !DIAssignID()
!4941 = !DILocation(line: 2078, column: 799, scope: !4875)
!4942 = !DILocation(line: 2078, column: 801, scope: !4875, atomGroup: 15, atomRank: 1)
!4943 = distinct !DIAssignID()
!4944 = !DILocation(line: 2078, column: 847, scope: !4900)
!4945 = !DILocalVariable(name: "a", arg: 1, scope: !4946, file: !4883, line: 35, type: !23)
!4946 = distinct !DISubprogram(name: "td_max", scope: !4883, file: !4883, line: 35, type: !4947, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4949, keyInstructions: true)
!4947 = !DISubroutineType(types: !4948)
!4948 = !{!23, !23, !23}
!4949 = !{!4945, !4950}
!4950 = !DILocalVariable(name: "b", arg: 2, scope: !4946, file: !4883, line: 35, type: !23)
!4951 = !DILocation(line: 0, scope: !4946, inlinedAt: !4952)
!4952 = distinct !DILocation(line: 2078, column: 887, scope: !4902)
!4953 = !DILocation(line: 35, column: 46, scope: !4946, inlinedAt: !4952, atomGroup: 2, atomRank: 2)
!4954 = !DILocation(line: 35, column: 45, scope: !4946, inlinedAt: !4952, atomGroup: 2, atomRank: 1)
!4955 = !DILocation(line: 2078, column: 876, scope: !4902, atomGroup: 18, atomRank: 2)
!4956 = !DILocation(line: 0, scope: !4902)
!4957 = !DILocalVariable(name: "a", arg: 1, scope: !4958, file: !4883, line: 36, type: !23)
!4958 = distinct !DISubprogram(name: "td_clamp", scope: !4883, file: !4883, line: 36, type: !4959, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4961, keyInstructions: true)
!4959 = !DISubroutineType(types: !4960)
!4960 = !{!23, !23, !23, !23}
!4961 = !{!4957, !4962, !4963}
!4962 = !DILocalVariable(name: "l", arg: 2, scope: !4958, file: !4883, line: 36, type: !23)
!4963 = !DILocalVariable(name: "h", arg: 3, scope: !4958, file: !4883, line: 36, type: !23)
!4964 = !DILocation(line: 0, scope: !4958, inlinedAt: !4965)
!4965 = distinct !DILocation(line: 2078, column: 902, scope: !4902)
!4966 = !DILocation(line: 36, column: 56, scope: !4958, inlinedAt: !4965, atomGroup: 2, atomRank: 2)
!4967 = !DILocation(line: 36, column: 55, scope: !4958, inlinedAt: !4965, atomGroup: 2, atomRank: 1)
!4968 = !DILocation(line: 2078, column: 849, scope: !4900, atomGroup: 17, atomRank: 2)
!4969 = !DILocation(line: 0, scope: !4900)
!4970 = !DILocation(line: 0, scope: !4958, inlinedAt: !4971)
!4971 = distinct !DILocation(line: 2078, column: 932, scope: !4900)
!4972 = !DILocation(line: 36, column: 56, scope: !4958, inlinedAt: !4971, atomGroup: 2, atomRank: 2)
!4973 = !DILocation(line: 36, column: 55, scope: !4958, inlinedAt: !4971, atomGroup: 2, atomRank: 1)
!4974 = !DILocation(line: 2078, column: 806, scope: !4875)
!4975 = !DILocation(line: 2078, column: 807, scope: !4875, atomGroup: 16, atomRank: 1)
!4976 = distinct !DIAssignID()
!4977 = !DILocation(line: 2078, column: 985, scope: !4875)
!4978 = !DILocalVariable(name: "a", arg: 1, scope: !4979, file: !4883, line: 34, type: !23)
!4979 = distinct !DISubprogram(name: "td_min", scope: !4883, file: !4883, line: 34, type: !4947, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4980, keyInstructions: true)
!4980 = !{!4978, !4981}
!4981 = !DILocalVariable(name: "b", arg: 2, scope: !4979, file: !4883, line: 34, type: !23)
!4982 = !DILocation(line: 0, scope: !4979, inlinedAt: !4983)
!4983 = distinct !DILocation(line: 2078, column: 971, scope: !4875)
!4984 = !DILocation(line: 34, column: 46, scope: !4979, inlinedAt: !4983, atomGroup: 2, atomRank: 2)
!4985 = !DILocation(line: 34, column: 45, scope: !4979, inlinedAt: !4983, atomGroup: 2, atomRank: 1)
!4986 = !DILocation(line: 2078, column: 965, scope: !4875)
!4987 = !DILocation(line: 2078, column: 970, scope: !4875, atomGroup: 19, atomRank: 1)
!4988 = distinct !DIAssignID()
!4989 = !DILocation(line: 2078, column: 1032, scope: !4875)
!4990 = !DILocation(line: 2078, column: 1001, scope: !4875)
!4991 = !DILocation(line: 2078, column: 1041, scope: !4875)
!4992 = !DILocation(line: 2078, column: 1041, scope: !4875, atomGroup: 20, atomRank: 1)
!4993 = !DISubprogram(name: "__fpclassifyf", scope: !4994, file: !4994, line: 398, type: !4995, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4994 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/math.h", directory: "")
!4995 = !DISubroutineType(types: !4996)
!4996 = !{!35, !23}
!4997 = !DISubprogram(name: "Port_TerrainStruggleContact", scope: !228, file: !228, line: 2078, type: !4998, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4998 = !DISubroutineType(types: !4999)
!4999 = !{null, !321, !321}
!5000 = distinct !DISubprogram(name: "Port_StoryVisualKiBlast", scope: !228, file: !228, line: 2083, type: !5001, scopeLine: 2083, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5005, keyInstructions: true)
!5001 = !DISubroutineType(types: !5002)
!5002 = !{!35, !35, !5003, !35}
!5003 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5004, size: 64)
!5004 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!5005 = !{!5006, !5007, !5008, !5009, !5010, !5011, !5012, !5013, !5014}
!5006 = !DILocalVariable(name: "obj", arg: 1, scope: !5000, file: !228, line: 2083, type: !35)
!5007 = !DILocalVariable(name: "target", arg: 2, scope: !5000, file: !228, line: 2083, type: !5003)
!5008 = !DILocalVariable(name: "speedQ8", arg: 3, scope: !5000, file: !228, line: 2083, type: !35)
!5009 = !DILocalVariable(name: "arg", scope: !5000, file: !228, line: 2084, type: !179)
!5010 = !DILocalVariable(name: "from", scope: !5000, file: !228, line: 2084, type: !15)
!5011 = !DILocalVariable(name: "x", scope: !5000, file: !228, line: 2084, type: !23)
!5012 = !DILocalVariable(name: "y", scope: !5000, file: !228, line: 2084, type: !23)
!5013 = !DILocalVariable(name: "z", scope: !5000, file: !228, line: 2084, type: !23)
!5014 = !DILocalVariable(name: "len", scope: !5000, file: !228, line: 2084, type: !23)
!5015 = distinct !DIAssignID()
!5016 = !DILocation(line: 0, scope: !5000)
!5017 = distinct !DIAssignID()
!5018 = !DILocation(line: 2084, column: 2, scope: !5000)
!5019 = !DILocation(line: 2084, column: 14, scope: !5000)
!5020 = !DILocation(line: 2084, column: 47, scope: !5021, atomGroup: 1, atomRank: 2)
!5021 = distinct !DILexicalBlock(scope: !5000, file: !228, line: 2084, column: 46)
!5022 = !DILocation(line: 2084, column: 53, scope: !5021, atomGroup: 1, atomRank: 1)
!5023 = !DILocation(line: 2084, column: 56, scope: !5021)
!5024 = !DILocation(line: 2084, column: 56, scope: !5021, atomGroup: 2, atomRank: 2)
!5025 = !DILocation(line: 2084, column: 53, scope: !5021, atomGroup: 2, atomRank: 1)
!5026 = !DILocation(line: 2085, column: 2, scope: !5000)
!5027 = !DILocation(line: 2085, column: 29, scope: !5000)
!5028 = !DILocation(line: 2085, column: 75, scope: !5000)
!5029 = !DILocation(line: 2085, column: 82, scope: !5000)
!5030 = !DILocation(line: 2085, column: 76, scope: !5000, atomGroup: 4, atomRank: 2)
!5031 = !DILocation(line: 2085, column: 94, scope: !5000)
!5032 = !DILocation(line: 2085, column: 101, scope: !5000)
!5033 = !DILocation(line: 2085, column: 95, scope: !5000, atomGroup: 5, atomRank: 2)
!5034 = !DILocation(line: 2085, column: 113, scope: !5000)
!5035 = !DILocation(line: 2085, column: 120, scope: !5000)
!5036 = !DILocation(line: 2085, column: 114, scope: !5000, atomGroup: 6, atomRank: 2)
!5037 = !DILocation(line: 2085, column: 138, scope: !5000)
!5038 = !DILocation(line: 2085, column: 142, scope: !5000)
!5039 = !DILocation(line: 2085, column: 140, scope: !5000)
!5040 = !DILocation(line: 2085, column: 146, scope: !5000)
!5041 = !DILocation(line: 2085, column: 144, scope: !5000)
!5042 = !DILocation(line: 2085, column: 126, scope: !5000, atomGroup: 7, atomRank: 2)
!5043 = !DILocation(line: 2085, column: 156, scope: !5044, atomGroup: 8, atomRank: 2)
!5044 = distinct !DILexicalBlock(scope: !5000, file: !228, line: 2085, column: 153)
!5045 = !DILocation(line: 2085, column: 156, scope: !5044, atomGroup: 8, atomRank: 1)
!5046 = !DILocation(line: 2086, column: 21, scope: !5000, atomGroup: 10, atomRank: 2)
!5047 = !DILocation(line: 2086, column: 27, scope: !5000, atomGroup: 10, atomRank: 2)
!5048 = !DILocation(line: 2086, column: 33, scope: !5000, atomGroup: 10, atomRank: 2)
!5049 = !DILocation(line: 2086, column: 10, scope: !5000, atomGroup: 10, atomRank: 1)
!5050 = distinct !DIAssignID()
!5051 = distinct !DIAssignID()
!5052 = distinct !DIAssignID()
!5053 = distinct !DIAssignID()
!5054 = !DILocation(line: 2086, column: 61, scope: !5000, atomGroup: 11, atomRank: 2)
!5055 = !DILocation(line: 2086, column: 55, scope: !5000)
!5056 = !DILocation(line: 2086, column: 60, scope: !5000, atomGroup: 12, atomRank: 1)
!5057 = distinct !DIAssignID()
!5058 = !DILocation(line: 2086, column: 45, scope: !5000)
!5059 = !DILocation(line: 2086, column: 50, scope: !5000, atomGroup: 11, atomRank: 1)
!5060 = distinct !DIAssignID()
!5061 = !DILocation(line: 2086, column: 69, scope: !5000)
!5062 = !DILocation(line: 2086, column: 73, scope: !5000, atomGroup: 13, atomRank: 1)
!5063 = distinct !DIAssignID()
!5064 = !DILocation(line: 2086, column: 81, scope: !5000)
!5065 = !DILocation(line: 2086, column: 85, scope: !5000, atomGroup: 14, atomRank: 1)
!5066 = distinct !DIAssignID()
!5067 = !DILocation(line: 2086, column: 92, scope: !5000)
!5068 = !DILocation(line: 2086, column: 96, scope: !5000, atomGroup: 15, atomRank: 1)
!5069 = distinct !DIAssignID()
!5070 = !DILocation(line: 2086, column: 103, scope: !5000)
!5071 = !DILocation(line: 2086, column: 107, scope: !5000, atomGroup: 16, atomRank: 1)
!5072 = distinct !DIAssignID()
!5073 = !DILocation(line: 2086, column: 121, scope: !5000)
!5074 = !DILocation(line: 2086, column: 128, scope: !5000, atomGroup: 17, atomRank: 2)
!5075 = !DILocation(line: 2086, column: 115, scope: !5000)
!5076 = !DILocation(line: 2086, column: 120, scope: !5000, atomGroup: 17, atomRank: 1)
!5077 = distinct !DIAssignID()
!5078 = !DILocation(line: 2086, column: 147, scope: !5000)
!5079 = !DILocation(line: 2086, column: 153, scope: !5000, atomGroup: 18, atomRank: 1)
!5080 = distinct !DIAssignID()
!5081 = !DILocation(line: 2086, column: 172, scope: !5000)
!5082 = !DILocation(line: 2086, column: 177, scope: !5000, atomGroup: 19, atomRank: 1)
!5083 = distinct !DIAssignID()
!5084 = !DILocation(line: 2086, column: 196, scope: !5000)
!5085 = !DILocation(line: 2086, column: 202, scope: !5000, atomGroup: 20, atomRank: 1)
!5086 = distinct !DIAssignID()
!5087 = !DILocation(line: 2086, column: 205, scope: !5000)
!5088 = !DILocation(line: 0, scope: !3058, inlinedAt: !5089)
!5089 = distinct !DILocation(line: 2086, column: 205, scope: !5000)
!5090 = !DILocation(line: 1371, column: 54, scope: !3058, inlinedAt: !5089)
!5091 = !DILocation(line: 1371, column: 50, scope: !3058, inlinedAt: !5089)
!5092 = !DILocation(line: 1371, column: 65, scope: !3058, inlinedAt: !5089)
!5093 = !DILocation(line: 1371, column: 70, scope: !3058, inlinedAt: !5089)
!5094 = !DILocation(line: 1371, column: 61, scope: !3058, inlinedAt: !5089)
!5095 = !DILocation(line: 1371, column: 34, scope: !3058, inlinedAt: !5089, atomGroup: 1, atomRank: 3)
!5096 = !DILocation(line: 1371, column: 34, scope: !3058, inlinedAt: !5089, atomGroup: 1, atomRank: 2)
!5097 = !DILocation(line: 1373, column: 14, scope: !3073, inlinedAt: !5089, atomGroup: 2, atomRank: 2)
!5098 = !DILocation(line: 1373, column: 14, scope: !3073, inlinedAt: !5089, atomGroup: 2, atomRank: 1)
!5099 = !DILocation(line: 1374, column: 9, scope: !3076, inlinedAt: !5089)
!5100 = !DILocation(line: 1375, column: 5, scope: !3076, inlinedAt: !5089)
!5101 = !DILocation(line: 2086, column: 226, scope: !5000, atomGroup: 21, atomRank: 1)
!5102 = !DILocation(line: 2087, column: 1, scope: !5000)
!5103 = !DILocation(line: 2087, column: 1, scope: !5000, atomGroup: 22, atomRank: 1)

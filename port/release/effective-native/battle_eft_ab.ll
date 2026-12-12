; ModuleID = '/src/src/battle/eft_ab.c'
source_filename = "/src/src/battle/eft_ab.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftAbVec = type { float, float, float, float }
%struct.EftAbTexEntry = type { i64, i64 }
%struct.EftOrbTailStreak = type { %struct.EftAbVec, %struct.EftAbVec, %struct.EftAbVec, %struct.EftAbVec, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, i32, i32, i32, i32, [2 x i32] }
%struct.EftOrbTailNode = type { %struct.Mtx44, %struct.EftAbVec, float, float, float, i32, i32, i32, [2 x i32] }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftOrbBurstArg = type { %struct.EftAbVec, %struct.EftAbVec, i32, i32, float, float, i32, i32, i32, i32 }
%struct.EftAbTex = type { [16 x %struct.EftAbTexEntry], i32, i32 }
%struct.EftOrbTailArg = type { i32, i32, [8 x i8], %struct.EftAbVec, i8, i8, [14 x i8] }

@gEftOrbTail = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@__const.EftOrbTail_StartBurst.pos = private unnamed_addr constant %struct.EftAbVec { float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 16
@gEftOrbTailClass = external global [6 x i32], align 16

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftOrbTailMgr_Update() local_unnamed_addr #0 !dbg !27 {
  %1 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !33
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !34
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 268, !dbg !35
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !36
    #dbg_value(i32 0, !32, !DIExpression(), !37)
    #dbg_value(i32 0, !32, !DIExpression(), !37)
  %4 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !38
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !41
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 532, !dbg !42
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !43
    #dbg_value(i32 1, !32, !DIExpression(), !37)
  %7 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !38
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !41
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 796, !dbg !42
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !44
    #dbg_value(i32 2, !32, !DIExpression(), !37)
  %10 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !38
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !41
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1060, !dbg !42
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !45
    #dbg_value(i32 3, !32, !DIExpression(), !37)
  ret void, !dbg !46
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftOrbTailMgr_Reset() local_unnamed_addr #2 !dbg !47 {
  ret void, !dbg !48
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTailMgr_Term() local_unnamed_addr #3 !dbg !49 {
  %1 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !206
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !207
    #dbg_value(ptr addrspace(271) %2, !51, !DIExpression(), !208)
  %3 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !209
    #dbg_value(i32 %3, !197, !DIExpression(), !208)
  %4 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !210
  tail call void @BtlPool_Free(i32 noundef %3, ptr noundef %4) #12, !dbg !211
  %5 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !212
    #dbg_value(ptr addrspace(271) %5, !198, !DIExpression(), !213)
  %6 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !214
    #dbg_value(i32 %6, !205, !DIExpression(), !213)
  %7 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !215
  tail call void @BtlPool_Free(i32 noundef %6, ptr noundef %7) #12, !dbg !216
  store ptr addrspace(271) null, ptr @gEftOrbTail, align 4, !dbg !217
  ret void, !dbg !218
}

; Function Attrs: noimplicitfloat
declare !dbg !219 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !222 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 !dbg !226 {
    #dbg_value(ptr %0, !256, !DIExpression(), !299)
    #dbg_value(ptr %1, !257, !DIExpression(), !299)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !300
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !301
    #dbg_value(ptr addrspace(271) %4, !258, !DIExpression(), !299)
  %5 = load ptr addrspace(271), ptr %1, align 16, !dbg !302
    #dbg_value(ptr addrspace(271) %5, !298, !DIExpression(), !299)
  %6 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !303
  %7 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 480) #12, !dbg !304
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !305
  %p32fix.1 = addrspacecast ptr addrspace(271) %8 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %p32fix.1, ptr noundef nonnull align 16 dereferenceable(48) %1, i64 48, i1 false), !dbg !306
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !307
  %10 = load i8, ptr %9, align 16, !dbg !308
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80
  switch i8 %10, label %12 [
    i8 7, label %14
    i8 8, label %15
    i8 9, label %15
    i8 10, label %15
  ], !dbg !309

12:                                               ; preds = %2
  %13 = load i8, ptr addrspace(271) %11, align 16, !dbg !310
  br label %16, !dbg !309

14:                                               ; preds = %2
  store i8 1, ptr addrspace(271) %11, align 16, !dbg !311
  br label %16, !dbg !313

15:                                               ; preds = %2, %2, %2
  store i8 2, ptr addrspace(271) %11, align 16, !dbg !314
  br label %16, !dbg !315

16:                                               ; preds = %12, %15, %14
  %17 = phi i8 [ %13, %12 ], [ 2, %15 ], [ 1, %14 ], !dbg !310
  %18 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !316
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !317
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !318
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !319
    #dbg_value(ptr %6, !320, !DIExpression(), !330)
    #dbg_value(ptr %21, !327, !DIExpression(), !330)
    #dbg_value(i32 0, !328, !DIExpression(), !330)
    #dbg_value(i8 %17, !329, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !330)
  store ptr addrspace(271) %20, ptr %6, align 16, !dbg !332
  %22 = getelementptr inbounds nuw i8, ptr %6, i64 434, !dbg !333
  store i8 %17, ptr %22, align 2, !dbg !333
  %23 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !335
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %23, ptr noundef nonnull align 8 dereferenceable(16) %21, i64 16, i1 false), !dbg !336
  %24 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !337
  %25 = zext i8 %17 to i64, !dbg !338
  %26 = getelementptr inbounds nuw %struct.EftAbTexEntry, ptr %21, i64 %25, !dbg !338
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %24, ptr noundef nonnull align 8 dereferenceable(16) %26, i64 16, i1 false), !dbg !339
  tail call void @EftOrbTail_InitFrames(ptr noundef nonnull %6) #13, !dbg !340
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 33, !dbg !341
  %28 = load i8, ptr %27, align 1, !dbg !341
  %29 = zext i8 %28 to i32, !dbg !342
  %30 = tail call float @BtlCharApi_GetHeight(i32 noundef %29) #12, !dbg !343
  %31 = fdiv float %30, 0x4033599980000000, !dbg !344
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !345
  store float %31, ptr addrspace(271) %32, align 16, !dbg !346
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 116, !dbg !347
  %34 = load i8, ptr addrspace(271) %33, align 4, !dbg !347
  %35 = zext i8 %34 to i32, !dbg !348
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 117, !dbg !349
  %37 = load i8, ptr addrspace(271) %36, align 1, !dbg !349
  %38 = zext i8 %37 to i32, !dbg !350
  %39 = add nuw nsw i32 %38, %35, !dbg !351
  %40 = tail call i32 @Rand_IntRange(i32 noundef %35, i32 noundef %39) #12, !dbg !352
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 433, !dbg !353
  %42 = and i32 %40, 255, !dbg !354
  %43 = uitofp nneg i32 %42 to float, !dbg !354
  %44 = load float, ptr addrspace(271) %32, align 16, !dbg !355
  %45 = fmul float %44, %43, !dbg !356
  %46 = fptoui float %45 to i8, !dbg !357
  store i8 %46, ptr addrspace(271) %41, align 1, !dbg !358
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !359
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !359
  %49 = uitofp i8 %46 to float, !dbg !360
  %50 = fmul float %48, %49, !dbg !361
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !362
  store float %50, ptr addrspace(271) %51, align 16, !dbg !363
  %52 = load float, ptr addrspace(271) %5, align 4, !dbg !364
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !365
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !366
  %55 = fadd float %52, %54, !dbg !367
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !368
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !368
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !369
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !369
  %60 = fadd float %57, %59, !dbg !370
  %61 = fadd float %55, %60, !dbg !371
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !372
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !372
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !373
  %65 = load float, ptr addrspace(271) %64, align 4, !dbg !373
  %66 = fadd float %63, %65, !dbg !374
  %67 = fadd float %61, %66, !dbg !375
  %68 = fmul float %67, 5.000000e-01, !dbg !376
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 152, !dbg !377
  store float %68, ptr addrspace(271) %69, align 8, !dbg !378
  %70 = load i8, ptr %27, align 1, !dbg !379
  %71 = zext i8 %70 to i32, !dbg !380
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !381
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !382
  tail call void @BtlCharApi_GetDir(i32 noundef %71, ptr noundef %73) #12, !dbg !383
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 436, !dbg !384
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !385
  %76 = or i32 %75, 17, !dbg !386
  store i32 %76, ptr addrspace(271) %74, align 4, !dbg !387
  ret void, !dbg !388
}

; Function Attrs: noimplicitfloat
declare !dbg !389 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftOrbTail_SetTex(ptr noundef writeonly captures(none) initializes((0, 4), (8, 40), (434, 435)) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #6 !dbg !321 {
    #dbg_value(ptr %0, !320, !DIExpression(), !392)
    #dbg_value(ptr %1, !327, !DIExpression(), !392)
    #dbg_value(i32 %2, !328, !DIExpression(), !392)
    #dbg_value(i32 %3, !329, !DIExpression(), !392)
  %5 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !393
  store ptr addrspace(271) %5, ptr %0, align 16, !dbg !394
  %6 = icmp eq i32 %2, %3, !dbg !395
  %7 = select i1 %6, i32 0, i32 %3, !dbg !396
  %8 = add nsw i32 %2, %7, !dbg !396
  %9 = trunc i32 %8 to i8, !dbg !397
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 434, !dbg !397
  store i8 %9, ptr %10, align 2, !dbg !397
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !398
  %12 = sext i32 %2 to i64, !dbg !399
  %13 = getelementptr inbounds %struct.EftAbTexEntry, ptr %1, i64 %12, !dbg !399
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %11, ptr noundef nonnull align 8 dereferenceable(16) %13, i64 16, i1 false), !dbg !400
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !401
  %15 = sext i32 %3 to i64, !dbg !402
  %16 = getelementptr inbounds %struct.EftAbTexEntry, ptr %1, i64 %15, !dbg !402
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %14, ptr noundef nonnull align 8 dereferenceable(16) %16, i64 16, i1 false), !dbg !403
  ret void, !dbg !404
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftOrbTail_InitFrames(ptr noundef captures(none) initializes((172, 176)) %0) local_unnamed_addr #7 !dbg !405 {
    #dbg_value(ptr %0, !409, !DIExpression(), !416)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !417
  %3 = load ptr addrspace(271), ptr %2, align 16, !dbg !418
    #dbg_value(ptr addrspace(271) %3, !410, !DIExpression(), !416)
    #dbg_value(float 0.000000e+00, !411, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !416)
    #dbg_value(float 0.000000e+00, !411, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !416)
    #dbg_value(i8 0, !413, !DIExpression(), !416)
    #dbg_value(i32 0, !414, !DIExpression(), !416)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 120, !dbg !419
  %5 = load i8, ptr addrspace(271) %4, align 4, !dbg !419
  %6 = zext i8 %5 to i32, !dbg !420
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 121, !dbg !421
  %8 = load i8, ptr addrspace(271) %7, align 1, !dbg !421
  %9 = zext i8 %8 to i32, !dbg !422
  %10 = mul nuw nsw i32 %9, %6, !dbg !423
  %11 = uitofp nneg i32 %10 to float, !dbg !424
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 172, !dbg !425
  store float %11, ptr %12, align 4, !dbg !426
  %13 = add nsw i32 %10, -2, !dbg !427
  %14 = icmp ult i32 %13, 15, !dbg !427
  br i1 %14, label %15, label %64, !dbg !427

15:                                               ; preds = %1
  %16 = load i8, ptr addrspace(271) %4, align 4, !dbg !429
  %17 = uitofp i8 %16 to float, !dbg !431
  %18 = fdiv float 1.000000e+00, %17, !dbg !432
    #dbg_value(float %18, !411, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !416)
  %19 = load i8, ptr addrspace(271) %7, align 1, !dbg !433
  %20 = uitofp i8 %19 to float, !dbg !434
  %21 = fdiv float 1.000000e+00, %20, !dbg !435
    #dbg_value(float %21, !411, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !416)
    #dbg_value(i32 0, !414, !DIExpression(), !416)
    #dbg_value(i8 0, !413, !DIExpression(), !416)
  %22 = icmp eq i8 %19, 0, !dbg !436
  br i1 %22, label %60, label %23, !dbg !438

23:                                               ; preds = %15
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 176
  br label %25, !dbg !438

25:                                               ; preds = %23, %53
  %26 = phi i8 [ %19, %23 ], [ %54, %53 ]
  %27 = phi i8 [ %16, %23 ], [ %55, %53 ], !dbg !439
  %28 = phi i32 [ 0, %23 ], [ %57, %53 ]
  %29 = phi i8 [ 0, %23 ], [ %56, %53 ]
    #dbg_value(i32 %28, !414, !DIExpression(), !416)
    #dbg_value(i32 0, !415, !DIExpression(), !416)
    #dbg_value(i8 %29, !413, !DIExpression(), !416)
  %30 = icmp eq i8 %27, 0, !dbg !442
  br i1 %30, label %53, label %31, !dbg !443

31:                                               ; preds = %25
  %32 = uitofp nneg i32 %28 to float
  %33 = fmul float %21, %32
  %34 = fadd float %21, %33
  br label %35, !dbg !443

35:                                               ; preds = %31, %35
  %36 = phi i32 [ 0, %31 ], [ %47, %35 ]
  %37 = phi i8 [ %29, %31 ], [ %46, %35 ]
    #dbg_value(i32 %36, !415, !DIExpression(), !416)
    #dbg_value(i8 %37, !413, !DIExpression(), !416)
  %38 = uitofp nneg i32 %36 to float, !dbg !444
  %39 = fmul float %18, %38, !dbg !446
  %40 = zext i8 %37 to i64, !dbg !447
  %41 = getelementptr inbounds nuw [4 x float], ptr %24, i64 %40, !dbg !447
  store float %39, ptr %41, align 16, !dbg !448
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 4, !dbg !449
  store float %33, ptr %42, align 4, !dbg !450
  %43 = fadd float %18, %39, !dbg !451
  %44 = getelementptr inbounds nuw i8, ptr %41, i64 8, !dbg !452
  store float %43, ptr %44, align 8, !dbg !453
  %45 = getelementptr inbounds nuw i8, ptr %41, i64 12, !dbg !454
  store float %34, ptr %45, align 4, !dbg !455
  %46 = add i8 %37, 1, !dbg !456
    #dbg_value(i8 %46, !413, !DIExpression(), !416)
  %47 = add nuw nsw i32 %36, 1, !dbg !457
    #dbg_value(i32 %47, !415, !DIExpression(), !416)
  %48 = load i8, ptr addrspace(271) %4, align 4, !dbg !439
  %49 = zext i8 %48 to i32, !dbg !458
  %50 = icmp samesign ult i32 %47, %49, !dbg !459
  br i1 %50, label %35, label %51, !dbg !460, !llvm.loop !461

51:                                               ; preds = %35
  %52 = load i8, ptr addrspace(271) %7, align 1, !dbg !464
  br label %53, !dbg !465

53:                                               ; preds = %51, %25
  %54 = phi i8 [ %26, %25 ], [ %52, %51 ], !dbg !464
  %55 = phi i8 [ 0, %25 ], [ %48, %51 ]
  %56 = phi i8 [ %29, %25 ], [ %46, %51 ], !dbg !416
  %57 = add nuw nsw i32 %28, 1, !dbg !465
    #dbg_value(i32 %57, !414, !DIExpression(), !416)
    #dbg_value(i8 %56, !413, !DIExpression(), !416)
  %58 = zext i8 %54 to i32, !dbg !466
  %59 = icmp samesign ult i32 %57, %58, !dbg !467
  br i1 %59, label %25, label %60, !dbg !468, !llvm.loop !469

60:                                               ; preds = %53, %15
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 436, !dbg !472
  %62 = load i32, ptr %61, align 4, !dbg !473
  %63 = or i32 %62, 256, !dbg !474
  store i32 %63, ptr %61, align 4, !dbg !475
  br label %64, !dbg !476

64:                                               ; preds = %60, %1
  ret void, !dbg !477
}

; Function Attrs: noimplicitfloat
declare !dbg !478 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !481 dso_local i32 @Rand_IntRange(i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !484 dso_local void @BtlCharApi_GetDir(i32 noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_Update(ptr noundef %0) #3 !dbg !488 {
    #dbg_value(ptr %0, !492, !DIExpression(), !499)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !500
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !501
    #dbg_value(ptr addrspace(271) %3, !493, !DIExpression(), !499)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !502
    #dbg_value(ptr addrspace(271) %4, !494, !DIExpression(), !499)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !503
    #dbg_value(ptr addrspace(271) %5, !496, !DIExpression(), !499)
    #dbg_value(float 0.000000e+00, !497, !DIExpression(), !499)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 81, !dbg !504
  %7 = load i8, ptr addrspace(271) %6, align 1, !dbg !504
  %8 = zext i8 %7 to i32, !dbg !506
  %9 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %8, i32 noundef 2) #12, !dbg !507
  %10 = icmp eq i32 %9, 0, !dbg !508
  br i1 %10, label %11, label %180, !dbg !509

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !510
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !512
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !513
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !514
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !515
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !516
  tail call void @Vec3_Sub(ptr noundef %13, ptr noundef %15, ptr noundef %17) #12, !dbg !517
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !518
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !518
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !520
  %21 = load float, ptr addrspace(271) %20, align 16, !dbg !520
  %22 = fcmp ugt float %19, %21, !dbg !521
  br i1 %22, label %35, label %23, !dbg !522

23:                                               ; preds = %11
  %24 = fdiv float %19, %21, !dbg !523
  %25 = fcmp olt float %24, 0.000000e+00, !dbg !525
  br i1 %25, label %29, label %26, !dbg !526

26:                                               ; preds = %23
  %27 = fcmp ogt float %24, 1.000000e+00, !dbg !527
  br i1 %27, label %29, label %28, !dbg !528

28:                                               ; preds = %26
  br label %29, !dbg !529

29:                                               ; preds = %28, %26, %23
  %30 = phi float [ 0.000000e+00, %23 ], [ %24, %28 ], [ 1.000000e+00, %26 ], !dbg !530
    #dbg_value(float %30, !497, !DIExpression(), !499)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 156, !dbg !531
  store float %30, ptr addrspace(271) %31, align 4, !dbg !532
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 152, !dbg !533
  %33 = load float, ptr addrspace(271) %32, align 8, !dbg !533
  %34 = fadd float %19, %33, !dbg !534
  store float %34, ptr addrspace(271) %18, align 4, !dbg !535
  br label %35, !dbg !536

35:                                               ; preds = %29, %11
  %36 = load i8, ptr addrspace(271) %6, align 1, !dbg !537
  %37 = zext i8 %36 to i32, !dbg !539
  %38 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %37) #12, !dbg !540
  %39 = icmp eq i32 %38, 0, !dbg !541
  br i1 %39, label %42, label %40, !dbg !542

40:                                               ; preds = %35
  %41 = tail call float @Vec3_Length(ptr noundef %13) #12, !dbg !543
    #dbg_value(float %41, !497, !DIExpression(), !499)
  br label %51, !dbg !545

42:                                               ; preds = %35
  %43 = load i8, ptr addrspace(271) %6, align 1, !dbg !546
  %44 = zext i8 %43 to i32, !dbg !548
  %45 = tail call float @BtlCharApi_GetSpeed(i32 noundef %44) #12, !dbg !549
    #dbg_value(float %45, !497, !DIExpression(), !499)
  %46 = load i8, ptr addrspace(271) %6, align 1, !dbg !550
  %47 = zext i8 %46 to i32, !dbg !551
  %48 = tail call float @BtlCharApi_GetFallSpeed(i32 noundef %47) #12, !dbg !552
  %49 = tail call float @llvm.fabs.f32(float %48), !dbg !553
  %50 = fadd float %45, %49, !dbg !554
    #dbg_value(float %50, !497, !DIExpression(), !499)
  br label %51

51:                                               ; preds = %42, %40
  %52 = phi float [ %41, %40 ], [ %50, %42 ], !dbg !555
    #dbg_value(float %52, !497, !DIExpression(), !499)
  %53 = fcmp ogt float %52, 0.000000e+00, !dbg !556
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 436, !dbg !558
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !558
  %56 = and i32 %55, -65, !dbg !559
  %57 = select i1 %53, i32 64, i32 0, !dbg !559
  %58 = or disjoint i32 %56, %57, !dbg !559
  store i32 %58, ptr addrspace(271) %54, align 4, !dbg !558
  tail call void @Vec3_Normalize(ptr noundef %13, ptr noundef %13) #12, !dbg !560
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 436, !dbg !561
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !561
  %61 = and i32 %60, 6, !dbg !563
  %62 = icmp eq i32 %61, 0, !dbg !564
  br i1 %62, label %63, label %161, !dbg !565

63:                                               ; preds = %51
  %64 = and i32 %60, 64, !dbg !566
  %65 = icmp eq i32 %64, 0, !dbg !569
  br i1 %65, label %153, label %66, !dbg !570

66:                                               ; preds = %63
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 432, !dbg !571
  %68 = load i8, ptr addrspace(271) %67, align 16, !dbg !571
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 433, !dbg !574
  %70 = load i8, ptr addrspace(271) %69, align 1, !dbg !574
  %71 = icmp ult i8 %68, %70, !dbg !575
  br i1 %71, label %72, label %82, !dbg !576

72:                                               ; preds = %66
    #dbg_value(i32 0, !498, !DIExpression(), !499)
  %73 = addrspacecast ptr addrspace(271) %3 to ptr
  br label %74, !dbg !577

74:                                               ; preds = %72, %74
  %75 = phi i32 [ 0, %72 ], [ %76, %74 ]
    #dbg_value(i32 %75, !498, !DIExpression(), !499)
  tail call void @EftOrbTail_AddNode(ptr noundef %73) #13, !dbg !579
  %76 = add nuw nsw i32 %75, 1, !dbg !582
    #dbg_value(i32 %76, !498, !DIExpression(), !499)
  %77 = load i8, ptr addrspace(271) %69, align 1, !dbg !583
  %78 = zext i8 %77 to i32, !dbg !584
  %79 = icmp samesign ult i32 %76, %78, !dbg !585
  br i1 %79, label %74, label %80, !dbg !586, !llvm.loop !587

80:                                               ; preds = %74
  %81 = load i32, ptr addrspace(271) %59, align 4, !dbg !590
  br label %82, !dbg !590

82:                                               ; preds = %80, %66
  %83 = phi i32 [ %60, %66 ], [ %81, %80 ], !dbg !590
  %84 = and i32 %83, 32, !dbg !592
  %85 = icmp eq i32 %84, 0, !dbg !593
  br i1 %85, label %153, label %86, !dbg !594

86:                                               ; preds = %82
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !595
  %88 = load float, ptr addrspace(271) %87, align 8, !dbg !595
  %89 = fptosi float %88 to i32, !dbg !598
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 118, !dbg !599
  %91 = load i8, ptr addrspace(271) %90, align 2, !dbg !599
  %92 = zext i8 %91 to i32, !dbg !600
  %93 = srem i32 %89, %92, !dbg !601
  %94 = icmp eq i32 %93, 0, !dbg !602
  br i1 %94, label %95, label %153, !dbg !603

95:                                               ; preds = %86
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 119
    #dbg_value(i32 0, !498, !DIExpression(), !499)
  %97 = load i8, ptr addrspace(271) %96, align 1, !dbg !604
  %98 = icmp eq i8 %97, 0, !dbg !607
  br i1 %98, label %153, label %99, !dbg !608

99:                                               ; preds = %95
  %100 = addrspacecast ptr addrspace(271) %3 to ptr
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 440
  %102 = getelementptr inbounds nuw i8, ptr %100, i64 448
  %103 = getelementptr inbounds nuw i8, ptr %100, i64 452
  br label %104, !dbg !608

104:                                              ; preds = %99, %146
  %105 = phi i32 [ 0, %99 ], [ %147, %146 ]
    #dbg_value(i32 %105, !498, !DIExpression(), !499)
    #dbg_value(ptr %100, !609, !DIExpression(), !613)
  %106 = load ptr addrspace(271), ptr %101, align 8, !dbg !616
  %107 = icmp eq ptr addrspace(271) %106, null, !dbg !618
  br i1 %107, label %146, label %108, !dbg !619

108:                                              ; preds = %104
  %109 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !620
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !634
    #dbg_value(ptr addrspace(271) %110, !626, !DIExpression(), !635)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 47444, !dbg !636
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !637
    #dbg_value(i32 %112, !627, !DIExpression(), !635)
  %113 = icmp ugt i32 %112, 199, !dbg !638
  br i1 %113, label %114, label %115, !dbg !640

114:                                              ; preds = %108
  store i32 0, ptr addrspace(271) %111, align 4, !dbg !641
    #dbg_value(i32 0, !627, !DIExpression(), !635)
  br label %115, !dbg !643

115:                                              ; preds = %114, %108
  %116 = phi i32 [ 0, %114 ], [ %112, %108 ], !dbg !635
    #dbg_value(i32 %116, !627, !DIExpression(), !635)
    #dbg_value(i32 %116, !628, !DIExpression(), !635)
    #dbg_value(i32 %116, !629, !DIExpression(), !635)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 15440
  br label %118, !dbg !644

118:                                              ; preds = %129, %115
  %119 = phi i32 [ %116, %115 ], [ %123, %129 ], !dbg !635
    #dbg_value(i32 %119, !628, !DIExpression(), !635)
  %120 = getelementptr inbounds nuw %struct.EftOrbTailStreak, ptr addrspace(271) %117, i32 %119, !dbg !645
    #dbg_value(ptr addrspace(271) %120, !630, !DIExpression(), !646)
  %121 = add i32 %119, 1, !dbg !647
    #dbg_value(i32 %121, !628, !DIExpression(), !635)
  %122 = icmp ugt i32 %121, 199, !dbg !648
  %123 = select i1 %122, i32 0, i32 %121, !dbg !650
    #dbg_value(i32 %123, !628, !DIExpression(), !635)
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 136, !dbg !651
  %125 = load i32, ptr addrspace(271) %124, align 8, !dbg !651
  %126 = icmp eq i32 %125, 0, !dbg !653
  br i1 %126, label %127, label %129, !dbg !654

127:                                              ; preds = %118
  store i32 %123, ptr addrspace(271) %111, align 4, !dbg !655
  %128 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !657
  br label %131

129:                                              ; preds = %118
  %130 = icmp eq i32 %123, %116, !dbg !658
  br i1 %130, label %131, label %118, !dbg !659, !llvm.loop !660

131:                                              ; preds = %129, %127
  %132 = phi ptr [ %128, %127 ], [ null, %129 ], !dbg !635
  %133 = addrspacecast ptr %132 to ptr addrspace(271), !dbg !662
    #dbg_value(ptr addrspace(271) %133, !612, !DIExpression(), !613)
  %134 = icmp eq ptr addrspace(271) %133, null, !dbg !663
  br i1 %134, label %146, label %135, !dbg !665

135:                                              ; preds = %131
  tail call void @EftOrbTail_InitStreak(ptr noundef %132, ptr noundef %100) #13, !dbg !666
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 136, !dbg !668
  store i32 1, ptr addrspace(271) %136, align 8, !dbg !669
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 144, !dbg !670
  store ptr addrspace(271) null, ptr addrspace(271) %137, align 16, !dbg !671
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 140, !dbg !672
  store ptr addrspace(271) null, ptr addrspace(271) %138, align 4, !dbg !673
  %139 = load ptr addrspace(271), ptr %102, align 16, !dbg !674
  %140 = icmp eq ptr addrspace(271) %139, null, !dbg !676
  br i1 %140, label %141, label %142, !dbg !677

141:                                              ; preds = %135
  store ptr addrspace(271) %133, ptr %102, align 16, !dbg !678
  br label %145, !dbg !680

142:                                              ; preds = %135
  %143 = load ptr addrspace(271), ptr %103, align 4, !dbg !681
  store ptr addrspace(271) %143, ptr addrspace(271) %137, align 16, !dbg !683
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 140, !dbg !684
  store ptr addrspace(271) %133, ptr addrspace(271) %144, align 4, !dbg !685
  br label %145

145:                                              ; preds = %142, %141
  store ptr addrspace(271) %133, ptr %103, align 4, !dbg !686
  br label %146, !dbg !687

146:                                              ; preds = %145, %104, %131
  %147 = add nuw nsw i32 %105, 1, !dbg !687
    #dbg_value(i32 %147, !498, !DIExpression(), !499)
  %148 = load i8, ptr addrspace(271) %96, align 1, !dbg !604
  %149 = zext i8 %148 to i32, !dbg !688
  %150 = icmp samesign ult i32 %147, %149, !dbg !689
  br i1 %150, label %104, label %151, !dbg !690, !llvm.loop !691

151:                                              ; preds = %146
  %152 = load i32, ptr addrspace(271) %59, align 4, !dbg !694
  br label %153, !dbg !694

153:                                              ; preds = %151, %95, %82, %86, %63
  %154 = phi i32 [ %152, %151 ], [ %83, %95 ], [ %83, %82 ], [ %83, %86 ], [ %60, %63 ], !dbg !694
  %155 = and i32 %154, 128, !dbg !696
  %156 = icmp eq i32 %155, 0, !dbg !697
  br i1 %156, label %163, label %157, !dbg !698

157:                                              ; preds = %153
  %158 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !699
  tail call void @EftOrbTail_StartBurst(ptr noundef %158) #13, !dbg !701
  %159 = load i32, ptr addrspace(271) %59, align 4, !dbg !702
  %160 = and i32 %159, -129, !dbg !703
  store i32 %160, ptr addrspace(271) %59, align 4, !dbg !704
  br label %163, !dbg !705

161:                                              ; preds = %51
  %162 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !706
  tail call void @EftOrbTail_StopBurst(ptr noundef %162) #13, !dbg !708
  br label %163

163:                                              ; preds = %153, %157, %161
  %164 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !709
  tail call void @EftOrbTail_UpdateNodes(ptr noundef %164) #13, !dbg !710
  tail call void @EftOrbTail_UpdateStreaks(ptr noundef %164) #13, !dbg !711
    #dbg_value(ptr %164, !712, !DIExpression(), !716)
    #dbg_value(i32 0, !715, !DIExpression(), !716)
  %165 = getelementptr inbounds nuw i8, ptr %164, i64 456
    #dbg_value(i64 0, !715, !DIExpression(), !716)
  %166 = load ptr addrspace(271), ptr %165, align 4, !dbg !718
  %167 = addrspacecast ptr addrspace(271) %166 to ptr, !dbg !718
  %168 = tail call i32 @EftPtcl_IsAlive(ptr noundef %167) #12, !dbg !721
    #dbg_value(i64 1, !715, !DIExpression(), !716)
  %169 = getelementptr inbounds nuw i8, ptr %164, i64 460, !dbg !718
  %170 = load ptr addrspace(271), ptr %169, align 4, !dbg !718
  %171 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !718
  %172 = tail call i32 @EftPtcl_IsAlive(ptr noundef %171) #12, !dbg !721
    #dbg_value(i64 2, !715, !DIExpression(), !716)
  %173 = getelementptr inbounds nuw i8, ptr %164, i64 464, !dbg !718
  %174 = load ptr addrspace(271), ptr %173, align 4, !dbg !718
  %175 = addrspacecast ptr addrspace(271) %174 to ptr, !dbg !718
  %176 = tail call i32 @EftPtcl_IsAlive(ptr noundef %175) #12, !dbg !721
    #dbg_value(i64 3, !715, !DIExpression(), !716)
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !722
  %178 = load float, ptr addrspace(271) %177, align 8, !dbg !723
  %179 = fadd float %178, 1.000000e+00, !dbg !724
  store float %179, ptr addrspace(271) %177, align 8, !dbg !725
  br label %180, !dbg !726

180:                                              ; preds = %163, %1
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 436, !dbg !727
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !727
  %183 = and i32 %182, 2, !dbg !729
  %184 = icmp eq i32 %183, 0, !dbg !730
  br i1 %184, label %191, label %185, !dbg !731

185:                                              ; preds = %180
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 448, !dbg !732
  %187 = load ptr addrspace(271), ptr addrspace(271) %186, align 16, !dbg !732
  %188 = icmp eq ptr addrspace(271) %187, null, !dbg !733
  br i1 %188, label %189, label %191, !dbg !734

189:                                              ; preds = %185
  %190 = or i32 %182, 8, !dbg !735
  store i32 %190, ptr addrspace(271) %181, align 4, !dbg !737
  br label %191, !dbg !738

191:                                              ; preds = %189, %185, %180
  %192 = phi i32 [ %190, %189 ], [ %182, %185 ], [ %182, %180 ], !dbg !739
  %193 = and i32 %192, 12, !dbg !741
  %194 = icmp eq i32 %193, 0, !dbg !742
  br i1 %194, label %199, label %195, !dbg !743

195:                                              ; preds = %191
  tail call void @BtlTask_SetDead(ptr noundef %0) #12, !dbg !744
  %196 = load i32, ptr addrspace(271) %181, align 4, !dbg !746
  %197 = and i32 %196, 12, !dbg !748
  %198 = icmp eq i32 %197, 0, !dbg !749
  br i1 %198, label %199, label %227, !dbg !750

199:                                              ; preds = %195, %191
  %200 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !751
    #dbg_value(ptr %200, !752, !DIExpression(), !761)
  %201 = load ptr addrspace(271), ptr %200, align 16, !dbg !763
    #dbg_value(ptr addrspace(271) %201, !755, !DIExpression(), !761)
  %202 = icmp eq ptr addrspace(271) %201, null, !dbg !764
  br i1 %202, label %227, label %203, !dbg !765

203:                                              ; preds = %199
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 260, !dbg !766
  %205 = load i32, ptr addrspace(271) %204, align 4, !dbg !766
  %206 = getelementptr inbounds nuw i8, ptr %200, i64 434, !dbg !767
  %207 = load i8, ptr %206, align 2, !dbg !767
  %208 = zext nneg i8 %207 to i32, !dbg !768
  %209 = shl nuw i32 1, %208, !dbg !769
  %210 = and i32 %209, %205, !dbg !770
  %211 = icmp eq i32 %210, 0, !dbg !771
  br i1 %211, label %212, label %227, !dbg !772

212:                                              ; preds = %203
  %213 = getelementptr inbounds nuw i8, ptr %200, i64 8, !dbg !773
  %214 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %213, i32 noundef 1, i32 noundef 0) #12, !dbg !774
    #dbg_value(i64 %214, !756, !DIExpression(), !775)
  %215 = getelementptr inbounds nuw i8, ptr %200, i64 24, !dbg !776
  %216 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %215) #12, !dbg !777
  %217 = shl i64 %216, 37, !dbg !778
  %218 = or i64 %217, %214, !dbg !779
    #dbg_value(i64 %218, !756, !DIExpression(), !775)
  %219 = load i8, ptr %206, align 2, !dbg !780
  %220 = zext i8 %219 to i32, !dbg !781
  %221 = getelementptr inbounds nuw %struct.EftAbTexEntry, ptr addrspace(271) %201, i32 %220, !dbg !781
  store i64 %218, ptr addrspace(271) %221, align 8, !dbg !782
  %222 = load i8, ptr %206, align 2, !dbg !783
  %223 = zext nneg i8 %222 to i32, !dbg !784
  %224 = shl nuw i32 1, %223, !dbg !785
  %225 = load i32, ptr addrspace(271) %204, align 4, !dbg !786
  %226 = or i32 %224, %225, !dbg !787
  store i32 %226, ptr addrspace(271) %204, align 4, !dbg !788
  br label %227, !dbg !789

227:                                              ; preds = %212, %203, %199, %195
  ret void, !dbg !790
}

; Function Attrs: noimplicitfloat
declare !dbg !791 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !792 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !795 dso_local i32 @BtlCharApi_IsInRushSequence(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !798 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !801 dso_local float @BtlCharApi_GetSpeed(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !802 dso_local float @BtlCharApi_GetFallSpeed(i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #8

; Function Attrs: noimplicitfloat
declare !dbg !803 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_AddNode(ptr noundef %0) local_unnamed_addr #3 !dbg !806 {
  %2 = alloca %struct.EftAbVec, align 16, !DIAssignID !812
    #dbg_assign(i1 poison, !810, !DIExpression(), !812, ptr %2, !DIExpression(), !813)
  %3 = alloca %struct.EftAbVec, align 16
    #dbg_value(ptr %0, !808, !DIExpression(), !813)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !814
  %5 = load ptr addrspace(271), ptr %4, align 16, !dbg !815
    #dbg_value(ptr addrspace(271) %5, !809, !DIExpression(), !813)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !816
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftOrbTail_StartBurst.pos, i64 16, i1 false), !dbg !817, !DIAssignID !818
    #dbg_assign(i1 poison, !810, !DIExpression(), !818, ptr %2, !DIExpression(), !813)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 444, !dbg !819
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !819
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !821
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !822
  br i1 %8, label %19, label %10, !dbg !823

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !824
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !826
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !827
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !827
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !828
  %16 = load float, ptr %15, align 16, !dbg !828
  %17 = fneg float %16, !dbg !829
  %18 = fmul float %14, %17, !dbg !829
  call void @Vec3_ScaleAdd(ptr noundef nonnull %2, ptr noundef nonnull %9, ptr noundef %12, float noundef %18) #12, !dbg !830
  br label %26, !dbg !831

19:                                               ; preds = %1
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !832
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 60, !dbg !834
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !834
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !835
  %24 = load float, ptr %23, align 16, !dbg !835
  %25 = fmul float %22, %24, !dbg !836
  call void @Vec3_ScaleAdd(ptr noundef nonnull %2, ptr noundef nonnull %9, ptr noundef nonnull %20, float noundef %25) #12, !dbg !837
  br label %26

26:                                               ; preds = %19, %10
  %27 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !838
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !851
    #dbg_value(ptr addrspace(271) %28, !844, !DIExpression(), !852)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 47440, !dbg !853
  %30 = load i32, ptr addrspace(271) %29, align 16, !dbg !854
    #dbg_value(i32 %30, !845, !DIExpression(), !852)
  %31 = icmp ugt i32 %30, 127, !dbg !855
  br i1 %31, label %32, label %33, !dbg !857

32:                                               ; preds = %26
  store i32 0, ptr addrspace(271) %29, align 16, !dbg !858
    #dbg_value(i32 0, !845, !DIExpression(), !852)
  br label %33, !dbg !860

33:                                               ; preds = %32, %26
  %34 = phi i32 [ 0, %32 ], [ %30, %26 ], !dbg !852
    #dbg_value(i32 %34, !845, !DIExpression(), !852)
    #dbg_value(i32 %34, !846, !DIExpression(), !852)
    #dbg_value(i32 %34, !847, !DIExpression(), !852)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 1104
  br label %36, !dbg !861

36:                                               ; preds = %47, %33
  %37 = phi i32 [ %34, %33 ], [ %41, %47 ], !dbg !852
    #dbg_value(i32 %37, !846, !DIExpression(), !852)
  %38 = getelementptr inbounds nuw %struct.EftOrbTailNode, ptr addrspace(271) %35, i32 %37, !dbg !862
    #dbg_value(ptr addrspace(271) %38, !848, !DIExpression(), !863)
  %39 = add i32 %37, 1, !dbg !864
    #dbg_value(i32 %39, !846, !DIExpression(), !852)
  %40 = icmp ugt i32 %39, 127, !dbg !865
  %41 = select i1 %40, i32 0, i32 %39, !dbg !867
    #dbg_value(i32 %41, !846, !DIExpression(), !852)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 92, !dbg !868
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !868
  %44 = icmp eq i32 %43, 0, !dbg !870
  br i1 %44, label %45, label %47, !dbg !871

45:                                               ; preds = %36
  store i32 %41, ptr addrspace(271) %29, align 16, !dbg !872
  %46 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !874
  br label %49

47:                                               ; preds = %36
  %48 = icmp eq i32 %41, %34, !dbg !875
  br i1 %48, label %49, label %36, !dbg !876, !llvm.loop !877

49:                                               ; preds = %47, %45
  %50 = phi ptr [ %46, %45 ], [ null, %47 ], !dbg !852
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !879
    #dbg_value(ptr addrspace(271) %51, !811, !DIExpression(), !813)
  %52 = icmp eq ptr addrspace(271) %51, null, !dbg !880
  br i1 %52, label %69, label %53, !dbg !882

53:                                               ; preds = %49
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !883
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) %2, i64 16, i1 false), !dbg !883
    #dbg_value(ptr %50, !885, !DIExpression(), !892)
    #dbg_value(ptr %0, !890, !DIExpression(), !892)
    #dbg_value(ptr %3, !891, !DIExpression(DW_OP_deref), !892)
  %54 = getelementptr inbounds nuw i8, ptr %50, i64 64, !dbg !894
  call void @Vec4_Copy(ptr noundef nonnull %54, ptr noundef nonnull %3) #12, !dbg !895
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !883
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 96, !dbg !896
  store ptr addrspace(271) null, ptr addrspace(271) %55, align 16, !dbg !897
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 100, !dbg !898
  store ptr addrspace(271) null, ptr addrspace(271) %56, align 4, !dbg !899
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 92, !dbg !900
  store i32 1, ptr addrspace(271) %57, align 4, !dbg !901
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 440, !dbg !902
  %59 = load ptr addrspace(271), ptr %58, align 8, !dbg !902
  %60 = icmp eq ptr addrspace(271) %59, null, !dbg !904
  br i1 %60, label %61, label %62, !dbg !905

61:                                               ; preds = %53
  store ptr addrspace(271) %51, ptr %58, align 8, !dbg !906
  br label %65, !dbg !908

62:                                               ; preds = %53
  %63 = load ptr addrspace(271), ptr %6, align 4, !dbg !909
  store ptr addrspace(271) %63, ptr addrspace(271) %56, align 4, !dbg !911
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 96, !dbg !912
  store ptr addrspace(271) %51, ptr addrspace(271) %64, align 16, !dbg !913
  br label %65

65:                                               ; preds = %62, %61
  store ptr addrspace(271) %51, ptr %6, align 4, !dbg !914
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 432, !dbg !915
  %67 = load i8, ptr %66, align 16, !dbg !916
  %68 = add i8 %67, 1, !dbg !917
  store i8 %68, ptr %66, align 16, !dbg !918
  br label %69, !dbg !919

69:                                               ; preds = %65, %49
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 440, !dbg !920
  %71 = load ptr addrspace(271), ptr %70, align 8, !dbg !920
  %72 = icmp eq ptr addrspace(271) %71, null, !dbg !922
  br i1 %72, label %81, label %73, !dbg !923

73:                                               ; preds = %69
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 96, !dbg !924
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 16, !dbg !924
  %76 = icmp eq ptr addrspace(271) %75, null, !dbg !925
  br i1 %76, label %81, label %77, !dbg !926

77:                                               ; preds = %73
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 436, !dbg !927
  %79 = load i32, ptr %78, align 4, !dbg !929
  %80 = or i32 %79, 32, !dbg !930
  store i32 %80, ptr %78, align 4, !dbg !931
  br label %81, !dbg !932

81:                                               ; preds = %77, %73, %69
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !933
  ret void, !dbg !934
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_AddStreak(ptr noundef captures(none) %0) local_unnamed_addr #3 !dbg !610 {
    #dbg_value(ptr %0, !609, !DIExpression(), !935)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 440, !dbg !936
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !936
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !937
  br i1 %4, label %45, label %5, !dbg !938

5:                                                ; preds = %1
  %6 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !939
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !941
    #dbg_value(ptr addrspace(271) %7, !626, !DIExpression(), !942)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 47444, !dbg !943
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !944
    #dbg_value(i32 %9, !627, !DIExpression(), !942)
  %10 = icmp ugt i32 %9, 199, !dbg !945
  br i1 %10, label %11, label %12, !dbg !946

11:                                               ; preds = %5
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !947
    #dbg_value(i32 0, !627, !DIExpression(), !942)
  br label %12, !dbg !948

12:                                               ; preds = %11, %5
  %13 = phi i32 [ 0, %11 ], [ %9, %5 ], !dbg !942
    #dbg_value(i32 %13, !627, !DIExpression(), !942)
    #dbg_value(i32 %13, !628, !DIExpression(), !942)
    #dbg_value(i32 %13, !629, !DIExpression(), !942)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 15440
  br label %15, !dbg !949

15:                                               ; preds = %26, %12
  %16 = phi i32 [ %13, %12 ], [ %20, %26 ], !dbg !942
    #dbg_value(i32 %16, !628, !DIExpression(), !942)
  %17 = getelementptr inbounds nuw %struct.EftOrbTailStreak, ptr addrspace(271) %14, i32 %16, !dbg !950
    #dbg_value(ptr addrspace(271) %17, !630, !DIExpression(), !951)
  %18 = add i32 %16, 1, !dbg !952
    #dbg_value(i32 %18, !628, !DIExpression(), !942)
  %19 = icmp ugt i32 %18, 199, !dbg !953
  %20 = select i1 %19, i32 0, i32 %18, !dbg !954
    #dbg_value(i32 %20, !628, !DIExpression(), !942)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 136, !dbg !955
  %22 = load i32, ptr addrspace(271) %21, align 8, !dbg !955
  %23 = icmp eq i32 %22, 0, !dbg !956
  br i1 %23, label %24, label %26, !dbg !957

24:                                               ; preds = %15
  store i32 %20, ptr addrspace(271) %8, align 4, !dbg !958
  %25 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !959
  br label %28

26:                                               ; preds = %15
  %27 = icmp eq i32 %20, %13, !dbg !960
  br i1 %27, label %28, label %15, !dbg !961, !llvm.loop !962

28:                                               ; preds = %26, %24
  %29 = phi ptr [ %25, %24 ], [ null, %26 ], !dbg !942
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !964
    #dbg_value(ptr addrspace(271) %30, !612, !DIExpression(), !935)
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !965
  br i1 %31, label %45, label %32, !dbg !966

32:                                               ; preds = %28
  tail call void @EftOrbTail_InitStreak(ptr noundef %29, ptr noundef %0) #13, !dbg !967
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 136, !dbg !968
  store i32 1, ptr addrspace(271) %33, align 8, !dbg !969
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 144, !dbg !970
  store ptr addrspace(271) null, ptr addrspace(271) %34, align 16, !dbg !971
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 140, !dbg !972
  store ptr addrspace(271) null, ptr addrspace(271) %35, align 4, !dbg !973
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 448, !dbg !974
  %37 = load ptr addrspace(271), ptr %36, align 16, !dbg !974
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !975
  br i1 %38, label %39, label %41, !dbg !976

39:                                               ; preds = %32
  store ptr addrspace(271) %30, ptr %36, align 16, !dbg !977
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 452, !dbg !978
  store ptr addrspace(271) %30, ptr %40, align 4, !dbg !979
  br label %45, !dbg !980

41:                                               ; preds = %32
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 452, !dbg !981
  %43 = load ptr addrspace(271), ptr %42, align 4, !dbg !982
  store ptr addrspace(271) %43, ptr addrspace(271) %34, align 16, !dbg !983
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 140, !dbg !984
  store ptr addrspace(271) %30, ptr addrspace(271) %44, align 4, !dbg !985
  store ptr addrspace(271) %30, ptr %42, align 4, !dbg !986
  br label %45

45:                                               ; preds = %28, %41, %39, %1
  ret void, !dbg !987
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_StartBurst(ptr noundef %0) local_unnamed_addr #3 !dbg !988 {
  %2 = alloca %struct.EftOrbBurstArg, align 16, !DIAssignID !1012
    #dbg_assign(i1 poison, !991, !DIExpression(), !1012, ptr %2, !DIExpression(), !1013)
    #dbg_assign(i1 poison, !1008, !DIExpression(DW_OP_LLVM_fragment, 0, 256), !1014, ptr poison, !DIExpression(), !1015)
    #dbg_assign(i1 poison, !1008, !DIExpression(DW_OP_LLVM_fragment, 384, 128), !1016, ptr poison, !DIExpression(), !1015)
  %3 = alloca %struct.EftAbVec, align 16, !DIAssignID !1017
    #dbg_assign(i1 poison, !1010, !DIExpression(), !1017, ptr %3, !DIExpression(), !1018)
    #dbg_value(ptr %0, !990, !DIExpression(), !1013)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !1019
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1020
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1021
    #dbg_value(ptr addrspace(271) %5, !1005, !DIExpression(), !1013)
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !1022
    #dbg_value(ptr addrspace(271) %6, !1006, !DIExpression(), !1013)
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %2, i8 0, i64 32, i1 false), !dbg !1023, !DIAssignID !1024
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !1025
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, i8 0, i64 16, i1 false), !dbg !1023, !DIAssignID !1026
    #dbg_assign(i8 0, !1008, !DIExpression(DW_OP_LLVM_fragment, 0, 256), !1024, ptr poison, !DIExpression(), !1015)
    #dbg_value(i32 0, !1008, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1015)
    #dbg_value(i64 0, !1008, !DIExpression(DW_OP_LLVM_fragment, 288, 64), !1015)
    #dbg_assign(i8 0, !1008, !DIExpression(DW_OP_LLVM_fragment, 384, 128), !1026, ptr poison, !DIExpression(), !1015)
    #dbg_value(float 1.000000e+00, !1008, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1015)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 33, !dbg !1027
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !1028
  %10 = zext i8 %9 to i32, !dbg !1029
    #dbg_value(i32 %10, !1008, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1015)
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1025
  store i32 %10, ptr %11, align 16, !dbg !1025, !DIAssignID !1030
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !1025
  store i64 0, ptr %12, align 4, !dbg !1025, !DIAssignID !1031
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !1025
  store float 1.000000e+00, ptr %13, align 4, !dbg !1025, !DIAssignID !1032
    #dbg_assign(i1 poison, !991, !DIExpression(DW_OP_LLVM_fragment, 0, 256), !1033, ptr %2, !DIExpression(), !1013)
    #dbg_assign(i32 %10, !991, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1030, ptr %11, !DIExpression(), !1013)
    #dbg_assign(i1 poison, !991, !DIExpression(DW_OP_LLVM_fragment, 288, 64), !1031, ptr %12, !DIExpression(), !1013)
    #dbg_assign(float 1.000000e+00, !991, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1032, ptr %13, !DIExpression(), !1013)
    #dbg_assign(i1 poison, !991, !DIExpression(DW_OP_LLVM_fragment, 384, 128), !1034, ptr %7, !DIExpression(), !1013)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !1035
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftOrbTail_StartBurst.pos, i64 16, i1 false), !dbg !1036, !DIAssignID !1037
    #dbg_assign(i1 poison, !1010, !DIExpression(), !1037, ptr %3, !DIExpression(), !1018)
    #dbg_value(i32 0, !1007, !DIExpression(), !1013)
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 52
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 56
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 104
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 160
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 92
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 456
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 128
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 96
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 60
  br label %25, !dbg !1038

25:                                               ; preds = %1, %25
  %26 = phi i64 [ 0, %1 ], [ %69, %25 ]
    #dbg_value(i64 %26, !1007, !DIExpression(), !1013)
  %27 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !1039
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !1042
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 1064, !dbg !1043
  %30 = trunc nuw nsw i64 %26 to i32, !dbg !1039
  %31 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %29, i32 %30, !dbg !1039
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !1044
  store ptr addrspace(271) %32, ptr %14, align 4, !dbg !1045, !DIAssignID !1046
    #dbg_assign(ptr addrspace(271) %32, !991, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1046, ptr %14, !DIExpression(), !1013)
  %33 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !1047
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1076, !dbg !1048
  %35 = load i8, ptr addrspace(271) %15, align 16, !dbg !1049
  %36 = zext i8 %35 to i32, !dbg !1050
  %37 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %34, i32 %36, !dbg !1050
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !1051
  store ptr addrspace(271) %38, ptr %16, align 8, !dbg !1052, !DIAssignID !1053
    #dbg_assign(ptr addrspace(271) %38, !991, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1053, ptr %16, !DIExpression(), !1013)
  %39 = getelementptr inbounds nuw float, ptr addrspace(271) %17, i32 %30, !dbg !1054
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !1054
  %41 = load float, ptr %18, align 16, !dbg !1055
  %42 = fmul float %40, %41, !dbg !1056
  store float %42, ptr %19, align 8, !dbg !1057, !DIAssignID !1058
    #dbg_assign(float %42, !991, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1058, ptr %19, !DIExpression(), !1013)
  %43 = getelementptr inbounds nuw float, ptr addrspace(271) %20, i32 %30, !dbg !1059
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !1059
  %45 = fmul float %41, %44, !dbg !1060
  store float %45, ptr %13, align 4, !dbg !1061, !DIAssignID !1062
    #dbg_assign(float %45, !991, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1062, ptr %13, !DIExpression(), !1013)
  %46 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !1063
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 272, !dbg !1064
  %48 = getelementptr inbounds nuw %struct.EftAbTex, ptr addrspace(271) %47, i32 %30, !dbg !1065
  store ptr addrspace(271) %48, ptr %7, align 16, !dbg !1066, !DIAssignID !1067
    #dbg_assign(ptr addrspace(271) %48, !991, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1067, ptr %7, !DIExpression(), !1013)
  %49 = call ptr @EftPtcl_Create(ptr noundef nonnull %2) #12, !dbg !1068
  %50 = addrspacecast ptr %49 to ptr addrspace(271), !dbg !1069
  %51 = getelementptr inbounds nuw ptr addrspace(271), ptr %21, i64 %26, !dbg !1070
  store ptr addrspace(271) %50, ptr %51, align 4, !dbg !1071
  %52 = load float, ptr addrspace(271) %24, align 4, !dbg !1072
  %53 = load float, ptr %18, align 16, !dbg !1073
  %54 = fmul float %52, %53, !dbg !1074
  call void @Vec3_ScaleAdd(ptr noundef nonnull %3, ptr noundef nonnull %22, ptr noundef nonnull %23, float noundef %54) #12, !dbg !1075
  %55 = load ptr addrspace(271), ptr %51, align 4, !dbg !1076
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !1076
  %57 = call i32 @EftPtcl_SetPos(ptr noundef %56, ptr noundef nonnull %3) #12, !dbg !1077
  %58 = load ptr addrspace(271), ptr %51, align 4, !dbg !1078
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1078
  %60 = call i32 @EftPtcl_SetDir(ptr noundef %59, ptr noundef nonnull %22) #12, !dbg !1079
  %61 = load ptr addrspace(271), ptr %51, align 4, !dbg !1080
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !1080
  %63 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !1081
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !1082
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 272, !dbg !1083
  %66 = getelementptr inbounds nuw %struct.EftAbTex, ptr addrspace(271) %65, i32 %30, !dbg !1081
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !1084
  %68 = call i32 @EftPtcl_SetTexture(ptr noundef %62, ptr noundef %67, i32 noundef 0, i32 noundef 0) #12, !dbg !1085
  %69 = add nuw nsw i64 %26, 1, !dbg !1086
    #dbg_value(i64 %69, !1007, !DIExpression(), !1013)
  %70 = icmp eq i64 %69, 3, !dbg !1087
  br i1 %70, label %71, label %25, !dbg !1088, !llvm.loop !1089

71:                                               ; preds = %25
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !1092
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !1093
  ret void, !dbg !1094
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_StopBurst(ptr noundef captures(none) %0) local_unnamed_addr #3 !dbg !1095 {
    #dbg_value(ptr %0, !1097, !DIExpression(), !1099)
    #dbg_value(i32 0, !1098, !DIExpression(), !1099)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 456
    #dbg_value(i32 0, !1098, !DIExpression(), !1099)
    #dbg_value(i64 0, !1098, !DIExpression(), !1099)
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1100
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1100
  %5 = tail call i32 @EftPtcl_IsAlive(ptr noundef %4) #12, !dbg !1104
  %6 = icmp eq i32 %5, 0, !dbg !1105
  br i1 %6, label %11, label %7, !dbg !1106

7:                                                ; preds = %1
  %8 = load ptr addrspace(271), ptr %2, align 4, !dbg !1107
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1107
  %10 = tail call i32 @EftPtcl_Stop(ptr noundef %9) #12, !dbg !1109
  br label %12, !dbg !1110

11:                                               ; preds = %1
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !1111
  br label %12

12:                                               ; preds = %7, %11
    #dbg_value(i64 1, !1098, !DIExpression(), !1099)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 460, !dbg !1100
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !1100
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1100
  %16 = tail call i32 @EftPtcl_IsAlive(ptr noundef %15) #12, !dbg !1104
  %17 = icmp eq i32 %16, 0, !dbg !1113
  br i1 %17, label %22, label %18, !dbg !1114

18:                                               ; preds = %12
  %19 = load ptr addrspace(271), ptr %13, align 4, !dbg !1107
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1107
  %21 = tail call i32 @EftPtcl_Stop(ptr noundef %20) #12, !dbg !1109
  br label %23, !dbg !1110

22:                                               ; preds = %12
  store ptr addrspace(271) null, ptr %13, align 4, !dbg !1115
  br label %23

23:                                               ; preds = %22, %18
    #dbg_value(i64 2, !1098, !DIExpression(), !1099)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !1100
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !1100
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1100
  %27 = tail call i32 @EftPtcl_IsAlive(ptr noundef %26) #12, !dbg !1104
  %28 = icmp eq i32 %27, 0, !dbg !1116
  br i1 %28, label %33, label %29, !dbg !1117

29:                                               ; preds = %23
  %30 = load ptr addrspace(271), ptr %24, align 4, !dbg !1107
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1107
  %32 = tail call i32 @EftPtcl_Stop(ptr noundef %31) #12, !dbg !1109
  br label %34, !dbg !1110

33:                                               ; preds = %23
  store ptr addrspace(271) null, ptr %24, align 4, !dbg !1118
  br label %34

34:                                               ; preds = %33, %29
    #dbg_value(i64 3, !1098, !DIExpression(), !1099)
  ret void, !dbg !1119
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_UpdateNodes(ptr noundef %0) local_unnamed_addr #3 !dbg !1120 {
  %2 = alloca %struct.EftAbVec, align 16, !DIAssignID !1128
    #dbg_assign(i1 poison, !1124, !DIExpression(), !1128, ptr %2, !DIExpression(), !1129)
  %3 = alloca %struct.EftAbVec, align 16, !DIAssignID !1130
    #dbg_assign(i1 poison, !1125, !DIExpression(), !1130, ptr %3, !DIExpression(), !1129)
    #dbg_value(ptr %0, !1122, !DIExpression(), !1129)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1131
  %5 = load ptr addrspace(271), ptr %4, align 16, !dbg !1132
    #dbg_value(ptr addrspace(271) %5, !1123, !DIExpression(), !1129)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !1133
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftOrbTail_StartBurst.pos, i64 16, i1 false), !dbg !1134, !DIAssignID !1135
    #dbg_assign(i1 poison, !1124, !DIExpression(), !1135, ptr %2, !DIExpression(), !1129)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !1136
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftOrbTail_StartBurst.pos, i64 16, i1 false), !dbg !1137, !DIAssignID !1138
    #dbg_assign(i1 poison, !1125, !DIExpression(), !1138, ptr %3, !DIExpression(), !1129)
    #dbg_value(float 0.000000e+00, !1127, !DIExpression(), !1129)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 440, !dbg !1139
  %7 = load ptr addrspace(271), ptr %6, align 8, !dbg !1139
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1141
  br i1 %8, label %58, label %9, !dbg !1142

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !1143
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1145
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1146
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1147
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 60, !dbg !1148
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !1148
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1149
  %17 = load float, ptr %16, align 16, !dbg !1149
  %18 = fmul float %15, %17, !dbg !1150
  tail call void @Vec3_ScaleAdd(ptr noundef %11, ptr noundef nonnull %12, ptr noundef nonnull %13, float noundef %18) #12, !dbg !1151
  %19 = load ptr addrspace(271), ptr %6, align 8, !dbg !1152
    #dbg_value(ptr addrspace(271) %19, !1126, !DIExpression(), !1129)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1153
  br i1 %20, label %58, label %21, !dbg !1155

21:                                               ; preds = %9
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 160
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 88
  br label %25, !dbg !1155

25:                                               ; preds = %21, %45
  %26 = phi ptr addrspace(271) [ %19, %21 ], [ %56, %45 ]
    #dbg_value(ptr addrspace(271) %26, !1126, !DIExpression(), !1129)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 96, !dbg !1156
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 16, !dbg !1156
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !1159
  br i1 %29, label %60, label %30, !dbg !1160

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 64, !dbg !1161
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1163
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 64, !dbg !1164
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1165
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef %32, ptr noundef %34) #12, !dbg !1166
  %35 = call float @Vec3_Length(ptr noundef nonnull %2) #12, !dbg !1167
    #dbg_value(float %35, !1127, !DIExpression(), !1129)
  %36 = fcmp ogt float %35, 0.000000e+00, !dbg !1168
  br i1 %36, label %37, label %44, !dbg !1170

37:                                               ; preds = %30
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #12, !dbg !1171
  %38 = load float, ptr addrspace(271) %22, align 4, !dbg !1173
  %39 = load float, ptr %23, align 16, !dbg !1175
  %40 = fmul float %38, %39, !dbg !1176
  %41 = fcmp olt float %40, %35, !dbg !1177
  br i1 %41, label %43, label %42, !dbg !1178

42:                                               ; preds = %37
  call void @Vec3_ScaleAdd(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef %34, float noundef %35) #12, !dbg !1179
  br label %45, !dbg !1181

43:                                               ; preds = %37
  call void @Vec3_ScaleAdd(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef %34, float noundef %40) #12, !dbg !1182
  br label %45

44:                                               ; preds = %30
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %34) #12, !dbg !1184
  br label %45

45:                                               ; preds = %44, %43, %42
  %46 = load ptr addrspace(271), ptr addrspace(271) %27, align 16, !dbg !1186
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 64, !dbg !1187
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1188
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef %48) #12, !dbg !1189
  %49 = load float, ptr addrspace(271) %24, align 4, !dbg !1190
  %50 = load float, ptr %23, align 16, !dbg !1191
  %51 = fneg float %50, !dbg !1192
  %52 = fmul float %49, %51, !dbg !1192
  call void @Vec3_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %52) #12, !dbg !1193
  %53 = load ptr addrspace(271), ptr addrspace(271) %27, align 16, !dbg !1194
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 64, !dbg !1195
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1196
  call void @Vec3_Add(ptr noundef %55, ptr noundef nonnull %3, ptr noundef nonnull %2) #12, !dbg !1197
  %56 = load ptr addrspace(271), ptr addrspace(271) %27, align 16, !dbg !1198
    #dbg_value(ptr addrspace(271) %56, !1126, !DIExpression(), !1129)
  %57 = icmp eq ptr addrspace(271) %56, null, !dbg !1199
  br i1 %57, label %60, label %25, !dbg !1200, !llvm.loop !1201

58:                                               ; preds = %9, %1
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !1204
  store float 0.000000e+00, ptr %59, align 4, !dbg !1205
    #dbg_value(ptr addrspace(271) null, !1126, !DIExpression(), !1129)
  br label %125, !dbg !1206

60:                                               ; preds = %25, %45
  %61 = load ptr addrspace(271), ptr %6, align 8, !dbg !1207
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !1204
  store float 0.000000e+00, ptr %62, align 4, !dbg !1208
    #dbg_value(ptr addrspace(271) %61, !1126, !DIExpression(), !1129)
  %63 = icmp eq ptr addrspace(271) %61, null, !dbg !1209
  br i1 %63, label %125, label %64, !dbg !1206

64:                                               ; preds = %60
  %65 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %66 = getelementptr inbounds nuw i8, ptr %2, i64 8
  br label %67, !dbg !1206

67:                                               ; preds = %64, %113
  %68 = phi ptr addrspace(271) [ %61, %64 ], [ %123, %113 ]
    #dbg_value(ptr addrspace(271) %68, !1126, !DIExpression(), !1129)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 96, !dbg !1211
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 16, !dbg !1211
  %71 = icmp eq ptr addrspace(271) %70, null, !dbg !1214
  br i1 %71, label %72, label %76, !dbg !1215

72:                                               ; preds = %67
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 100, !dbg !1216
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !1216
  %75 = icmp eq ptr addrspace(271) %74, null, !dbg !1218
  br i1 %75, label %83, label %76, !dbg !1219

76:                                               ; preds = %72, %67
  %77 = phi ptr addrspace(271) [ %70, %67 ], [ %68, %72 ]
  %78 = phi ptr addrspace(271) [ %68, %67 ], [ %74, %72 ]
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 64, !dbg !1220
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !1220
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 64, !dbg !1220
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !1220
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef %80, ptr noundef %82) #12, !dbg !1220
  br label %83, !dbg !1221

83:                                               ; preds = %76, %72
  %84 = call float @Vec3_Length(ptr noundef nonnull %2) #12, !dbg !1221
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 80, !dbg !1222
  store float %84, ptr addrspace(271) %85, align 16, !dbg !1223
  %86 = load float, ptr %62, align 4, !dbg !1224
  %87 = fadd float %84, %86, !dbg !1225
  store float %87, ptr %62, align 4, !dbg !1226
  %88 = load float, ptr addrspace(271) %85, align 16, !dbg !1227
  %89 = fcmp ogt float %88, 0.000000e+00, !dbg !1229
  br i1 %89, label %90, label %100, !dbg !1230

90:                                               ; preds = %83
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #12, !dbg !1231
  %91 = load float, ptr %65, align 4, !dbg !1233
  %92 = fneg float %91, !dbg !1234
  %93 = call float @Mathf_Asin(float noundef %92) #12, !dbg !1235
  %94 = call float @EftMath_WrapAngle(float noundef %93) #12, !dbg !1236
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 84, !dbg !1237
  store float %94, ptr addrspace(271) %95, align 4, !dbg !1238
  %96 = load float, ptr %2, align 16, !dbg !1239
  %97 = load float, ptr %66, align 8, !dbg !1240
  %98 = call float @Port_atan2f(float noundef %96, float noundef %97) #12, !dbg !1241
  %99 = call float @EftMath_WrapAngle(float noundef %98) #12, !dbg !1242
  br label %110, !dbg !1243

100:                                              ; preds = %83
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 100, !dbg !1244
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !1244
  %103 = icmp eq ptr addrspace(271) %102, null, !dbg !1246
  br i1 %103, label %113, label %104, !dbg !1247

104:                                              ; preds = %100
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 84, !dbg !1248
  %106 = load float, ptr addrspace(271) %105, align 4, !dbg !1250
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 84, !dbg !1251
  store float %106, ptr addrspace(271) %107, align 4, !dbg !1252
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 88, !dbg !1253
  %109 = load float, ptr addrspace(271) %108, align 8, !dbg !1254
  br label %110, !dbg !1255

110:                                              ; preds = %90, %104
  %111 = phi float [ %109, %104 ], [ %99, %90 ]
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 88, !dbg !1256
  store float %111, ptr addrspace(271) %112, align 8, !dbg !1256
  br label %113, !dbg !1257

113:                                              ; preds = %110, %100
  %114 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1257
  call void @Mtx_StoreIdentity(ptr noundef %114) #12, !dbg !1258
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 84, !dbg !1259
  %116 = load float, ptr addrspace(271) %115, align 4, !dbg !1259
  call void @Mtx_RotateX(ptr noundef %114, ptr noundef %114, float noundef %116) #12, !dbg !1260
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 88, !dbg !1261
  %118 = load float, ptr addrspace(271) %117, align 8, !dbg !1261
  call void @Mtx_RotateY(ptr noundef %114, ptr noundef %114, float noundef %118) #12, !dbg !1262
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 48, !dbg !1263
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !1264
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 64, !dbg !1265
  %122 = addrspacecast ptr addrspace(271) %121 to ptr, !dbg !1266
  call void @Vec4_Copy(ptr noundef %120, ptr noundef %122) #12, !dbg !1267
  %123 = load ptr addrspace(271), ptr addrspace(271) %69, align 16, !dbg !1268
    #dbg_value(ptr addrspace(271) %123, !1126, !DIExpression(), !1129)
  %124 = icmp eq ptr addrspace(271) %123, null, !dbg !1269
  br i1 %124, label %125, label %67, !dbg !1270, !llvm.loop !1271

125:                                              ; preds = %113, %58, %60
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !1274
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !1274
  ret void, !dbg !1275
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_UpdateStreaks(ptr noundef captures(none) %0) local_unnamed_addr #3 !dbg !1276 {
  %2 = alloca %struct.EftAbVec, align 16, !DIAssignID !1294
    #dbg_assign(i1 poison, !1283, !DIExpression(), !1294, ptr %2, !DIExpression(), !1295)
    #dbg_value(ptr %0, !1278, !DIExpression(), !1295)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1296
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1297
    #dbg_value(ptr addrspace(271) %4, !1279, !DIExpression(), !1295)
    #dbg_value(i32 0, !1280, !DIExpression(), !1295)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !1298
    #dbg_value(ptr addrspace(271) %5, !1281, !DIExpression(), !1295)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1299
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1300
    #dbg_value(ptr addrspace(271) %7, !1282, !DIExpression(), !1295)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !1301
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, i8 0, i64 16, i1 false), !dbg !1302, !DIAssignID !1303
    #dbg_assign(i8 0, !1283, !DIExpression(), !1303, ptr %2, !DIExpression(), !1295)
    #dbg_value(float 0.000000e+00, !1285, !DIExpression(), !1295)
    #dbg_value(float 1.000000e+00, !1287, !DIExpression(), !1295)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 448, !dbg !1304
  %9 = load ptr addrspace(271), ptr %8, align 16, !dbg !1305
    #dbg_value(ptr addrspace(271) %9, !1284, !DIExpression(), !1295)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !1306
  br i1 %10, label %284, label %11, !dbg !1307

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 120
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 164
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 156
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 436
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 172
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 452
  br label %21, !dbg !1307

21:                                               ; preds = %11, %280
  %22 = phi ptr addrspace(271) [ %9, %11 ], [ %282, %280 ]
    #dbg_value(ptr addrspace(271) %22, !1284, !DIExpression(), !1295)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 104, !dbg !1308
  %24 = load float, ptr addrspace(271) %23, align 8, !dbg !1308
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 108, !dbg !1309
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !1309
  %27 = fdiv float %24, %26, !dbg !1310
    #dbg_value(float %27, !1288, !DIExpression(), !1311)
  %28 = fadd float %24, 1.000000e+00, !dbg !1312
  store float %28, ptr addrspace(271) %23, align 8, !dbg !1313
  %29 = load float, ptr addrspace(271) %12, align 4, !dbg !1314
  %30 = fcmp olt float %27, %29, !dbg !1316
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 80, !dbg !1317
  %32 = load float, ptr addrspace(271) %31, align 16, !dbg !1317
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 64, !dbg !1317
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 88, !dbg !1318
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 84, !dbg !1318
  %36 = select i1 %30, ptr addrspace(271) %35, ptr addrspace(271) %34, !dbg !1318
  %37 = select i1 %30, i32 68, i32 72, !dbg !1318
  %38 = load float, ptr addrspace(271) %36, align 4, !dbg !1317
  %39 = fadd float %38, %32, !dbg !1317
  store float %39, ptr addrspace(271) %31, align 16, !dbg !1317
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 %37, !dbg !1317
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !1317
  %42 = load float, ptr addrspace(271) %33, align 16, !dbg !1317
  %43 = fadd float %41, %42, !dbg !1317
  store float %43, ptr addrspace(271) %33, align 16, !dbg !1317
  %44 = load float, ptr addrspace(271) %13, align 8, !dbg !1319
  %45 = fcmp olt float %27, %44, !dbg !1321
  %46 = select i1 %45, i32 96, i32 100
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 %46, !dbg !1322
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !1322
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 92, !dbg !1322
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !1322
  %51 = fadd float %48, %50, !dbg !1322
  store float %51, ptr addrspace(271) %49, align 4, !dbg !1322
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 48, !dbg !1323
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1324
  call void @Vec3_Scale(ptr noundef nonnull %2, ptr noundef %53, float noundef %43) #12, !dbg !1325
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 32, !dbg !1326
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1327
  call void @Vec3_Add(ptr noundef %55, ptr noundef %55, ptr noundef nonnull %2) #12, !dbg !1328
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 148, !dbg !1329
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !1329
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 80, !dbg !1330
  %59 = load float, ptr addrspace(271) %58, align 16, !dbg !1330
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 40, !dbg !1331
  %61 = load float, ptr addrspace(271) %60, align 8, !dbg !1331
  %62 = fcmp ugt float %59, %61, !dbg !1332
  br i1 %62, label %111, label %63, !dbg !1333

63:                                               ; preds = %21
  %64 = fsub float %61, %59, !dbg !1334
    #dbg_value(float %64, !1291, !DIExpression(), !1335)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 96, !dbg !1336
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 16, !dbg !1336
  %67 = icmp eq ptr addrspace(271) %66, null, !dbg !1338
  br i1 %67, label %111, label %68, !dbg !1339

68:                                               ; preds = %63
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 80, !dbg !1340
  %70 = load float, ptr addrspace(271) %69, align 16, !dbg !1340
  %71 = fcmp ugt float %70, %64, !dbg !1343
  br i1 %71, label %100, label %72, !dbg !1344

72:                                               ; preds = %68
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 112
  %74 = load float, ptr addrspace(271) %73, align 16
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 136
  br label %76, !dbg !1345

76:                                               ; preds = %72, %96
  %77 = phi ptr addrspace(271) [ %98, %96 ], [ %66, %72 ], !dbg !1350
  %78 = phi float [ %82, %96 ], [ %74, %72 ], !dbg !1351
  %79 = phi float [ %97, %96 ], [ %64, %72 ], !dbg !1335
    #dbg_value(float %79, !1291, !DIExpression(), !1335)
  store ptr addrspace(271) %77, ptr addrspace(271) %56, align 4, !dbg !1352
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 80, !dbg !1353
  %81 = load float, ptr addrspace(271) %80, align 16, !dbg !1353
  %82 = fadd float %81, %78, !dbg !1354
  store float %82, ptr addrspace(271) %73, align 16, !dbg !1355
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 96, !dbg !1356
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 16, !dbg !1356
  %85 = icmp eq ptr addrspace(271) %84, null, !dbg !1357
  br i1 %85, label %93, label %86, !dbg !1345

86:                                               ; preds = %76
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 96, !dbg !1358
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 16, !dbg !1358
  %89 = icmp eq ptr addrspace(271) %88, null, !dbg !1359
  br i1 %89, label %90, label %93, !dbg !1360

90:                                               ; preds = %86
  %91 = load i32, ptr addrspace(271) %75, align 8, !dbg !1361
  %92 = or i32 %91, 2, !dbg !1363
  store i32 %92, ptr addrspace(271) %75, align 8, !dbg !1364
  br label %93, !dbg !1365

93:                                               ; preds = %90, %86, %76
  %94 = load float, ptr addrspace(271) %80, align 16, !dbg !1366
  %95 = fcmp ugt float %94, %79, !dbg !1368
  br i1 %95, label %105, label %96, !dbg !1369

96:                                               ; preds = %93
  %97 = fsub float %79, %94, !dbg !1370
    #dbg_value(float %97, !1291, !DIExpression(), !1335)
  %98 = load ptr addrspace(271), ptr addrspace(271) %83, align 16, !dbg !1372
  %99 = icmp eq ptr addrspace(271) %98, null, !dbg !1374
  br i1 %99, label %105, label %76, !dbg !1375

100:                                              ; preds = %68
  store ptr addrspace(271) %66, ptr addrspace(271) %56, align 4, !dbg !1376
  %101 = load float, ptr addrspace(271) %69, align 16, !dbg !1378
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 112, !dbg !1379
  %103 = load float, ptr addrspace(271) %102, align 16, !dbg !1380
  %104 = fadd float %101, %103, !dbg !1381
  br label %105

105:                                              ; preds = %93, %96, %100
  %106 = phi float [ %104, %100 ], [ %82, %96 ], [ %82, %93 ], !dbg !1382
  %107 = phi float [ %64, %100 ], [ %79, %93 ], [ %97, %96 ], !dbg !1335
    #dbg_value(float %107, !1291, !DIExpression(), !1335)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 112, !dbg !1383
  %109 = fadd float %107, %106, !dbg !1384
  store float %109, ptr addrspace(271) %108, align 16, !dbg !1385
  call void @Vec4_Set(ptr noundef %55, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %107, float noundef 1.000000e+00) #12, !dbg !1386
  %110 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !1387
  br label %111, !dbg !1388

111:                                              ; preds = %63, %105, %21
  %112 = phi ptr addrspace(271) [ %57, %63 ], [ %110, %105 ], [ %57, %21 ], !dbg !1387
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !1389
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !1390
  %115 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !1391
  call void @Mtx_MulVec4(ptr noundef %114, ptr noundef %115, ptr noundef %55) #12, !dbg !1392
  %116 = load float, ptr %14, align 4, !dbg !1393
  %117 = load float, ptr addrspace(271) %15, align 4, !dbg !1395
  %118 = fmul float %116, %117, !dbg !1396
  %119 = fcmp ogt float %118, 0.000000e+00, !dbg !1397
  br i1 %119, label %120, label %134, !dbg !1398

120:                                              ; preds = %111
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 112, !dbg !1399
  %122 = load float, ptr addrspace(271) %121, align 16, !dbg !1399
  %123 = load float, ptr %16, align 4, !dbg !1401
  %124 = fmul float %117, %123, !dbg !1402
  %125 = fmul float %116, %124, !dbg !1403
  %126 = fdiv float %122, %125, !dbg !1404
  %127 = fcmp olt float %126, 0.000000e+00, !dbg !1405
  br i1 %127, label %131, label %128, !dbg !1406

128:                                              ; preds = %120
  %129 = fcmp ogt float %126, 1.000000e+00, !dbg !1407
  br i1 %129, label %131, label %130, !dbg !1408

130:                                              ; preds = %128
  br label %131, !dbg !1409

131:                                              ; preds = %130, %128, %120
  %132 = phi float [ 0.000000e+00, %120 ], [ %126, %130 ], [ 1.000000e+00, %128 ], !dbg !1410
  %133 = fsub float 1.000000e+00, %132, !dbg !1411
    #dbg_value(float %133, !1287, !DIExpression(), !1295)
  br label %134, !dbg !1412

134:                                              ; preds = %111, %131
  %135 = phi float [ %133, %131 ], [ 0.000000e+00, %111 ], !dbg !1413
    #dbg_value(float %135, !1287, !DIExpression(), !1295)
  %136 = load i32, ptr %17, align 4, !dbg !1414
  %137 = and i32 %136, 256, !dbg !1416
  %138 = icmp eq i32 %137, 0, !dbg !1417
  br i1 %138, label %146, label %139, !dbg !1418

139:                                              ; preds = %134
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 132, !dbg !1419
  %141 = load float, ptr addrspace(271) %140, align 4, !dbg !1421
  %142 = fadd float %141, 1.000000e+00, !dbg !1422
  store float %142, ptr addrspace(271) %140, align 4, !dbg !1423
  %143 = load float, ptr %18, align 4, !dbg !1424
  %144 = fcmp ugt float %143, %142, !dbg !1426
  br i1 %144, label %146, label %145, !dbg !1427

145:                                              ; preds = %139
  store float 0.000000e+00, ptr addrspace(271) %140, align 4, !dbg !1428
  br label %146, !dbg !1430

146:                                              ; preds = %139, %145, %134
  %147 = load i32, ptr %17, align 4, !dbg !1431
  %148 = and i32 %147, 66, !dbg !1433
  %149 = icmp eq i32 %148, 64, !dbg !1433
  br i1 %149, label %154, label %150, !dbg !1433

150:                                              ; preds = %146
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 136, !dbg !1434
  %152 = load i32, ptr addrspace(271) %151, align 8, !dbg !1436
  %153 = or i32 %152, 2, !dbg !1437
  store i32 %153, ptr addrspace(271) %151, align 8, !dbg !1438
  br label %154, !dbg !1439

154:                                              ; preds = %146, %150
  %155 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !1440
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 96, !dbg !1442
  %157 = load ptr addrspace(271), ptr addrspace(271) %156, align 16, !dbg !1442
  %158 = icmp eq ptr addrspace(271) %157, null, !dbg !1443
  br i1 %158, label %166, label %159, !dbg !1444

159:                                              ; preds = %154
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 96, !dbg !1445
  %161 = load ptr addrspace(271), ptr addrspace(271) %160, align 16, !dbg !1445
  %162 = icmp eq ptr addrspace(271) %161, null, !dbg !1446
  br i1 %162, label %166, label %163, !dbg !1447

163:                                              ; preds = %159
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 136
  %165 = load i32, ptr addrspace(271) %164, align 8, !dbg !1448
  br label %170, !dbg !1447

166:                                              ; preds = %159, %154
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 136, !dbg !1450
  %168 = load i32, ptr addrspace(271) %167, align 8, !dbg !1452
  %169 = or i32 %168, 2, !dbg !1453
  store i32 %169, ptr addrspace(271) %167, align 8, !dbg !1454
  br label %170, !dbg !1455

170:                                              ; preds = %163, %166
  %171 = phi i32 [ %165, %163 ], [ %169, %166 ], !dbg !1448
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 136, !dbg !1448
  %173 = and i32 %171, 2, !dbg !1456
  %174 = icmp eq i32 %173, 0, !dbg !1457
  br i1 %174, label %187, label %175, !dbg !1458

175:                                              ; preds = %170
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 128, !dbg !1459
  %177 = load float, ptr addrspace(271) %176, align 16, !dbg !1459
  %178 = fcmp ogt float %177, 0.000000e+00, !dbg !1462
  br i1 %178, label %179, label %187, !dbg !1463

179:                                              ; preds = %175
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 120, !dbg !1464
  %181 = load float, ptr addrspace(271) %180, align 8, !dbg !1464
  %182 = fdiv float %181, %177, !dbg !1466
  %183 = fcmp olt float %182, 0.000000e+00, !dbg !1467
  br i1 %183, label %187, label %184, !dbg !1468

184:                                              ; preds = %179
  %185 = fcmp ogt float %182, 1.000000e+00, !dbg !1469
  br i1 %185, label %187, label %186, !dbg !1470

186:                                              ; preds = %184
  br label %187, !dbg !1471

187:                                              ; preds = %170, %175, %179, %184, %186
  %188 = phi float [ 0.000000e+00, %175 ], [ 1.000000e+00, %184 ], [ 0.000000e+00, %179 ], [ %182, %186 ], [ 1.000000e+00, %170 ], !dbg !1472
    #dbg_value(float %188, !1286, !DIExpression(), !1295)
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 124, !dbg !1473
  %190 = load float, ptr addrspace(271) %189, align 4, !dbg !1473
  %191 = fcmp ogt float %190, 0.000000e+00, !dbg !1475
  br i1 %191, label %192, label %200, !dbg !1476

192:                                              ; preds = %187
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 116, !dbg !1477
  %194 = load float, ptr addrspace(271) %193, align 4, !dbg !1477
  %195 = fdiv float %194, %190, !dbg !1479
  %196 = fcmp olt float %195, 0.000000e+00, !dbg !1480
  br i1 %196, label %200, label %197, !dbg !1481

197:                                              ; preds = %192
  %198 = fcmp ogt float %195, 1.000000e+00, !dbg !1482
  br i1 %198, label %200, label %199, !dbg !1483

199:                                              ; preds = %197
  br label %200, !dbg !1484

200:                                              ; preds = %187, %192, %197, %199
  %201 = phi float [ 1.000000e+00, %197 ], [ 0.000000e+00, %192 ], [ %195, %199 ], [ 1.000000e+00, %187 ], !dbg !1485
    #dbg_value(float %201, !1285, !DIExpression(), !1295)
  br i1 %174, label %208, label %202, !dbg !1486

202:                                              ; preds = %200
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 120, !dbg !1488
  %204 = load float, ptr addrspace(271) %203, align 8, !dbg !1488
  %205 = fcmp ogt float %204, 0.000000e+00, !dbg !1491
  br i1 %205, label %206, label %214, !dbg !1492

206:                                              ; preds = %202
  %207 = fadd float %204, -1.000000e+00, !dbg !1493
  store float %207, ptr addrspace(271) %203, align 8, !dbg !1495
  br label %214, !dbg !1496

208:                                              ; preds = %200
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 116, !dbg !1497
  %210 = load float, ptr addrspace(271) %209, align 4, !dbg !1497
  %211 = fcmp olt float %210, %190, !dbg !1499
  br i1 %211, label %212, label %214, !dbg !1500

212:                                              ; preds = %208
  %213 = fadd float %210, 1.000000e+00, !dbg !1501
  store float %213, ptr addrspace(271) %209, align 4, !dbg !1503
  br label %214, !dbg !1504

214:                                              ; preds = %208, %212, %202, %206
  %215 = load i8, ptr addrspace(271) %19, align 16, !dbg !1505
  %216 = zext i8 %215 to i32, !dbg !1506
  %217 = getelementptr inbounds nuw %struct.EftAbVec, ptr addrspace(271) %7, i32 %216, !dbg !1507
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 12, !dbg !1507
  %219 = load float, ptr addrspace(271) %218, align 4, !dbg !1507
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 92, !dbg !1508
  %221 = load float, ptr addrspace(271) %220, align 4, !dbg !1508
  %222 = fmul float %219, %221, !dbg !1509
  %223 = fsub float 1.000000e+00, %27, !dbg !1510
  %224 = fmul float %223, %222, !dbg !1511
  %225 = fmul float %201, %224, !dbg !1512
  %226 = fmul float %188, %225, !dbg !1513
  %227 = fmul float %135, %226, !dbg !1514
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !1515
  store float %227, ptr addrspace(271) %228, align 4, !dbg !1516
  %229 = fcmp ugt float %227, 0.000000e+00, !dbg !1517
  br i1 %229, label %230, label %234, !dbg !1519

230:                                              ; preds = %214
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 80, !dbg !1520
  %232 = load float, ptr addrspace(271) %231, align 16, !dbg !1520
  %233 = fcmp ugt float %232, 0.000000e+00, !dbg !1521
  br i1 %233, label %239, label %234, !dbg !1522

234:                                              ; preds = %230, %214
  %235 = and i32 %171, -17, !dbg !1523
  store i32 %235, ptr addrspace(271) %172, align 8, !dbg !1525
  %236 = fcmp ogt float %201, 0.000000e+00, !dbg !1526
  br i1 %236, label %237, label %243, !dbg !1528

237:                                              ; preds = %234
  %238 = or i32 %235, 2, !dbg !1529
  br label %241, !dbg !1531

239:                                              ; preds = %230
  %240 = or i32 %171, 16, !dbg !1532
  br label %241

241:                                              ; preds = %239, %237
  %242 = phi i32 [ %238, %237 ], [ %240, %239 ]
  store i32 %242, ptr addrspace(271) %172, align 8, !dbg !1534
  br label %243, !dbg !1535

243:                                              ; preds = %241, %234
  %244 = phi i32 [ %235, %234 ], [ %242, %241 ], !dbg !1537
  %245 = and i32 %244, 18, !dbg !1535
  %246 = icmp eq i32 %245, 2, !dbg !1535
  br i1 %246, label %247, label %249, !dbg !1535

247:                                              ; preds = %243
  %248 = or i32 %244, 8, !dbg !1538
  store i32 %248, ptr addrspace(271) %172, align 8, !dbg !1540
  br label %249, !dbg !1541

249:                                              ; preds = %247, %243
  %250 = phi i32 [ %248, %247 ], [ %244, %243 ]
  %251 = load float, ptr addrspace(271) %23, align 8, !dbg !1542
  %252 = load float, ptr addrspace(271) %25, align 4, !dbg !1544
  %253 = fcmp ult float %251, %252, !dbg !1545
  %254 = and i32 %250, 8
  %255 = icmp eq i32 %254, 0
  %256 = and i1 %253, %255, !dbg !1546
  br i1 %256, label %280, label %257, !dbg !1546

257:                                              ; preds = %249
  %258 = load ptr addrspace(271), ptr %8, align 16, !dbg !1547
  %259 = icmp eq ptr addrspace(271) %258, null, !dbg !1550
  br i1 %259, label %279, label %260, !dbg !1551

260:                                              ; preds = %257
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 144, !dbg !1552
  %262 = load ptr addrspace(271), ptr addrspace(271) %261, align 16, !dbg !1552
  %263 = icmp eq ptr addrspace(271) %262, null, !dbg !1555
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 140, !dbg !1556
  %265 = load ptr addrspace(271), ptr addrspace(271) %264, align 4, !dbg !1556
  %266 = icmp eq ptr addrspace(271) %265, null, !dbg !1557
  br i1 %263, label %267, label %271, !dbg !1558

267:                                              ; preds = %260
  br i1 %266, label %268, label %269, !dbg !1559

268:                                              ; preds = %267
  store ptr addrspace(271) null, ptr %8, align 16, !dbg !1562
  store ptr addrspace(271) null, ptr %20, align 4, !dbg !1564
  br label %279, !dbg !1565

269:                                              ; preds = %267
  store ptr addrspace(271) %265, ptr %8, align 16, !dbg !1566
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %265, i32 144, !dbg !1568
  store ptr addrspace(271) null, ptr addrspace(271) %270, align 16, !dbg !1569
  br label %279

271:                                              ; preds = %260
  br i1 %266, label %272, label %274, !dbg !1570

272:                                              ; preds = %271
  store ptr addrspace(271) %262, ptr %20, align 4, !dbg !1572
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 140, !dbg !1574
  store ptr addrspace(271) null, ptr addrspace(271) %273, align 4, !dbg !1575
  br label %279, !dbg !1576

274:                                              ; preds = %271
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %265, i32 144, !dbg !1577
  store ptr addrspace(271) %262, ptr addrspace(271) %275, align 16, !dbg !1579
  %276 = load ptr addrspace(271), ptr addrspace(271) %264, align 4, !dbg !1580
  %277 = load ptr addrspace(271), ptr addrspace(271) %261, align 16, !dbg !1581
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 140, !dbg !1582
  store ptr addrspace(271) %276, ptr addrspace(271) %278, align 4, !dbg !1583
  br label %279

279:                                              ; preds = %269, %268, %274, %272, %257
  store i32 0, ptr addrspace(271) %172, align 8, !dbg !1584
  br label %280, !dbg !1585

280:                                              ; preds = %249, %279
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 140, !dbg !1586
  %282 = load ptr addrspace(271), ptr addrspace(271) %281, align 4, !dbg !1587
    #dbg_value(ptr addrspace(271) %282, !1284, !DIExpression(), !1295)
  %283 = icmp eq ptr addrspace(271) %282, null, !dbg !1588
  br i1 %283, label %284, label %21, !dbg !1589, !llvm.loop !1590

284:                                              ; preds = %280, %1
  %285 = getelementptr inbounds nuw i8, ptr %0, i64 452, !dbg !1593
  %286 = load ptr addrspace(271), ptr %285, align 4, !dbg !1594
    #dbg_value(ptr addrspace(271) %286, !1284, !DIExpression(), !1295)
    #dbg_value(i32 0, !1280, !DIExpression(), !1295)
  %287 = icmp eq ptr addrspace(271) %286, null, !dbg !1595
  br i1 %287, label %323, label %288, !dbg !1597

288:                                              ; preds = %284, %318
  %289 = phi i32 [ %319, %318 ], [ 0, %284 ]
  %290 = phi ptr addrspace(271) [ %321, %318 ], [ %286, %284 ]
    #dbg_value(i32 %289, !1280, !DIExpression(), !1295)
    #dbg_value(ptr addrspace(271) %290, !1284, !DIExpression(), !1295)
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 136, !dbg !1598
  %292 = load i32, ptr addrspace(271) %291, align 8, !dbg !1598
  %293 = and i32 %292, 2, !dbg !1601
  %294 = icmp eq i32 %293, 0, !dbg !1602
  br i1 %294, label %295, label %318, !dbg !1603

295:                                              ; preds = %288
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 144, !dbg !1604
  %297 = load ptr addrspace(271), ptr addrspace(271) %296, align 16, !dbg !1604
  %298 = icmp eq ptr addrspace(271) %297, null, !dbg !1607
  br i1 %298, label %313, label %299, !dbg !1608

299:                                              ; preds = %295
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 16, !dbg !1609
  %301 = addrspacecast ptr addrspace(271) %300 to ptr, !dbg !1611
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 16, !dbg !1612
  %303 = addrspacecast ptr addrspace(271) %302 to ptr, !dbg !1613
  call void @Vec3_Sub(ptr noundef nonnull %2, ptr noundef %301, ptr noundef %303) #12, !dbg !1614
  %304 = call float @Vec3_Length(ptr noundef nonnull %2) #12, !dbg !1615
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 80, !dbg !1617
  %306 = load float, ptr addrspace(271) %305, align 16, !dbg !1617
  %307 = fmul float %306, 1.500000e+00, !dbg !1618
  %308 = fcmp ule float %304, %307, !dbg !1619
    #dbg_value(i32 %289, !1280, !DIExpression(), !1295)
  %309 = icmp eq i32 %289, 0
  %310 = select i1 %308, i1 %309, i1 false, !dbg !1620
  br i1 %310, label %318, label %311, !dbg !1620

311:                                              ; preds = %299
  %312 = load i32, ptr addrspace(271) %291, align 8, !dbg !1621
  br label %315, !dbg !1620

313:                                              ; preds = %295
    #dbg_value(i32 %289, !1280, !DIExpression(), !1295)
  %314 = icmp eq i32 %289, 0, !dbg !1624
  br i1 %314, label %318, label %315, !dbg !1625

315:                                              ; preds = %311, %313
  %316 = phi i32 [ %312, %311 ], [ %292, %313 ], !dbg !1621
  %317 = or i32 %316, 2, !dbg !1626
  store i32 %317, ptr addrspace(271) %291, align 8, !dbg !1627
  br label %318, !dbg !1628

318:                                              ; preds = %299, %288, %315, %313
  %319 = phi i32 [ %289, %288 ], [ 1, %315 ], [ 0, %313 ], [ 0, %299 ], !dbg !1295
    #dbg_value(i32 %319, !1280, !DIExpression(), !1295)
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 144, !dbg !1629
  %321 = load ptr addrspace(271), ptr addrspace(271) %320, align 16, !dbg !1630
    #dbg_value(ptr addrspace(271) %321, !1284, !DIExpression(), !1295)
  %322 = icmp eq ptr addrspace(271) %321, null, !dbg !1631
  br i1 %322, label %323, label %288, !dbg !1632, !llvm.loop !1633

323:                                              ; preds = %318, %284
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !1636
  ret void, !dbg !1637
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_PollBurst(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !713 {
    #dbg_value(ptr %0, !712, !DIExpression(), !1638)
    #dbg_value(i32 0, !715, !DIExpression(), !1638)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 456
    #dbg_value(i32 0, !715, !DIExpression(), !1638)
    #dbg_value(i64 0, !715, !DIExpression(), !1638)
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1639
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1639
  %5 = tail call i32 @EftPtcl_IsAlive(ptr noundef %4) #12, !dbg !1640
    #dbg_value(i64 1, !715, !DIExpression(), !1638)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 460, !dbg !1639
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !1639
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1639
  %9 = tail call i32 @EftPtcl_IsAlive(ptr noundef %8) #12, !dbg !1640
    #dbg_value(i64 2, !715, !DIExpression(), !1638)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !1639
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !1639
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1639
  %13 = tail call i32 @EftPtcl_IsAlive(ptr noundef %12) #12, !dbg !1640
    #dbg_value(i64 3, !715, !DIExpression(), !1638)
  ret void, !dbg !1641
}

; Function Attrs: noimplicitfloat
declare !dbg !1642 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_UpdateTex(ptr noundef %0) local_unnamed_addr #3 !dbg !753 {
    #dbg_value(ptr %0, !752, !DIExpression(), !1643)
  %2 = load ptr addrspace(271), ptr %0, align 16, !dbg !1644
    #dbg_value(ptr addrspace(271) %2, !755, !DIExpression(), !1643)
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1645
  br i1 %3, label %28, label %4, !dbg !1646

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 260, !dbg !1647
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1647
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 434, !dbg !1648
  %8 = load i8, ptr %7, align 2, !dbg !1648
  %9 = zext nneg i8 %8 to i32, !dbg !1649
  %10 = shl nuw i32 1, %9, !dbg !1650
  %11 = and i32 %10, %6, !dbg !1651
  %12 = icmp eq i32 %11, 0, !dbg !1652
  br i1 %12, label %13, label %28, !dbg !1653

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1654
  %15 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %14, i32 noundef 1, i32 noundef 0) #12, !dbg !1655
    #dbg_value(i64 %15, !756, !DIExpression(), !1656)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1657
  %17 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %16) #12, !dbg !1658
  %18 = shl i64 %17, 37, !dbg !1659
  %19 = or i64 %18, %15, !dbg !1660
    #dbg_value(i64 %19, !756, !DIExpression(), !1656)
  %20 = load i8, ptr %7, align 2, !dbg !1661
  %21 = zext i8 %20 to i32, !dbg !1662
  %22 = getelementptr inbounds nuw %struct.EftAbTexEntry, ptr addrspace(271) %2, i32 %21, !dbg !1662
  store i64 %19, ptr addrspace(271) %22, align 8, !dbg !1663
  %23 = load i8, ptr %7, align 2, !dbg !1664
  %24 = zext nneg i8 %23 to i32, !dbg !1665
  %25 = shl nuw i32 1, %24, !dbg !1666
  %26 = load i32, ptr addrspace(271) %5, align 4, !dbg !1667
  %27 = or i32 %25, %26, !dbg !1668
  store i32 %27, ptr addrspace(271) %5, align 4, !dbg !1669
  br label %28, !dbg !1670

28:                                               ; preds = %4, %13, %1
  ret void, !dbg !1671
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftOrbTail_PostUpdate() local_unnamed_addr #2 !dbg !1672 {
  ret void, !dbg !1673
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !1674 {
    #dbg_value(ptr %0, !1676, !DIExpression(), !1678)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1679
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1680
    #dbg_value(ptr addrspace(271) %3, !1677, !DIExpression(), !1678)
  tail call void @Vu0Cur_Push() #12, !dbg !1681
  %4 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1682
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 320, !dbg !1683
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1684
  tail call void @Vu0Cur_LoadMtx(ptr noundef %6) #12, !dbg !1685
  %7 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1686
  tail call void @EftOrbTail_DrawStreaks(ptr noundef %7) #13, !dbg !1687
  tail call void @Vu0Cur_Pop() #12, !dbg !1688
  ret void, !dbg !1689
}

; Function Attrs: noimplicitfloat
declare !dbg !1690 dso_local void @Vu0Cur_Push() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1691 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_DrawStreaks(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !1695 {
    #dbg_value(ptr %0, !1697, !DIExpression(), !1709)
  %2 = load ptr addrspace(271), ptr %0, align 16, !dbg !1710
    #dbg_value(ptr addrspace(271) %2, !1698, !DIExpression(), !1709)
    #dbg_value(ptr addrspace(271) poison, !1699, !DIExpression(), !1709)
    #dbg_value(float 0.000000e+00, !1700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1709)
    #dbg_value(float 0.000000e+00, !1700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1709)
    #dbg_value(float 0.000000e+00, !1700, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1709)
    #dbg_value(float 0.000000e+00, !1700, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1709)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 448, !dbg !1711
  %4 = load ptr addrspace(271), ptr %3, align 16, !dbg !1712
    #dbg_value(ptr addrspace(271) %4, !1701, !DIExpression(), !1709)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1713
  br i1 %5, label %68, label %6, !dbg !1714

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1715
  %8 = load ptr addrspace(271), ptr %7, align 16, !dbg !1716
    #dbg_value(ptr addrspace(271) %8, !1699, !DIExpression(), !1709)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 436
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 172
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 176
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 123
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 434
  br label %14, !dbg !1714

14:                                               ; preds = %6, %64
  %15 = phi ptr addrspace(271) [ %4, %6 ], [ %66, %64 ]
    #dbg_value(ptr addrspace(271) %15, !1701, !DIExpression(), !1709)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 136, !dbg !1717
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !1717
  %18 = and i32 %17, 16, !dbg !1718
  %19 = icmp eq i32 %18, 0, !dbg !1719
  br i1 %19, label %64, label %20, !dbg !1720

20:                                               ; preds = %14
  %21 = load i32, ptr %9, align 4, !dbg !1721
  %22 = and i32 %21, 256, !dbg !1722
  %23 = icmp eq i32 %22, 0, !dbg !1723
  br i1 %23, label %46, label %24, !dbg !1724

24:                                               ; preds = %20
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 132, !dbg !1725
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !1725
  %27 = fcmp olt float %26, 0.000000e+00, !dbg !1727
  br i1 %27, label %35, label %28, !dbg !1728

28:                                               ; preds = %24
  %29 = load float, ptr %10, align 4, !dbg !1729
  %30 = fcmp olt float %29, %26, !dbg !1731
  br i1 %30, label %31, label %33, !dbg !1732

31:                                               ; preds = %28
  %32 = fptosi float %29 to i32, !dbg !1733
    #dbg_value(i32 %32, !1702, !DIExpression(), !1735)
  br label %35, !dbg !1736

33:                                               ; preds = %28
  %34 = fptosi float %26 to i32, !dbg !1737
    #dbg_value(i32 %34, !1702, !DIExpression(), !1735)
  br label %35

35:                                               ; preds = %24, %31, %33
  %36 = phi i32 [ %34, %33 ], [ %32, %31 ], [ 0, %24 ], !dbg !1739
    #dbg_value(i32 %36, !1702, !DIExpression(), !1735)
  %37 = sext i32 %36 to i64, !dbg !1740
  %38 = getelementptr inbounds [4 x float], ptr %11, i64 %37, !dbg !1740
  %39 = load float, ptr %38, align 16, !dbg !1741
    #dbg_value(float %39, !1700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1709)
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 4, !dbg !1742
  %41 = load float, ptr %40, align 4, !dbg !1743
    #dbg_value(float %41, !1700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1709)
  %42 = getelementptr inbounds nuw i8, ptr %38, i64 8, !dbg !1744
  %43 = load float, ptr %42, align 8, !dbg !1745
    #dbg_value(float %43, !1700, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1709)
  %44 = getelementptr inbounds nuw i8, ptr %38, i64 12, !dbg !1746
  %45 = load float, ptr %44, align 4, !dbg !1747
    #dbg_value(float %45, !1700, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1709)
  br label %46, !dbg !1748

46:                                               ; preds = %20, %35
  %47 = phi float [ %39, %35 ], [ 0.000000e+00, %20 ], !dbg !1749
  %48 = phi float [ %41, %35 ], [ 0.000000e+00, %20 ], !dbg !1749
  %49 = phi float [ %43, %35 ], [ 1.000000e+00, %20 ], !dbg !1749
  %50 = phi float [ %45, %35 ], [ 1.000000e+00, %20 ], !dbg !1749
    #dbg_value(float %50, !1700, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1709)
    #dbg_value(float %49, !1700, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1709)
    #dbg_value(float %48, !1700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1709)
    #dbg_value(float %47, !1700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1709)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !1750
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !1751
  %53 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1752
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 80, !dbg !1753
  %55 = load float, ptr addrspace(271) %54, align 16, !dbg !1753
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 76, !dbg !1754
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !1754
  %58 = load i8, ptr addrspace(271) %12, align 1, !dbg !1755
  %59 = zext i8 %58 to i32, !dbg !1756
  %60 = load i8, ptr %13, align 2, !dbg !1757
  %61 = zext i8 %60 to i32, !dbg !1758
  %62 = getelementptr inbounds nuw %struct.EftAbTexEntry, ptr addrspace(271) %2, i32 %61, !dbg !1758
  %63 = load i64, ptr addrspace(271) %62, align 8, !dbg !1759
  tail call void @EftPrim_DrawQuadDepthScaled(ptr noundef %52, ptr noundef %53, float noundef %55, float noundef %55, float noundef %47, float noundef %48, float noundef %49, float noundef %50, float noundef %57, i32 noundef %59, i32 noundef 0, i64 noundef %63, float noundef 2.000000e+00) #12, !dbg !1760
  br label %64, !dbg !1761

64:                                               ; preds = %14, %46
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 140, !dbg !1762
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !1763
    #dbg_value(ptr addrspace(271) %66, !1701, !DIExpression(), !1709)
  %67 = icmp eq ptr addrspace(271) %66, null, !dbg !1764
  br i1 %67, label %68, label %14, !dbg !1765, !llvm.loop !1766

68:                                               ; preds = %64, %1
  ret void, !dbg !1769
}

; Function Attrs: noimplicitfloat
declare !dbg !1770 dso_local void @Vu0Cur_Pop() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_Reset(ptr noundef %0) local_unnamed_addr #3 !dbg !1771 {
    #dbg_value(ptr %0, !1773, !DIExpression(), !1774)
  tail call void @BtlTask_SetDead(ptr noundef %0) #12, !dbg !1775
  ret void, !dbg !1776
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !1777 {
    #dbg_value(ptr %0, !1779, !DIExpression(), !1783)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1784
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1785
    #dbg_value(ptr addrspace(271) %3, !1780, !DIExpression(), !1783)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 440, !dbg !1786
    #dbg_value(ptr addrspace(271) poison, !1781, !DIExpression(), !1783)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !1787
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1788
  br i1 %6, label %39, label %7, !dbg !1790

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 444
  br label %11, !dbg !1790

9:                                                ; preds = %34
  %10 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !1791
  br label %11, !dbg !1791

11:                                               ; preds = %9, %7
  %12 = phi ptr addrspace(271) [ %10, %9 ], [ %5, %7 ], !dbg !1791
  %13 = phi ptr addrspace(271) [ %37, %9 ], [ %5, %7 ]
  %14 = icmp eq ptr addrspace(271) %12, null, !dbg !1794
  br i1 %14, label %34, label %15, !dbg !1795

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 100, !dbg !1796
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !1796
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1799
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 96, !dbg !1800
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 16, !dbg !1800
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !1801
  br i1 %18, label %22, label %26, !dbg !1802

22:                                               ; preds = %15
  br i1 %21, label %23, label %24, !dbg !1803

23:                                               ; preds = %22
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 8, !dbg !1806
  store ptr addrspace(271) null, ptr addrspace(271) %8, align 4, !dbg !1808
  br label %34, !dbg !1809

24:                                               ; preds = %22
  store ptr addrspace(271) %20, ptr addrspace(271) %4, align 8, !dbg !1810
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 100, !dbg !1812
  store ptr addrspace(271) null, ptr addrspace(271) %25, align 4, !dbg !1813
  br label %34

26:                                               ; preds = %15
  br i1 %21, label %27, label %29, !dbg !1814

27:                                               ; preds = %26
  store ptr addrspace(271) %17, ptr addrspace(271) %8, align 4, !dbg !1816
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 96, !dbg !1818
  store ptr addrspace(271) null, ptr addrspace(271) %28, align 16, !dbg !1819
  br label %34, !dbg !1820

29:                                               ; preds = %26
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 100, !dbg !1821
  store ptr addrspace(271) %17, ptr addrspace(271) %30, align 4, !dbg !1823
  %31 = load ptr addrspace(271), ptr addrspace(271) %19, align 16, !dbg !1824
  %32 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !1825
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 96, !dbg !1826
  store ptr addrspace(271) %31, ptr addrspace(271) %33, align 16, !dbg !1827
  br label %34

34:                                               ; preds = %24, %23, %29, %27, %11
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 92, !dbg !1828
  store i32 0, ptr addrspace(271) %35, align 4, !dbg !1829
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 96, !dbg !1830
    #dbg_value(ptr addrspace(271) poison, !1781, !DIExpression(), !1783)
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 8, !dbg !1831
    #dbg_value(ptr addrspace(271) %37, !1781, !DIExpression(), !1783)
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !1832
  br i1 %38, label %39, label %9, !dbg !1833, !llvm.loop !1834

39:                                               ; preds = %34, %1
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 448, !dbg !1837
    #dbg_value(ptr addrspace(271) poison, !1782, !DIExpression(), !1783)
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !1838
  %42 = icmp eq ptr addrspace(271) %41, null, !dbg !1839
  br i1 %42, label %75, label %43, !dbg !1841

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 452
  br label %47, !dbg !1841

45:                                               ; preds = %70
  %46 = load ptr addrspace(271), ptr addrspace(271) %40, align 16, !dbg !1842
  br label %47, !dbg !1842

47:                                               ; preds = %45, %43
  %48 = phi ptr addrspace(271) [ %46, %45 ], [ %41, %43 ], !dbg !1842
  %49 = phi ptr addrspace(271) [ %73, %45 ], [ %41, %43 ]
  %50 = icmp eq ptr addrspace(271) %48, null, !dbg !1845
  br i1 %50, label %70, label %51, !dbg !1846

51:                                               ; preds = %47
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 144, !dbg !1847
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 16, !dbg !1847
  %54 = icmp eq ptr addrspace(271) %53, null, !dbg !1850
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 140, !dbg !1851
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !1851
  %57 = icmp eq ptr addrspace(271) %56, null, !dbg !1852
  br i1 %54, label %58, label %62, !dbg !1853

58:                                               ; preds = %51
  br i1 %57, label %59, label %60, !dbg !1854

59:                                               ; preds = %58
  store ptr addrspace(271) null, ptr addrspace(271) %40, align 16, !dbg !1857
  store ptr addrspace(271) null, ptr addrspace(271) %44, align 4, !dbg !1859
  br label %70, !dbg !1860

60:                                               ; preds = %58
  store ptr addrspace(271) %56, ptr addrspace(271) %40, align 16, !dbg !1861
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 144, !dbg !1863
  store ptr addrspace(271) null, ptr addrspace(271) %61, align 16, !dbg !1864
  br label %70

62:                                               ; preds = %51
  br i1 %57, label %63, label %65, !dbg !1865

63:                                               ; preds = %62
  store ptr addrspace(271) %53, ptr addrspace(271) %44, align 4, !dbg !1867
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 140, !dbg !1869
  store ptr addrspace(271) null, ptr addrspace(271) %64, align 4, !dbg !1870
  br label %70, !dbg !1871

65:                                               ; preds = %62
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 144, !dbg !1872
  store ptr addrspace(271) %53, ptr addrspace(271) %66, align 16, !dbg !1874
  %67 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !1875
  %68 = load ptr addrspace(271), ptr addrspace(271) %52, align 16, !dbg !1876
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 140, !dbg !1877
  store ptr addrspace(271) %67, ptr addrspace(271) %69, align 4, !dbg !1878
  br label %70

70:                                               ; preds = %60, %59, %65, %63, %47
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 136, !dbg !1879
  store i32 0, ptr addrspace(271) %71, align 8, !dbg !1880
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 140, !dbg !1881
    #dbg_value(ptr addrspace(271) poison, !1782, !DIExpression(), !1783)
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !1882
    #dbg_value(ptr addrspace(271) %73, !1782, !DIExpression(), !1783)
  %74 = icmp eq ptr addrspace(271) %73, null, !dbg !1883
  br i1 %74, label %75, label %45, !dbg !1884, !llvm.loop !1885

75:                                               ; preds = %70, %39
  %76 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1888
  tail call void @EftOrbTail_StopBurst(ptr noundef %76) #13, !dbg !1889
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 436, !dbg !1890
  store i32 0, ptr addrspace(271) %77, align 4, !dbg !1891
  ret void, !dbg !1892
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat
declare !dbg !1893 dso_local void @Vec3_ScaleAdd(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #4

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftOrbTail_AllocNode() local_unnamed_addr #9 !dbg !839 {
  %1 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !1896
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !1897
    #dbg_value(ptr addrspace(271) %2, !844, !DIExpression(), !1898)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 47440, !dbg !1899
  %4 = load i32, ptr addrspace(271) %3, align 16, !dbg !1900
    #dbg_value(i32 %4, !845, !DIExpression(), !1898)
  %5 = icmp ugt i32 %4, 127, !dbg !1901
  br i1 %5, label %6, label %7, !dbg !1902

6:                                                ; preds = %0
  store i32 0, ptr addrspace(271) %3, align 16, !dbg !1903
    #dbg_value(i32 0, !845, !DIExpression(), !1898)
  br label %7, !dbg !1904

7:                                                ; preds = %6, %0
  %8 = phi i32 [ 0, %6 ], [ %4, %0 ], !dbg !1898
    #dbg_value(i32 %8, !845, !DIExpression(), !1898)
    #dbg_value(i32 %8, !846, !DIExpression(), !1898)
    #dbg_value(i32 %8, !847, !DIExpression(), !1898)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1104
  br label %10, !dbg !1905

10:                                               ; preds = %21, %7
  %11 = phi i32 [ %8, %7 ], [ %15, %21 ], !dbg !1898
    #dbg_value(i32 %11, !846, !DIExpression(), !1898)
  %12 = getelementptr inbounds nuw %struct.EftOrbTailNode, ptr addrspace(271) %9, i32 %11, !dbg !1906
    #dbg_value(ptr addrspace(271) %12, !848, !DIExpression(), !1907)
  %13 = add i32 %11, 1, !dbg !1908
    #dbg_value(i32 %13, !846, !DIExpression(), !1898)
  %14 = icmp ugt i32 %13, 127, !dbg !1909
  %15 = select i1 %14, i32 0, i32 %13, !dbg !1910
    #dbg_value(i32 %15, !846, !DIExpression(), !1898)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 92, !dbg !1911
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1911
  %18 = icmp eq i32 %17, 0, !dbg !1912
  br i1 %18, label %19, label %21, !dbg !1913

19:                                               ; preds = %10
  store i32 %15, ptr addrspace(271) %3, align 16, !dbg !1914
  %20 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1915
  br label %23

21:                                               ; preds = %10
  %22 = icmp eq i32 %15, %8, !dbg !1916
  br i1 %22, label %23, label %10, !dbg !1917, !llvm.loop !1918

23:                                               ; preds = %21, %19
  %24 = phi ptr [ %20, %19 ], [ null, %21 ], !dbg !1898
  ret ptr %24, !dbg !1920
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_SetNodePos(ptr noundef %0, ptr noundef readnone captures(none) %1, ptr dead_on_return noundef %2) local_unnamed_addr #3 !dbg !886 {
    #dbg_value(ptr %0, !885, !DIExpression(), !1921)
    #dbg_value(ptr %1, !890, !DIExpression(), !1921)
    #dbg_value(ptr %2, !891, !DIExpression(DW_OP_deref), !1921)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1922
  tail call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %2) #12, !dbg !1923
  ret void, !dbg !1924
}

; Function Attrs: noimplicitfloat
declare !dbg !1925 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1926 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1929 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1930 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1933 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1934 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1937 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1938 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1941 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #4

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftOrbTail_AllocStreak() local_unnamed_addr #9 !dbg !621 {
  %1 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !1942
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !1943
    #dbg_value(ptr addrspace(271) %2, !626, !DIExpression(), !1944)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 47444, !dbg !1945
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1946
    #dbg_value(i32 %4, !627, !DIExpression(), !1944)
  %5 = icmp ugt i32 %4, 199, !dbg !1947
  br i1 %5, label %6, label %7, !dbg !1948

6:                                                ; preds = %0
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !1949
    #dbg_value(i32 0, !627, !DIExpression(), !1944)
  br label %7, !dbg !1950

7:                                                ; preds = %6, %0
  %8 = phi i32 [ 0, %6 ], [ %4, %0 ], !dbg !1944
    #dbg_value(i32 %8, !627, !DIExpression(), !1944)
    #dbg_value(i32 %8, !628, !DIExpression(), !1944)
    #dbg_value(i32 %8, !629, !DIExpression(), !1944)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 15440
  br label %10, !dbg !1951

10:                                               ; preds = %21, %7
  %11 = phi i32 [ %8, %7 ], [ %15, %21 ], !dbg !1944
    #dbg_value(i32 %11, !628, !DIExpression(), !1944)
  %12 = getelementptr inbounds nuw %struct.EftOrbTailStreak, ptr addrspace(271) %9, i32 %11, !dbg !1952
    #dbg_value(ptr addrspace(271) %12, !630, !DIExpression(), !1953)
  %13 = add i32 %11, 1, !dbg !1954
    #dbg_value(i32 %13, !628, !DIExpression(), !1944)
  %14 = icmp ugt i32 %13, 199, !dbg !1955
  %15 = select i1 %14, i32 0, i32 %13, !dbg !1956
    #dbg_value(i32 %15, !628, !DIExpression(), !1944)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 136, !dbg !1957
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !1957
  %18 = icmp eq i32 %17, 0, !dbg !1958
  br i1 %18, label %19, label %21, !dbg !1959

19:                                               ; preds = %10
  store i32 %15, ptr addrspace(271) %3, align 4, !dbg !1960
  %20 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1961
  br label %23

21:                                               ; preds = %10
  %22 = icmp eq i32 %15, %8, !dbg !1962
  br i1 %22, label %23, label %10, !dbg !1963, !llvm.loop !1964

23:                                               ; preds = %21, %19
  %24 = phi ptr [ %20, %19 ], [ null, %21 ], !dbg !1944
  ret ptr %24, !dbg !1966
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_InitStreak(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 !dbg !1967 {
    #dbg_value(ptr %0, !1971, !DIExpression(), !1976)
    #dbg_value(ptr %1, !1972, !DIExpression(), !1976)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1977
  %4 = load ptr addrspace(271), ptr %3, align 16, !dbg !1978
    #dbg_value(ptr addrspace(271) %4, !1973, !DIExpression(), !1976)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1979
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !1980
    #dbg_value(ptr addrspace(271) %6, !1974, !DIExpression(), !1976)
    #dbg_value(float 0.000000e+00, !1975, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1976)
    #dbg_value(float 0.000000e+00, !1975, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1976)
    #dbg_value(float 0.000000e+00, !1975, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1976)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !1981
  %8 = load i8, ptr %7, align 16, !dbg !1981
  %9 = zext i8 %8 to i32, !dbg !1982
  %10 = getelementptr inbounds nuw %struct.EftAbVec, ptr addrspace(271) %6, i32 %9, !dbg !1982
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1983
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %11) #12, !dbg !1984
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1985
  tail call void @Vec4_Set(ptr noundef nonnull %12, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !1986
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1987
  tail call void @Vec4_Set(ptr noundef nonnull %13, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !1988
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1989
  tail call void @Vec4_Set(ptr noundef nonnull %14, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #12, !dbg !1990
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !1991
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !1991
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !1992
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !1992
  %19 = fadd float %16, %18, !dbg !1993
  %20 = tail call float @Rand_FloatRange(float noundef %16, float noundef %19) #12, !dbg !1994
  %21 = fmul float %20, 3.000000e+01, !dbg !1995
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !1996
  %23 = load float, ptr %22, align 16, !dbg !1996
  %24 = fmul float %21, %23, !dbg !1997
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !1998
  store float %24, ptr %25, align 4, !dbg !1999
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !2000
  store float 0.000000e+00, ptr %26, align 8, !dbg !2001
  %27 = load float, ptr addrspace(271) %4, align 4, !dbg !2002
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !2003
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !2004
  %30 = fadd float %27, %29, !dbg !2005
  %31 = tail call float @Rand_FloatRange(float noundef %27, float noundef %30) #12, !dbg !2006
  %32 = load float, ptr %22, align 16, !dbg !2007
  %33 = fmul float %31, %32, !dbg !2008
    #dbg_value(float %33, !1975, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1976)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !2009
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !2009
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2010
  %37 = load float, ptr addrspace(271) %36, align 4, !dbg !2010
  %38 = fadd float %35, %37, !dbg !2011
  %39 = tail call float @Rand_FloatRange(float noundef %35, float noundef %38) #12, !dbg !2012
  %40 = load float, ptr %22, align 16, !dbg !2013
  %41 = fmul float %39, %40, !dbg !2014
    #dbg_value(float %41, !1975, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1976)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2015
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !2015
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !2016
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !2016
  %46 = fadd float %43, %45, !dbg !2017
  %47 = tail call float @Rand_FloatRange(float noundef %43, float noundef %46) #12, !dbg !2018
  %48 = load float, ptr %22, align 16, !dbg !2019
  %49 = fmul float %47, %48, !dbg !2020
    #dbg_value(float %49, !1975, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1976)
  %50 = fsub float %41, %33, !dbg !2021
  %51 = load float, ptr %25, align 4, !dbg !2022
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2023
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !2023
  %54 = fmul float %51, %53, !dbg !2024
  %55 = fdiv float %50, %54, !dbg !2025
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2026
  store float %55, ptr %56, align 4, !dbg !2027
  %57 = fsub float %49, %41, !dbg !2028
  %58 = load float, ptr addrspace(271) %52, align 4, !dbg !2029
  %59 = fsub float 1.000000e+00, %58, !dbg !2030
  %60 = fmul float %51, %59, !dbg !2031
  %61 = fdiv float %57, %60, !dbg !2032
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !2033
  store float %61, ptr %62, align 8, !dbg !2034
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2035
  store float %33, ptr %63, align 16, !dbg !2036
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !2037
  %65 = load float, ptr addrspace(271) %64, align 4, !dbg !2038
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !2039
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !2040
  %68 = fadd float %65, %67, !dbg !2041
  %69 = tail call float @Rand_FloatRange(float noundef %65, float noundef %68) #12, !dbg !2042
  %70 = load float, ptr %22, align 16, !dbg !2043
  %71 = fmul float %69, %70, !dbg !2044
    #dbg_value(float %71, !1975, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1976)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !2045
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !2045
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !2046
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !2046
  %76 = fadd float %73, %75, !dbg !2047
  %77 = tail call float @Rand_FloatRange(float noundef %73, float noundef %76) #12, !dbg !2048
  %78 = load float, ptr %22, align 16, !dbg !2049
  %79 = fmul float %77, %78, !dbg !2050
    #dbg_value(float %79, !1975, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1976)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !2051
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !2051
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 44, !dbg !2052
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !2052
  %84 = fadd float %81, %83, !dbg !2053
  %85 = tail call float @Rand_FloatRange(float noundef %81, float noundef %84) #12, !dbg !2054
  %86 = load float, ptr %22, align 16, !dbg !2055
  %87 = fmul float %85, %86, !dbg !2056
    #dbg_value(float %87, !1975, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1976)
  %88 = fsub float %79, %71, !dbg !2057
  %89 = load float, ptr %25, align 4, !dbg !2058
  %90 = load float, ptr addrspace(271) %52, align 4, !dbg !2059
  %91 = fmul float %89, %90, !dbg !2060
  %92 = fdiv float %88, %91, !dbg !2061
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !2062
  store float %92, ptr %93, align 4, !dbg !2063
  %94 = fsub float %87, %79, !dbg !2064
  %95 = load float, ptr addrspace(271) %52, align 4, !dbg !2065
  %96 = fsub float 1.000000e+00, %95, !dbg !2066
  %97 = fmul float %89, %96, !dbg !2067
  %98 = fdiv float %94, %97, !dbg !2068
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !2069
  store float %98, ptr %99, align 8, !dbg !2070
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2071
  store float %71, ptr %100, align 16, !dbg !2072
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112, !dbg !2073
  %102 = load float, ptr addrspace(271) %101, align 16, !dbg !2074
    #dbg_value(float %102, !1975, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1976)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 116, !dbg !2075
  %104 = load float, ptr addrspace(271) %103, align 4, !dbg !2075
  %105 = fadd float %102, %104, !dbg !2076
  %106 = fmul float %105, 5.000000e-01, !dbg !2077
    #dbg_value(float %106, !1975, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1976)
    #dbg_value(float %104, !1975, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1976)
  %107 = fsub float %106, %102, !dbg !2078
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 120, !dbg !2079
  %109 = load float, ptr addrspace(271) %108, align 8, !dbg !2079
  %110 = fmul float %89, %109, !dbg !2080
  %111 = fdiv float %107, %110, !dbg !2081
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !2082
  store float %111, ptr %112, align 16, !dbg !2083
  %113 = fsub float %104, %106, !dbg !2084
  %114 = load float, ptr addrspace(271) %108, align 8, !dbg !2085
  %115 = fsub float 1.000000e+00, %114, !dbg !2086
  %116 = fmul float %89, %115, !dbg !2087
  %117 = fdiv float %113, %116, !dbg !2088
  %118 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !2089
  store float %117, ptr %118, align 4, !dbg !2090
  %119 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !2091
  store float %102, ptr %119, align 4, !dbg !2092
  %120 = tail call float @Rand_FloatRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000) #12, !dbg !2093
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !2094
  store float %120, ptr %121, align 4, !dbg !2095
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !2096
  %123 = load float, ptr addrspace(271) %122, align 4, !dbg !2096
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 68, !dbg !2097
  %125 = load float, ptr addrspace(271) %124, align 4, !dbg !2097
  %126 = fadd float %123, %125, !dbg !2098
  %127 = tail call float @Rand_FloatRange(float noundef %123, float noundef %126) #12, !dbg !2099
  %128 = fmul float %127, 3.000000e+01, !dbg !2100
  %129 = load float, ptr %22, align 16, !dbg !2101
  %130 = fmul float %128, %129, !dbg !2102
  %131 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !2103
  store float %130, ptr %131, align 4, !dbg !2104
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !2105
  %133 = load float, ptr addrspace(271) %132, align 4, !dbg !2105
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 76, !dbg !2106
  %135 = load float, ptr addrspace(271) %134, align 4, !dbg !2106
  %136 = fadd float %133, %135, !dbg !2107
  %137 = tail call float @Rand_FloatRange(float noundef %133, float noundef %136) #12, !dbg !2108
  %138 = fmul float %137, 3.000000e+01, !dbg !2109
  %139 = load float, ptr %22, align 16, !dbg !2110
  %140 = fmul float %138, %139, !dbg !2111
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !2112
  store float %140, ptr %141, align 16, !dbg !2113
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !2114
  store float %140, ptr %142, align 8, !dbg !2115
  %143 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !2116
  store float 0.000000e+00, ptr %143, align 4, !dbg !2117
  %144 = getelementptr inbounds nuw i8, ptr %1, i64 172, !dbg !2118
  %145 = load float, ptr %144, align 4, !dbg !2118
  %146 = fadd float %145, -1.000000e+00, !dbg !2119
  %147 = tail call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef %146) #12, !dbg !2120
  %148 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !2121
  store float %147, ptr %148, align 4, !dbg !2122
  %149 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !2123
  store float 0.000000e+00, ptr %149, align 16, !dbg !2124
  %150 = getelementptr inbounds nuw i8, ptr %1, i64 440, !dbg !2125
  %151 = load ptr addrspace(271), ptr %150, align 8, !dbg !2126
  %152 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !2127
  store ptr addrspace(271) %151, ptr %152, align 4, !dbg !2128
  ret void, !dbg !2129
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #10

; Function Attrs: noimplicitfloat
declare !dbg !2130 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2133 dso_local float @Rand_FloatRange(float noundef, float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2136 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2139 dso_local void @EftPrim_DrawQuadDepthScaled(ptr noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i64 noundef, float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2142 dso_local ptr @EftPtcl_Create(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2146 dso_local i32 @EftPtcl_SetPos(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2149 dso_local i32 @EftPtcl_SetDir(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2150 dso_local i32 @EftPtcl_SetTexture(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2153 dso_local i32 @EftPtcl_IsAlive(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2156 dso_local i32 @EftPtcl_Stop(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2157 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2161 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftOrbTail_Create(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !2164 {
  %3 = alloca %struct.EftOrbTailArg, align 16, !DIAssignID !2172
    #dbg_assign(i1 poison, !2170, !DIExpression(), !2172, ptr %3, !DIExpression(), !2173)
    #dbg_value(i32 %0, !2168, !DIExpression(), !2173)
    #dbg_value(i32 %1, !2169, !DIExpression(), !2173)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !2174
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %3, i8 0, i64 48, i1 false), !dbg !2175, !DIAssignID !2176
    #dbg_assign(i8 0, !2170, !DIExpression(), !2176, ptr %3, !DIExpression(), !2173)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !2177
  store float 1.000000e+00, ptr %4, align 4, !dbg !2178, !DIAssignID !2179
    #dbg_assign(float 1.000000e+00, !2170, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2179, ptr %4, !DIExpression(), !2173)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !2180
  %6 = trunc i32 %1 to i8, !dbg !2181
  store i8 %6, ptr %5, align 16, !dbg !2182, !DIAssignID !2183
    #dbg_assign(i8 %6, !2170, !DIExpression(DW_OP_LLVM_fragment, 256, 8), !2183, ptr %5, !DIExpression(), !2173)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 33, !dbg !2180
  %8 = trunc i32 %0 to i8, !dbg !2184
  store i8 %8, ptr %7, align 1, !dbg !2182, !DIAssignID !2185
    #dbg_assign(i8 %8, !2170, !DIExpression(DW_OP_LLVM_fragment, 264, 8), !2185, ptr %7, !DIExpression(), !2173)
  %9 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !2186
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2188
  br i1 %10, label %25, label %11, !dbg !2189

11:                                               ; preds = %2
  %12 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2190
    #dbg_value(ptr addrspace(271) %12, !2171, !DIExpression(), !2173)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !2191
  br i1 %13, label %25, label %14, !dbg !2194

14:                                               ; preds = %11
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 47448, !dbg !2195
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 8, !dbg !2195
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2197
  br i1 %17, label %25, label %18, !dbg !2198

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !2199
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !2200
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2201
  store ptr addrspace(271) %20, ptr %21, align 4, !dbg !2202, !DIAssignID !2203
    #dbg_assign(ptr addrspace(271) %20, !2170, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2203, ptr %21, !DIExpression(), !2173)
  %22 = load ptr addrspace(271), ptr addrspace(271) %12, align 16, !dbg !2204
  store ptr addrspace(271) %22, ptr %3, align 16, !dbg !2205, !DIAssignID !2206
    #dbg_assign(ptr addrspace(271) %22, !2170, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2206, ptr %3, !DIExpression(), !2173)
  %23 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2207
  %24 = call ptr @BtlTaskList_AddTail(ptr noundef %23, ptr noundef nonnull @gEftOrbTailClass, ptr noundef nonnull %3) #12, !dbg !2208
  br label %25, !dbg !2209

25:                                               ; preds = %14, %11, %2, %18
  %26 = phi ptr [ %24, %18 ], [ null, %2 ], [ null, %11 ], [ null, %14 ], !dbg !2173
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !2210
  ret ptr %26, !dbg !2211
}

; Function Attrs: noimplicitfloat
declare !dbg !2212 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftOrbTail_Burst(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 !dbg !2215 {
    #dbg_value(ptr %0, !2219, !DIExpression(), !2221)
  %2 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !2222
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2224
  br i1 %3, label %25, label %4, !dbg !2225

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2226
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2228
  %7 = icmp eq ptr %0, null
  %8 = or i1 %7, %6, !dbg !2229
  br i1 %8, label %25, label %9, !dbg !2229

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2230
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2230
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2232
  %13 = icmp eq ptr addrspace(271) %12, addrspacecast (ptr @EftOrbTail_Update to ptr addrspace(271)), !dbg !2233
  br i1 %13, label %14, label %25, !dbg !2234

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2235
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !2236
    #dbg_value(ptr addrspace(271) %16, !2220, !DIExpression(), !2221)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2237
  br i1 %17, label %25, label %18, !dbg !2239

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 436, !dbg !2240
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2240
  %21 = and i32 %20, 1, !dbg !2242
  %22 = icmp eq i32 %21, 0, !dbg !2243
  br i1 %22, label %25, label %23, !dbg !2244

23:                                               ; preds = %18
  %24 = or i32 %20, 128, !dbg !2245
  store i32 %24, ptr addrspace(271) %19, align 4, !dbg !2247
  br label %25, !dbg !2248

25:                                               ; preds = %18, %14, %9, %4, %1, %23
  %26 = phi i32 [ 0, %14 ], [ 0, %1 ], [ 0, %4 ], [ 0, %18 ], [ 0, %9 ], [ 1, %23 ], !dbg !2221
  ret i32 %26, !dbg !2249
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftOrbTail_End(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 !dbg !2250 {
    #dbg_value(ptr %0, !2252, !DIExpression(), !2254)
  %2 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !2255
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2257
  br i1 %3, label %25, label %4, !dbg !2258

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2259
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2261
  %7 = icmp eq ptr %0, null
  %8 = or i1 %7, %6, !dbg !2262
  br i1 %8, label %25, label %9, !dbg !2262

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2263
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2263
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2265
  %13 = icmp eq ptr addrspace(271) %12, addrspacecast (ptr @EftOrbTail_Update to ptr addrspace(271)), !dbg !2266
  br i1 %13, label %14, label %25, !dbg !2267

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2268
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !2269
    #dbg_value(ptr addrspace(271) %16, !2253, !DIExpression(), !2254)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2270
  br i1 %17, label %25, label %18, !dbg !2272

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 436, !dbg !2273
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2273
  %21 = and i32 %20, 1, !dbg !2275
  %22 = icmp eq i32 %21, 0, !dbg !2276
  br i1 %22, label %25, label %23, !dbg !2277

23:                                               ; preds = %18
  %24 = or i32 %20, 2, !dbg !2278
  store i32 %24, ptr addrspace(271) %19, align 4, !dbg !2280
  br label %25, !dbg !2281

25:                                               ; preds = %18, %14, %9, %4, %1, %23
  %26 = phi i32 [ 0, %14 ], [ 0, %1 ], [ 0, %4 ], [ 0, %18 ], [ 0, %9 ], [ 1, %23 ], !dbg !2254
  ret i32 %26, !dbg !2282
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftOrbTail_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 !dbg !2283 {
    #dbg_value(ptr %0, !2285, !DIExpression(), !2287)
  %2 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !2288
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2290
  br i1 %3, label %25, label %4, !dbg !2291

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2292
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2294
  %7 = icmp eq ptr %0, null
  %8 = or i1 %7, %6, !dbg !2295
  br i1 %8, label %25, label %9, !dbg !2295

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2296
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2296
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2298
  %13 = icmp eq ptr addrspace(271) %12, addrspacecast (ptr @EftOrbTail_Update to ptr addrspace(271)), !dbg !2299
  br i1 %13, label %14, label %25, !dbg !2300

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2301
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !2302
    #dbg_value(ptr addrspace(271) %16, !2286, !DIExpression(), !2287)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2303
  br i1 %17, label %25, label %18, !dbg !2305

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 436, !dbg !2306
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2306
  %21 = and i32 %20, 1, !dbg !2308
  %22 = icmp eq i32 %21, 0, !dbg !2309
  br i1 %22, label %25, label %23, !dbg !2310

23:                                               ; preds = %18
  %24 = or i32 %20, 4, !dbg !2311
  store i32 %24, ptr addrspace(271) %19, align 4, !dbg !2313
  br label %25, !dbg !2314

25:                                               ; preds = %18, %14, %9, %4, %1, %23
  %26 = phi i32 [ 0, %14 ], [ 0, %1 ], [ 0, %4 ], [ 0, %18 ], [ 0, %9 ], [ 1, %23 ], !dbg !2287
  ret i32 %26, !dbg !2315
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTail_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #3 !dbg !2316 {
  %3 = alloca [2 x %struct.EftAbVec], align 16, !DIAssignID !2330
    #dbg_assign(i1 poison, !2322, !DIExpression(), !2330, ptr %3, !DIExpression(), !2331)
  %4 = alloca %struct.EftAbVec, align 16, !DIAssignID !2332
    #dbg_assign(i1 poison, !2324, !DIExpression(), !2332, ptr %4, !DIExpression(), !2331)
    #dbg_value(ptr %0, !2320, !DIExpression(), !2331)
    #dbg_value(ptr %1, !2321, !DIExpression(DW_OP_deref), !2331)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !2333
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %3, i8 0, i64 32, i1 false), !dbg !2334, !DIAssignID !2335
    #dbg_assign(i8 0, !2322, !DIExpression(), !2335, ptr %3, !DIExpression(), !2331)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #14, !dbg !2336
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, i8 0, i64 16, i1 false), !dbg !2337, !DIAssignID !2338
    #dbg_assign(i8 0, !2324, !DIExpression(), !2338, ptr %4, !DIExpression(), !2331)
  %5 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !2339
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2340
  br i1 %6, label %48, label %7, !dbg !2341

7:                                                ; preds = %2
  %8 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2342
  %9 = icmp ne ptr addrspace(271) %8, null, !dbg !2343
  %10 = icmp ne ptr %0, null
  %11 = and i1 %10, %9, !dbg !2344
  br i1 %11, label %12, label %48, !dbg !2344

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2345
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2345
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2346
  %16 = icmp eq ptr addrspace(271) %15, addrspacecast (ptr @EftOrbTail_Update to ptr addrspace(271)), !dbg !2347
  br i1 %16, label %17, label %48, !dbg !2348

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2349
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !2350
    #dbg_value(ptr addrspace(271) %19, !2325, !DIExpression(), !2351)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !2352
  br i1 %20, label %48, label %21, !dbg !2354

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 436, !dbg !2355
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2355
  %24 = and i32 %23, 1, !dbg !2358
  %25 = icmp eq i32 %24, 0, !dbg !2359
  br i1 %25, label %48, label %26, !dbg !2360

26:                                               ; preds = %21
  %27 = and i32 %23, 512, !dbg !2361
  %28 = icmp eq i32 %27, 0, !dbg !2364
  br i1 %28, label %34, label %29, !dbg !2365

29:                                               ; preds = %26
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 112, !dbg !2366
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2368
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 96, !dbg !2369
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !2370
  tail call void @Vec4_Copy(ptr noundef %31, ptr noundef %33) #12, !dbg !2371
  br label %45, !dbg !2372

34:                                               ; preds = %26
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 81, !dbg !2373
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !2373
  %37 = zext i8 %36 to i32, !dbg !2375
  call void @BtlCharApi_GetNodePos(i32 noundef %37, i32 noundef 46, ptr noundef nonnull %3) #12, !dbg !2376
  %38 = load i8, ptr addrspace(271) %35, align 1, !dbg !2377
  %39 = zext i8 %38 to i32, !dbg !2378
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !2379
  call void @BtlCharApi_GetNodePos(i32 noundef %39, i32 noundef 3, ptr noundef nonnull %40) #12, !dbg !2380
  call void @Vec3_Sub(ptr noundef nonnull %4, ptr noundef nonnull %40, ptr noundef nonnull %3) #12, !dbg !2381
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #12, !dbg !2382
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 112, !dbg !2383
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !2384
  call void @Vec3_Add(ptr noundef %42, ptr noundef %1, ptr noundef nonnull %4) #12, !dbg !2385
  %43 = load i32, ptr addrspace(271) %22, align 4, !dbg !2386
  %44 = or i32 %43, 512, !dbg !2387
  store i32 %44, ptr addrspace(271) %22, align 4, !dbg !2388
  br label %45

45:                                               ; preds = %34, %29
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 96, !dbg !2389
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !2390
  call void @Vec4_Copy(ptr noundef %47, ptr noundef %1) #12, !dbg !2391
  br label %48, !dbg !2392

48:                                               ; preds = %17, %45, %21, %12, %7, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #14, !dbg !2393
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !2393
  ret void, !dbg !2394
}

; Function Attrs: noimplicitfloat
declare !dbg !2395 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftOrbTail_IsActive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #11 !dbg !2398 {
    #dbg_value(ptr %0, !2400, !DIExpression(), !2402)
  %2 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !2403
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2405
  br i1 %3, label %22, label %4, !dbg !2406

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2407
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2409
  %7 = icmp eq ptr %0, null
  %8 = or i1 %7, %6, !dbg !2410
  br i1 %8, label %22, label %9, !dbg !2410

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2411
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2411
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2413
  %13 = icmp eq ptr addrspace(271) %12, addrspacecast (ptr @EftOrbTail_Update to ptr addrspace(271)), !dbg !2414
  br i1 %13, label %14, label %22, !dbg !2415

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2416
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !2417
    #dbg_value(ptr addrspace(271) %16, !2401, !DIExpression(), !2402)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2418
  br i1 %17, label %22, label %18, !dbg !2420

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 436, !dbg !2421
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2421
  %21 = and i32 %20, 1, !dbg !2423
  br label %22, !dbg !2402

22:                                               ; preds = %18, %14, %9, %4, %1
  %23 = phi i32 [ %21, %18 ], [ 0, %1 ], [ 0, %4 ], [ 0, %14 ], [ 0, %9 ], !dbg !2402
  ret i32 %23, !dbg !2424
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @EftOrbTail_Stub0() local_unnamed_addr #2 !dbg !2425 {
  ret i32 0, !dbg !2426
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @EftOrbTail_Stub1() local_unnamed_addr #2 !dbg !2427 {
  ret i32 0, !dbg !2428
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @EftOrbTail_Stub2() local_unnamed_addr #2 !dbg !2429 {
  ret i32 0, !dbg !2430
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftOrbTail_Stub3() local_unnamed_addr #2 !dbg !2431 {
  ret void, !dbg !2432
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftOrbTail_Stub4() local_unnamed_addr #2 !dbg !2433 {
  ret void, !dbg !2434
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #11 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #14 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!19, !20, !21, !22, !23, !24, !25}
!llvm.ident = !{!26}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_ab.c", directory: "/src")
!2 = !{!3, !6, !17}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbVec", file: !8, line: 24, baseType: !9)
!8 = !DIFile(filename: "include/battle/eft_ab.h", directory: "/src")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbVec", file: !8, line: 22, size: 128, align: 128, elements: !10)
!10 = !{!11, !14, !15, !16}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !9, file: !8, line: 23, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !13)
!13 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !9, file: !8, line: 23, baseType: !12, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !9, file: !8, line: 23, baseType: !12, size: 32, offset: 64)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !9, file: !8, line: 23, baseType: !12, size: 32, offset: 96)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !18)
!18 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!19 = !{i32 7, !"Dwarf Version", i32 4}
!20 = !{i32 2, !"Debug Info Version", i32 3}
!21 = !{i32 1, !"wchar_size", i32 2}
!22 = !{i32 8, !"PIC Level", i32 2}
!23 = !{i32 7, !"uwtable", i32 2}
!24 = !{i32 1, !"MaxTLSAlign", i32 65536}
!25 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!26 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!27 = distinct !DISubprogram(name: "EftOrbTailMgr_Update", scope: !28, file: !28, line: 137, type: !29, scopeLine: 137, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !31, keyInstructions: true)
!28 = !DIFile(filename: "src/battle/eft_ab.c", directory: "/src")
!29 = !DISubroutineType(types: !30)
!30 = !{null}
!31 = !{!32}
!32 = !DILocalVariable(name: "i", scope: !27, file: !28, line: 138, type: !3)
!33 = !DILocation(line: 140, column: 5, scope: !27)
!34 = !DILocation(line: 140, column: 18, scope: !27)
!35 = !DILocation(line: 140, column: 27, scope: !27)
!36 = !DILocation(line: 140, column: 33, scope: !27, atomGroup: 1, atomRank: 1)
!37 = !DILocation(line: 0, scope: !27)
!38 = !DILocation(line: 142, column: 9, scope: !39)
!39 = distinct !DILexicalBlock(scope: !40, file: !28, line: 141, column: 29)
!40 = distinct !DILexicalBlock(scope: !27, file: !28, line: 141, column: 5)
!41 = !DILocation(line: 142, column: 22, scope: !39)
!42 = !DILocation(line: 142, column: 39, scope: !39)
!43 = !DILocation(line: 142, column: 45, scope: !39, atomGroup: 5, atomRank: 1)
!44 = !DILocation(line: 142, column: 45, scope: !39, atomGroup: 112, atomRank: 1)
!45 = !DILocation(line: 142, column: 45, scope: !39, atomGroup: 116, atomRank: 1)
!46 = !DILocation(line: 144, column: 1, scope: !27, atomGroup: 8, atomRank: 1)
!47 = distinct !DISubprogram(name: "EftOrbTailMgr_Reset", scope: !28, file: !28, line: 147, type: !29, scopeLine: 147, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!48 = !DILocation(line: 148, column: 1, scope: !47, atomGroup: 1, atomRank: 1)
!49 = distinct !DISubprogram(name: "EftOrbTailMgr_Term", scope: !28, file: !28, line: 151, type: !29, scopeLine: 151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !50, keyInstructions: true)
!50 = !{!51, !197, !198, !205}
!51 = !DILocalVariable(name: "__r2l1", scope: !52, file: !28, line: 152, type: !53)
!52 = distinct !DILexicalBlock(scope: !49, file: !28, line: 152, column: 6)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOrbTailMgr", file: !8, line: 211, baseType: !55)
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOrbTailMgr", file: !8, line: 198, size: 379648, elements: !56)
!56 = !{!57, !92, !104, !121, !123, !126, !128, !156, !192, !193, !194, !196}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !55, file: !8, line: 199, baseType: !58, size: 32)
!58 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 32)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOrbTailParam", file: !8, line: 79, baseType: !60)
!60 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOrbTailParam", file: !8, line: 53, size: 992, elements: !61)
!61 = !{!62, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !85, !86, !87, !88, !89, !90, !91}
!62 = !DIDerivedType(tag: DW_TAG_member, name: "speedBase", scope: !60, file: !8, line: 54, baseType: !63, size: 96)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 96, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 3)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "speedRange", scope: !60, file: !8, line: 55, baseType: !63, size: 96, offset: 96)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "sizeBase", scope: !60, file: !8, line: 56, baseType: !63, size: 96, offset: 192)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "sizeRange", scope: !60, file: !8, line: 57, baseType: !63, size: 96, offset: 288)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "turn", scope: !60, file: !8, line: 58, baseType: !12, size: 32, offset: 384)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "lifeBase", scope: !60, file: !8, line: 59, baseType: !12, size: 32, offset: 416)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !60, file: !8, line: 60, baseType: !12, size: 32, offset: 448)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "headOffset", scope: !60, file: !8, line: 61, baseType: !12, size: 32, offset: 480)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "fadeInBase", scope: !60, file: !8, line: 62, baseType: !12, size: 32, offset: 512)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "fadeInRange", scope: !60, file: !8, line: 63, baseType: !12, size: 32, offset: 544)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutBase", scope: !60, file: !8, line: 64, baseType: !12, size: 32, offset: 576)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutRange", scope: !60, file: !8, line: 65, baseType: !12, size: 32, offset: 608)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "tailFade", scope: !60, file: !8, line: 66, baseType: !12, size: 32, offset: 640)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "nodeLen", scope: !60, file: !8, line: 67, baseType: !12, size: 32, offset: 672)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "stiffness", scope: !60, file: !8, line: 68, baseType: !12, size: 32, offset: 704)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "burstSize", scope: !60, file: !8, line: 69, baseType: !63, size: 96, offset: 736)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "burstRate", scope: !60, file: !8, line: 70, baseType: !63, size: 96, offset: 832)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "nodesBase", scope: !60, file: !8, line: 71, baseType: !83, size: 8, offset: 928)
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !84)
!84 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "nodesRange", scope: !60, file: !8, line: 72, baseType: !83, size: 8, offset: 936)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "streakPeriod", scope: !60, file: !8, line: 73, baseType: !83, size: 8, offset: 944)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "streakCount", scope: !60, file: !8, line: 74, baseType: !83, size: 8, offset: 952)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "texCols", scope: !60, file: !8, line: 75, baseType: !83, size: 8, offset: 960)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "texRows", scope: !60, file: !8, line: 76, baseType: !83, size: 8, offset: 968)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unk7A", scope: !60, file: !8, line: 77, baseType: !83, size: 8, offset: 976)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "otZ", scope: !60, file: !8, line: 78, baseType: !83, size: 8, offset: 984)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !55, file: !8, line: 200, baseType: !93, size: 32, offset: 32)
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 32)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOrbTailColor", file: !8, line: 87, baseType: !95)
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOrbTailColor", file: !8, line: 82, size: 1024, elements: !96)
!96 = !{!97, !101, !102, !103}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !95, file: !8, line: 83, baseType: !98, size: 896, align: 128)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 896, align: 128, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 7)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "alphaA", scope: !95, file: !8, line: 84, baseType: !12, size: 32, offset: 896)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "alphaC", scope: !95, file: !8, line: 85, baseType: !12, size: 32, offset: 928)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "alphaTurn", scope: !95, file: !8, line: 86, baseType: !12, size: 32, offset: 960)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !55, file: !8, line: 201, baseType: !105, size: 2112, offset: 64)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbTex", file: !8, line: 47, baseType: !106)
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbTex", file: !8, line: 43, size: 2112, elements: !107)
!107 = !{!108, !117, !118}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !106, file: !8, line: 44, baseType: !109, size: 2048)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 2048, elements: !115)
!110 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbTexEntry", file: !8, line: 40, baseType: !111)
!111 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbTexEntry", file: !8, line: 37, size: 128, elements: !112)
!112 = !{!113, !114}
!113 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !111, file: !8, line: 38, baseType: !17, size: 64)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !111, file: !8, line: 39, baseType: !17, size: 64, offset: 64)
!115 = !{!116}
!116 = !DISubrange(count: 16)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !106, file: !8, line: 45, baseType: !3, size: 32, offset: 2048)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "ready", scope: !106, file: !8, line: 46, baseType: !119, size: 32, offset: 2080)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !120)
!120 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "burstTex", scope: !55, file: !8, line: 202, baseType: !122, size: 6336, offset: 2176)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !105, size: 6336, elements: !64)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "burstImage", scope: !55, file: !8, line: 203, baseType: !124, size: 96, offset: 8512)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !125, size: 96, elements: !64)
!125 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "burstPalette", scope: !55, file: !8, line: 204, baseType: !127, size: 224, offset: 8608)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !125, size: 224, elements: !99)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !55, file: !8, line: 205, baseType: !129, size: 114688, offset: 8832)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !130, size: 114688, elements: !154)
!130 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOrbTailNode", file: !8, line: 109, baseType: !131)
!131 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOrbTailNode", file: !8, line: 99, size: 896, elements: !132)
!132 = !{!133, !142, !143, !144, !145, !146, !147, !149, !150}
!133 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !131, file: !8, line: 100, baseType: !134, size: 512)
!134 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !135, line: 27, baseType: !136)
!135 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!136 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !135, line: 25, size: 512, elements: !137)
!137 = !{!138}
!138 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !136, file: !135, line: 26, baseType: !139, size: 512)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 512, elements: !140)
!140 = !{!141, !141}
!141 = !DISubrange(count: 4)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !131, file: !8, line: 101, baseType: !7, size: 128, align: 128, offset: 512)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !131, file: !8, line: 102, baseType: !12, size: 32, offset: 640)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !131, file: !8, line: 103, baseType: !12, size: 32, offset: 672)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !131, file: !8, line: 104, baseType: !12, size: 32, offset: 704)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !131, file: !8, line: 105, baseType: !3, size: 32, offset: 736)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !131, file: !8, line: 106, baseType: !148, size: 32, offset: 768)
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !131, size: 32)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !131, file: !8, line: 107, baseType: !148, size: 32, offset: 800)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk68", scope: !131, file: !8, line: 108, baseType: !151, size: 64, offset: 832)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 64, elements: !152)
!152 = !{!153}
!153 = !DISubrange(count: 2)
!154 = !{!155}
!155 = !DISubrange(count: 128)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "streak", scope: !55, file: !8, line: 206, baseType: !157, size: 256000, offset: 123520)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 256000, elements: !190)
!158 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOrbTailStreak", file: !8, line: 146, baseType: !159)
!159 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOrbTailStreak", file: !8, line: 118, size: 1280, elements: !160)
!160 = !{!161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !186, !187, !189}
!161 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !159, file: !8, line: 119, baseType: !7, size: 128, align: 128)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !159, file: !8, line: 120, baseType: !7, size: 128, align: 128, offset: 128)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "local", scope: !159, file: !8, line: 121, baseType: !7, size: 128, align: 128, offset: 256)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !159, file: !8, line: 122, baseType: !7, size: 128, align: 128, offset: 384)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !159, file: !8, line: 123, baseType: !12, size: 32, offset: 512)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "speedStepA", scope: !159, file: !8, line: 124, baseType: !12, size: 32, offset: 544)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "speedStepB", scope: !159, file: !8, line: 125, baseType: !12, size: 32, offset: 576)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !159, file: !8, line: 126, baseType: !12, size: 32, offset: 608)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !159, file: !8, line: 127, baseType: !12, size: 32, offset: 640)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "sizeStepA", scope: !159, file: !8, line: 128, baseType: !12, size: 32, offset: 672)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "sizeStepB", scope: !159, file: !8, line: 129, baseType: !12, size: 32, offset: 704)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !159, file: !8, line: 130, baseType: !12, size: 32, offset: 736)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "alphaStepA", scope: !159, file: !8, line: 131, baseType: !12, size: 32, offset: 768)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "alphaStepB", scope: !159, file: !8, line: 132, baseType: !12, size: 32, offset: 800)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !159, file: !8, line: 133, baseType: !12, size: 32, offset: 832)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !159, file: !8, line: 134, baseType: !12, size: 32, offset: 864)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !159, file: !8, line: 135, baseType: !12, size: 32, offset: 896)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !159, file: !8, line: 136, baseType: !12, size: 32, offset: 928)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !159, file: !8, line: 137, baseType: !12, size: 32, offset: 960)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "fadeInLen", scope: !159, file: !8, line: 138, baseType: !12, size: 32, offset: 992)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutLen", scope: !159, file: !8, line: 139, baseType: !12, size: 32, offset: 1024)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !159, file: !8, line: 140, baseType: !12, size: 32, offset: 1056)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !159, file: !8, line: 141, baseType: !3, size: 32, offset: 1088)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !159, file: !8, line: 142, baseType: !185, size: 32, offset: 1120)
!185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 32)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !159, file: !8, line: 143, baseType: !185, size: 32, offset: 1152)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !159, file: !8, line: 144, baseType: !188, size: 32, offset: 1184)
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !130, size: 32)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !159, file: !8, line: 145, baseType: !151, size: 64, offset: 1216)
!190 = !{!191}
!191 = !DISubrange(count: 200)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "nodeNext", scope: !55, file: !8, line: 207, baseType: !119, size: 32, offset: 379520)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "streakNext", scope: !55, file: !8, line: 208, baseType: !119, size: 32, offset: 379552)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !55, file: !8, line: 209, baseType: !195, size: 32, offset: 379584)
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "unkB95C", scope: !55, file: !8, line: 210, baseType: !3, size: 32, offset: 379616)
!197 = !DILocalVariable(name: "__r2l2", scope: !52, file: !28, line: 152, type: !3)
!198 = !DILocalVariable(name: "__r2l3", scope: !199, file: !28, line: 153, type: !200)
!199 = distinct !DILexicalBlock(scope: !49, file: !28, line: 153, column: 6)
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !201, size: 32)
!201 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOrbTailRef", file: !8, line: 215, baseType: !202)
!202 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOrbTailRef", file: !8, line: 213, size: 32, elements: !203)
!203 = !{!204}
!204 = !DIDerivedType(tag: DW_TAG_member, name: "mgr", scope: !202, file: !8, line: 214, baseType: !53, size: 32)
!205 = !DILocalVariable(name: "__r2l4", scope: !199, file: !28, line: 153, type: !3)
!206 = !DILocation(line: 152, column: 30, scope: !52)
!207 = !DILocation(line: 152, column: 43, scope: !52, atomGroup: 1, atomRank: 2)
!208 = !DILocation(line: 0, scope: !52)
!209 = !DILocation(line: 152, column: 71, scope: !52, atomGroup: 2, atomRank: 2)
!210 = !DILocation(line: 152, column: 115, scope: !52)
!211 = !DILocation(line: 152, column: 94, scope: !52)
!212 = !DILocation(line: 153, column: 30, scope: !199, atomGroup: 3, atomRank: 2)
!213 = !DILocation(line: 0, scope: !199)
!214 = !DILocation(line: 153, column: 66, scope: !199, atomGroup: 4, atomRank: 2)
!215 = !DILocation(line: 153, column: 110, scope: !199)
!216 = !DILocation(line: 153, column: 89, scope: !199)
!217 = !DILocation(line: 154, column: 17, scope: !49, atomGroup: 5, atomRank: 1)
!218 = !DILocation(line: 155, column: 1, scope: !49, atomGroup: 6, atomRank: 1)
!219 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !28, file: !28, line: 64, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!220 = !DISubroutineType(types: !221)
!221 = !{!3}
!222 = !DISubprogram(name: "BtlPool_Free", scope: !28, file: !28, line: 65, type: !223, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!223 = !DISubroutineType(types: !224)
!224 = !{null, !3, !225}
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!226 = distinct !DISubprogram(name: "EftOrbTail_Init", scope: !28, file: !28, line: 158, type: !227, scopeLine: 158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !255, keyInstructions: true)
!227 = !DISubroutineType(types: !228)
!228 = !{null, !229, !246}
!229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !230, size: 64)
!230 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbTask", file: !8, line: 34, baseType: !231)
!231 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbTask", file: !8, line: 27, size: 480, elements: !232)
!232 = !{!233, !234, !235, !239, !241, !245}
!233 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !231, file: !8, line: 28, baseType: !83, size: 8)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !231, file: !8, line: 29, baseType: !83, size: 8, offset: 8)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !231, file: !8, line: 30, baseType: !236, size: 304, offset: 16)
!236 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 304, elements: !237)
!237 = !{!238}
!238 = !DISubrange(count: 38)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !231, file: !8, line: 31, baseType: !240, size: 32, offset: 320)
!240 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !195, size: 32)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !231, file: !8, line: 32, baseType: !242, size: 96, offset: 352)
!242 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 96, elements: !243)
!243 = !{!244}
!244 = !DISubrange(count: 12)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !231, file: !8, line: 33, baseType: !195, size: 32, offset: 448)
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !247, size: 64)
!247 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOrbTailArg", file: !8, line: 96, baseType: !248)
!248 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOrbTailArg", file: !8, line: 90, size: 384, elements: !249)
!249 = !{!250, !251, !252, !253, !254}
!250 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !248, file: !8, line: 91, baseType: !58, size: 32)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !248, file: !8, line: 92, baseType: !93, size: 32, offset: 32)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !248, file: !8, line: 93, baseType: !7, size: 128, align: 128, offset: 128)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !248, file: !8, line: 94, baseType: !83, size: 8, offset: 256)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !248, file: !8, line: 95, baseType: !83, size: 8, offset: 264)
!255 = !{!256, !257, !258, !298}
!256 = !DILocalVariable(name: "task", arg: 1, scope: !226, file: !28, line: 158, type: !229)
!257 = !DILocalVariable(name: "arg", arg: 2, scope: !226, file: !28, line: 158, type: !246)
!258 = !DILocalVariable(name: "w", scope: !226, file: !28, line: 159, type: !259)
!259 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !260, size: 32)
!260 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOrbTail", file: !8, line: 192, baseType: !261)
!261 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOrbTail", file: !8, line: 161, size: 3840, elements: !262)
!262 = !{!263, !265, !266, !267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278, !279, !280, !281, !284, !285, !286, !287, !288, !289, !290, !291, !293, !294, !296}
!263 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !261, file: !8, line: 162, baseType: !264, size: 32)
!264 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 32)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !261, file: !8, line: 163, baseType: !3, size: 32, offset: 32)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "image", scope: !261, file: !8, line: 164, baseType: !110, size: 128, offset: 64)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "palette", scope: !261, file: !8, line: 165, baseType: !110, size: 128, offset: 192)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !261, file: !8, line: 166, baseType: !151, size: 64, offset: 320)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !261, file: !8, line: 167, baseType: !247, size: 384, offset: 384)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !261, file: !8, line: 168, baseType: !7, size: 128, align: 128, offset: 768)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "prevPos", scope: !261, file: !8, line: 169, baseType: !7, size: 128, align: 128, offset: 896)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !261, file: !8, line: 170, baseType: !7, size: 128, align: 128, offset: 1024)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "growLen", scope: !261, file: !8, line: 171, baseType: !12, size: 32, offset: 1152)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "grown", scope: !261, file: !8, line: 172, baseType: !12, size: 32, offset: 1184)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "growStep", scope: !261, file: !8, line: 173, baseType: !12, size: 32, offset: 1216)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "grow", scope: !261, file: !8, line: 174, baseType: !12, size: 32, offset: 1248)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !261, file: !8, line: 175, baseType: !12, size: 32, offset: 1280)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "chainLen", scope: !261, file: !8, line: 176, baseType: !12, size: 32, offset: 1312)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !261, file: !8, line: 177, baseType: !12, size: 32, offset: 1344)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "texFrames", scope: !261, file: !8, line: 178, baseType: !12, size: 32, offset: 1376)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !261, file: !8, line: 179, baseType: !282, size: 2048, offset: 1408)
!282 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 2048, elements: !283)
!283 = !{!116, !141}
!284 = !DIDerivedType(tag: DW_TAG_member, name: "nodeCount", scope: !261, file: !8, line: 181, baseType: !83, size: 8, offset: 3456)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "nodeMax", scope: !261, file: !8, line: 182, baseType: !83, size: 8, offset: 3464)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "texIdx", scope: !261, file: !8, line: 183, baseType: !83, size: 8, offset: 3472)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B3", scope: !261, file: !8, line: 184, baseType: !83, size: 8, offset: 3480)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !261, file: !8, line: 185, baseType: !3, size: 32, offset: 3488)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "nodeHead", scope: !261, file: !8, line: 186, baseType: !188, size: 32, offset: 3520)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "nodeTail", scope: !261, file: !8, line: 187, baseType: !188, size: 32, offset: 3552)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "streakHead", scope: !261, file: !8, line: 188, baseType: !292, size: 32, offset: 3584)
!292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 32)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "streakTail", scope: !261, file: !8, line: 189, baseType: !292, size: 32, offset: 3616)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "burst", scope: !261, file: !8, line: 190, baseType: !295, size: 96, offset: 3648)
!295 = !DICompositeType(tag: DW_TAG_array_type, baseType: !195, size: 96, elements: !64)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "unk1D4", scope: !261, file: !8, line: 191, baseType: !297, size: 96, offset: 3744)
!297 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 96, elements: !64)
!298 = !DILocalVariable(name: "prm", scope: !226, file: !28, line: 160, type: !58)
!299 = !DILocation(line: 0, scope: !226)
!300 = !DILocation(line: 159, column: 43, scope: !226)
!301 = !DILocation(line: 159, column: 43, scope: !226, atomGroup: 1, atomRank: 2)
!302 = !DILocation(line: 160, column: 49, scope: !226, atomGroup: 2, atomRank: 2)
!303 = !DILocation(line: 162, column: 12, scope: !226)
!304 = !DILocation(line: 162, column: 5, scope: !226)
!305 = !DILocation(line: 163, column: 8, scope: !226)
!306 = !DILocation(line: 163, column: 14, scope: !226, atomGroup: 3, atomRank: 1)
!307 = !DILocation(line: 164, column: 18, scope: !226)
!308 = !DILocation(line: 164, column: 18, scope: !226, atomGroup: 4, atomRank: 3)
!309 = !DILocation(line: 164, column: 5, scope: !226, atomGroup: 4, atomRank: 1)
!310 = !DILocation(line: 174, column: 60, scope: !226)
!311 = !DILocation(line: 166, column: 21, scope: !312, atomGroup: 5, atomRank: 1)
!312 = distinct !DILexicalBlock(scope: !226, file: !28, line: 164, column: 24)
!313 = !DILocation(line: 167, column: 9, scope: !312, atomGroup: 6, atomRank: 1)
!314 = !DILocation(line: 171, column: 21, scope: !312, atomGroup: 7, atomRank: 1)
!315 = !DILocation(line: 172, column: 9, scope: !312, atomGroup: 8, atomRank: 1)
!316 = !DILocation(line: 174, column: 27, scope: !226)
!317 = !DILocation(line: 174, column: 40, scope: !226)
!318 = !DILocation(line: 174, column: 45, scope: !226)
!319 = !DILocation(line: 174, column: 26, scope: !226)
!320 = !DILocalVariable(name: "w", arg: 1, scope: !321, file: !28, line: 751, type: !324)
!321 = distinct !DISubprogram(name: "EftOrbTail_SetTex", scope: !28, file: !28, line: 751, type: !322, scopeLine: 751, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !326, keyInstructions: true)
!322 = !DISubroutineType(types: !323)
!323 = !{null, !324, !325, !3, !3}
!324 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !260, size: 64)
!325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 64)
!326 = !{!320, !327, !328, !329}
!327 = !DILocalVariable(name: "tex", arg: 2, scope: !321, file: !28, line: 751, type: !325)
!328 = !DILocalVariable(name: "image", arg: 3, scope: !321, file: !28, line: 751, type: !3)
!329 = !DILocalVariable(name: "palette", arg: 4, scope: !321, file: !28, line: 751, type: !3)
!330 = !DILocation(line: 0, scope: !321, inlinedAt: !331)
!331 = distinct !DILocation(line: 174, column: 5, scope: !226)
!332 = !DILocation(line: 752, column: 12, scope: !321, inlinedAt: !331, atomGroup: 1, atomRank: 1)
!333 = !DILocation(line: 0, scope: !334, inlinedAt: !331)
!334 = distinct !DILexicalBlock(scope: !321, file: !28, line: 753, column: 9)
!335 = !DILocation(line: 758, column: 8, scope: !321, inlinedAt: !331)
!336 = !DILocation(line: 758, column: 16, scope: !321, inlinedAt: !331, atomGroup: 5, atomRank: 1)
!337 = !DILocation(line: 759, column: 8, scope: !321, inlinedAt: !331)
!338 = !DILocation(line: 759, column: 18, scope: !321, inlinedAt: !331)
!339 = !DILocation(line: 759, column: 18, scope: !321, inlinedAt: !331, atomGroup: 6, atomRank: 1)
!340 = !DILocation(line: 175, column: 5, scope: !226)
!341 = !DILocation(line: 176, column: 42, scope: !226)
!342 = !DILocation(line: 176, column: 37, scope: !226)
!343 = !DILocation(line: 176, column: 16, scope: !226)
!344 = !DILocation(line: 176, column: 49, scope: !226, atomGroup: 9, atomRank: 2)
!345 = !DILocation(line: 176, column: 8, scope: !226)
!346 = !DILocation(line: 176, column: 14, scope: !226, atomGroup: 9, atomRank: 1)
!347 = !DILocation(line: 177, column: 37, scope: !226)
!348 = !DILocation(line: 177, column: 32, scope: !226)
!349 = !DILocation(line: 177, column: 70, scope: !226)
!350 = !DILocation(line: 177, column: 65, scope: !226)
!351 = !DILocation(line: 177, column: 63, scope: !226)
!352 = !DILocation(line: 177, column: 18, scope: !226, atomGroup: 10, atomRank: 3)
!353 = !DILocation(line: 177, column: 8, scope: !226)
!354 = !DILocation(line: 178, column: 18, scope: !226)
!355 = !DILocation(line: 178, column: 34, scope: !226)
!356 = !DILocation(line: 178, column: 29, scope: !226, atomGroup: 11, atomRank: 3)
!357 = !DILocation(line: 178, column: 18, scope: !226, atomGroup: 11, atomRank: 2)
!358 = !DILocation(line: 178, column: 16, scope: !226, atomGroup: 11, atomRank: 1)
!359 = !DILocation(line: 179, column: 23, scope: !226)
!360 = !DILocation(line: 179, column: 33, scope: !226)
!361 = !DILocation(line: 179, column: 31, scope: !226, atomGroup: 12, atomRank: 2)
!362 = !DILocation(line: 179, column: 8, scope: !226)
!363 = !DILocation(line: 179, column: 16, scope: !226, atomGroup: 12, atomRank: 1)
!364 = !DILocation(line: 180, column: 20, scope: !226)
!365 = !DILocation(line: 180, column: 45, scope: !226)
!366 = !DILocation(line: 180, column: 40, scope: !226)
!367 = !DILocation(line: 180, column: 38, scope: !226)
!368 = !DILocation(line: 180, column: 62, scope: !226)
!369 = !DILocation(line: 180, column: 82, scope: !226)
!370 = !DILocation(line: 180, column: 80, scope: !226)
!371 = !DILocation(line: 180, column: 59, scope: !226)
!372 = !DILocation(line: 181, column: 21, scope: !226)
!373 = !DILocation(line: 181, column: 41, scope: !226)
!374 = !DILocation(line: 181, column: 39, scope: !226)
!375 = !DILocation(line: 180, column: 102, scope: !226)
!376 = !DILocation(line: 181, column: 62, scope: !226, atomGroup: 13, atomRank: 2)
!377 = !DILocation(line: 180, column: 8, scope: !226)
!378 = !DILocation(line: 180, column: 17, scope: !226, atomGroup: 13, atomRank: 1)
!379 = !DILocation(line: 183, column: 28, scope: !226)
!380 = !DILocation(line: 183, column: 23, scope: !226)
!381 = !DILocation(line: 183, column: 39, scope: !226)
!382 = !DILocation(line: 183, column: 35, scope: !226)
!383 = !DILocation(line: 183, column: 5, scope: !226)
!384 = !DILocation(line: 184, column: 8, scope: !226)
!385 = !DILocation(line: 184, column: 14, scope: !226)
!386 = !DILocation(line: 184, column: 14, scope: !226, atomGroup: 14, atomRank: 2)
!387 = !DILocation(line: 184, column: 14, scope: !226, atomGroup: 14, atomRank: 1)
!388 = !DILocation(line: 185, column: 1, scope: !226, atomGroup: 15, atomRank: 1)
!389 = !DISubprogram(name: "memset", scope: !28, file: !28, line: 36, type: !390, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!390 = !DISubroutineType(types: !391)
!391 = !{!225, !225, !3, !119}
!392 = !DILocation(line: 0, scope: !321)
!393 = !DILocation(line: 752, column: 14, scope: !321, atomGroup: 1, atomRank: 2)
!394 = !DILocation(line: 752, column: 12, scope: !321, atomGroup: 1, atomRank: 1)
!395 = !DILocation(line: 753, column: 15, scope: !334, atomGroup: 2, atomRank: 2)
!396 = !DILocation(line: 753, column: 15, scope: !334, atomGroup: 2, atomRank: 1)
!397 = !DILocation(line: 0, scope: !334)
!398 = !DILocation(line: 758, column: 8, scope: !321)
!399 = !DILocation(line: 758, column: 16, scope: !321)
!400 = !DILocation(line: 758, column: 16, scope: !321, atomGroup: 5, atomRank: 1)
!401 = !DILocation(line: 759, column: 8, scope: !321)
!402 = !DILocation(line: 759, column: 18, scope: !321)
!403 = !DILocation(line: 759, column: 18, scope: !321, atomGroup: 6, atomRank: 1)
!404 = !DILocation(line: 760, column: 1, scope: !321, atomGroup: 7, atomRank: 1)
!405 = distinct !DISubprogram(name: "EftOrbTail_InitFrames", scope: !28, file: !28, line: 726, type: !406, scopeLine: 726, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !408, keyInstructions: true)
!406 = !DISubroutineType(types: !407)
!407 = !{null, !324}
!408 = !{!409, !410, !411, !413, !414, !415}
!409 = !DILocalVariable(name: "w", arg: 1, scope: !405, file: !28, line: 726, type: !324)
!410 = !DILocalVariable(name: "prm", scope: !405, file: !28, line: 727, type: !58)
!411 = !DILocalVariable(name: "step", scope: !405, file: !28, line: 728, type: !412)
!412 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 64, elements: !152)
!413 = !DILocalVariable(name: "n", scope: !405, file: !28, line: 729, type: !83)
!414 = !DILocalVariable(name: "row", scope: !405, file: !28, line: 730, type: !3)
!415 = !DILocalVariable(name: "col", scope: !405, file: !28, line: 731, type: !3)
!416 = !DILocation(line: 0, scope: !405)
!417 = !DILocation(line: 727, column: 47, scope: !405)
!418 = !DILocation(line: 727, column: 51, scope: !405, atomGroup: 1, atomRank: 2)
!419 = !DILocation(line: 733, column: 25, scope: !405)
!420 = !DILocation(line: 733, column: 20, scope: !405)
!421 = !DILocation(line: 733, column: 40, scope: !405)
!422 = !DILocation(line: 733, column: 35, scope: !405)
!423 = !DILocation(line: 733, column: 33, scope: !405, atomGroup: 5, atomRank: 3)
!424 = !DILocation(line: 733, column: 20, scope: !405, atomGroup: 5, atomRank: 2)
!425 = !DILocation(line: 733, column: 8, scope: !405)
!426 = !DILocation(line: 733, column: 18, scope: !405, atomGroup: 5, atomRank: 1)
!427 = !DILocation(line: 734, column: 38, scope: !428, atomGroup: 6, atomRank: 1)
!428 = distinct !DILexicalBlock(scope: !405, file: !28, line: 734, column: 9)
!429 = !DILocation(line: 735, column: 40, scope: !430)
!430 = distinct !DILexicalBlock(scope: !428, file: !28, line: 734, column: 72)
!431 = !DILocation(line: 735, column: 35, scope: !430)
!432 = !DILocation(line: 735, column: 33, scope: !430, atomGroup: 8, atomRank: 2)
!433 = !DILocation(line: 736, column: 40, scope: !430)
!434 = !DILocation(line: 736, column: 35, scope: !430)
!435 = !DILocation(line: 736, column: 33, scope: !430, atomGroup: 9, atomRank: 2)
!436 = !DILocation(line: 737, column: 20, scope: !437, atomGroup: 122, atomRank: 1)
!437 = distinct !DILexicalBlock(scope: !430, file: !28, line: 737, column: 9)
!438 = !DILocation(line: 737, column: 9, scope: !430, atomGroup: 123, atomRank: 1)
!439 = !DILocation(line: 738, column: 38, scope: !440)
!440 = distinct !DILexicalBlock(scope: !441, file: !28, line: 738, column: 13)
!441 = distinct !DILexicalBlock(scope: !437, file: !28, line: 737, column: 43)
!442 = !DILocation(line: 738, column: 31, scope: !440, atomGroup: 120, atomRank: 1)
!443 = !DILocation(line: 738, column: 13, scope: !441, atomGroup: 121, atomRank: 1)
!444 = !DILocation(line: 739, column: 41, scope: !445)
!445 = distinct !DILexicalBlock(scope: !440, file: !28, line: 738, column: 54)
!446 = !DILocation(line: 739, column: 39, scope: !445, atomGroup: 15, atomRank: 2)
!447 = !DILocation(line: 739, column: 17, scope: !445)
!448 = !DILocation(line: 739, column: 29, scope: !445, atomGroup: 15, atomRank: 1)
!449 = !DILocation(line: 740, column: 17, scope: !445)
!450 = !DILocation(line: 740, column: 29, scope: !445, atomGroup: 16, atomRank: 1)
!451 = !DILocation(line: 741, column: 45, scope: !445, atomGroup: 17, atomRank: 2)
!452 = !DILocation(line: 741, column: 17, scope: !445)
!453 = !DILocation(line: 741, column: 29, scope: !445, atomGroup: 17, atomRank: 1)
!454 = !DILocation(line: 742, column: 17, scope: !445)
!455 = !DILocation(line: 742, column: 29, scope: !445, atomGroup: 18, atomRank: 1)
!456 = !DILocation(line: 743, column: 18, scope: !445, atomGroup: 19, atomRank: 2)
!457 = !DILocation(line: 738, column: 50, scope: !440, atomGroup: 20, atomRank: 2)
!458 = !DILocation(line: 738, column: 33, scope: !440)
!459 = !DILocation(line: 738, column: 31, scope: !440, atomGroup: 13, atomRank: 1)
!460 = !DILocation(line: 738, column: 13, scope: !441, atomGroup: 14, atomRank: 1)
!461 = distinct !{!461, !462, !463}
!462 = !DILocation(line: 738, column: 13, scope: !441)
!463 = !DILocation(line: 744, column: 13, scope: !441)
!464 = !DILocation(line: 737, column: 27, scope: !437)
!465 = !DILocation(line: 737, column: 39, scope: !437, atomGroup: 22, atomRank: 2)
!466 = !DILocation(line: 737, column: 22, scope: !437)
!467 = !DILocation(line: 737, column: 20, scope: !437, atomGroup: 10, atomRank: 1)
!468 = !DILocation(line: 737, column: 9, scope: !430, atomGroup: 11, atomRank: 1)
!469 = distinct !{!469, !470, !471}
!470 = !DILocation(line: 737, column: 9, scope: !430)
!471 = !DILocation(line: 745, column: 9, scope: !430)
!472 = !DILocation(line: 746, column: 12, scope: !430)
!473 = !DILocation(line: 746, column: 18, scope: !430)
!474 = !DILocation(line: 746, column: 18, scope: !430, atomGroup: 24, atomRank: 2)
!475 = !DILocation(line: 746, column: 18, scope: !430, atomGroup: 24, atomRank: 1)
!476 = !DILocation(line: 747, column: 5, scope: !430)
!477 = !DILocation(line: 748, column: 1, scope: !405, atomGroup: 25, atomRank: 1)
!478 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !28, file: !28, line: 72, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!479 = !DISubroutineType(types: !480)
!480 = !{!12, !3}
!481 = !DISubprogram(name: "Rand_IntRange", scope: !28, file: !28, line: 62, type: !482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!482 = !DISubroutineType(types: !483)
!483 = !{!3, !3, !3}
!484 = !DISubprogram(name: "BtlCharApi_GetDir", scope: !28, file: !28, line: 73, type: !485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!485 = !DISubroutineType(types: !486)
!486 = !{null, !3, !487}
!487 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!488 = distinct !DISubprogram(name: "EftOrbTail_Update", scope: !28, file: !28, line: 188, type: !489, scopeLine: 188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !491, keyInstructions: true)
!489 = !DISubroutineType(types: !490)
!490 = !{null, !229}
!491 = !{!492, !493, !494, !496, !497, !498}
!492 = !DILocalVariable(name: "task", arg: 1, scope: !488, file: !28, line: 188, type: !229)
!493 = !DILocalVariable(name: "w", scope: !488, file: !28, line: 189, type: !259)
!494 = !DILocalVariable(name: "arg", scope: !488, file: !28, line: 190, type: !495)
!495 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !247, size: 32)
!496 = !DILocalVariable(name: "prm", scope: !488, file: !28, line: 191, type: !58)
!497 = !DILocalVariable(name: "speed", scope: !488, file: !28, line: 192, type: !12)
!498 = !DILocalVariable(name: "i", scope: !488, file: !28, line: 193, type: !3)
!499 = !DILocation(line: 0, scope: !488)
!500 = !DILocation(line: 189, column: 43, scope: !488)
!501 = !DILocation(line: 189, column: 43, scope: !488, atomGroup: 1, atomRank: 2)
!502 = !DILocation(line: 190, column: 46, scope: !488, atomGroup: 2, atomRank: 2)
!503 = !DILocation(line: 191, column: 49, scope: !488, atomGroup: 3, atomRank: 2)
!504 = !DILocation(line: 195, column: 40, scope: !505)
!505 = distinct !DILexicalBlock(scope: !488, file: !28, line: 195, column: 9)
!506 = !DILocation(line: 195, column: 35, scope: !505)
!507 = !DILocation(line: 195, column: 10, scope: !505)
!508 = !DILocation(line: 195, column: 10, scope: !505, atomGroup: 5, atomRank: 2)
!509 = !DILocation(line: 195, column: 9, scope: !505, atomGroup: 5, atomRank: 1)
!510 = !DILocation(line: 196, column: 22, scope: !511)
!511 = distinct !DILexicalBlock(scope: !505, file: !28, line: 195, column: 51)
!512 = !DILocation(line: 196, column: 18, scope: !511)
!513 = !DILocation(line: 196, column: 31, scope: !511)
!514 = !DILocation(line: 196, column: 27, scope: !511)
!515 = !DILocation(line: 196, column: 40, scope: !511)
!516 = !DILocation(line: 196, column: 36, scope: !511)
!517 = !DILocation(line: 196, column: 9, scope: !511)
!518 = !DILocation(line: 197, column: 16, scope: !519)
!519 = distinct !DILexicalBlock(scope: !511, file: !28, line: 197, column: 13)
!520 = !DILocation(line: 197, column: 28, scope: !519)
!521 = !DILocation(line: 197, column: 22, scope: !519, atomGroup: 6, atomRank: 2)
!522 = !DILocation(line: 197, column: 22, scope: !519, atomGroup: 6, atomRank: 1)
!523 = !DILocation(line: 198, column: 32, scope: !524)
!524 = distinct !DILexicalBlock(scope: !519, file: !28, line: 197, column: 37)
!525 = !DILocation(line: 198, column: 46, scope: !524, atomGroup: 8, atomRank: 2)
!526 = !DILocation(line: 198, column: 22, scope: !524, atomGroup: 8, atomRank: 1)
!527 = !DILocation(line: 198, column: 80, scope: !524, atomGroup: 9, atomRank: 2)
!528 = !DILocation(line: 198, column: 66, scope: !524, atomGroup: 9, atomRank: 1)
!529 = !DILocation(line: 198, column: 66, scope: !524)
!530 = !DILocation(line: 198, column: 22, scope: !524, atomGroup: 7, atomRank: 2)
!531 = !DILocation(line: 199, column: 16, scope: !524)
!532 = !DILocation(line: 199, column: 21, scope: !524, atomGroup: 10, atomRank: 1)
!533 = !DILocation(line: 200, column: 28, scope: !524)
!534 = !DILocation(line: 200, column: 22, scope: !524, atomGroup: 11, atomRank: 2)
!535 = !DILocation(line: 200, column: 22, scope: !524, atomGroup: 11, atomRank: 1)
!536 = !DILocation(line: 201, column: 9, scope: !524)
!537 = !DILocation(line: 202, column: 46, scope: !538)
!538 = distinct !DILexicalBlock(scope: !511, file: !28, line: 202, column: 13)
!539 = !DILocation(line: 202, column: 41, scope: !538)
!540 = !DILocation(line: 202, column: 13, scope: !538)
!541 = !DILocation(line: 202, column: 13, scope: !538, atomGroup: 12, atomRank: 2)
!542 = !DILocation(line: 202, column: 13, scope: !538, atomGroup: 12, atomRank: 1)
!543 = !DILocation(line: 203, column: 21, scope: !544, atomGroup: 13, atomRank: 2)
!544 = distinct !DILexicalBlock(scope: !538, file: !28, line: 202, column: 54)
!545 = !DILocation(line: 204, column: 9, scope: !544)
!546 = !DILocation(line: 205, column: 46, scope: !547)
!547 = distinct !DILexicalBlock(scope: !538, file: !28, line: 204, column: 16)
!548 = !DILocation(line: 205, column: 41, scope: !547)
!549 = !DILocation(line: 205, column: 21, scope: !547, atomGroup: 14, atomRank: 2)
!550 = !DILocation(line: 206, column: 67, scope: !547)
!551 = !DILocation(line: 206, column: 62, scope: !547)
!552 = !DILocation(line: 206, column: 38, scope: !547)
!553 = !DILocation(line: 206, column: 22, scope: !547)
!554 = !DILocation(line: 206, column: 19, scope: !547, atomGroup: 15, atomRank: 2)
!555 = !DILocation(line: 0, scope: !538)
!556 = !DILocation(line: 208, column: 19, scope: !557, atomGroup: 16, atomRank: 2)
!557 = distinct !DILexicalBlock(scope: !511, file: !28, line: 208, column: 13)
!558 = !DILocation(line: 0, scope: !557)
!559 = !DILocation(line: 208, column: 19, scope: !557, atomGroup: 16, atomRank: 1)
!560 = !DILocation(line: 213, column: 9, scope: !511)
!561 = !DILocation(line: 214, column: 18, scope: !562)
!562 = distinct !DILexicalBlock(scope: !511, file: !28, line: 214, column: 13)
!563 = !DILocation(line: 214, column: 24, scope: !562)
!564 = !DILocation(line: 214, column: 24, scope: !562, atomGroup: 19, atomRank: 2)
!565 = !DILocation(line: 214, column: 13, scope: !562, atomGroup: 19, atomRank: 1)
!566 = !DILocation(line: 215, column: 26, scope: !567)
!567 = distinct !DILexicalBlock(scope: !568, file: !28, line: 215, column: 17)
!568 = distinct !DILexicalBlock(scope: !562, file: !28, line: 214, column: 44)
!569 = !DILocation(line: 215, column: 26, scope: !567, atomGroup: 20, atomRank: 2)
!570 = !DILocation(line: 215, column: 26, scope: !567, atomGroup: 20, atomRank: 1)
!571 = !DILocation(line: 216, column: 24, scope: !572)
!572 = distinct !DILexicalBlock(scope: !573, file: !28, line: 216, column: 21)
!573 = distinct !DILexicalBlock(scope: !567, file: !28, line: 215, column: 35)
!574 = !DILocation(line: 216, column: 39, scope: !572)
!575 = !DILocation(line: 216, column: 34, scope: !572, atomGroup: 21, atomRank: 2)
!576 = !DILocation(line: 216, column: 34, scope: !572, atomGroup: 21, atomRank: 1)
!577 = !DILocation(line: 217, column: 21, scope: !578, atomGroup: 163, atomRank: 1)
!578 = distinct !DILexicalBlock(scope: !572, file: !28, line: 216, column: 48)
!579 = !DILocation(line: 218, column: 25, scope: !580)
!580 = distinct !DILexicalBlock(scope: !581, file: !28, line: 217, column: 54)
!581 = distinct !DILexicalBlock(scope: !578, file: !28, line: 217, column: 21)
!582 = !DILocation(line: 217, column: 50, scope: !581, atomGroup: 25, atomRank: 2)
!583 = !DILocation(line: 217, column: 40, scope: !581)
!584 = !DILocation(line: 217, column: 37, scope: !581)
!585 = !DILocation(line: 217, column: 35, scope: !581, atomGroup: 23, atomRank: 1)
!586 = !DILocation(line: 217, column: 21, scope: !578, atomGroup: 24, atomRank: 1)
!587 = distinct !{!587, !588, !589}
!588 = !DILocation(line: 217, column: 21, scope: !578)
!589 = !DILocation(line: 219, column: 21, scope: !578)
!590 = !DILocation(line: 221, column: 24, scope: !591)
!591 = distinct !DILexicalBlock(scope: !573, file: !28, line: 221, column: 21)
!592 = !DILocation(line: 221, column: 30, scope: !591)
!593 = !DILocation(line: 221, column: 30, scope: !591, atomGroup: 27, atomRank: 2)
!594 = !DILocation(line: 221, column: 30, scope: !591, atomGroup: 27, atomRank: 1)
!595 = !DILocation(line: 222, column: 33, scope: !596)
!596 = distinct !DILexicalBlock(scope: !597, file: !28, line: 222, column: 25)
!597 = distinct !DILexicalBlock(scope: !591, file: !28, line: 221, column: 39)
!598 = !DILocation(line: 222, column: 25, scope: !596)
!599 = !DILocation(line: 222, column: 46, scope: !596)
!600 = !DILocation(line: 222, column: 41, scope: !596)
!601 = !DILocation(line: 222, column: 39, scope: !596)
!602 = !DILocation(line: 222, column: 59, scope: !596, atomGroup: 28, atomRank: 2)
!603 = !DILocation(line: 222, column: 59, scope: !596, atomGroup: 28, atomRank: 1)
!604 = !DILocation(line: 223, column: 46, scope: !605)
!605 = distinct !DILexicalBlock(scope: !606, file: !28, line: 223, column: 25)
!606 = distinct !DILexicalBlock(scope: !596, file: !28, line: 222, column: 65)
!607 = !DILocation(line: 223, column: 39, scope: !605, atomGroup: 164, atomRank: 1)
!608 = !DILocation(line: 223, column: 25, scope: !606, atomGroup: 165, atomRank: 1)
!609 = !DILocalVariable(name: "w", arg: 1, scope: !610, file: !28, line: 411, type: !324)
!610 = distinct !DISubprogram(name: "EftOrbTail_AddStreak", scope: !28, file: !28, line: 411, type: !406, scopeLine: 411, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !611, keyInstructions: true)
!611 = !{!609, !612}
!612 = !DILocalVariable(name: "p", scope: !610, file: !28, line: 412, type: !292)
!613 = !DILocation(line: 0, scope: !610, inlinedAt: !614)
!614 = distinct !DILocation(line: 224, column: 29, scope: !615)
!615 = distinct !DILexicalBlock(scope: !605, file: !28, line: 223, column: 64)
!616 = !DILocation(line: 414, column: 12, scope: !617, inlinedAt: !614)
!617 = distinct !DILexicalBlock(scope: !610, file: !28, line: 414, column: 9)
!618 = !DILocation(line: 414, column: 21, scope: !617, inlinedAt: !614, atomGroup: 1, atomRank: 2)
!619 = !DILocation(line: 414, column: 21, scope: !617, inlinedAt: !614, atomGroup: 1, atomRank: 1)
!620 = !DILocation(line: 646, column: 42, scope: !621, inlinedAt: !632)
!621 = distinct !DISubprogram(name: "EftOrbTail_AllocStreak", scope: !28, file: !28, line: 645, type: !622, scopeLine: 645, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !625, keyInstructions: true)
!622 = !DISubroutineType(types: !623)
!623 = !{!624}
!624 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 64)
!625 = !{!626, !627, !628, !629, !630}
!626 = !DILocalVariable(name: "mgr", scope: !621, file: !28, line: 646, type: !53)
!627 = !DILocalVariable(name: "next", scope: !621, file: !28, line: 647, type: !119)
!628 = !DILocalVariable(name: "i", scope: !621, file: !28, line: 648, type: !119)
!629 = !DILocalVariable(name: "start", scope: !621, file: !28, line: 649, type: !119)
!630 = !DILocalVariable(name: "p", scope: !631, file: !28, line: 658, type: !292)
!631 = distinct !DILexicalBlock(scope: !621, file: !28, line: 657, column: 8)
!632 = distinct !DILocation(line: 415, column: 13, scope: !633, inlinedAt: !614)
!633 = distinct !DILexicalBlock(scope: !617, file: !28, line: 414, column: 27)
!634 = !DILocation(line: 646, column: 55, scope: !621, inlinedAt: !632, atomGroup: 1, atomRank: 2)
!635 = !DILocation(line: 0, scope: !621, inlinedAt: !632)
!636 = !DILocation(line: 647, column: 21, scope: !621, inlinedAt: !632)
!637 = !DILocation(line: 647, column: 21, scope: !621, inlinedAt: !632, atomGroup: 2, atomRank: 2)
!638 = !DILocation(line: 651, column: 14, scope: !639, inlinedAt: !632, atomGroup: 3, atomRank: 2)
!639 = distinct !DILexicalBlock(scope: !621, file: !28, line: 651, column: 9)
!640 = !DILocation(line: 651, column: 14, scope: !639, inlinedAt: !632, atomGroup: 3, atomRank: 1)
!641 = !DILocation(line: 652, column: 25, scope: !642, inlinedAt: !632, atomGroup: 4, atomRank: 1)
!642 = distinct !DILexicalBlock(scope: !639, file: !28, line: 651, column: 22)
!643 = !DILocation(line: 654, column: 5, scope: !642, inlinedAt: !632)
!644 = !DILocation(line: 657, column: 5, scope: !621, inlinedAt: !632)
!645 = !DILocation(line: 658, column: 48, scope: !631, inlinedAt: !632, atomGroup: 8, atomRank: 2)
!646 = !DILocation(line: 0, scope: !631, inlinedAt: !632)
!647 = !DILocation(line: 660, column: 10, scope: !631, inlinedAt: !632, atomGroup: 9, atomRank: 2)
!648 = !DILocation(line: 661, column: 15, scope: !649, inlinedAt: !632, atomGroup: 10, atomRank: 2)
!649 = distinct !DILexicalBlock(scope: !631, file: !28, line: 661, column: 13)
!650 = !DILocation(line: 661, column: 15, scope: !649, inlinedAt: !632, atomGroup: 10, atomRank: 1)
!651 = !DILocation(line: 664, column: 16, scope: !652, inlinedAt: !632)
!652 = distinct !DILexicalBlock(scope: !631, file: !28, line: 664, column: 13)
!653 = !DILocation(line: 664, column: 22, scope: !652, inlinedAt: !632, atomGroup: 12, atomRank: 2)
!654 = !DILocation(line: 664, column: 22, scope: !652, inlinedAt: !632, atomGroup: 12, atomRank: 1)
!655 = !DILocation(line: 665, column: 29, scope: !656, inlinedAt: !632, atomGroup: 13, atomRank: 1)
!656 = distinct !DILexicalBlock(scope: !652, file: !28, line: 664, column: 28)
!657 = !DILocation(line: 666, column: 20, scope: !656, inlinedAt: !632, atomGroup: 14, atomRank: 2)
!658 = !DILocation(line: 668, column: 16, scope: !621, inlinedAt: !632, atomGroup: 15, atomRank: 1)
!659 = !DILocation(line: 668, column: 5, scope: !631, inlinedAt: !632, atomGroup: 16, atomRank: 1)
!660 = distinct !{!660, !644, !661}
!661 = !DILocation(line: 668, column: 24, scope: !621, inlinedAt: !632)
!662 = !DILocation(line: 415, column: 13, scope: !633, inlinedAt: !614, atomGroup: 2, atomRank: 2)
!663 = !DILocation(line: 416, column: 15, scope: !664, inlinedAt: !614, atomGroup: 3, atomRank: 2)
!664 = distinct !DILexicalBlock(scope: !633, file: !28, line: 416, column: 13)
!665 = !DILocation(line: 416, column: 15, scope: !664, inlinedAt: !614, atomGroup: 3, atomRank: 1)
!666 = !DILocation(line: 417, column: 13, scope: !667, inlinedAt: !614)
!667 = distinct !DILexicalBlock(scope: !664, file: !28, line: 416, column: 21)
!668 = !DILocation(line: 418, column: 16, scope: !667, inlinedAt: !614)
!669 = !DILocation(line: 418, column: 22, scope: !667, inlinedAt: !614, atomGroup: 4, atomRank: 1)
!670 = !DILocation(line: 419, column: 16, scope: !667, inlinedAt: !614)
!671 = !DILocation(line: 419, column: 21, scope: !667, inlinedAt: !614, atomGroup: 5, atomRank: 1)
!672 = !DILocation(line: 420, column: 16, scope: !667, inlinedAt: !614)
!673 = !DILocation(line: 420, column: 21, scope: !667, inlinedAt: !614, atomGroup: 6, atomRank: 1)
!674 = !DILocation(line: 421, column: 20, scope: !675, inlinedAt: !614)
!675 = distinct !DILexicalBlock(scope: !667, file: !28, line: 421, column: 17)
!676 = !DILocation(line: 421, column: 31, scope: !675, inlinedAt: !614, atomGroup: 7, atomRank: 2)
!677 = !DILocation(line: 421, column: 31, scope: !675, inlinedAt: !614, atomGroup: 7, atomRank: 1)
!678 = !DILocation(line: 422, column: 31, scope: !679, inlinedAt: !614, atomGroup: 8, atomRank: 1)
!679 = distinct !DILexicalBlock(scope: !675, file: !28, line: 421, column: 37)
!680 = !DILocation(line: 424, column: 13, scope: !679, inlinedAt: !614)
!681 = !DILocation(line: 425, column: 30, scope: !682, inlinedAt: !614, atomGroup: 10, atomRank: 2)
!682 = distinct !DILexicalBlock(scope: !675, file: !28, line: 424, column: 20)
!683 = !DILocation(line: 425, column: 25, scope: !682, inlinedAt: !614, atomGroup: 10, atomRank: 1)
!684 = !DILocation(line: 426, column: 32, scope: !682, inlinedAt: !614)
!685 = !DILocation(line: 426, column: 37, scope: !682, inlinedAt: !614, atomGroup: 11, atomRank: 1)
!686 = !DILocation(line: 0, scope: !675, inlinedAt: !614)
!687 = !DILocation(line: 223, column: 60, scope: !605, atomGroup: 32, atomRank: 2)
!688 = !DILocation(line: 223, column: 41, scope: !605)
!689 = !DILocation(line: 223, column: 39, scope: !605, atomGroup: 30, atomRank: 1)
!690 = !DILocation(line: 223, column: 25, scope: !606, atomGroup: 31, atomRank: 1)
!691 = distinct !{!691, !692, !693}
!692 = !DILocation(line: 223, column: 25, scope: !606)
!693 = !DILocation(line: 225, column: 25, scope: !606)
!694 = !DILocation(line: 229, column: 20, scope: !695)
!695 = distinct !DILexicalBlock(scope: !568, file: !28, line: 229, column: 17)
!696 = !DILocation(line: 229, column: 26, scope: !695)
!697 = !DILocation(line: 229, column: 26, scope: !695, atomGroup: 34, atomRank: 2)
!698 = !DILocation(line: 229, column: 26, scope: !695, atomGroup: 34, atomRank: 1)
!699 = !DILocation(line: 230, column: 39, scope: !700)
!700 = distinct !DILexicalBlock(scope: !695, file: !28, line: 229, column: 35)
!701 = !DILocation(line: 230, column: 17, scope: !700)
!702 = !DILocation(line: 231, column: 26, scope: !700)
!703 = !DILocation(line: 231, column: 26, scope: !700, atomGroup: 35, atomRank: 2)
!704 = !DILocation(line: 231, column: 26, scope: !700, atomGroup: 35, atomRank: 1)
!705 = !DILocation(line: 232, column: 13, scope: !700)
!706 = !DILocation(line: 234, column: 34, scope: !707)
!707 = distinct !DILexicalBlock(scope: !562, file: !28, line: 233, column: 16)
!708 = !DILocation(line: 234, column: 13, scope: !707)
!709 = !DILocation(line: 236, column: 32, scope: !511)
!710 = !DILocation(line: 236, column: 9, scope: !511)
!711 = !DILocation(line: 237, column: 9, scope: !511)
!712 = !DILocalVariable(name: "w", arg: 1, scope: !713, file: !28, line: 704, type: !324)
!713 = distinct !DISubprogram(name: "EftOrbTail_PollBurst", scope: !28, file: !28, line: 704, type: !406, scopeLine: 704, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !714, keyInstructions: true)
!714 = !{!712, !715}
!715 = !DILocalVariable(name: "i", scope: !713, file: !28, line: 705, type: !3)
!716 = !DILocation(line: 0, scope: !713, inlinedAt: !717)
!717 = distinct !DILocation(line: 238, column: 9, scope: !511)
!718 = !DILocation(line: 708, column: 25, scope: !719, inlinedAt: !717)
!719 = distinct !DILexicalBlock(scope: !720, file: !28, line: 707, column: 29)
!720 = distinct !DILexicalBlock(scope: !713, file: !28, line: 707, column: 5)
!721 = !DILocation(line: 708, column: 9, scope: !719, inlinedAt: !717)
!722 = !DILocation(line: 239, column: 12, scope: !511)
!723 = !DILocation(line: 239, column: 18, scope: !511)
!724 = !DILocation(line: 239, column: 18, scope: !511, atomGroup: 36, atomRank: 2)
!725 = !DILocation(line: 239, column: 18, scope: !511, atomGroup: 36, atomRank: 1)
!726 = !DILocation(line: 240, column: 5, scope: !511)
!727 = !DILocation(line: 241, column: 13, scope: !728)
!728 = distinct !DILexicalBlock(scope: !488, file: !28, line: 241, column: 9)
!729 = !DILocation(line: 241, column: 19, scope: !728)
!730 = !DILocation(line: 241, column: 19, scope: !728, atomGroup: 37, atomRank: 2)
!731 = !DILocation(line: 241, column: 28, scope: !728, atomGroup: 37, atomRank: 1)
!732 = !DILocation(line: 241, column: 34, scope: !728)
!733 = !DILocation(line: 241, column: 45, scope: !728, atomGroup: 38, atomRank: 2)
!734 = !DILocation(line: 241, column: 28, scope: !728, atomGroup: 38, atomRank: 1)
!735 = !DILocation(line: 242, column: 18, scope: !736, atomGroup: 39, atomRank: 2)
!736 = distinct !DILexicalBlock(scope: !728, file: !28, line: 241, column: 51)
!737 = !DILocation(line: 242, column: 18, scope: !736, atomGroup: 39, atomRank: 1)
!738 = !DILocation(line: 243, column: 5, scope: !736)
!739 = !DILocation(line: 244, column: 12, scope: !740)
!740 = distinct !DILexicalBlock(scope: !488, file: !28, line: 244, column: 9)
!741 = !DILocation(line: 244, column: 18, scope: !740)
!742 = !DILocation(line: 244, column: 18, scope: !740, atomGroup: 40, atomRank: 2)
!743 = !DILocation(line: 244, column: 18, scope: !740, atomGroup: 40, atomRank: 1)
!744 = !DILocation(line: 245, column: 9, scope: !745)
!745 = distinct !DILexicalBlock(scope: !740, file: !28, line: 244, column: 37)
!746 = !DILocation(line: 246, column: 16, scope: !747)
!747 = distinct !DILexicalBlock(scope: !745, file: !28, line: 246, column: 13)
!748 = !DILocation(line: 246, column: 22, scope: !747)
!749 = !DILocation(line: 246, column: 22, scope: !747, atomGroup: 41, atomRank: 2)
!750 = !DILocation(line: 246, column: 22, scope: !747, atomGroup: 41, atomRank: 1)
!751 = !DILocation(line: 250, column: 26, scope: !488)
!752 = !DILocalVariable(name: "w", arg: 1, scope: !753, file: !28, line: 763, type: !324)
!753 = distinct !DISubprogram(name: "EftOrbTail_UpdateTex", scope: !28, file: !28, line: 763, type: !406, scopeLine: 763, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !754, keyInstructions: true)
!754 = !{!752, !755, !756}
!755 = !DILocalVariable(name: "tex", scope: !753, file: !28, line: 764, type: !264)
!756 = !DILocalVariable(name: "tex0", scope: !757, file: !28, line: 768, type: !17)
!757 = distinct !DILexicalBlock(scope: !758, file: !28, line: 767, column: 47)
!758 = distinct !DILexicalBlock(scope: !759, file: !28, line: 767, column: 13)
!759 = distinct !DILexicalBlock(scope: !760, file: !28, line: 766, column: 19)
!760 = distinct !DILexicalBlock(scope: !753, file: !28, line: 766, column: 9)
!761 = !DILocation(line: 0, scope: !753, inlinedAt: !762)
!762 = distinct !DILocation(line: 250, column: 5, scope: !488)
!763 = !DILocation(line: 764, column: 40, scope: !753, inlinedAt: !762, atomGroup: 1, atomRank: 2)
!764 = !DILocation(line: 766, column: 13, scope: !760, inlinedAt: !762, atomGroup: 2, atomRank: 2)
!765 = !DILocation(line: 766, column: 13, scope: !760, inlinedAt: !762, atomGroup: 2, atomRank: 1)
!766 = !DILocation(line: 767, column: 20, scope: !758, inlinedAt: !762)
!767 = !DILocation(line: 767, column: 37, scope: !758, inlinedAt: !762)
!768 = !DILocation(line: 767, column: 34, scope: !758, inlinedAt: !762)
!769 = !DILocation(line: 767, column: 31, scope: !758, inlinedAt: !762)
!770 = !DILocation(line: 767, column: 26, scope: !758, inlinedAt: !762)
!771 = !DILocation(line: 767, column: 26, scope: !758, inlinedAt: !762, atomGroup: 3, atomRank: 2)
!772 = !DILocation(line: 767, column: 13, scope: !758, inlinedAt: !762, atomGroup: 3, atomRank: 1)
!773 = !DILocation(line: 768, column: 45, scope: !757, inlinedAt: !762)
!774 = !DILocation(line: 768, column: 24, scope: !757, inlinedAt: !762, atomGroup: 4, atomRank: 2)
!775 = !DILocation(line: 0, scope: !757, inlinedAt: !762)
!776 = !DILocation(line: 770, column: 46, scope: !757, inlinedAt: !762)
!777 = !DILocation(line: 770, column: 26, scope: !757, inlinedAt: !762)
!778 = !DILocation(line: 770, column: 55, scope: !757, inlinedAt: !762)
!779 = !DILocation(line: 770, column: 18, scope: !757, inlinedAt: !762, atomGroup: 5, atomRank: 2)
!780 = !DILocation(line: 771, column: 27, scope: !757, inlinedAt: !762)
!781 = !DILocation(line: 771, column: 13, scope: !757, inlinedAt: !762)
!782 = !DILocation(line: 771, column: 40, scope: !757, inlinedAt: !762, atomGroup: 6, atomRank: 1)
!783 = !DILocation(line: 772, column: 35, scope: !757, inlinedAt: !762)
!784 = !DILocation(line: 772, column: 32, scope: !757, inlinedAt: !762)
!785 = !DILocation(line: 772, column: 29, scope: !757, inlinedAt: !762)
!786 = !DILocation(line: 772, column: 24, scope: !757, inlinedAt: !762)
!787 = !DILocation(line: 772, column: 24, scope: !757, inlinedAt: !762, atomGroup: 7, atomRank: 2)
!788 = !DILocation(line: 772, column: 24, scope: !757, inlinedAt: !762, atomGroup: 7, atomRank: 1)
!789 = !DILocation(line: 773, column: 9, scope: !757, inlinedAt: !762)
!790 = !DILocation(line: 251, column: 1, scope: !488, atomGroup: 43, atomRank: 1)
!791 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !28, file: !28, line: 66, type: !482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!792 = !DISubprogram(name: "Vec3_Sub", scope: !28, file: !28, line: 43, type: !793, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!793 = !DISubroutineType(types: !794)
!794 = !{null, !487, !487, !487}
!795 = !DISubprogram(name: "BtlCharApi_IsInRushSequence", scope: !28, file: !28, line: 76, type: !796, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!796 = !DISubroutineType(types: !797)
!797 = !{!3, !3}
!798 = !DISubprogram(name: "Vec3_Length", scope: !28, file: !28, line: 46, type: !799, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!799 = !DISubroutineType(types: !800)
!800 = !{!12, !487}
!801 = !DISubprogram(name: "BtlCharApi_GetSpeed", scope: !28, file: !28, line: 74, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!802 = !DISubprogram(name: "BtlCharApi_GetFallSpeed", scope: !28, file: !28, line: 75, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!803 = !DISubprogram(name: "Vec3_Normalize", scope: !28, file: !28, line: 45, type: !804, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!804 = !DISubroutineType(types: !805)
!805 = !{null, !487, !487}
!806 = distinct !DISubprogram(name: "EftOrbTail_AddNode", scope: !28, file: !28, line: 291, type: !406, scopeLine: 291, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !807, keyInstructions: true)
!807 = !{!808, !809, !810, !811}
!808 = !DILocalVariable(name: "w", arg: 1, scope: !806, file: !28, line: 291, type: !324)
!809 = !DILocalVariable(name: "prm", scope: !806, file: !28, line: 292, type: !58)
!810 = !DILocalVariable(name: "pos", scope: !806, file: !28, line: 293, type: !7)
!811 = !DILocalVariable(name: "n", scope: !806, file: !28, line: 294, type: !188)
!812 = distinct !DIAssignID()
!813 = !DILocation(line: 0, scope: !806)
!814 = !DILocation(line: 292, column: 47, scope: !806)
!815 = !DILocation(line: 292, column: 51, scope: !806, atomGroup: 1, atomRank: 2)
!816 = !DILocation(line: 293, column: 5, scope: !806)
!817 = !DILocation(line: 293, column: 14, scope: !806, atomGroup: 2, atomRank: 1)
!818 = distinct !DIAssignID()
!819 = !DILocation(line: 296, column: 12, scope: !820)
!820 = distinct !DILexicalBlock(scope: !806, file: !28, line: 296, column: 9)
!821 = !DILocation(line: 296, column: 21, scope: !820, atomGroup: 3, atomRank: 2)
!822 = !DILocation(line: 0, scope: !820)
!823 = !DILocation(line: 296, column: 21, scope: !820, atomGroup: 3, atomRank: 1)
!824 = !DILocation(line: 297, column: 52, scope: !825)
!825 = distinct !DILexicalBlock(scope: !820, file: !28, line: 296, column: 27)
!826 = !DILocation(line: 297, column: 38, scope: !825)
!827 = !DILocation(line: 297, column: 64, scope: !825)
!828 = !DILocation(line: 297, column: 77, scope: !825)
!829 = !DILocation(line: 297, column: 57, scope: !825)
!830 = !DILocation(line: 297, column: 9, scope: !825)
!831 = !DILocation(line: 298, column: 5, scope: !825)
!832 = !DILocation(line: 299, column: 42, scope: !833)
!833 = distinct !DILexicalBlock(scope: !820, file: !28, line: 298, column: 12)
!834 = !DILocation(line: 299, column: 52, scope: !833)
!835 = !DILocation(line: 299, column: 68, scope: !833)
!836 = !DILocation(line: 299, column: 63, scope: !833)
!837 = !DILocation(line: 299, column: 9, scope: !833)
!838 = !DILocation(line: 384, column: 42, scope: !839, inlinedAt: !850)
!839 = distinct !DISubprogram(name: "EftOrbTail_AllocNode", scope: !28, file: !28, line: 383, type: !840, scopeLine: 383, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !843, keyInstructions: true)
!840 = !DISubroutineType(types: !841)
!841 = !{!842}
!842 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !130, size: 64)
!843 = !{!844, !845, !846, !847, !848}
!844 = !DILocalVariable(name: "mgr", scope: !839, file: !28, line: 384, type: !53)
!845 = !DILocalVariable(name: "next", scope: !839, file: !28, line: 385, type: !119)
!846 = !DILocalVariable(name: "i", scope: !839, file: !28, line: 386, type: !119)
!847 = !DILocalVariable(name: "start", scope: !839, file: !28, line: 387, type: !119)
!848 = !DILocalVariable(name: "n", scope: !849, file: !28, line: 396, type: !188)
!849 = distinct !DILexicalBlock(scope: !839, file: !28, line: 395, column: 8)
!850 = distinct !DILocation(line: 301, column: 9, scope: !806)
!851 = !DILocation(line: 384, column: 55, scope: !839, inlinedAt: !850, atomGroup: 1, atomRank: 2)
!852 = !DILocation(line: 0, scope: !839, inlinedAt: !850)
!853 = !DILocation(line: 385, column: 21, scope: !839, inlinedAt: !850)
!854 = !DILocation(line: 385, column: 21, scope: !839, inlinedAt: !850, atomGroup: 2, atomRank: 2)
!855 = !DILocation(line: 389, column: 14, scope: !856, inlinedAt: !850, atomGroup: 3, atomRank: 2)
!856 = distinct !DILexicalBlock(scope: !839, file: !28, line: 389, column: 9)
!857 = !DILocation(line: 389, column: 14, scope: !856, inlinedAt: !850, atomGroup: 3, atomRank: 1)
!858 = !DILocation(line: 390, column: 23, scope: !859, inlinedAt: !850, atomGroup: 4, atomRank: 1)
!859 = distinct !DILexicalBlock(scope: !856, file: !28, line: 389, column: 22)
!860 = !DILocation(line: 392, column: 5, scope: !859, inlinedAt: !850)
!861 = !DILocation(line: 395, column: 5, scope: !839, inlinedAt: !850)
!862 = !DILocation(line: 396, column: 46, scope: !849, inlinedAt: !850, atomGroup: 8, atomRank: 2)
!863 = !DILocation(line: 0, scope: !849, inlinedAt: !850)
!864 = !DILocation(line: 398, column: 10, scope: !849, inlinedAt: !850, atomGroup: 9, atomRank: 2)
!865 = !DILocation(line: 399, column: 15, scope: !866, inlinedAt: !850, atomGroup: 10, atomRank: 2)
!866 = distinct !DILexicalBlock(scope: !849, file: !28, line: 399, column: 13)
!867 = !DILocation(line: 399, column: 15, scope: !866, inlinedAt: !850, atomGroup: 10, atomRank: 1)
!868 = !DILocation(line: 402, column: 16, scope: !869, inlinedAt: !850)
!869 = distinct !DILexicalBlock(scope: !849, file: !28, line: 402, column: 13)
!870 = !DILocation(line: 402, column: 21, scope: !869, inlinedAt: !850, atomGroup: 12, atomRank: 2)
!871 = !DILocation(line: 402, column: 21, scope: !869, inlinedAt: !850, atomGroup: 12, atomRank: 1)
!872 = !DILocation(line: 403, column: 27, scope: !873, inlinedAt: !850, atomGroup: 13, atomRank: 1)
!873 = distinct !DILexicalBlock(scope: !869, file: !28, line: 402, column: 27)
!874 = !DILocation(line: 404, column: 20, scope: !873, inlinedAt: !850, atomGroup: 14, atomRank: 2)
!875 = !DILocation(line: 406, column: 16, scope: !839, inlinedAt: !850, atomGroup: 15, atomRank: 1)
!876 = !DILocation(line: 406, column: 5, scope: !849, inlinedAt: !850, atomGroup: 16, atomRank: 1)
!877 = distinct !{!877, !861, !878}
!878 = !DILocation(line: 406, column: 24, scope: !839, inlinedAt: !850)
!879 = !DILocation(line: 301, column: 9, scope: !806, atomGroup: 4, atomRank: 2)
!880 = !DILocation(line: 302, column: 11, scope: !881, atomGroup: 5, atomRank: 2)
!881 = distinct !DILexicalBlock(scope: !806, file: !28, line: 302, column: 9)
!882 = !DILocation(line: 302, column: 11, scope: !881, atomGroup: 5, atomRank: 1)
!883 = !DILocation(line: 303, column: 9, scope: !884)
!884 = distinct !DILexicalBlock(scope: !881, file: !28, line: 302, column: 17)
!885 = !DILocalVariable(name: "node", arg: 1, scope: !886, file: !28, line: 323, type: !842)
!886 = distinct !DISubprogram(name: "EftOrbTail_SetNodePos", scope: !28, file: !28, line: 323, type: !887, scopeLine: 323, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !889, keyInstructions: true)
!887 = !DISubroutineType(types: !888)
!888 = !{null, !842, !324, !7}
!889 = !{!885, !890, !891}
!890 = !DILocalVariable(name: "w", arg: 2, scope: !886, file: !28, line: 323, type: !324)
!891 = !DILocalVariable(name: "pos", arg: 3, scope: !886, file: !28, line: 323, type: !7)
!892 = !DILocation(line: 0, scope: !886, inlinedAt: !893)
!893 = distinct !DILocation(line: 303, column: 9, scope: !884)
!894 = !DILocation(line: 324, column: 22, scope: !886, inlinedAt: !893)
!895 = !DILocation(line: 324, column: 5, scope: !886, inlinedAt: !893)
!896 = !DILocation(line: 304, column: 12, scope: !884)
!897 = !DILocation(line: 304, column: 17, scope: !884, atomGroup: 6, atomRank: 1)
!898 = !DILocation(line: 305, column: 12, scope: !884)
!899 = !DILocation(line: 305, column: 17, scope: !884, atomGroup: 7, atomRank: 1)
!900 = !DILocation(line: 306, column: 12, scope: !884)
!901 = !DILocation(line: 306, column: 17, scope: !884, atomGroup: 8, atomRank: 1)
!902 = !DILocation(line: 307, column: 16, scope: !903)
!903 = distinct !DILexicalBlock(scope: !884, file: !28, line: 307, column: 13)
!904 = !DILocation(line: 307, column: 25, scope: !903, atomGroup: 9, atomRank: 2)
!905 = !DILocation(line: 307, column: 25, scope: !903, atomGroup: 9, atomRank: 1)
!906 = !DILocation(line: 308, column: 25, scope: !907, atomGroup: 10, atomRank: 1)
!907 = distinct !DILexicalBlock(scope: !903, file: !28, line: 307, column: 31)
!908 = !DILocation(line: 310, column: 9, scope: !907)
!909 = !DILocation(line: 311, column: 26, scope: !910, atomGroup: 12, atomRank: 2)
!910 = distinct !DILexicalBlock(scope: !903, file: !28, line: 310, column: 16)
!911 = !DILocation(line: 311, column: 21, scope: !910, atomGroup: 12, atomRank: 1)
!912 = !DILocation(line: 312, column: 26, scope: !910)
!913 = !DILocation(line: 312, column: 31, scope: !910, atomGroup: 13, atomRank: 1)
!914 = !DILocation(line: 0, scope: !903)
!915 = !DILocation(line: 315, column: 12, scope: !884)
!916 = !DILocation(line: 315, column: 21, scope: !884)
!917 = !DILocation(line: 315, column: 21, scope: !884, atomGroup: 15, atomRank: 2)
!918 = !DILocation(line: 315, column: 21, scope: !884, atomGroup: 15, atomRank: 1)
!919 = !DILocation(line: 316, column: 5, scope: !884)
!920 = !DILocation(line: 317, column: 12, scope: !921)
!921 = distinct !DILexicalBlock(scope: !806, file: !28, line: 317, column: 9)
!922 = !DILocation(line: 317, column: 21, scope: !921, atomGroup: 16, atomRank: 2)
!923 = !DILocation(line: 317, column: 26, scope: !921, atomGroup: 16, atomRank: 1)
!924 = !DILocation(line: 317, column: 42, scope: !921)
!925 = !DILocation(line: 317, column: 47, scope: !921, atomGroup: 17, atomRank: 2)
!926 = !DILocation(line: 317, column: 26, scope: !921, atomGroup: 17, atomRank: 1)
!927 = !DILocation(line: 318, column: 12, scope: !928)
!928 = distinct !DILexicalBlock(scope: !921, file: !28, line: 317, column: 53)
!929 = !DILocation(line: 318, column: 18, scope: !928)
!930 = !DILocation(line: 318, column: 18, scope: !928, atomGroup: 18, atomRank: 2)
!931 = !DILocation(line: 318, column: 18, scope: !928, atomGroup: 18, atomRank: 1)
!932 = !DILocation(line: 319, column: 5, scope: !928)
!933 = !DILocation(line: 320, column: 1, scope: !806)
!934 = !DILocation(line: 320, column: 1, scope: !806, atomGroup: 19, atomRank: 1)
!935 = !DILocation(line: 0, scope: !610)
!936 = !DILocation(line: 414, column: 12, scope: !617)
!937 = !DILocation(line: 414, column: 21, scope: !617, atomGroup: 1, atomRank: 2)
!938 = !DILocation(line: 414, column: 21, scope: !617, atomGroup: 1, atomRank: 1)
!939 = !DILocation(line: 646, column: 42, scope: !621, inlinedAt: !940)
!940 = distinct !DILocation(line: 415, column: 13, scope: !633)
!941 = !DILocation(line: 646, column: 55, scope: !621, inlinedAt: !940, atomGroup: 1, atomRank: 2)
!942 = !DILocation(line: 0, scope: !621, inlinedAt: !940)
!943 = !DILocation(line: 647, column: 21, scope: !621, inlinedAt: !940)
!944 = !DILocation(line: 647, column: 21, scope: !621, inlinedAt: !940, atomGroup: 2, atomRank: 2)
!945 = !DILocation(line: 651, column: 14, scope: !639, inlinedAt: !940, atomGroup: 3, atomRank: 2)
!946 = !DILocation(line: 651, column: 14, scope: !639, inlinedAt: !940, atomGroup: 3, atomRank: 1)
!947 = !DILocation(line: 652, column: 25, scope: !642, inlinedAt: !940, atomGroup: 4, atomRank: 1)
!948 = !DILocation(line: 654, column: 5, scope: !642, inlinedAt: !940)
!949 = !DILocation(line: 657, column: 5, scope: !621, inlinedAt: !940)
!950 = !DILocation(line: 658, column: 48, scope: !631, inlinedAt: !940, atomGroup: 8, atomRank: 2)
!951 = !DILocation(line: 0, scope: !631, inlinedAt: !940)
!952 = !DILocation(line: 660, column: 10, scope: !631, inlinedAt: !940, atomGroup: 9, atomRank: 2)
!953 = !DILocation(line: 661, column: 15, scope: !649, inlinedAt: !940, atomGroup: 10, atomRank: 2)
!954 = !DILocation(line: 661, column: 15, scope: !649, inlinedAt: !940, atomGroup: 10, atomRank: 1)
!955 = !DILocation(line: 664, column: 16, scope: !652, inlinedAt: !940)
!956 = !DILocation(line: 664, column: 22, scope: !652, inlinedAt: !940, atomGroup: 12, atomRank: 2)
!957 = !DILocation(line: 664, column: 22, scope: !652, inlinedAt: !940, atomGroup: 12, atomRank: 1)
!958 = !DILocation(line: 665, column: 29, scope: !656, inlinedAt: !940, atomGroup: 13, atomRank: 1)
!959 = !DILocation(line: 666, column: 20, scope: !656, inlinedAt: !940, atomGroup: 14, atomRank: 2)
!960 = !DILocation(line: 668, column: 16, scope: !621, inlinedAt: !940, atomGroup: 15, atomRank: 1)
!961 = !DILocation(line: 668, column: 5, scope: !631, inlinedAt: !940, atomGroup: 16, atomRank: 1)
!962 = distinct !{!962, !949, !963}
!963 = !DILocation(line: 668, column: 24, scope: !621, inlinedAt: !940)
!964 = !DILocation(line: 415, column: 13, scope: !633, atomGroup: 2, atomRank: 2)
!965 = !DILocation(line: 416, column: 15, scope: !664, atomGroup: 3, atomRank: 2)
!966 = !DILocation(line: 416, column: 15, scope: !664, atomGroup: 3, atomRank: 1)
!967 = !DILocation(line: 417, column: 13, scope: !667)
!968 = !DILocation(line: 418, column: 16, scope: !667)
!969 = !DILocation(line: 418, column: 22, scope: !667, atomGroup: 4, atomRank: 1)
!970 = !DILocation(line: 419, column: 16, scope: !667)
!971 = !DILocation(line: 419, column: 21, scope: !667, atomGroup: 5, atomRank: 1)
!972 = !DILocation(line: 420, column: 16, scope: !667)
!973 = !DILocation(line: 420, column: 21, scope: !667, atomGroup: 6, atomRank: 1)
!974 = !DILocation(line: 421, column: 20, scope: !675)
!975 = !DILocation(line: 421, column: 31, scope: !675, atomGroup: 7, atomRank: 2)
!976 = !DILocation(line: 421, column: 31, scope: !675, atomGroup: 7, atomRank: 1)
!977 = !DILocation(line: 422, column: 31, scope: !679, atomGroup: 8, atomRank: 1)
!978 = !DILocation(line: 423, column: 20, scope: !679)
!979 = !DILocation(line: 423, column: 31, scope: !679, atomGroup: 9, atomRank: 1)
!980 = !DILocation(line: 424, column: 13, scope: !679)
!981 = !DILocation(line: 425, column: 30, scope: !682)
!982 = !DILocation(line: 425, column: 30, scope: !682, atomGroup: 10, atomRank: 2)
!983 = !DILocation(line: 425, column: 25, scope: !682, atomGroup: 10, atomRank: 1)
!984 = !DILocation(line: 426, column: 32, scope: !682)
!985 = !DILocation(line: 426, column: 37, scope: !682, atomGroup: 11, atomRank: 1)
!986 = !DILocation(line: 427, column: 31, scope: !682, atomGroup: 12, atomRank: 1)
!987 = !DILocation(line: 431, column: 1, scope: !610, atomGroup: 13, atomRank: 1)
!988 = distinct !DISubprogram(name: "EftOrbTail_StartBurst", scope: !28, file: !28, line: 673, type: !406, scopeLine: 673, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !989, keyInstructions: true)
!989 = !{!990, !991, !1005, !1006, !1007, !1008, !1010}
!990 = !DILocalVariable(name: "w", arg: 1, scope: !988, file: !28, line: 673, type: !324)
!991 = !DILocalVariable(name: "arg", scope: !988, file: !28, line: 674, type: !992)
!992 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOrbBurstArg", file: !28, line: 97, baseType: !993)
!993 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOrbBurstArg", file: !28, line: 86, size: 512, elements: !994)
!994 = !{!995, !996, !997, !998, !999, !1000, !1001, !1002, !1003, !1004}
!995 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !993, file: !28, line: 87, baseType: !7, size: 128, align: 128)
!996 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !993, file: !28, line: 88, baseType: !7, size: 128, align: 128, offset: 128)
!997 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !993, file: !28, line: 89, baseType: !3, size: 32, offset: 256)
!998 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !993, file: !28, line: 90, baseType: !3, size: 32, offset: 288)
!999 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !993, file: !28, line: 91, baseType: !12, size: 32, offset: 320)
!1000 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !993, file: !28, line: 92, baseType: !12, size: 32, offset: 352)
!1001 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !993, file: !28, line: 93, baseType: !264, size: 32, offset: 384)
!1002 = !DIDerivedType(tag: DW_TAG_member, name: "image", scope: !993, file: !28, line: 94, baseType: !125, size: 32, offset: 416)
!1003 = !DIDerivedType(tag: DW_TAG_member, name: "palette", scope: !993, file: !28, line: 95, baseType: !125, size: 32, offset: 448)
!1004 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !993, file: !28, line: 96, baseType: !3, size: 32, offset: 480)
!1005 = !DILocalVariable(name: "src", scope: !988, file: !28, line: 675, type: !495)
!1006 = !DILocalVariable(name: "prm", scope: !988, file: !28, line: 676, type: !58)
!1007 = !DILocalVariable(name: "i", scope: !988, file: !28, line: 677, type: !3)
!1008 = !DILocalVariable(name: "init", scope: !1009, file: !28, line: 680, type: !992)
!1009 = distinct !DILexicalBlock(scope: !988, file: !28, line: 679, column: 5)
!1010 = !DILocalVariable(name: "pos", scope: !1011, file: !28, line: 686, type: !7)
!1011 = distinct !DILexicalBlock(scope: !988, file: !28, line: 685, column: 5)
!1012 = distinct !DIAssignID()
!1013 = !DILocation(line: 0, scope: !988)
!1014 = distinct !DIAssignID()
!1015 = !DILocation(line: 0, scope: !1009)
!1016 = distinct !DIAssignID()
!1017 = distinct !DIAssignID()
!1018 = !DILocation(line: 0, scope: !1011)
!1019 = !DILocation(line: 674, column: 5, scope: !988)
!1020 = !DILocation(line: 675, column: 46, scope: !988, atomGroup: 1, atomRank: 3)
!1021 = !DILocation(line: 675, column: 42, scope: !988, atomGroup: 1, atomRank: 2)
!1022 = !DILocation(line: 676, column: 49, scope: !988, atomGroup: 2, atomRank: 2)
!1023 = !DILocation(line: 680, column: 24, scope: !1009, atomGroup: 3, atomRank: 1)
!1024 = distinct !DIAssignID()
!1025 = !DILocation(line: 683, column: 15, scope: !1009, atomGroup: 5, atomRank: 1)
!1026 = distinct !DIAssignID()
!1027 = !DILocation(line: 682, column: 27, scope: !1009)
!1028 = !DILocation(line: 682, column: 27, scope: !1009, atomGroup: 4, atomRank: 3)
!1029 = !DILocation(line: 682, column: 22, scope: !1009, atomGroup: 4, atomRank: 2)
!1030 = distinct !DIAssignID()
!1031 = distinct !DIAssignID()
!1032 = distinct !DIAssignID()
!1033 = distinct !DIAssignID()
!1034 = distinct !DIAssignID()
!1035 = !DILocation(line: 686, column: 9, scope: !1011)
!1036 = !DILocation(line: 686, column: 18, scope: !1011, atomGroup: 6, atomRank: 1)
!1037 = distinct !DIAssignID()
!1038 = !DILocation(line: 688, column: 9, scope: !1011, atomGroup: 125, atomRank: 1)
!1039 = !DILocation(line: 689, column: 25, scope: !1040)
!1040 = distinct !DILexicalBlock(scope: !1041, file: !28, line: 688, column: 33)
!1041 = distinct !DILexicalBlock(scope: !1011, file: !28, line: 688, column: 9)
!1042 = !DILocation(line: 689, column: 38, scope: !1040)
!1043 = !DILocation(line: 689, column: 43, scope: !1040)
!1044 = !DILocation(line: 689, column: 25, scope: !1040, atomGroup: 10, atomRank: 2)
!1045 = !DILocation(line: 689, column: 23, scope: !1040, atomGroup: 10, atomRank: 1)
!1046 = distinct !DIAssignID()
!1047 = !DILocation(line: 690, column: 40, scope: !1040)
!1048 = !DILocation(line: 690, column: 45, scope: !1040)
!1049 = !DILocation(line: 690, column: 63, scope: !1040)
!1050 = !DILocation(line: 690, column: 27, scope: !1040)
!1051 = !DILocation(line: 690, column: 27, scope: !1040, atomGroup: 11, atomRank: 2)
!1052 = !DILocation(line: 690, column: 25, scope: !1040, atomGroup: 11, atomRank: 1)
!1053 = distinct !DIAssignID()
!1054 = !DILocation(line: 691, column: 24, scope: !1040)
!1055 = !DILocation(line: 691, column: 47, scope: !1040)
!1056 = !DILocation(line: 691, column: 42, scope: !1040, atomGroup: 12, atomRank: 2)
!1057 = !DILocation(line: 691, column: 22, scope: !1040, atomGroup: 12, atomRank: 1)
!1058 = distinct !DIAssignID()
!1059 = !DILocation(line: 692, column: 24, scope: !1040)
!1060 = !DILocation(line: 692, column: 42, scope: !1040, atomGroup: 13, atomRank: 2)
!1061 = !DILocation(line: 692, column: 22, scope: !1040, atomGroup: 13, atomRank: 1)
!1062 = distinct !DIAssignID()
!1063 = !DILocation(line: 693, column: 37, scope: !1040)
!1064 = !DILocation(line: 693, column: 42, scope: !1040)
!1065 = !DILocation(line: 693, column: 24, scope: !1040, atomGroup: 14, atomRank: 2)
!1066 = !DILocation(line: 693, column: 21, scope: !1040, atomGroup: 14, atomRank: 1)
!1067 = distinct !DIAssignID()
!1068 = !DILocation(line: 694, column: 27, scope: !1040, atomGroup: 15, atomRank: 3)
!1069 = !DILocation(line: 694, column: 27, scope: !1040, atomGroup: 15, atomRank: 2)
!1070 = !DILocation(line: 694, column: 13, scope: !1040)
!1071 = !DILocation(line: 694, column: 25, scope: !1040, atomGroup: 15, atomRank: 1)
!1072 = !DILocation(line: 695, column: 56, scope: !1040)
!1073 = !DILocation(line: 695, column: 72, scope: !1040)
!1074 = !DILocation(line: 695, column: 67, scope: !1040)
!1075 = !DILocation(line: 695, column: 13, scope: !1040)
!1076 = !DILocation(line: 696, column: 28, scope: !1040)
!1077 = !DILocation(line: 696, column: 13, scope: !1040)
!1078 = !DILocation(line: 697, column: 28, scope: !1040)
!1079 = !DILocation(line: 697, column: 13, scope: !1040)
!1080 = !DILocation(line: 698, column: 32, scope: !1040)
!1081 = !DILocation(line: 698, column: 46, scope: !1040)
!1082 = !DILocation(line: 698, column: 59, scope: !1040)
!1083 = !DILocation(line: 698, column: 64, scope: !1040)
!1084 = !DILocation(line: 698, column: 45, scope: !1040)
!1085 = !DILocation(line: 698, column: 13, scope: !1040)
!1086 = !DILocation(line: 688, column: 29, scope: !1041, atomGroup: 16, atomRank: 2)
!1087 = !DILocation(line: 688, column: 23, scope: !1041, atomGroup: 8, atomRank: 1)
!1088 = !DILocation(line: 688, column: 9, scope: !1011, atomGroup: 9, atomRank: 1)
!1089 = distinct !{!1089, !1090, !1091}
!1090 = !DILocation(line: 688, column: 9, scope: !1011)
!1091 = !DILocation(line: 699, column: 9, scope: !1011)
!1092 = !DILocation(line: 700, column: 5, scope: !988)
!1093 = !DILocation(line: 701, column: 1, scope: !988)
!1094 = !DILocation(line: 701, column: 1, scope: !988, atomGroup: 18, atomRank: 1)
!1095 = distinct !DISubprogram(name: "EftOrbTail_StopBurst", scope: !28, file: !28, line: 713, type: !406, scopeLine: 713, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1096, keyInstructions: true)
!1096 = !{!1097, !1098}
!1097 = !DILocalVariable(name: "w", arg: 1, scope: !1095, file: !28, line: 713, type: !324)
!1098 = !DILocalVariable(name: "i", scope: !1095, file: !28, line: 714, type: !3)
!1099 = !DILocation(line: 0, scope: !1095)
!1100 = !DILocation(line: 717, column: 29, scope: !1101)
!1101 = distinct !DILexicalBlock(scope: !1102, file: !28, line: 717, column: 13)
!1102 = distinct !DILexicalBlock(scope: !1103, file: !28, line: 716, column: 29)
!1103 = distinct !DILexicalBlock(scope: !1095, file: !28, line: 716, column: 5)
!1104 = !DILocation(line: 717, column: 13, scope: !1101)
!1105 = !DILocation(line: 717, column: 13, scope: !1101, atomGroup: 4, atomRank: 2)
!1106 = !DILocation(line: 717, column: 13, scope: !1101, atomGroup: 4, atomRank: 1)
!1107 = !DILocation(line: 718, column: 26, scope: !1108)
!1108 = distinct !DILexicalBlock(scope: !1101, file: !28, line: 717, column: 43)
!1109 = !DILocation(line: 718, column: 13, scope: !1108)
!1110 = !DILocation(line: 719, column: 9, scope: !1108)
!1111 = !DILocation(line: 720, column: 25, scope: !1112, atomGroup: 5, atomRank: 1)
!1112 = distinct !DILexicalBlock(scope: !1101, file: !28, line: 719, column: 16)
!1113 = !DILocation(line: 717, column: 13, scope: !1101, atomGroup: 128, atomRank: 2)
!1114 = !DILocation(line: 717, column: 13, scope: !1101, atomGroup: 128, atomRank: 1)
!1115 = !DILocation(line: 720, column: 25, scope: !1112, atomGroup: 129, atomRank: 1)
!1116 = !DILocation(line: 717, column: 13, scope: !1101, atomGroup: 133, atomRank: 2)
!1117 = !DILocation(line: 717, column: 13, scope: !1101, atomGroup: 133, atomRank: 1)
!1118 = !DILocation(line: 720, column: 25, scope: !1112, atomGroup: 134, atomRank: 1)
!1119 = !DILocation(line: 723, column: 1, scope: !1095, atomGroup: 8, atomRank: 1)
!1120 = distinct !DISubprogram(name: "EftOrbTail_UpdateNodes", scope: !28, file: !28, line: 329, type: !406, scopeLine: 329, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1121, keyInstructions: true)
!1121 = !{!1122, !1123, !1124, !1125, !1126, !1127}
!1122 = !DILocalVariable(name: "w", arg: 1, scope: !1120, file: !28, line: 329, type: !324)
!1123 = !DILocalVariable(name: "prm", scope: !1120, file: !28, line: 330, type: !58)
!1124 = !DILocalVariable(name: "d", scope: !1120, file: !28, line: 331, type: !7)
!1125 = !DILocalVariable(name: "t", scope: !1120, file: !28, line: 332, type: !7)
!1126 = !DILocalVariable(name: "n", scope: !1120, file: !28, line: 333, type: !188)
!1127 = !DILocalVariable(name: "len", scope: !1120, file: !28, line: 334, type: !12)
!1128 = distinct !DIAssignID()
!1129 = !DILocation(line: 0, scope: !1120)
!1130 = distinct !DIAssignID()
!1131 = !DILocation(line: 330, column: 47, scope: !1120)
!1132 = !DILocation(line: 330, column: 51, scope: !1120, atomGroup: 1, atomRank: 2)
!1133 = !DILocation(line: 331, column: 5, scope: !1120)
!1134 = !DILocation(line: 331, column: 14, scope: !1120, atomGroup: 2, atomRank: 1)
!1135 = distinct !DIAssignID()
!1136 = !DILocation(line: 332, column: 5, scope: !1120)
!1137 = !DILocation(line: 332, column: 14, scope: !1120, atomGroup: 3, atomRank: 1)
!1138 = distinct !DIAssignID()
!1139 = !DILocation(line: 336, column: 12, scope: !1140)
!1140 = distinct !DILexicalBlock(scope: !1120, file: !28, line: 336, column: 9)
!1141 = !DILocation(line: 336, column: 21, scope: !1140, atomGroup: 5, atomRank: 2)
!1142 = !DILocation(line: 336, column: 21, scope: !1140, atomGroup: 5, atomRank: 1)
!1143 = !DILocation(line: 337, column: 37, scope: !1144)
!1144 = distinct !DILexicalBlock(scope: !1140, file: !28, line: 336, column: 27)
!1145 = !DILocation(line: 337, column: 23, scope: !1144)
!1146 = !DILocation(line: 337, column: 46, scope: !1144)
!1147 = !DILocation(line: 337, column: 55, scope: !1144)
!1148 = !DILocation(line: 337, column: 65, scope: !1144)
!1149 = !DILocation(line: 337, column: 81, scope: !1144)
!1150 = !DILocation(line: 337, column: 76, scope: !1144)
!1151 = !DILocation(line: 337, column: 9, scope: !1144)
!1152 = !DILocation(line: 339, column: 17, scope: !1120, atomGroup: 6, atomRank: 2)
!1153 = !DILocation(line: 339, column: 29, scope: !1154, atomGroup: 138, atomRank: 1)
!1154 = distinct !DILexicalBlock(scope: !1120, file: !28, line: 339, column: 5)
!1155 = !DILocation(line: 339, column: 5, scope: !1120, atomGroup: 139, atomRank: 1)
!1156 = !DILocation(line: 340, column: 16, scope: !1157)
!1157 = distinct !DILexicalBlock(scope: !1158, file: !28, line: 340, column: 13)
!1158 = distinct !DILexicalBlock(scope: !1154, file: !28, line: 339, column: 48)
!1159 = !DILocation(line: 340, column: 21, scope: !1157, atomGroup: 9, atomRank: 2)
!1160 = !DILocation(line: 340, column: 21, scope: !1157, atomGroup: 9, atomRank: 1)
!1161 = !DILocation(line: 341, column: 36, scope: !1162)
!1162 = distinct !DILexicalBlock(scope: !1157, file: !28, line: 340, column: 27)
!1163 = !DILocation(line: 341, column: 26, scope: !1162)
!1164 = !DILocation(line: 341, column: 45, scope: !1162)
!1165 = !DILocation(line: 341, column: 41, scope: !1162)
!1166 = !DILocation(line: 341, column: 13, scope: !1162)
!1167 = !DILocation(line: 342, column: 19, scope: !1162, atomGroup: 10, atomRank: 2)
!1168 = !DILocation(line: 343, column: 21, scope: !1169, atomGroup: 11, atomRank: 2)
!1169 = distinct !DILexicalBlock(scope: !1162, file: !28, line: 343, column: 17)
!1170 = !DILocation(line: 343, column: 21, scope: !1169, atomGroup: 11, atomRank: 1)
!1171 = !DILocation(line: 344, column: 17, scope: !1172)
!1172 = distinct !DILexicalBlock(scope: !1169, file: !28, line: 343, column: 31)
!1173 = !DILocation(line: 345, column: 28, scope: !1174)
!1174 = distinct !DILexicalBlock(scope: !1172, file: !28, line: 345, column: 21)
!1175 = !DILocation(line: 345, column: 41, scope: !1174)
!1176 = !DILocation(line: 345, column: 36, scope: !1174)
!1177 = !DILocation(line: 345, column: 47, scope: !1174, atomGroup: 12, atomRank: 2)
!1178 = !DILocation(line: 345, column: 21, scope: !1174, atomGroup: 12, atomRank: 1)
!1179 = !DILocation(line: 346, column: 21, scope: !1180)
!1180 = distinct !DILexicalBlock(scope: !1174, file: !28, line: 345, column: 55)
!1181 = !DILocation(line: 347, column: 17, scope: !1180)
!1182 = !DILocation(line: 348, column: 21, scope: !1183)
!1183 = distinct !DILexicalBlock(scope: !1174, file: !28, line: 347, column: 24)
!1184 = !DILocation(line: 351, column: 17, scope: !1185)
!1185 = distinct !DILexicalBlock(scope: !1169, file: !28, line: 350, column: 20)
!1186 = !DILocation(line: 353, column: 34, scope: !1162)
!1187 = !DILocation(line: 353, column: 40, scope: !1162)
!1188 = !DILocation(line: 353, column: 30, scope: !1162)
!1189 = !DILocation(line: 353, column: 13, scope: !1162)
!1190 = !DILocation(line: 354, column: 39, scope: !1162)
!1191 = !DILocation(line: 354, column: 54, scope: !1162)
!1192 = !DILocation(line: 354, column: 32, scope: !1162)
!1193 = !DILocation(line: 354, column: 13, scope: !1162)
!1194 = !DILocation(line: 355, column: 26, scope: !1162)
!1195 = !DILocation(line: 355, column: 32, scope: !1162)
!1196 = !DILocation(line: 355, column: 22, scope: !1162)
!1197 = !DILocation(line: 355, column: 13, scope: !1162)
!1198 = !DILocation(line: 339, column: 42, scope: !1154, atomGroup: 13, atomRank: 2)
!1199 = !DILocation(line: 339, column: 29, scope: !1154, atomGroup: 7, atomRank: 1)
!1200 = !DILocation(line: 339, column: 5, scope: !1120, atomGroup: 8, atomRank: 1)
!1201 = distinct !{!1201, !1202, !1203}
!1202 = !DILocation(line: 339, column: 5, scope: !1120)
!1203 = !DILocation(line: 357, column: 5, scope: !1120)
!1204 = !DILocation(line: 358, column: 8, scope: !1120)
!1205 = !DILocation(line: 358, column: 17, scope: !1120, atomGroup: 147, atomRank: 1)
!1206 = !DILocation(line: 359, column: 5, scope: !1120, atomGroup: 141, atomRank: 1)
!1207 = !DILocation(line: 359, column: 17, scope: !1120, atomGroup: 16, atomRank: 2)
!1208 = !DILocation(line: 358, column: 17, scope: !1120, atomGroup: 15, atomRank: 1)
!1209 = !DILocation(line: 359, column: 29, scope: !1210, atomGroup: 140, atomRank: 1)
!1210 = distinct !DILexicalBlock(scope: !1120, file: !28, line: 359, column: 5)
!1211 = !DILocation(line: 360, column: 16, scope: !1212)
!1212 = distinct !DILexicalBlock(scope: !1213, file: !28, line: 360, column: 13)
!1213 = distinct !DILexicalBlock(scope: !1210, file: !28, line: 359, column: 48)
!1214 = !DILocation(line: 360, column: 21, scope: !1212, atomGroup: 19, atomRank: 2)
!1215 = !DILocation(line: 360, column: 21, scope: !1212, atomGroup: 19, atomRank: 1)
!1216 = !DILocation(line: 362, column: 23, scope: !1217)
!1217 = distinct !DILexicalBlock(scope: !1212, file: !28, line: 362, column: 20)
!1218 = !DILocation(line: 362, column: 28, scope: !1217, atomGroup: 20, atomRank: 2)
!1219 = !DILocation(line: 362, column: 28, scope: !1217, atomGroup: 20, atomRank: 1)
!1220 = !DILocation(line: 0, scope: !1212)
!1221 = !DILocation(line: 365, column: 18, scope: !1213, atomGroup: 21, atomRank: 2)
!1222 = !DILocation(line: 365, column: 12, scope: !1213)
!1223 = !DILocation(line: 365, column: 16, scope: !1213, atomGroup: 21, atomRank: 1)
!1224 = !DILocation(line: 366, column: 21, scope: !1213)
!1225 = !DILocation(line: 366, column: 21, scope: !1213, atomGroup: 22, atomRank: 2)
!1226 = !DILocation(line: 366, column: 21, scope: !1213, atomGroup: 22, atomRank: 1)
!1227 = !DILocation(line: 367, column: 16, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !1213, file: !28, line: 367, column: 13)
!1229 = !DILocation(line: 367, column: 20, scope: !1228, atomGroup: 23, atomRank: 2)
!1230 = !DILocation(line: 367, column: 20, scope: !1228, atomGroup: 23, atomRank: 1)
!1231 = !DILocation(line: 368, column: 13, scope: !1232)
!1232 = distinct !DILexicalBlock(scope: !1228, file: !28, line: 367, column: 30)
!1233 = !DILocation(line: 369, column: 56, scope: !1232)
!1234 = !DILocation(line: 369, column: 53, scope: !1232)
!1235 = !DILocation(line: 369, column: 42, scope: !1232)
!1236 = !DILocation(line: 369, column: 24, scope: !1232, atomGroup: 24, atomRank: 2)
!1237 = !DILocation(line: 369, column: 16, scope: !1232)
!1238 = !DILocation(line: 369, column: 22, scope: !1232, atomGroup: 24, atomRank: 1)
!1239 = !DILocation(line: 370, column: 54, scope: !1232)
!1240 = !DILocation(line: 370, column: 59, scope: !1232)
!1241 = !DILocation(line: 370, column: 40, scope: !1232)
!1242 = !DILocation(line: 370, column: 22, scope: !1232, atomGroup: 25, atomRank: 2)
!1243 = !DILocation(line: 371, column: 9, scope: !1232)
!1244 = !DILocation(line: 371, column: 23, scope: !1245)
!1245 = distinct !DILexicalBlock(scope: !1228, file: !28, line: 371, column: 20)
!1246 = !DILocation(line: 371, column: 28, scope: !1245, atomGroup: 26, atomRank: 2)
!1247 = !DILocation(line: 371, column: 28, scope: !1245, atomGroup: 26, atomRank: 1)
!1248 = !DILocation(line: 372, column: 33, scope: !1249)
!1249 = distinct !DILexicalBlock(scope: !1245, file: !28, line: 371, column: 34)
!1250 = !DILocation(line: 372, column: 33, scope: !1249, atomGroup: 27, atomRank: 2)
!1251 = !DILocation(line: 372, column: 16, scope: !1249)
!1252 = !DILocation(line: 372, column: 22, scope: !1249, atomGroup: 27, atomRank: 1)
!1253 = !DILocation(line: 373, column: 31, scope: !1249)
!1254 = !DILocation(line: 373, column: 31, scope: !1249, atomGroup: 28, atomRank: 2)
!1255 = !DILocation(line: 374, column: 9, scope: !1249)
!1256 = !DILocation(line: 0, scope: !1228)
!1257 = !DILocation(line: 375, column: 27, scope: !1213)
!1258 = !DILocation(line: 375, column: 9, scope: !1213)
!1259 = !DILocation(line: 376, column: 42, scope: !1213)
!1260 = !DILocation(line: 376, column: 9, scope: !1213)
!1261 = !DILocation(line: 377, column: 42, scope: !1213)
!1262 = !DILocation(line: 377, column: 9, scope: !1213)
!1263 = !DILocation(line: 378, column: 47, scope: !1213)
!1264 = !DILocation(line: 378, column: 19, scope: !1213)
!1265 = !DILocation(line: 378, column: 64, scope: !1213)
!1266 = !DILocation(line: 378, column: 60, scope: !1213)
!1267 = !DILocation(line: 378, column: 9, scope: !1213)
!1268 = !DILocation(line: 359, column: 42, scope: !1210, atomGroup: 29, atomRank: 2)
!1269 = !DILocation(line: 359, column: 29, scope: !1210, atomGroup: 17, atomRank: 1)
!1270 = !DILocation(line: 359, column: 5, scope: !1120, atomGroup: 18, atomRank: 1)
!1271 = distinct !{!1271, !1272, !1273}
!1272 = !DILocation(line: 359, column: 5, scope: !1120)
!1273 = !DILocation(line: 379, column: 5, scope: !1120)
!1274 = !DILocation(line: 380, column: 1, scope: !1120)
!1275 = !DILocation(line: 380, column: 1, scope: !1120, atomGroup: 31, atomRank: 1)
!1276 = distinct !DISubprogram(name: "EftOrbTail_UpdateStreaks", scope: !28, file: !28, line: 479, type: !406, scopeLine: 479, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1277, keyInstructions: true)
!1277 = !{!1278, !1279, !1280, !1281, !1282, !1283, !1284, !1285, !1286, !1287, !1288, !1291}
!1278 = !DILocalVariable(name: "w", arg: 1, scope: !1276, file: !28, line: 479, type: !324)
!1279 = !DILocalVariable(name: "arg", scope: !1276, file: !28, line: 480, type: !495)
!1280 = !DILocalVariable(name: "gap", scope: !1276, file: !28, line: 481, type: !3)
!1281 = !DILocalVariable(name: "prm", scope: !1276, file: !28, line: 482, type: !58)
!1282 = !DILocalVariable(name: "col", scope: !1276, file: !28, line: 483, type: !93)
!1283 = !DILocalVariable(name: "v", scope: !1276, file: !28, line: 484, type: !7)
!1284 = !DILocalVariable(name: "p", scope: !1276, file: !28, line: 485, type: !292)
!1285 = !DILocalVariable(name: "fadeIn", scope: !1276, file: !28, line: 487, type: !12)
!1286 = !DILocalVariable(name: "fadeOut", scope: !1276, file: !28, line: 488, type: !12)
!1287 = !DILocalVariable(name: "tailFade", scope: !1276, file: !28, line: 489, type: !12)
!1288 = !DILocalVariable(name: "t", scope: !1289, file: !28, line: 492, type: !12)
!1289 = distinct !DILexicalBlock(scope: !1290, file: !28, line: 491, column: 50)
!1290 = distinct !DILexicalBlock(scope: !1276, file: !28, line: 491, column: 5)
!1291 = !DILocalVariable(name: "rest", scope: !1292, file: !28, line: 510, type: !12)
!1292 = distinct !DILexicalBlock(scope: !1293, file: !28, line: 509, column: 41)
!1293 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 509, column: 13)
!1294 = distinct !DIAssignID()
!1295 = !DILocation(line: 0, scope: !1276)
!1296 = !DILocation(line: 480, column: 46, scope: !1276, atomGroup: 1, atomRank: 3)
!1297 = !DILocation(line: 480, column: 42, scope: !1276, atomGroup: 1, atomRank: 2)
!1298 = !DILocation(line: 482, column: 49, scope: !1276, atomGroup: 3, atomRank: 2)
!1299 = !DILocation(line: 483, column: 49, scope: !1276)
!1300 = !DILocation(line: 483, column: 49, scope: !1276, atomGroup: 4, atomRank: 2)
!1301 = !DILocation(line: 484, column: 5, scope: !1276)
!1302 = !DILocation(line: 484, column: 14, scope: !1276, atomGroup: 5, atomRank: 1)
!1303 = distinct !DIAssignID()
!1304 = !DILocation(line: 491, column: 17, scope: !1276)
!1305 = !DILocation(line: 491, column: 17, scope: !1276, atomGroup: 8, atomRank: 2)
!1306 = !DILocation(line: 491, column: 31, scope: !1290, atomGroup: 150, atomRank: 1)
!1307 = !DILocation(line: 491, column: 5, scope: !1276, atomGroup: 151, atomRank: 1)
!1308 = !DILocation(line: 492, column: 20, scope: !1289)
!1309 = !DILocation(line: 492, column: 29, scope: !1289)
!1310 = !DILocation(line: 492, column: 24, scope: !1289, atomGroup: 11, atomRank: 2)
!1311 = !DILocation(line: 0, scope: !1289)
!1312 = !DILocation(line: 494, column: 16, scope: !1289, atomGroup: 12, atomRank: 2)
!1313 = !DILocation(line: 494, column: 16, scope: !1289, atomGroup: 12, atomRank: 1)
!1314 = !DILocation(line: 495, column: 22, scope: !1315)
!1315 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 495, column: 13)
!1316 = !DILocation(line: 495, column: 15, scope: !1315, atomGroup: 13, atomRank: 2)
!1317 = !DILocation(line: 0, scope: !1315)
!1318 = !DILocation(line: 495, column: 15, scope: !1315, atomGroup: 13, atomRank: 1)
!1319 = !DILocation(line: 502, column: 22, scope: !1320)
!1320 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 502, column: 13)
!1321 = !DILocation(line: 502, column: 15, scope: !1320, atomGroup: 18, atomRank: 2)
!1322 = !DILocation(line: 0, scope: !1320)
!1323 = !DILocation(line: 507, column: 28, scope: !1289)
!1324 = !DILocation(line: 507, column: 24, scope: !1289)
!1325 = !DILocation(line: 507, column: 9, scope: !1289)
!1326 = !DILocation(line: 508, column: 22, scope: !1289)
!1327 = !DILocation(line: 508, column: 18, scope: !1289)
!1328 = !DILocation(line: 508, column: 9, scope: !1289)
!1329 = !DILocation(line: 509, column: 16, scope: !1293)
!1330 = !DILocation(line: 509, column: 22, scope: !1293)
!1331 = !DILocation(line: 509, column: 38, scope: !1293)
!1332 = !DILocation(line: 509, column: 26, scope: !1293, atomGroup: 21, atomRank: 2)
!1333 = !DILocation(line: 509, column: 26, scope: !1293, atomGroup: 21, atomRank: 1)
!1334 = !DILocation(line: 510, column: 35, scope: !1292, atomGroup: 22, atomRank: 2)
!1335 = !DILocation(line: 0, scope: !1292)
!1336 = !DILocation(line: 512, column: 26, scope: !1337)
!1337 = distinct !DILexicalBlock(scope: !1292, file: !28, line: 512, column: 17)
!1338 = !DILocation(line: 512, column: 31, scope: !1337, atomGroup: 23, atomRank: 2)
!1339 = !DILocation(line: 512, column: 31, scope: !1337, atomGroup: 23, atomRank: 1)
!1340 = !DILocation(line: 513, column: 36, scope: !1341)
!1341 = distinct !DILexicalBlock(scope: !1342, file: !28, line: 513, column: 21)
!1342 = distinct !DILexicalBlock(scope: !1337, file: !28, line: 512, column: 37)
!1343 = !DILocation(line: 513, column: 40, scope: !1341, atomGroup: 24, atomRank: 2)
!1344 = !DILocation(line: 513, column: 40, scope: !1341, atomGroup: 24, atomRank: 1)
!1345 = !DILocation(line: 517, column: 48, scope: !1346, atomGroup: 27, atomRank: 1)
!1346 = distinct !DILexicalBlock(scope: !1347, file: !28, line: 517, column: 29)
!1347 = distinct !DILexicalBlock(scope: !1348, file: !28, line: 514, column: 30)
!1348 = distinct !DILexicalBlock(scope: !1349, file: !28, line: 514, column: 21)
!1349 = distinct !DILexicalBlock(scope: !1341, file: !28, line: 513, column: 49)
!1350 = !DILocation(line: 515, column: 44, scope: !1347, atomGroup: 25, atomRank: 2)
!1351 = !DILocation(line: 515, column: 44, scope: !1347)
!1352 = !DILocation(line: 515, column: 33, scope: !1347, atomGroup: 25, atomRank: 1)
!1353 = !DILocation(line: 516, column: 45, scope: !1347)
!1354 = !DILocation(line: 516, column: 33, scope: !1347, atomGroup: 26, atomRank: 2)
!1355 = !DILocation(line: 516, column: 33, scope: !1347, atomGroup: 26, atomRank: 1)
!1356 = !DILocation(line: 517, column: 38, scope: !1346)
!1357 = !DILocation(line: 517, column: 43, scope: !1346, atomGroup: 27, atomRank: 2)
!1358 = !DILocation(line: 517, column: 66, scope: !1346)
!1359 = !DILocation(line: 517, column: 71, scope: !1346, atomGroup: 28, atomRank: 2)
!1360 = !DILocation(line: 517, column: 48, scope: !1346, atomGroup: 28, atomRank: 1)
!1361 = !DILocation(line: 518, column: 38, scope: !1362)
!1362 = distinct !DILexicalBlock(scope: !1346, file: !28, line: 517, column: 77)
!1363 = !DILocation(line: 518, column: 38, scope: !1362, atomGroup: 29, atomRank: 2)
!1364 = !DILocation(line: 518, column: 38, scope: !1362, atomGroup: 29, atomRank: 1)
!1365 = !DILocation(line: 519, column: 25, scope: !1362)
!1366 = !DILocation(line: 520, column: 38, scope: !1367)
!1367 = distinct !DILexicalBlock(scope: !1347, file: !28, line: 520, column: 29)
!1368 = !DILocation(line: 520, column: 42, scope: !1367, atomGroup: 30, atomRank: 2)
!1369 = !DILocation(line: 520, column: 42, scope: !1367, atomGroup: 30, atomRank: 1)
!1370 = !DILocation(line: 521, column: 34, scope: !1371, atomGroup: 31, atomRank: 2)
!1371 = distinct !DILexicalBlock(scope: !1367, file: !28, line: 520, column: 51)
!1372 = !DILocation(line: 525, column: 38, scope: !1373)
!1373 = distinct !DILexicalBlock(scope: !1347, file: !28, line: 525, column: 29)
!1374 = !DILocation(line: 525, column: 43, scope: !1373, atomGroup: 33, atomRank: 2)
!1375 = !DILocation(line: 525, column: 43, scope: !1373, atomGroup: 33, atomRank: 1)
!1376 = !DILocation(line: 530, column: 29, scope: !1377, atomGroup: 36, atomRank: 1)
!1377 = distinct !DILexicalBlock(scope: !1341, file: !28, line: 529, column: 24)
!1378 = !DILocation(line: 531, column: 41, scope: !1377)
!1379 = !DILocation(line: 531, column: 24, scope: !1377)
!1380 = !DILocation(line: 531, column: 29, scope: !1377)
!1381 = !DILocation(line: 531, column: 29, scope: !1377, atomGroup: 37, atomRank: 2)
!1382 = !DILocation(line: 533, column: 25, scope: !1342)
!1383 = !DILocation(line: 533, column: 20, scope: !1342)
!1384 = !DILocation(line: 533, column: 25, scope: !1342, atomGroup: 38, atomRank: 2)
!1385 = !DILocation(line: 533, column: 25, scope: !1342, atomGroup: 38, atomRank: 1)
!1386 = !DILocation(line: 534, column: 17, scope: !1342)
!1387 = !DILocation(line: 537, column: 34, scope: !1289)
!1388 = !DILocation(line: 535, column: 13, scope: !1342)
!1389 = !DILocation(line: 537, column: 25, scope: !1289)
!1390 = !DILocation(line: 537, column: 21, scope: !1289)
!1391 = !DILocation(line: 537, column: 30, scope: !1289)
!1392 = !DILocation(line: 537, column: 9, scope: !1289)
!1393 = !DILocation(line: 539, column: 16, scope: !1394)
!1394 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 539, column: 13)
!1395 = !DILocation(line: 539, column: 32, scope: !1394)
!1396 = !DILocation(line: 539, column: 25, scope: !1394)
!1397 = !DILocation(line: 539, column: 41, scope: !1394, atomGroup: 39, atomRank: 2)
!1398 = !DILocation(line: 539, column: 41, scope: !1394, atomGroup: 39, atomRank: 1)
!1399 = !DILocation(line: 540, column: 45, scope: !1400)
!1400 = distinct !DILexicalBlock(scope: !1394, file: !28, line: 539, column: 51)
!1401 = !DILocation(line: 540, column: 87, scope: !1400)
!1402 = !DILocation(line: 540, column: 82, scope: !1400)
!1403 = !DILocation(line: 540, column: 65, scope: !1400)
!1404 = !DILocation(line: 540, column: 50, scope: !1400)
!1405 = !DILocation(line: 540, column: 95, scope: !1400, atomGroup: 41, atomRank: 2)
!1406 = !DILocation(line: 540, column: 41, scope: !1400, atomGroup: 41, atomRank: 1)
!1407 = !DILocation(line: 540, column: 129, scope: !1400, atomGroup: 42, atomRank: 2)
!1408 = !DILocation(line: 540, column: 115, scope: !1400, atomGroup: 42, atomRank: 1)
!1409 = !DILocation(line: 540, column: 115, scope: !1400)
!1410 = !DILocation(line: 540, column: 41, scope: !1400)
!1411 = !DILocation(line: 540, column: 38, scope: !1400, atomGroup: 40, atomRank: 2)
!1412 = !DILocation(line: 541, column: 9, scope: !1400)
!1413 = !DILocation(line: 0, scope: !1394)
!1414 = !DILocation(line: 544, column: 16, scope: !1415)
!1415 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 544, column: 13)
!1416 = !DILocation(line: 544, column: 22, scope: !1415)
!1417 = !DILocation(line: 544, column: 22, scope: !1415, atomGroup: 44, atomRank: 2)
!1418 = !DILocation(line: 544, column: 22, scope: !1415, atomGroup: 44, atomRank: 1)
!1419 = !DILocation(line: 545, column: 16, scope: !1420)
!1420 = distinct !DILexicalBlock(scope: !1415, file: !28, line: 544, column: 31)
!1421 = !DILocation(line: 545, column: 22, scope: !1420)
!1422 = !DILocation(line: 545, column: 22, scope: !1420, atomGroup: 45, atomRank: 2)
!1423 = !DILocation(line: 545, column: 22, scope: !1420, atomGroup: 45, atomRank: 1)
!1424 = !DILocation(line: 546, column: 20, scope: !1425)
!1425 = distinct !DILexicalBlock(scope: !1420, file: !28, line: 546, column: 17)
!1426 = !DILocation(line: 546, column: 30, scope: !1425, atomGroup: 46, atomRank: 2)
!1427 = !DILocation(line: 546, column: 30, scope: !1425, atomGroup: 46, atomRank: 1)
!1428 = !DILocation(line: 547, column: 26, scope: !1429, atomGroup: 47, atomRank: 1)
!1429 = distinct !DILexicalBlock(scope: !1425, file: !28, line: 546, column: 43)
!1430 = !DILocation(line: 548, column: 13, scope: !1429)
!1431 = !DILocation(line: 550, column: 19, scope: !1432)
!1432 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 550, column: 13)
!1433 = !DILocation(line: 550, column: 34, scope: !1432, atomGroup: 48, atomRank: 1)
!1434 = !DILocation(line: 551, column: 16, scope: !1435)
!1435 = distinct !DILexicalBlock(scope: !1432, file: !28, line: 550, column: 59)
!1436 = !DILocation(line: 551, column: 22, scope: !1435)
!1437 = !DILocation(line: 551, column: 22, scope: !1435, atomGroup: 50, atomRank: 2)
!1438 = !DILocation(line: 551, column: 22, scope: !1435, atomGroup: 50, atomRank: 1)
!1439 = !DILocation(line: 552, column: 9, scope: !1435)
!1440 = !DILocation(line: 553, column: 16, scope: !1441)
!1441 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 553, column: 13)
!1442 = !DILocation(line: 553, column: 22, scope: !1441)
!1443 = !DILocation(line: 553, column: 27, scope: !1441, atomGroup: 51, atomRank: 2)
!1444 = !DILocation(line: 553, column: 32, scope: !1441, atomGroup: 51, atomRank: 1)
!1445 = !DILocation(line: 553, column: 50, scope: !1441)
!1446 = !DILocation(line: 553, column: 55, scope: !1441, atomGroup: 52, atomRank: 2)
!1447 = !DILocation(line: 553, column: 32, scope: !1441, atomGroup: 52, atomRank: 1)
!1448 = !DILocation(line: 556, column: 16, scope: !1449)
!1449 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 556, column: 13)
!1450 = !DILocation(line: 554, column: 16, scope: !1451)
!1451 = distinct !DILexicalBlock(scope: !1441, file: !28, line: 553, column: 61)
!1452 = !DILocation(line: 554, column: 22, scope: !1451)
!1453 = !DILocation(line: 554, column: 22, scope: !1451, atomGroup: 53, atomRank: 2)
!1454 = !DILocation(line: 554, column: 22, scope: !1451, atomGroup: 53, atomRank: 1)
!1455 = !DILocation(line: 555, column: 9, scope: !1451)
!1456 = !DILocation(line: 556, column: 22, scope: !1449)
!1457 = !DILocation(line: 556, column: 22, scope: !1449, atomGroup: 54, atomRank: 2)
!1458 = !DILocation(line: 556, column: 22, scope: !1449, atomGroup: 54, atomRank: 1)
!1459 = !DILocation(line: 557, column: 20, scope: !1460)
!1460 = distinct !DILexicalBlock(scope: !1461, file: !28, line: 557, column: 17)
!1461 = distinct !DILexicalBlock(scope: !1449, file: !28, line: 556, column: 30)
!1462 = !DILocation(line: 557, column: 31, scope: !1460, atomGroup: 55, atomRank: 2)
!1463 = !DILocation(line: 557, column: 31, scope: !1460, atomGroup: 55, atomRank: 1)
!1464 = !DILocation(line: 558, column: 32, scope: !1465)
!1465 = distinct !DILexicalBlock(scope: !1460, file: !28, line: 557, column: 41)
!1466 = !DILocation(line: 558, column: 40, scope: !1465)
!1467 = !DILocation(line: 558, column: 57, scope: !1465, atomGroup: 57, atomRank: 2)
!1468 = !DILocation(line: 558, column: 28, scope: !1465, atomGroup: 57, atomRank: 1)
!1469 = !DILocation(line: 558, column: 91, scope: !1465, atomGroup: 58, atomRank: 2)
!1470 = !DILocation(line: 558, column: 77, scope: !1465, atomGroup: 58, atomRank: 1)
!1471 = !DILocation(line: 558, column: 77, scope: !1465)
!1472 = !DILocation(line: 0, scope: !1449)
!1473 = !DILocation(line: 565, column: 16, scope: !1474)
!1474 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 565, column: 13)
!1475 = !DILocation(line: 565, column: 26, scope: !1474, atomGroup: 61, atomRank: 2)
!1476 = !DILocation(line: 565, column: 26, scope: !1474, atomGroup: 61, atomRank: 1)
!1477 = !DILocation(line: 566, column: 27, scope: !1478)
!1478 = distinct !DILexicalBlock(scope: !1474, file: !28, line: 565, column: 36)
!1479 = !DILocation(line: 566, column: 34, scope: !1478)
!1480 = !DILocation(line: 566, column: 50, scope: !1478, atomGroup: 63, atomRank: 2)
!1481 = !DILocation(line: 566, column: 23, scope: !1478, atomGroup: 63, atomRank: 1)
!1482 = !DILocation(line: 566, column: 84, scope: !1478, atomGroup: 64, atomRank: 2)
!1483 = !DILocation(line: 566, column: 70, scope: !1478, atomGroup: 64, atomRank: 1)
!1484 = !DILocation(line: 566, column: 70, scope: !1478)
!1485 = !DILocation(line: 0, scope: !1474)
!1486 = !DILocation(line: 570, column: 22, scope: !1487, atomGroup: 66, atomRank: 1)
!1487 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 570, column: 13)
!1488 = !DILocation(line: 571, column: 20, scope: !1489)
!1489 = distinct !DILexicalBlock(scope: !1490, file: !28, line: 571, column: 17)
!1490 = distinct !DILexicalBlock(scope: !1487, file: !28, line: 570, column: 30)
!1491 = !DILocation(line: 571, column: 28, scope: !1489, atomGroup: 67, atomRank: 2)
!1492 = !DILocation(line: 571, column: 28, scope: !1489, atomGroup: 67, atomRank: 1)
!1493 = !DILocation(line: 572, column: 28, scope: !1494, atomGroup: 68, atomRank: 2)
!1494 = distinct !DILexicalBlock(scope: !1489, file: !28, line: 571, column: 38)
!1495 = !DILocation(line: 572, column: 28, scope: !1494, atomGroup: 68, atomRank: 1)
!1496 = !DILocation(line: 573, column: 13, scope: !1494)
!1497 = !DILocation(line: 574, column: 23, scope: !1498)
!1498 = distinct !DILexicalBlock(scope: !1487, file: !28, line: 574, column: 20)
!1499 = !DILocation(line: 574, column: 30, scope: !1498, atomGroup: 69, atomRank: 2)
!1500 = !DILocation(line: 574, column: 30, scope: !1498, atomGroup: 69, atomRank: 1)
!1501 = !DILocation(line: 575, column: 23, scope: !1502, atomGroup: 70, atomRank: 2)
!1502 = distinct !DILexicalBlock(scope: !1498, file: !28, line: 574, column: 46)
!1503 = !DILocation(line: 575, column: 23, scope: !1502, atomGroup: 70, atomRank: 1)
!1504 = !DILocation(line: 576, column: 9, scope: !1502)
!1505 = !DILocation(line: 577, column: 41, scope: !1289)
!1506 = !DILocation(line: 577, column: 36, scope: !1289)
!1507 = !DILocation(line: 577, column: 48, scope: !1289)
!1508 = !DILocation(line: 577, column: 55, scope: !1289)
!1509 = !DILocation(line: 577, column: 50, scope: !1289)
!1510 = !DILocation(line: 577, column: 78, scope: !1289)
!1511 = !DILocation(line: 577, column: 61, scope: !1289)
!1512 = !DILocation(line: 577, column: 83, scope: !1289)
!1513 = !DILocation(line: 577, column: 92, scope: !1289)
!1514 = !DILocation(line: 577, column: 102, scope: !1289, atomGroup: 71, atomRank: 2)
!1515 = !DILocation(line: 577, column: 18, scope: !1289)
!1516 = !DILocation(line: 577, column: 20, scope: !1289, atomGroup: 71, atomRank: 1)
!1517 = !DILocation(line: 578, column: 24, scope: !1518, atomGroup: 72, atomRank: 2)
!1518 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 578, column: 13)
!1519 = !DILocation(line: 578, column: 34, scope: !1518, atomGroup: 72, atomRank: 1)
!1520 = !DILocation(line: 578, column: 40, scope: !1518)
!1521 = !DILocation(line: 578, column: 45, scope: !1518, atomGroup: 73, atomRank: 2)
!1522 = !DILocation(line: 578, column: 34, scope: !1518, atomGroup: 73, atomRank: 1)
!1523 = !DILocation(line: 579, column: 22, scope: !1524, atomGroup: 74, atomRank: 2)
!1524 = distinct !DILexicalBlock(scope: !1518, file: !28, line: 578, column: 56)
!1525 = !DILocation(line: 579, column: 22, scope: !1524, atomGroup: 74, atomRank: 1)
!1526 = !DILocation(line: 580, column: 24, scope: !1527, atomGroup: 75, atomRank: 2)
!1527 = distinct !DILexicalBlock(scope: !1524, file: !28, line: 580, column: 17)
!1528 = !DILocation(line: 580, column: 24, scope: !1527, atomGroup: 75, atomRank: 1)
!1529 = !DILocation(line: 581, column: 26, scope: !1530, atomGroup: 76, atomRank: 2)
!1530 = distinct !DILexicalBlock(scope: !1527, file: !28, line: 580, column: 34)
!1531 = !DILocation(line: 582, column: 13, scope: !1530)
!1532 = !DILocation(line: 584, column: 22, scope: !1533, atomGroup: 77, atomRank: 2)
!1533 = distinct !DILexicalBlock(scope: !1518, file: !28, line: 583, column: 16)
!1534 = !DILocation(line: 0, scope: !1518)
!1535 = !DILocation(line: 586, column: 34, scope: !1536, atomGroup: 78, atomRank: 1)
!1536 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 586, column: 13)
!1537 = !DILocation(line: 586, column: 20, scope: !1536)
!1538 = !DILocation(line: 587, column: 22, scope: !1539, atomGroup: 80, atomRank: 2)
!1539 = distinct !DILexicalBlock(scope: !1536, file: !28, line: 586, column: 57)
!1540 = !DILocation(line: 587, column: 22, scope: !1539, atomGroup: 80, atomRank: 1)
!1541 = !DILocation(line: 588, column: 9, scope: !1539)
!1542 = !DILocation(line: 589, column: 16, scope: !1543)
!1543 = distinct !DILexicalBlock(scope: !1289, file: !28, line: 589, column: 13)
!1544 = !DILocation(line: 589, column: 26, scope: !1543)
!1545 = !DILocation(line: 589, column: 20, scope: !1543, atomGroup: 81, atomRank: 2)
!1546 = !DILocation(line: 589, column: 31, scope: !1543, atomGroup: 81, atomRank: 1)
!1547 = !DILocation(line: 590, column: 20, scope: !1548)
!1548 = distinct !DILexicalBlock(scope: !1549, file: !28, line: 590, column: 17)
!1549 = distinct !DILexicalBlock(scope: !1543, file: !28, line: 589, column: 53)
!1550 = !DILocation(line: 590, column: 31, scope: !1548, atomGroup: 83, atomRank: 2)
!1551 = !DILocation(line: 590, column: 31, scope: !1548, atomGroup: 83, atomRank: 1)
!1552 = !DILocation(line: 590, column: 46, scope: !1553)
!1553 = distinct !DILexicalBlock(scope: !1554, file: !28, line: 590, column: 43)
!1554 = distinct !DILexicalBlock(scope: !1548, file: !28, line: 590, column: 37)
!1555 = !DILocation(line: 590, column: 51, scope: !1553, atomGroup: 84, atomRank: 2)
!1556 = !DILocation(line: 590, scope: !1553)
!1557 = !DILocation(line: 590, scope: !1553, atomGroup: 85, atomRank: 2)
!1558 = !DILocation(line: 590, column: 51, scope: !1553, atomGroup: 84, atomRank: 1)
!1559 = !DILocation(line: 590, column: 71, scope: !1560, atomGroup: 85, atomRank: 1)
!1560 = distinct !DILexicalBlock(scope: !1561, file: !28, line: 590, column: 63)
!1561 = distinct !DILexicalBlock(scope: !1553, file: !28, line: 590, column: 57)
!1562 = !DILocation(line: 590, column: 93, scope: !1563, atomGroup: 86, atomRank: 1)
!1563 = distinct !DILexicalBlock(scope: !1560, file: !28, line: 590, column: 77)
!1564 = !DILocation(line: 590, column: 112, scope: !1563, atomGroup: 87, atomRank: 1)
!1565 = !DILocation(line: 590, column: 117, scope: !1563)
!1566 = !DILocation(line: 590, column: 140, scope: !1567, atomGroup: 88, atomRank: 1)
!1567 = distinct !DILexicalBlock(scope: !1560, file: !28, line: 590, column: 124)
!1568 = !DILocation(line: 590, column: 166, scope: !1567)
!1569 = !DILocation(line: 590, column: 171, scope: !1567, atomGroup: 89, atomRank: 1)
!1570 = !DILocation(line: 590, column: 197, scope: !1571, atomGroup: 90, atomRank: 1)
!1571 = distinct !DILexicalBlock(scope: !1553, file: !28, line: 590, column: 189)
!1572 = !DILocation(line: 590, column: 219, scope: !1573, atomGroup: 91, atomRank: 1)
!1573 = distinct !DILexicalBlock(scope: !1571, file: !28, line: 590, column: 203)
!1574 = !DILocation(line: 590, column: 245, scope: !1573)
!1575 = !DILocation(line: 590, column: 250, scope: !1573, atomGroup: 92, atomRank: 1)
!1576 = !DILocation(line: 590, column: 255, scope: !1573)
!1577 = !DILocation(line: 590, column: 273, scope: !1578)
!1578 = distinct !DILexicalBlock(scope: !1571, file: !28, line: 590, column: 262)
!1579 = !DILocation(line: 590, column: 278, scope: !1578, atomGroup: 93, atomRank: 1)
!1580 = !DILocation(line: 590, column: 308, scope: !1578, atomGroup: 94, atomRank: 2)
!1581 = !DILocation(line: 590, column: 292, scope: !1578)
!1582 = !DILocation(line: 590, column: 298, scope: !1578)
!1583 = !DILocation(line: 590, column: 303, scope: !1578, atomGroup: 94, atomRank: 1)
!1584 = !DILocation(line: 591, column: 22, scope: !1549, atomGroup: 95, atomRank: 1)
!1585 = !DILocation(line: 592, column: 9, scope: !1549)
!1586 = !DILocation(line: 491, column: 44, scope: !1290)
!1587 = !DILocation(line: 491, column: 44, scope: !1290, atomGroup: 96, atomRank: 2)
!1588 = !DILocation(line: 491, column: 31, scope: !1290, atomGroup: 9, atomRank: 1)
!1589 = !DILocation(line: 491, column: 5, scope: !1276, atomGroup: 10, atomRank: 1)
!1590 = distinct !{!1590, !1591, !1592}
!1591 = !DILocation(line: 491, column: 5, scope: !1276)
!1592 = !DILocation(line: 593, column: 5, scope: !1276)
!1593 = !DILocation(line: 594, column: 17, scope: !1276)
!1594 = !DILocation(line: 594, column: 17, scope: !1276, atomGroup: 98, atomRank: 2)
!1595 = !DILocation(line: 594, column: 31, scope: !1596, atomGroup: 152, atomRank: 1)
!1596 = distinct !DILexicalBlock(scope: !1276, file: !28, line: 594, column: 5)
!1597 = !DILocation(line: 594, column: 5, scope: !1276, atomGroup: 153, atomRank: 1)
!1598 = !DILocation(line: 595, column: 18, scope: !1599)
!1599 = distinct !DILexicalBlock(scope: !1600, file: !28, line: 595, column: 13)
!1600 = distinct !DILexicalBlock(scope: !1596, file: !28, line: 594, column: 50)
!1601 = !DILocation(line: 595, column: 24, scope: !1599)
!1602 = !DILocation(line: 595, column: 24, scope: !1599, atomGroup: 101, atomRank: 2)
!1603 = !DILocation(line: 595, column: 13, scope: !1599, atomGroup: 101, atomRank: 1)
!1604 = !DILocation(line: 596, column: 20, scope: !1605)
!1605 = distinct !DILexicalBlock(scope: !1606, file: !28, line: 596, column: 17)
!1606 = distinct !DILexicalBlock(scope: !1599, file: !28, line: 595, column: 33)
!1607 = !DILocation(line: 596, column: 25, scope: !1605, atomGroup: 102, atomRank: 2)
!1608 = !DILocation(line: 596, column: 25, scope: !1605, atomGroup: 102, atomRank: 1)
!1609 = !DILocation(line: 597, column: 34, scope: !1610)
!1610 = distinct !DILexicalBlock(scope: !1605, file: !28, line: 596, column: 31)
!1611 = !DILocation(line: 597, column: 30, scope: !1610)
!1612 = !DILocation(line: 597, column: 49, scope: !1610)
!1613 = !DILocation(line: 597, column: 39, scope: !1610)
!1614 = !DILocation(line: 597, column: 17, scope: !1610)
!1615 = !DILocation(line: 598, column: 21, scope: !1616)
!1616 = distinct !DILexicalBlock(scope: !1610, file: !28, line: 598, column: 21)
!1617 = !DILocation(line: 598, column: 42, scope: !1616)
!1618 = !DILocation(line: 598, column: 47, scope: !1616)
!1619 = !DILocation(line: 598, column: 37, scope: !1616, atomGroup: 103, atomRank: 2)
!1620 = !DILocation(line: 598, column: 37, scope: !1616, atomGroup: 103, atomRank: 1)
!1621 = !DILocation(line: 603, column: 26, scope: !1622)
!1622 = distinct !DILexicalBlock(scope: !1623, file: !28, line: 602, column: 22)
!1623 = distinct !DILexicalBlock(scope: !1606, file: !28, line: 602, column: 17)
!1624 = !DILocation(line: 602, column: 17, scope: !1623, atomGroup: 105, atomRank: 2)
!1625 = !DILocation(line: 602, column: 17, scope: !1623, atomGroup: 105, atomRank: 1)
!1626 = !DILocation(line: 603, column: 26, scope: !1622, atomGroup: 106, atomRank: 2)
!1627 = !DILocation(line: 603, column: 26, scope: !1622, atomGroup: 106, atomRank: 1)
!1628 = !DILocation(line: 604, column: 13, scope: !1622)
!1629 = !DILocation(line: 594, column: 44, scope: !1596)
!1630 = !DILocation(line: 594, column: 44, scope: !1596, atomGroup: 107, atomRank: 2)
!1631 = !DILocation(line: 594, column: 31, scope: !1596, atomGroup: 99, atomRank: 1)
!1632 = !DILocation(line: 594, column: 5, scope: !1276, atomGroup: 100, atomRank: 1)
!1633 = distinct !{!1633, !1634, !1635}
!1634 = !DILocation(line: 594, column: 5, scope: !1276)
!1635 = !DILocation(line: 606, column: 5, scope: !1276)
!1636 = !DILocation(line: 607, column: 1, scope: !1276)
!1637 = !DILocation(line: 607, column: 1, scope: !1276, atomGroup: 109, atomRank: 1)
!1638 = !DILocation(line: 0, scope: !713)
!1639 = !DILocation(line: 708, column: 25, scope: !719)
!1640 = !DILocation(line: 708, column: 9, scope: !719)
!1641 = !DILocation(line: 710, column: 1, scope: !713, atomGroup: 6, atomRank: 1)
!1642 = !DISubprogram(name: "BtlTask_SetDead", scope: !28, file: !28, line: 68, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1643 = !DILocation(line: 0, scope: !753)
!1644 = !DILocation(line: 764, column: 40, scope: !753, atomGroup: 1, atomRank: 2)
!1645 = !DILocation(line: 766, column: 13, scope: !760, atomGroup: 2, atomRank: 2)
!1646 = !DILocation(line: 766, column: 13, scope: !760, atomGroup: 2, atomRank: 1)
!1647 = !DILocation(line: 767, column: 20, scope: !758)
!1648 = !DILocation(line: 767, column: 37, scope: !758)
!1649 = !DILocation(line: 767, column: 34, scope: !758)
!1650 = !DILocation(line: 767, column: 31, scope: !758)
!1651 = !DILocation(line: 767, column: 26, scope: !758)
!1652 = !DILocation(line: 767, column: 26, scope: !758, atomGroup: 3, atomRank: 2)
!1653 = !DILocation(line: 767, column: 13, scope: !758, atomGroup: 3, atomRank: 1)
!1654 = !DILocation(line: 768, column: 45, scope: !757)
!1655 = !DILocation(line: 768, column: 24, scope: !757, atomGroup: 4, atomRank: 2)
!1656 = !DILocation(line: 0, scope: !757)
!1657 = !DILocation(line: 770, column: 46, scope: !757)
!1658 = !DILocation(line: 770, column: 26, scope: !757)
!1659 = !DILocation(line: 770, column: 55, scope: !757)
!1660 = !DILocation(line: 770, column: 18, scope: !757, atomGroup: 5, atomRank: 2)
!1661 = !DILocation(line: 771, column: 27, scope: !757)
!1662 = !DILocation(line: 771, column: 13, scope: !757)
!1663 = !DILocation(line: 771, column: 40, scope: !757, atomGroup: 6, atomRank: 1)
!1664 = !DILocation(line: 772, column: 35, scope: !757)
!1665 = !DILocation(line: 772, column: 32, scope: !757)
!1666 = !DILocation(line: 772, column: 29, scope: !757)
!1667 = !DILocation(line: 772, column: 24, scope: !757)
!1668 = !DILocation(line: 772, column: 24, scope: !757, atomGroup: 7, atomRank: 2)
!1669 = !DILocation(line: 772, column: 24, scope: !757, atomGroup: 7, atomRank: 1)
!1670 = !DILocation(line: 773, column: 9, scope: !757)
!1671 = !DILocation(line: 775, column: 1, scope: !753, atomGroup: 8, atomRank: 1)
!1672 = distinct !DISubprogram(name: "EftOrbTail_PostUpdate", scope: !28, file: !28, line: 254, type: !29, scopeLine: 254, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1673 = !DILocation(line: 255, column: 1, scope: !1672, atomGroup: 1, atomRank: 1)
!1674 = distinct !DISubprogram(name: "EftOrbTail_Draw", scope: !28, file: !28, line: 258, type: !489, scopeLine: 258, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1675, keyInstructions: true)
!1675 = !{!1676, !1677}
!1676 = !DILocalVariable(name: "task", arg: 1, scope: !1674, file: !28, line: 258, type: !229)
!1677 = !DILocalVariable(name: "w", scope: !1674, file: !28, line: 259, type: !259)
!1678 = !DILocation(line: 0, scope: !1674)
!1679 = !DILocation(line: 259, column: 43, scope: !1674)
!1680 = !DILocation(line: 259, column: 43, scope: !1674, atomGroup: 1, atomRank: 2)
!1681 = !DILocation(line: 261, column: 5, scope: !1674)
!1682 = !DILocation(line: 262, column: 21, scope: !1674)
!1683 = !DILocation(line: 262, column: 34, scope: !1674)
!1684 = !DILocation(line: 262, column: 20, scope: !1674)
!1685 = !DILocation(line: 262, column: 5, scope: !1674)
!1686 = !DILocation(line: 263, column: 28, scope: !1674)
!1687 = !DILocation(line: 263, column: 5, scope: !1674)
!1688 = !DILocation(line: 264, column: 5, scope: !1674)
!1689 = !DILocation(line: 265, column: 1, scope: !1674, atomGroup: 2, atomRank: 1)
!1690 = !DISubprogram(name: "Vu0Cur_Push", scope: !28, file: !28, line: 57, type: !29, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1691 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !28, file: !28, line: 59, type: !1692, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1692 = !DISubroutineType(types: !1693)
!1693 = !{null, !1694}
!1694 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !134, size: 64)
!1695 = distinct !DISubprogram(name: "EftOrbTail_DrawStreaks", scope: !28, file: !28, line: 610, type: !406, scopeLine: 610, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1696, keyInstructions: true)
!1696 = !{!1697, !1698, !1699, !1700, !1701, !1702}
!1697 = !DILocalVariable(name: "w", arg: 1, scope: !1695, file: !28, line: 610, type: !324)
!1698 = !DILocalVariable(name: "tex", scope: !1695, file: !28, line: 611, type: !264)
!1699 = !DILocalVariable(name: "prm", scope: !1695, file: !28, line: 612, type: !58)
!1700 = !DILocalVariable(name: "uv", scope: !1695, file: !28, line: 613, type: !7)
!1701 = !DILocalVariable(name: "p", scope: !1695, file: !28, line: 614, type: !292)
!1702 = !DILocalVariable(name: "f", scope: !1703, file: !28, line: 619, type: !3)
!1703 = distinct !DILexicalBlock(scope: !1704, file: !28, line: 618, column: 35)
!1704 = distinct !DILexicalBlock(scope: !1705, file: !28, line: 618, column: 17)
!1705 = distinct !DILexicalBlock(scope: !1706, file: !28, line: 617, column: 30)
!1706 = distinct !DILexicalBlock(scope: !1707, file: !28, line: 617, column: 13)
!1707 = distinct !DILexicalBlock(scope: !1708, file: !28, line: 616, column: 50)
!1708 = distinct !DILexicalBlock(scope: !1695, file: !28, line: 616, column: 5)
!1709 = !DILocation(line: 0, scope: !1695)
!1710 = !DILocation(line: 611, column: 40, scope: !1695, atomGroup: 1, atomRank: 2)
!1711 = !DILocation(line: 616, column: 17, scope: !1695)
!1712 = !DILocation(line: 616, column: 17, scope: !1695, atomGroup: 4, atomRank: 2)
!1713 = !DILocation(line: 616, column: 31, scope: !1708, atomGroup: 166, atomRank: 1)
!1714 = !DILocation(line: 616, column: 5, scope: !1695, atomGroup: 167, atomRank: 1)
!1715 = !DILocation(line: 612, column: 47, scope: !1695)
!1716 = !DILocation(line: 612, column: 51, scope: !1695, atomGroup: 2, atomRank: 2)
!1717 = !DILocation(line: 617, column: 16, scope: !1706)
!1718 = !DILocation(line: 617, column: 22, scope: !1706)
!1719 = !DILocation(line: 617, column: 22, scope: !1706, atomGroup: 7, atomRank: 2)
!1720 = !DILocation(line: 617, column: 22, scope: !1706, atomGroup: 7, atomRank: 1)
!1721 = !DILocation(line: 618, column: 20, scope: !1704)
!1722 = !DILocation(line: 618, column: 26, scope: !1704)
!1723 = !DILocation(line: 618, column: 26, scope: !1704, atomGroup: 8, atomRank: 2)
!1724 = !DILocation(line: 618, column: 26, scope: !1704, atomGroup: 8, atomRank: 1)
!1725 = !DILocation(line: 621, column: 24, scope: !1726)
!1726 = distinct !DILexicalBlock(scope: !1703, file: !28, line: 621, column: 21)
!1727 = !DILocation(line: 621, column: 30, scope: !1726, atomGroup: 9, atomRank: 2)
!1728 = !DILocation(line: 621, column: 30, scope: !1726, atomGroup: 9, atomRank: 1)
!1729 = !DILocation(line: 623, column: 31, scope: !1730)
!1730 = distinct !DILexicalBlock(scope: !1726, file: !28, line: 623, column: 28)
!1731 = !DILocation(line: 623, column: 41, scope: !1730, atomGroup: 11, atomRank: 2)
!1732 = !DILocation(line: 623, column: 41, scope: !1730, atomGroup: 11, atomRank: 1)
!1733 = !DILocation(line: 624, column: 25, scope: !1734, atomGroup: 12, atomRank: 2)
!1734 = distinct !DILexicalBlock(scope: !1730, file: !28, line: 623, column: 53)
!1735 = !DILocation(line: 0, scope: !1703)
!1736 = !DILocation(line: 625, column: 17, scope: !1734)
!1737 = !DILocation(line: 626, column: 25, scope: !1738, atomGroup: 13, atomRank: 2)
!1738 = distinct !DILexicalBlock(scope: !1730, file: !28, line: 625, column: 24)
!1739 = !DILocation(line: 0, scope: !1726)
!1740 = !DILocation(line: 628, column: 24, scope: !1703)
!1741 = !DILocation(line: 628, column: 24, scope: !1703, atomGroup: 14, atomRank: 2)
!1742 = !DILocation(line: 629, column: 24, scope: !1703)
!1743 = !DILocation(line: 629, column: 24, scope: !1703, atomGroup: 15, atomRank: 2)
!1744 = !DILocation(line: 630, column: 24, scope: !1703)
!1745 = !DILocation(line: 630, column: 24, scope: !1703, atomGroup: 16, atomRank: 2)
!1746 = !DILocation(line: 631, column: 24, scope: !1703)
!1747 = !DILocation(line: 631, column: 24, scope: !1703, atomGroup: 17, atomRank: 2)
!1748 = !DILocation(line: 632, column: 13, scope: !1703)
!1749 = !DILocation(line: 0, scope: !1704)
!1750 = !DILocation(line: 638, column: 45, scope: !1705)
!1751 = !DILocation(line: 638, column: 41, scope: !1705)
!1752 = !DILocation(line: 638, column: 50, scope: !1705)
!1753 = !DILocation(line: 638, column: 64, scope: !1705)
!1754 = !DILocation(line: 638, column: 106, scope: !1705)
!1755 = !DILocation(line: 638, column: 117, scope: !1705)
!1756 = !DILocation(line: 638, column: 112, scope: !1705)
!1757 = !DILocation(line: 639, column: 58, scope: !1705)
!1758 = !DILocation(line: 639, column: 44, scope: !1705)
!1759 = !DILocation(line: 639, column: 66, scope: !1705)
!1760 = !DILocation(line: 638, column: 13, scope: !1705)
!1761 = !DILocation(line: 640, column: 9, scope: !1705)
!1762 = !DILocation(line: 616, column: 44, scope: !1708)
!1763 = !DILocation(line: 616, column: 44, scope: !1708, atomGroup: 22, atomRank: 2)
!1764 = !DILocation(line: 616, column: 31, scope: !1708, atomGroup: 5, atomRank: 1)
!1765 = !DILocation(line: 616, column: 5, scope: !1695, atomGroup: 6, atomRank: 1)
!1766 = distinct !{!1766, !1767, !1768}
!1767 = !DILocation(line: 616, column: 5, scope: !1695)
!1768 = !DILocation(line: 641, column: 5, scope: !1695)
!1769 = !DILocation(line: 642, column: 1, scope: !1695, atomGroup: 24, atomRank: 1)
!1770 = !DISubprogram(name: "Vu0Cur_Pop", scope: !28, file: !28, line: 58, type: !29, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1771 = distinct !DISubprogram(name: "EftOrbTail_Reset", scope: !28, file: !28, line: 268, type: !489, scopeLine: 268, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1772, keyInstructions: true)
!1772 = !{!1773}
!1773 = !DILocalVariable(name: "task", arg: 1, scope: !1771, file: !28, line: 268, type: !229)
!1774 = !DILocation(line: 0, scope: !1771)
!1775 = !DILocation(line: 269, column: 5, scope: !1771)
!1776 = !DILocation(line: 270, column: 1, scope: !1771, atomGroup: 1, atomRank: 1)
!1777 = distinct !DISubprogram(name: "EftOrbTail_Term", scope: !28, file: !28, line: 273, type: !489, scopeLine: 273, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1778, keyInstructions: true)
!1778 = !{!1779, !1780, !1781, !1782}
!1779 = !DILocalVariable(name: "task", arg: 1, scope: !1777, file: !28, line: 273, type: !229)
!1780 = !DILocalVariable(name: "w", scope: !1777, file: !28, line: 274, type: !259)
!1781 = !DILocalVariable(name: "n", scope: !1777, file: !28, line: 275, type: !188)
!1782 = !DILocalVariable(name: "p", scope: !1777, file: !28, line: 276, type: !292)
!1783 = !DILocation(line: 0, scope: !1777)
!1784 = !DILocation(line: 274, column: 43, scope: !1777)
!1785 = !DILocation(line: 274, column: 43, scope: !1777, atomGroup: 1, atomRank: 2)
!1786 = !DILocation(line: 278, column: 17, scope: !1777)
!1787 = !DILocation(line: 278, scope: !1777, atomGroup: 168, atomRank: 2)
!1788 = !DILocation(line: 278, column: 29, scope: !1789, atomGroup: 169, atomRank: 1)
!1789 = distinct !DILexicalBlock(scope: !1777, file: !28, line: 278, column: 5)
!1790 = !DILocation(line: 278, column: 5, scope: !1777, atomGroup: 170, atomRank: 1)
!1791 = !DILocation(line: 279, column: 16, scope: !1792)
!1792 = distinct !DILexicalBlock(scope: !1793, file: !28, line: 279, column: 13)
!1793 = distinct !DILexicalBlock(scope: !1789, file: !28, line: 278, column: 48)
!1794 = !DILocation(line: 279, column: 25, scope: !1792, atomGroup: 5, atomRank: 2)
!1795 = !DILocation(line: 279, column: 25, scope: !1792, atomGroup: 5, atomRank: 1)
!1796 = !DILocation(line: 279, column: 40, scope: !1797)
!1797 = distinct !DILexicalBlock(scope: !1798, file: !28, line: 279, column: 37)
!1798 = distinct !DILexicalBlock(scope: !1792, file: !28, line: 279, column: 31)
!1799 = !DILocation(line: 279, column: 45, scope: !1797, atomGroup: 6, atomRank: 2)
!1800 = !DILocation(line: 279, scope: !1797)
!1801 = !DILocation(line: 279, scope: !1797, atomGroup: 7, atomRank: 2)
!1802 = !DILocation(line: 279, column: 45, scope: !1797, atomGroup: 6, atomRank: 1)
!1803 = !DILocation(line: 279, column: 65, scope: !1804, atomGroup: 7, atomRank: 1)
!1804 = distinct !DILexicalBlock(scope: !1805, file: !28, line: 279, column: 57)
!1805 = distinct !DILexicalBlock(scope: !1797, file: !28, line: 279, column: 51)
!1806 = !DILocation(line: 279, column: 85, scope: !1807, atomGroup: 8, atomRank: 1)
!1807 = distinct !DILexicalBlock(scope: !1804, file: !28, line: 279, column: 71)
!1808 = !DILocation(line: 279, column: 102, scope: !1807, atomGroup: 9, atomRank: 1)
!1809 = !DILocation(line: 279, column: 107, scope: !1807)
!1810 = !DILocation(line: 279, column: 128, scope: !1811, atomGroup: 10, atomRank: 1)
!1811 = distinct !DILexicalBlock(scope: !1804, file: !28, line: 279, column: 114)
!1812 = !DILocation(line: 279, column: 152, scope: !1811)
!1813 = !DILocation(line: 279, column: 157, scope: !1811, atomGroup: 11, atomRank: 1)
!1814 = !DILocation(line: 279, column: 183, scope: !1815, atomGroup: 12, atomRank: 1)
!1815 = distinct !DILexicalBlock(scope: !1797, file: !28, line: 279, column: 175)
!1816 = !DILocation(line: 279, column: 203, scope: !1817, atomGroup: 13, atomRank: 1)
!1817 = distinct !DILexicalBlock(scope: !1815, file: !28, line: 279, column: 189)
!1818 = !DILocation(line: 279, column: 227, scope: !1817)
!1819 = !DILocation(line: 279, column: 232, scope: !1817, atomGroup: 14, atomRank: 1)
!1820 = !DILocation(line: 279, column: 237, scope: !1817)
!1821 = !DILocation(line: 279, column: 255, scope: !1822)
!1822 = distinct !DILexicalBlock(scope: !1815, file: !28, line: 279, column: 244)
!1823 = !DILocation(line: 279, column: 260, scope: !1822, atomGroup: 15, atomRank: 1)
!1824 = !DILocation(line: 279, column: 290, scope: !1822, atomGroup: 16, atomRank: 2)
!1825 = !DILocation(line: 279, column: 274, scope: !1822)
!1826 = !DILocation(line: 279, column: 280, scope: !1822)
!1827 = !DILocation(line: 279, column: 285, scope: !1822, atomGroup: 16, atomRank: 1)
!1828 = !DILocation(line: 280, column: 12, scope: !1793)
!1829 = !DILocation(line: 280, column: 17, scope: !1793, atomGroup: 17, atomRank: 1)
!1830 = !DILocation(line: 278, column: 42, scope: !1789)
!1831 = !DILocation(line: 278, scope: !1777, atomGroup: 2, atomRank: 2)
!1832 = !DILocation(line: 278, column: 29, scope: !1789, atomGroup: 3, atomRank: 1)
!1833 = !DILocation(line: 278, column: 5, scope: !1777, atomGroup: 4, atomRank: 1)
!1834 = distinct !{!1834, !1835, !1836}
!1835 = !DILocation(line: 278, column: 5, scope: !1777)
!1836 = !DILocation(line: 281, column: 5, scope: !1777)
!1837 = !DILocation(line: 282, column: 17, scope: !1777)
!1838 = !DILocation(line: 282, scope: !1777, atomGroup: 171, atomRank: 2)
!1839 = !DILocation(line: 282, column: 31, scope: !1840, atomGroup: 172, atomRank: 1)
!1840 = distinct !DILexicalBlock(scope: !1777, file: !28, line: 282, column: 5)
!1841 = !DILocation(line: 282, column: 5, scope: !1777, atomGroup: 173, atomRank: 1)
!1842 = !DILocation(line: 283, column: 16, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1844, file: !28, line: 283, column: 13)
!1844 = distinct !DILexicalBlock(scope: !1840, file: !28, line: 282, column: 50)
!1845 = !DILocation(line: 283, column: 27, scope: !1843, atomGroup: 23, atomRank: 2)
!1846 = !DILocation(line: 283, column: 27, scope: !1843, atomGroup: 23, atomRank: 1)
!1847 = !DILocation(line: 283, column: 42, scope: !1848)
!1848 = distinct !DILexicalBlock(scope: !1849, file: !28, line: 283, column: 39)
!1849 = distinct !DILexicalBlock(scope: !1843, file: !28, line: 283, column: 33)
!1850 = !DILocation(line: 283, column: 47, scope: !1848, atomGroup: 24, atomRank: 2)
!1851 = !DILocation(line: 283, scope: !1848)
!1852 = !DILocation(line: 283, scope: !1848, atomGroup: 25, atomRank: 2)
!1853 = !DILocation(line: 283, column: 47, scope: !1848, atomGroup: 24, atomRank: 1)
!1854 = !DILocation(line: 283, column: 67, scope: !1855, atomGroup: 25, atomRank: 1)
!1855 = distinct !DILexicalBlock(scope: !1856, file: !28, line: 283, column: 59)
!1856 = distinct !DILexicalBlock(scope: !1848, file: !28, line: 283, column: 53)
!1857 = !DILocation(line: 283, column: 89, scope: !1858, atomGroup: 26, atomRank: 1)
!1858 = distinct !DILexicalBlock(scope: !1855, file: !28, line: 283, column: 73)
!1859 = !DILocation(line: 283, column: 108, scope: !1858, atomGroup: 27, atomRank: 1)
!1860 = !DILocation(line: 283, column: 113, scope: !1858)
!1861 = !DILocation(line: 283, column: 136, scope: !1862, atomGroup: 28, atomRank: 1)
!1862 = distinct !DILexicalBlock(scope: !1855, file: !28, line: 283, column: 120)
!1863 = !DILocation(line: 283, column: 162, scope: !1862)
!1864 = !DILocation(line: 283, column: 167, scope: !1862, atomGroup: 29, atomRank: 1)
!1865 = !DILocation(line: 283, column: 193, scope: !1866, atomGroup: 30, atomRank: 1)
!1866 = distinct !DILexicalBlock(scope: !1848, file: !28, line: 283, column: 185)
!1867 = !DILocation(line: 283, column: 215, scope: !1868, atomGroup: 31, atomRank: 1)
!1868 = distinct !DILexicalBlock(scope: !1866, file: !28, line: 283, column: 199)
!1869 = !DILocation(line: 283, column: 241, scope: !1868)
!1870 = !DILocation(line: 283, column: 246, scope: !1868, atomGroup: 32, atomRank: 1)
!1871 = !DILocation(line: 283, column: 251, scope: !1868)
!1872 = !DILocation(line: 283, column: 269, scope: !1873)
!1873 = distinct !DILexicalBlock(scope: !1866, file: !28, line: 283, column: 258)
!1874 = !DILocation(line: 283, column: 274, scope: !1873, atomGroup: 33, atomRank: 1)
!1875 = !DILocation(line: 283, column: 304, scope: !1873, atomGroup: 34, atomRank: 2)
!1876 = !DILocation(line: 283, column: 288, scope: !1873)
!1877 = !DILocation(line: 283, column: 294, scope: !1873)
!1878 = !DILocation(line: 283, column: 299, scope: !1873, atomGroup: 34, atomRank: 1)
!1879 = !DILocation(line: 284, column: 12, scope: !1844)
!1880 = !DILocation(line: 284, column: 18, scope: !1844, atomGroup: 35, atomRank: 1)
!1881 = !DILocation(line: 282, column: 44, scope: !1840)
!1882 = !DILocation(line: 282, scope: !1777, atomGroup: 20, atomRank: 2)
!1883 = !DILocation(line: 282, column: 31, scope: !1840, atomGroup: 21, atomRank: 1)
!1884 = !DILocation(line: 282, column: 5, scope: !1777, atomGroup: 22, atomRank: 1)
!1885 = distinct !{!1885, !1886, !1887}
!1886 = !DILocation(line: 282, column: 5, scope: !1777)
!1887 = !DILocation(line: 285, column: 5, scope: !1777)
!1888 = !DILocation(line: 286, column: 26, scope: !1777)
!1889 = !DILocation(line: 286, column: 5, scope: !1777)
!1890 = !DILocation(line: 287, column: 8, scope: !1777)
!1891 = !DILocation(line: 287, column: 14, scope: !1777, atomGroup: 38, atomRank: 1)
!1892 = !DILocation(line: 288, column: 1, scope: !1777, atomGroup: 39, atomRank: 1)
!1893 = !DISubprogram(name: "Vec3_ScaleAdd", scope: !28, file: !28, line: 50, type: !1894, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1894 = !DISubroutineType(types: !1895)
!1895 = !{null, !487, !487, !487, !12}
!1896 = !DILocation(line: 384, column: 42, scope: !839)
!1897 = !DILocation(line: 384, column: 55, scope: !839, atomGroup: 1, atomRank: 2)
!1898 = !DILocation(line: 0, scope: !839)
!1899 = !DILocation(line: 385, column: 21, scope: !839)
!1900 = !DILocation(line: 385, column: 21, scope: !839, atomGroup: 2, atomRank: 2)
!1901 = !DILocation(line: 389, column: 14, scope: !856, atomGroup: 3, atomRank: 2)
!1902 = !DILocation(line: 389, column: 14, scope: !856, atomGroup: 3, atomRank: 1)
!1903 = !DILocation(line: 390, column: 23, scope: !859, atomGroup: 4, atomRank: 1)
!1904 = !DILocation(line: 392, column: 5, scope: !859)
!1905 = !DILocation(line: 395, column: 5, scope: !839)
!1906 = !DILocation(line: 396, column: 46, scope: !849, atomGroup: 8, atomRank: 2)
!1907 = !DILocation(line: 0, scope: !849)
!1908 = !DILocation(line: 398, column: 10, scope: !849, atomGroup: 9, atomRank: 2)
!1909 = !DILocation(line: 399, column: 15, scope: !866, atomGroup: 10, atomRank: 2)
!1910 = !DILocation(line: 399, column: 15, scope: !866, atomGroup: 10, atomRank: 1)
!1911 = !DILocation(line: 402, column: 16, scope: !869)
!1912 = !DILocation(line: 402, column: 21, scope: !869, atomGroup: 12, atomRank: 2)
!1913 = !DILocation(line: 402, column: 21, scope: !869, atomGroup: 12, atomRank: 1)
!1914 = !DILocation(line: 403, column: 27, scope: !873, atomGroup: 13, atomRank: 1)
!1915 = !DILocation(line: 404, column: 20, scope: !873, atomGroup: 14, atomRank: 2)
!1916 = !DILocation(line: 406, column: 16, scope: !839, atomGroup: 15, atomRank: 1)
!1917 = !DILocation(line: 406, column: 5, scope: !849, atomGroup: 16, atomRank: 1)
!1918 = distinct !{!1918, !1905, !1919}
!1919 = !DILocation(line: 406, column: 24, scope: !839)
!1920 = !DILocation(line: 408, column: 1, scope: !839, atomGroup: 18, atomRank: 1)
!1921 = !DILocation(line: 0, scope: !886)
!1922 = !DILocation(line: 324, column: 22, scope: !886)
!1923 = !DILocation(line: 324, column: 5, scope: !886)
!1924 = !DILocation(line: 325, column: 1, scope: !886, atomGroup: 1, atomRank: 1)
!1925 = !DISubprogram(name: "Vec4_Copy", scope: !28, file: !28, line: 40, type: !804, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1926 = !DISubprogram(name: "Vec3_Scale", scope: !28, file: !28, line: 44, type: !1927, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1927 = !DISubroutineType(types: !1928)
!1928 = !{null, !487, !487, !12}
!1929 = !DISubprogram(name: "Vec3_Add", scope: !28, file: !28, line: 42, type: !793, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1930 = !DISubprogram(name: "EftMath_WrapAngle", scope: !28, file: !28, line: 79, type: !1931, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1931 = !DISubroutineType(types: !1932)
!1932 = !{!12, !12}
!1933 = !DISubprogram(name: "Mathf_Asin", scope: !28, file: !28, line: 38, type: !1931, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1934 = !DISubprogram(name: "Port_atan2f", scope: !28, file: !28, line: 37, type: !1935, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1935 = !DISubroutineType(types: !1936)
!1936 = !{!13, !12, !12}
!1937 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !28, file: !28, line: 47, type: !1692, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1938 = !DISubprogram(name: "Mtx_RotateX", scope: !28, file: !28, line: 55, type: !1939, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1939 = !DISubroutineType(types: !1940)
!1940 = !{null, !1694, !1694, !12}
!1941 = !DISubprogram(name: "Mtx_RotateY", scope: !28, file: !28, line: 56, type: !1939, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1942 = !DILocation(line: 646, column: 42, scope: !621)
!1943 = !DILocation(line: 646, column: 55, scope: !621, atomGroup: 1, atomRank: 2)
!1944 = !DILocation(line: 0, scope: !621)
!1945 = !DILocation(line: 647, column: 21, scope: !621)
!1946 = !DILocation(line: 647, column: 21, scope: !621, atomGroup: 2, atomRank: 2)
!1947 = !DILocation(line: 651, column: 14, scope: !639, atomGroup: 3, atomRank: 2)
!1948 = !DILocation(line: 651, column: 14, scope: !639, atomGroup: 3, atomRank: 1)
!1949 = !DILocation(line: 652, column: 25, scope: !642, atomGroup: 4, atomRank: 1)
!1950 = !DILocation(line: 654, column: 5, scope: !642)
!1951 = !DILocation(line: 657, column: 5, scope: !621)
!1952 = !DILocation(line: 658, column: 48, scope: !631, atomGroup: 8, atomRank: 2)
!1953 = !DILocation(line: 0, scope: !631)
!1954 = !DILocation(line: 660, column: 10, scope: !631, atomGroup: 9, atomRank: 2)
!1955 = !DILocation(line: 661, column: 15, scope: !649, atomGroup: 10, atomRank: 2)
!1956 = !DILocation(line: 661, column: 15, scope: !649, atomGroup: 10, atomRank: 1)
!1957 = !DILocation(line: 664, column: 16, scope: !652)
!1958 = !DILocation(line: 664, column: 22, scope: !652, atomGroup: 12, atomRank: 2)
!1959 = !DILocation(line: 664, column: 22, scope: !652, atomGroup: 12, atomRank: 1)
!1960 = !DILocation(line: 665, column: 29, scope: !656, atomGroup: 13, atomRank: 1)
!1961 = !DILocation(line: 666, column: 20, scope: !656, atomGroup: 14, atomRank: 2)
!1962 = !DILocation(line: 668, column: 16, scope: !621, atomGroup: 15, atomRank: 1)
!1963 = !DILocation(line: 668, column: 5, scope: !631, atomGroup: 16, atomRank: 1)
!1964 = distinct !{!1964, !1951, !1965}
!1965 = !DILocation(line: 668, column: 24, scope: !621)
!1966 = !DILocation(line: 670, column: 1, scope: !621, atomGroup: 18, atomRank: 1)
!1967 = distinct !DISubprogram(name: "EftOrbTail_InitStreak", scope: !28, file: !28, line: 435, type: !1968, scopeLine: 435, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1970, keyInstructions: true)
!1968 = !DISubroutineType(types: !1969)
!1969 = !{null, !624, !324}
!1970 = !{!1971, !1972, !1973, !1974, !1975}
!1971 = !DILocalVariable(name: "p", arg: 1, scope: !1967, file: !28, line: 435, type: !624)
!1972 = !DILocalVariable(name: "w", arg: 2, scope: !1967, file: !28, line: 435, type: !324)
!1973 = !DILocalVariable(name: "prm", scope: !1967, file: !28, line: 436, type: !58)
!1974 = !DILocalVariable(name: "col", scope: !1967, file: !28, line: 437, type: !93)
!1975 = !DILocalVariable(name: "key", scope: !1967, file: !28, line: 438, type: !63)
!1976 = !DILocation(line: 0, scope: !1967)
!1977 = !DILocation(line: 436, column: 47, scope: !1967)
!1978 = !DILocation(line: 436, column: 51, scope: !1967, atomGroup: 1, atomRank: 2)
!1979 = !DILocation(line: 437, column: 51, scope: !1967)
!1980 = !DILocation(line: 437, column: 51, scope: !1967, atomGroup: 2, atomRank: 2)
!1981 = !DILocation(line: 440, column: 45, scope: !1967)
!1982 = !DILocation(line: 440, column: 27, scope: !1967)
!1983 = !DILocation(line: 440, column: 26, scope: !1967)
!1984 = !DILocation(line: 440, column: 5, scope: !1967)
!1985 = !DILocation(line: 441, column: 18, scope: !1967)
!1986 = !DILocation(line: 441, column: 5, scope: !1967)
!1987 = !DILocation(line: 442, column: 18, scope: !1967)
!1988 = !DILocation(line: 442, column: 5, scope: !1967)
!1989 = !DILocation(line: 443, column: 18, scope: !1967)
!1990 = !DILocation(line: 443, column: 5, scope: !1967)
!1991 = !DILocation(line: 444, column: 36, scope: !1967)
!1992 = !DILocation(line: 444, column: 67, scope: !1967)
!1993 = !DILocation(line: 444, column: 60, scope: !1967)
!1994 = !DILocation(line: 444, column: 15, scope: !1967)
!1995 = !DILocation(line: 444, column: 78, scope: !1967)
!1996 = !DILocation(line: 444, column: 99, scope: !1967)
!1997 = !DILocation(line: 444, column: 94, scope: !1967, atomGroup: 4, atomRank: 2)
!1998 = !DILocation(line: 444, column: 8, scope: !1967)
!1999 = !DILocation(line: 444, column: 13, scope: !1967, atomGroup: 4, atomRank: 1)
!2000 = !DILocation(line: 445, column: 8, scope: !1967)
!2001 = !DILocation(line: 445, column: 12, scope: !1967, atomGroup: 5, atomRank: 1)
!2002 = !DILocation(line: 447, column: 30, scope: !1967)
!2003 = !DILocation(line: 447, column: 74, scope: !1967)
!2004 = !DILocation(line: 447, column: 69, scope: !1967)
!2005 = !DILocation(line: 447, column: 67, scope: !1967)
!2006 = !DILocation(line: 447, column: 14, scope: !1967)
!2007 = !DILocation(line: 447, column: 94, scope: !1967)
!2008 = !DILocation(line: 447, column: 89, scope: !1967, atomGroup: 6, atomRank: 2)
!2009 = !DILocation(line: 448, column: 30, scope: !1967)
!2010 = !DILocation(line: 448, column: 69, scope: !1967)
!2011 = !DILocation(line: 448, column: 67, scope: !1967)
!2012 = !DILocation(line: 448, column: 14, scope: !1967)
!2013 = !DILocation(line: 448, column: 94, scope: !1967)
!2014 = !DILocation(line: 448, column: 89, scope: !1967, atomGroup: 7, atomRank: 2)
!2015 = !DILocation(line: 449, column: 30, scope: !1967)
!2016 = !DILocation(line: 449, column: 69, scope: !1967)
!2017 = !DILocation(line: 449, column: 67, scope: !1967)
!2018 = !DILocation(line: 449, column: 14, scope: !1967)
!2019 = !DILocation(line: 449, column: 94, scope: !1967)
!2020 = !DILocation(line: 449, column: 89, scope: !1967, atomGroup: 8, atomRank: 2)
!2021 = !DILocation(line: 450, column: 29, scope: !1967)
!2022 = !DILocation(line: 450, column: 45, scope: !1967)
!2023 = !DILocation(line: 450, column: 57, scope: !1967)
!2024 = !DILocation(line: 450, column: 50, scope: !1967)
!2025 = !DILocation(line: 450, column: 39, scope: !1967, atomGroup: 9, atomRank: 2)
!2026 = !DILocation(line: 450, column: 8, scope: !1967)
!2027 = !DILocation(line: 450, column: 19, scope: !1967, atomGroup: 9, atomRank: 1)
!2028 = !DILocation(line: 451, column: 29, scope: !1967)
!2029 = !DILocation(line: 451, column: 74, scope: !1967)
!2030 = !DILocation(line: 451, column: 67, scope: !1967)
!2031 = !DILocation(line: 451, column: 50, scope: !1967)
!2032 = !DILocation(line: 451, column: 39, scope: !1967, atomGroup: 10, atomRank: 2)
!2033 = !DILocation(line: 451, column: 8, scope: !1967)
!2034 = !DILocation(line: 451, column: 19, scope: !1967, atomGroup: 10, atomRank: 1)
!2035 = !DILocation(line: 452, column: 8, scope: !1967)
!2036 = !DILocation(line: 452, column: 14, scope: !1967, atomGroup: 11, atomRank: 1)
!2037 = !DILocation(line: 454, column: 35, scope: !1967)
!2038 = !DILocation(line: 454, column: 30, scope: !1967)
!2039 = !DILocation(line: 454, column: 72, scope: !1967)
!2040 = !DILocation(line: 454, column: 67, scope: !1967)
!2041 = !DILocation(line: 454, column: 65, scope: !1967)
!2042 = !DILocation(line: 454, column: 14, scope: !1967)
!2043 = !DILocation(line: 454, column: 91, scope: !1967)
!2044 = !DILocation(line: 454, column: 86, scope: !1967, atomGroup: 12, atomRank: 2)
!2045 = !DILocation(line: 455, column: 30, scope: !1967)
!2046 = !DILocation(line: 455, column: 67, scope: !1967)
!2047 = !DILocation(line: 455, column: 65, scope: !1967)
!2048 = !DILocation(line: 455, column: 14, scope: !1967)
!2049 = !DILocation(line: 455, column: 91, scope: !1967)
!2050 = !DILocation(line: 455, column: 86, scope: !1967, atomGroup: 13, atomRank: 2)
!2051 = !DILocation(line: 456, column: 30, scope: !1967)
!2052 = !DILocation(line: 456, column: 67, scope: !1967)
!2053 = !DILocation(line: 456, column: 65, scope: !1967)
!2054 = !DILocation(line: 456, column: 14, scope: !1967)
!2055 = !DILocation(line: 456, column: 91, scope: !1967)
!2056 = !DILocation(line: 456, column: 86, scope: !1967, atomGroup: 14, atomRank: 2)
!2057 = !DILocation(line: 457, column: 28, scope: !1967)
!2058 = !DILocation(line: 457, column: 44, scope: !1967)
!2059 = !DILocation(line: 457, column: 56, scope: !1967)
!2060 = !DILocation(line: 457, column: 49, scope: !1967)
!2061 = !DILocation(line: 457, column: 38, scope: !1967, atomGroup: 15, atomRank: 2)
!2062 = !DILocation(line: 457, column: 8, scope: !1967)
!2063 = !DILocation(line: 457, column: 18, scope: !1967, atomGroup: 15, atomRank: 1)
!2064 = !DILocation(line: 458, column: 28, scope: !1967)
!2065 = !DILocation(line: 458, column: 73, scope: !1967)
!2066 = !DILocation(line: 458, column: 66, scope: !1967)
!2067 = !DILocation(line: 458, column: 49, scope: !1967)
!2068 = !DILocation(line: 458, column: 38, scope: !1967, atomGroup: 16, atomRank: 2)
!2069 = !DILocation(line: 458, column: 8, scope: !1967)
!2070 = !DILocation(line: 458, column: 18, scope: !1967, atomGroup: 16, atomRank: 1)
!2071 = !DILocation(line: 459, column: 8, scope: !1967)
!2072 = !DILocation(line: 459, column: 13, scope: !1967, atomGroup: 17, atomRank: 1)
!2073 = !DILocation(line: 461, column: 19, scope: !1967)
!2074 = !DILocation(line: 461, column: 19, scope: !1967, atomGroup: 18, atomRank: 2)
!2075 = !DILocation(line: 462, column: 20, scope: !1967)
!2076 = !DILocation(line: 462, column: 27, scope: !1967)
!2077 = !DILocation(line: 462, column: 42, scope: !1967, atomGroup: 19, atomRank: 2)
!2078 = !DILocation(line: 464, column: 29, scope: !1967)
!2079 = !DILocation(line: 464, column: 57, scope: !1967)
!2080 = !DILocation(line: 464, column: 50, scope: !1967)
!2081 = !DILocation(line: 464, column: 39, scope: !1967, atomGroup: 21, atomRank: 2)
!2082 = !DILocation(line: 464, column: 8, scope: !1967)
!2083 = !DILocation(line: 464, column: 19, scope: !1967, atomGroup: 21, atomRank: 1)
!2084 = !DILocation(line: 465, column: 29, scope: !1967)
!2085 = !DILocation(line: 465, column: 74, scope: !1967)
!2086 = !DILocation(line: 465, column: 67, scope: !1967)
!2087 = !DILocation(line: 465, column: 50, scope: !1967)
!2088 = !DILocation(line: 465, column: 39, scope: !1967, atomGroup: 22, atomRank: 2)
!2089 = !DILocation(line: 465, column: 8, scope: !1967)
!2090 = !DILocation(line: 465, column: 19, scope: !1967, atomGroup: 22, atomRank: 1)
!2091 = !DILocation(line: 466, column: 8, scope: !1967)
!2092 = !DILocation(line: 466, column: 14, scope: !1967, atomGroup: 23, atomRank: 1)
!2093 = !DILocation(line: 468, column: 15, scope: !1967, atomGroup: 24, atomRank: 2)
!2094 = !DILocation(line: 468, column: 8, scope: !1967)
!2095 = !DILocation(line: 468, column: 13, scope: !1967, atomGroup: 24, atomRank: 1)
!2096 = !DILocation(line: 469, column: 41, scope: !1967)
!2097 = !DILocation(line: 469, column: 76, scope: !1967)
!2098 = !DILocation(line: 469, column: 69, scope: !1967)
!2099 = !DILocation(line: 469, column: 20, scope: !1967)
!2100 = !DILocation(line: 469, column: 89, scope: !1967)
!2101 = !DILocation(line: 469, column: 110, scope: !1967)
!2102 = !DILocation(line: 469, column: 105, scope: !1967, atomGroup: 25, atomRank: 2)
!2103 = !DILocation(line: 469, column: 8, scope: !1967)
!2104 = !DILocation(line: 469, column: 18, scope: !1967, atomGroup: 25, atomRank: 1)
!2105 = !DILocation(line: 470, column: 42, scope: !1967)
!2106 = !DILocation(line: 470, column: 79, scope: !1967)
!2107 = !DILocation(line: 470, column: 72, scope: !1967)
!2108 = !DILocation(line: 470, column: 21, scope: !1967)
!2109 = !DILocation(line: 470, column: 93, scope: !1967)
!2110 = !DILocation(line: 470, column: 114, scope: !1967)
!2111 = !DILocation(line: 470, column: 109, scope: !1967, atomGroup: 26, atomRank: 2)
!2112 = !DILocation(line: 470, column: 8, scope: !1967)
!2113 = !DILocation(line: 470, column: 19, scope: !1967, atomGroup: 26, atomRank: 1)
!2114 = !DILocation(line: 471, column: 8, scope: !1967)
!2115 = !DILocation(line: 471, column: 16, scope: !1967, atomGroup: 27, atomRank: 1)
!2116 = !DILocation(line: 472, column: 8, scope: !1967)
!2117 = !DILocation(line: 472, column: 15, scope: !1967, atomGroup: 28, atomRank: 1)
!2118 = !DILocation(line: 473, column: 43, scope: !1967)
!2119 = !DILocation(line: 473, column: 53, scope: !1967)
!2120 = !DILocation(line: 473, column: 16, scope: !1967, atomGroup: 29, atomRank: 2)
!2121 = !DILocation(line: 473, column: 8, scope: !1967)
!2122 = !DILocation(line: 473, column: 14, scope: !1967, atomGroup: 29, atomRank: 1)
!2123 = !DILocation(line: 474, column: 8, scope: !1967)
!2124 = !DILocation(line: 474, column: 13, scope: !1967, atomGroup: 30, atomRank: 1)
!2125 = !DILocation(line: 475, column: 18, scope: !1967)
!2126 = !DILocation(line: 475, column: 18, scope: !1967, atomGroup: 31, atomRank: 2)
!2127 = !DILocation(line: 475, column: 8, scope: !1967)
!2128 = !DILocation(line: 475, column: 13, scope: !1967, atomGroup: 31, atomRank: 1)
!2129 = !DILocation(line: 476, column: 1, scope: !1967, atomGroup: 32, atomRank: 1)
!2130 = !DISubprogram(name: "Vec4_Set", scope: !28, file: !28, line: 41, type: !2131, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2131 = !DISubroutineType(types: !2132)
!2132 = !{null, !487, !12, !12, !12, !12}
!2133 = !DISubprogram(name: "Rand_FloatRange", scope: !28, file: !28, line: 61, type: !2134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2134 = !DISubroutineType(types: !2135)
!2135 = !{!12, !12, !12}
!2136 = !DISubprogram(name: "Mtx_MulVec4", scope: !28, file: !28, line: 48, type: !2137, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2137 = !DISubroutineType(types: !2138)
!2138 = !{null, !487, !1694, !487}
!2139 = !DISubprogram(name: "EftPrim_DrawQuadDepthScaled", scope: !28, file: !28, line: 82, type: !2140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2140 = !DISubroutineType(types: !2141)
!2141 = !{null, !487, !487, !12, !12, !12, !12, !12, !12, !12, !3, !3, !17, !12}
!2142 = !DISubprogram(name: "EftPtcl_Create", scope: !28, file: !28, line: 99, type: !2143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2143 = !DISubroutineType(types: !2144)
!2144 = !{!225, !2145}
!2145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !992, size: 64)
!2146 = !DISubprogram(name: "EftPtcl_SetPos", scope: !28, file: !28, line: 102, type: !2147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2147 = !DISubroutineType(types: !2148)
!2148 = !{!3, !225, !487}
!2149 = !DISubprogram(name: "EftPtcl_SetDir", scope: !28, file: !28, line: 103, type: !2147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2150 = !DISubprogram(name: "EftPtcl_SetTexture", scope: !28, file: !28, line: 104, type: !2151, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2151 = !DISubroutineType(types: !2152)
!2152 = !{!3, !225, !325, !3, !3}
!2153 = !DISubprogram(name: "EftPtcl_IsAlive", scope: !28, file: !28, line: 101, type: !2154, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2154 = !DISubroutineType(types: !2155)
!2155 = !{!3, !225}
!2156 = !DISubprogram(name: "EftPtcl_Stop", scope: !28, file: !28, line: 100, type: !2154, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2157 = !DISubprogram(name: "EftVram_AddImage", scope: !28, file: !28, line: 69, type: !2158, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2158 = !DISubroutineType(types: !2159)
!2159 = !{!17, !2160, !3, !3}
!2160 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 64)
!2161 = !DISubprogram(name: "EftVram_AddClut", scope: !28, file: !28, line: 70, type: !2162, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2162 = !DISubroutineType(types: !2163)
!2163 = !{!17, !2160}
!2164 = distinct !DISubprogram(name: "EftOrbTail_Create", scope: !28, file: !28, line: 785, type: !2165, scopeLine: 785, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2167, keyInstructions: true)
!2165 = !DISubroutineType(types: !2166)
!2166 = !{!229, !3, !3}
!2167 = !{!2168, !2169, !2170, !2171}
!2168 = !DILocalVariable(name: "objId", arg: 1, scope: !2164, file: !28, line: 785, type: !3)
!2169 = !DILocalVariable(name: "kind", arg: 2, scope: !2164, file: !28, line: 785, type: !3)
!2170 = !DILocalVariable(name: "arg", scope: !2164, file: !28, line: 786, type: !247)
!2171 = !DILocalVariable(name: "mgr", scope: !2164, file: !28, line: 787, type: !53)
!2172 = distinct !DIAssignID()
!2173 = !DILocation(line: 0, scope: !2164)
!2174 = !DILocation(line: 786, column: 5, scope: !2164)
!2175 = !DILocation(line: 786, column: 19, scope: !2164)
!2176 = distinct !DIAssignID()
!2177 = !DILocation(line: 786, column: 33, scope: !2164)
!2178 = !DILocation(line: 786, column: 33, scope: !2164, atomGroup: 1, atomRank: 1)
!2179 = distinct !DIAssignID()
!2180 = !DILocation(line: 786, column: 25, scope: !2164)
!2181 = !DILocation(line: 786, column: 76, scope: !2164, atomGroup: 1, atomRank: 2)
!2182 = !DILocation(line: 786, column: 25, scope: !2164, atomGroup: 1, atomRank: 1)
!2183 = distinct !DIAssignID()
!2184 = !DILocation(line: 786, column: 82, scope: !2164, atomGroup: 1, atomRank: 2)
!2185 = distinct !DIAssignID()
!2186 = !DILocation(line: 789, column: 9, scope: !2187)
!2187 = distinct !DILexicalBlock(scope: !2164, file: !28, line: 789, column: 9)
!2188 = !DILocation(line: 789, column: 21, scope: !2187, atomGroup: 2, atomRank: 2)
!2189 = !DILocation(line: 789, column: 21, scope: !2187, atomGroup: 2, atomRank: 1)
!2190 = !DILocation(line: 792, column: 24, scope: !2164, atomGroup: 4, atomRank: 2)
!2191 = !DILocation(line: 794, column: 17, scope: !2192, atomGroup: 5, atomRank: 2)
!2192 = distinct !DILexicalBlock(scope: !2193, file: !28, line: 794, column: 13)
!2193 = distinct !DILexicalBlock(scope: !2164, file: !28, line: 793, column: 8)
!2194 = !DILocation(line: 794, column: 17, scope: !2192, atomGroup: 5, atomRank: 1)
!2195 = !DILocation(line: 797, column: 18, scope: !2196)
!2196 = distinct !DILexicalBlock(scope: !2193, file: !28, line: 797, column: 13)
!2197 = !DILocation(line: 797, column: 23, scope: !2196, atomGroup: 7, atomRank: 2)
!2198 = !DILocation(line: 797, column: 23, scope: !2196, atomGroup: 7, atomRank: 1)
!2199 = !DILocation(line: 801, column: 35, scope: !2164)
!2200 = !DILocation(line: 801, column: 35, scope: !2164, atomGroup: 9, atomRank: 2)
!2201 = !DILocation(line: 801, column: 9, scope: !2164)
!2202 = !DILocation(line: 801, column: 15, scope: !2164, atomGroup: 9, atomRank: 1)
!2203 = distinct !DIAssignID()
!2204 = !DILocation(line: 802, column: 35, scope: !2164, atomGroup: 10, atomRank: 2)
!2205 = !DILocation(line: 802, column: 15, scope: !2164, atomGroup: 10, atomRank: 1)
!2206 = distinct !DIAssignID()
!2207 = !DILocation(line: 803, column: 32, scope: !2164)
!2208 = !DILocation(line: 803, column: 12, scope: !2164, atomGroup: 11, atomRank: 2)
!2209 = !DILocation(line: 803, column: 5, scope: !2164, atomGroup: 11, atomRank: 1)
!2210 = !DILocation(line: 804, column: 1, scope: !2164)
!2211 = !DILocation(line: 804, column: 1, scope: !2164, atomGroup: 12, atomRank: 1)
!2212 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !28, file: !28, line: 67, type: !2213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2213 = !DISubroutineType(types: !2214)
!2214 = !{!229, !225, !225, !225}
!2215 = distinct !DISubprogram(name: "EftOrbTail_Burst", scope: !28, file: !28, line: 807, type: !2216, scopeLine: 807, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2218, keyInstructions: true)
!2216 = !DISubroutineType(types: !2217)
!2217 = !{!3, !229}
!2218 = !{!2219, !2220}
!2219 = !DILocalVariable(name: "task", arg: 1, scope: !2215, file: !28, line: 807, type: !229)
!2220 = !DILocalVariable(name: "w", scope: !2215, file: !28, line: 808, type: !259)
!2221 = !DILocation(line: 0, scope: !2215)
!2222 = !DILocation(line: 810, column: 9, scope: !2223)
!2223 = distinct !DILexicalBlock(scope: !2215, file: !28, line: 810, column: 9)
!2224 = !DILocation(line: 810, column: 21, scope: !2223, atomGroup: 1, atomRank: 2)
!2225 = !DILocation(line: 810, column: 21, scope: !2223, atomGroup: 1, atomRank: 1)
!2226 = !DILocation(line: 813, column: 22, scope: !2227)
!2227 = distinct !DILexicalBlock(scope: !2215, file: !28, line: 813, column: 9)
!2228 = !DILocation(line: 813, column: 26, scope: !2227, atomGroup: 3, atomRank: 2)
!2229 = !DILocation(line: 813, column: 26, scope: !2227, atomGroup: 3, atomRank: 1)
!2230 = !DILocation(line: 819, column: 15, scope: !2231)
!2231 = distinct !DILexicalBlock(scope: !2215, file: !28, line: 819, column: 9)
!2232 = !DILocation(line: 819, column: 9, scope: !2231)
!2233 = !DILocation(line: 819, column: 22, scope: !2231, atomGroup: 7, atomRank: 2)
!2234 = !DILocation(line: 819, column: 22, scope: !2231, atomGroup: 7, atomRank: 1)
!2235 = !DILocation(line: 822, column: 15, scope: !2215)
!2236 = !DILocation(line: 822, column: 15, scope: !2215, atomGroup: 9, atomRank: 2)
!2237 = !DILocation(line: 823, column: 11, scope: !2238, atomGroup: 10, atomRank: 2)
!2238 = distinct !DILexicalBlock(scope: !2215, file: !28, line: 823, column: 9)
!2239 = !DILocation(line: 823, column: 11, scope: !2238, atomGroup: 10, atomRank: 1)
!2240 = !DILocation(line: 826, column: 12, scope: !2241)
!2241 = distinct !DILexicalBlock(scope: !2215, file: !28, line: 826, column: 9)
!2242 = !DILocation(line: 826, column: 18, scope: !2241)
!2243 = !DILocation(line: 826, column: 18, scope: !2241, atomGroup: 12, atomRank: 2)
!2244 = !DILocation(line: 826, column: 18, scope: !2241, atomGroup: 12, atomRank: 1)
!2245 = !DILocation(line: 827, column: 18, scope: !2246, atomGroup: 13, atomRank: 2)
!2246 = distinct !DILexicalBlock(scope: !2241, file: !28, line: 826, column: 27)
!2247 = !DILocation(line: 827, column: 18, scope: !2246, atomGroup: 13, atomRank: 1)
!2248 = !DILocation(line: 828, column: 9, scope: !2246, atomGroup: 14, atomRank: 1)
!2249 = !DILocation(line: 831, column: 1, scope: !2215, atomGroup: 16, atomRank: 1)
!2250 = distinct !DISubprogram(name: "EftOrbTail_End", scope: !28, file: !28, line: 834, type: !2216, scopeLine: 834, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2251, keyInstructions: true)
!2251 = !{!2252, !2253}
!2252 = !DILocalVariable(name: "task", arg: 1, scope: !2250, file: !28, line: 834, type: !229)
!2253 = !DILocalVariable(name: "w", scope: !2250, file: !28, line: 835, type: !259)
!2254 = !DILocation(line: 0, scope: !2250)
!2255 = !DILocation(line: 837, column: 9, scope: !2256)
!2256 = distinct !DILexicalBlock(scope: !2250, file: !28, line: 837, column: 9)
!2257 = !DILocation(line: 837, column: 21, scope: !2256, atomGroup: 1, atomRank: 2)
!2258 = !DILocation(line: 837, column: 21, scope: !2256, atomGroup: 1, atomRank: 1)
!2259 = !DILocation(line: 840, column: 22, scope: !2260)
!2260 = distinct !DILexicalBlock(scope: !2250, file: !28, line: 840, column: 9)
!2261 = !DILocation(line: 840, column: 26, scope: !2260, atomGroup: 3, atomRank: 2)
!2262 = !DILocation(line: 840, column: 26, scope: !2260, atomGroup: 3, atomRank: 1)
!2263 = !DILocation(line: 846, column: 15, scope: !2264)
!2264 = distinct !DILexicalBlock(scope: !2250, file: !28, line: 846, column: 9)
!2265 = !DILocation(line: 846, column: 9, scope: !2264)
!2266 = !DILocation(line: 846, column: 22, scope: !2264, atomGroup: 7, atomRank: 2)
!2267 = !DILocation(line: 846, column: 22, scope: !2264, atomGroup: 7, atomRank: 1)
!2268 = !DILocation(line: 849, column: 15, scope: !2250)
!2269 = !DILocation(line: 849, column: 15, scope: !2250, atomGroup: 9, atomRank: 2)
!2270 = !DILocation(line: 850, column: 11, scope: !2271, atomGroup: 10, atomRank: 2)
!2271 = distinct !DILexicalBlock(scope: !2250, file: !28, line: 850, column: 9)
!2272 = !DILocation(line: 850, column: 11, scope: !2271, atomGroup: 10, atomRank: 1)
!2273 = !DILocation(line: 853, column: 12, scope: !2274)
!2274 = distinct !DILexicalBlock(scope: !2250, file: !28, line: 853, column: 9)
!2275 = !DILocation(line: 853, column: 18, scope: !2274)
!2276 = !DILocation(line: 853, column: 18, scope: !2274, atomGroup: 12, atomRank: 2)
!2277 = !DILocation(line: 853, column: 18, scope: !2274, atomGroup: 12, atomRank: 1)
!2278 = !DILocation(line: 854, column: 18, scope: !2279, atomGroup: 13, atomRank: 2)
!2279 = distinct !DILexicalBlock(scope: !2274, file: !28, line: 853, column: 27)
!2280 = !DILocation(line: 854, column: 18, scope: !2279, atomGroup: 13, atomRank: 1)
!2281 = !DILocation(line: 855, column: 9, scope: !2279, atomGroup: 14, atomRank: 1)
!2282 = !DILocation(line: 858, column: 1, scope: !2250, atomGroup: 16, atomRank: 1)
!2283 = distinct !DISubprogram(name: "EftOrbTail_Kill", scope: !28, file: !28, line: 861, type: !2216, scopeLine: 861, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2284, keyInstructions: true)
!2284 = !{!2285, !2286}
!2285 = !DILocalVariable(name: "task", arg: 1, scope: !2283, file: !28, line: 861, type: !229)
!2286 = !DILocalVariable(name: "w", scope: !2283, file: !28, line: 862, type: !259)
!2287 = !DILocation(line: 0, scope: !2283)
!2288 = !DILocation(line: 864, column: 9, scope: !2289)
!2289 = distinct !DILexicalBlock(scope: !2283, file: !28, line: 864, column: 9)
!2290 = !DILocation(line: 864, column: 21, scope: !2289, atomGroup: 1, atomRank: 2)
!2291 = !DILocation(line: 864, column: 21, scope: !2289, atomGroup: 1, atomRank: 1)
!2292 = !DILocation(line: 867, column: 22, scope: !2293)
!2293 = distinct !DILexicalBlock(scope: !2283, file: !28, line: 867, column: 9)
!2294 = !DILocation(line: 867, column: 26, scope: !2293, atomGroup: 3, atomRank: 2)
!2295 = !DILocation(line: 867, column: 26, scope: !2293, atomGroup: 3, atomRank: 1)
!2296 = !DILocation(line: 873, column: 15, scope: !2297)
!2297 = distinct !DILexicalBlock(scope: !2283, file: !28, line: 873, column: 9)
!2298 = !DILocation(line: 873, column: 9, scope: !2297)
!2299 = !DILocation(line: 873, column: 22, scope: !2297, atomGroup: 7, atomRank: 2)
!2300 = !DILocation(line: 873, column: 22, scope: !2297, atomGroup: 7, atomRank: 1)
!2301 = !DILocation(line: 876, column: 15, scope: !2283)
!2302 = !DILocation(line: 876, column: 15, scope: !2283, atomGroup: 9, atomRank: 2)
!2303 = !DILocation(line: 877, column: 11, scope: !2304, atomGroup: 10, atomRank: 2)
!2304 = distinct !DILexicalBlock(scope: !2283, file: !28, line: 877, column: 9)
!2305 = !DILocation(line: 877, column: 11, scope: !2304, atomGroup: 10, atomRank: 1)
!2306 = !DILocation(line: 880, column: 12, scope: !2307)
!2307 = distinct !DILexicalBlock(scope: !2283, file: !28, line: 880, column: 9)
!2308 = !DILocation(line: 880, column: 18, scope: !2307)
!2309 = !DILocation(line: 880, column: 18, scope: !2307, atomGroup: 12, atomRank: 2)
!2310 = !DILocation(line: 880, column: 18, scope: !2307, atomGroup: 12, atomRank: 1)
!2311 = !DILocation(line: 881, column: 18, scope: !2312, atomGroup: 13, atomRank: 2)
!2312 = distinct !DILexicalBlock(scope: !2307, file: !28, line: 880, column: 27)
!2313 = !DILocation(line: 881, column: 18, scope: !2312, atomGroup: 13, atomRank: 1)
!2314 = !DILocation(line: 882, column: 9, scope: !2312, atomGroup: 14, atomRank: 1)
!2315 = !DILocation(line: 885, column: 1, scope: !2283, atomGroup: 16, atomRank: 1)
!2316 = distinct !DISubprogram(name: "EftOrbTail_SetPos", scope: !28, file: !28, line: 888, type: !2317, scopeLine: 888, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2319, keyInstructions: true)
!2317 = !DISubroutineType(types: !2318)
!2318 = !{null, !229, !7}
!2319 = !{!2320, !2321, !2322, !2324, !2325}
!2320 = !DILocalVariable(name: "task", arg: 1, scope: !2316, file: !28, line: 888, type: !229)
!2321 = !DILocalVariable(name: "pos", arg: 2, scope: !2316, file: !28, line: 888, type: !7)
!2322 = !DILocalVariable(name: "node", scope: !2316, file: !28, line: 889, type: !2323)
!2323 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 256, align: 128, elements: !152)
!2324 = !DILocalVariable(name: "d", scope: !2316, file: !28, line: 890, type: !7)
!2325 = !DILocalVariable(name: "w", scope: !2326, file: !28, line: 894, type: !259)
!2326 = distinct !DILexicalBlock(scope: !2327, file: !28, line: 893, column: 61)
!2327 = distinct !DILexicalBlock(scope: !2328, file: !28, line: 893, column: 13)
!2328 = distinct !DILexicalBlock(scope: !2329, file: !28, line: 892, column: 52)
!2329 = distinct !DILexicalBlock(scope: !2316, file: !28, line: 892, column: 9)
!2330 = distinct !DIAssignID()
!2331 = !DILocation(line: 0, scope: !2316)
!2332 = distinct !DIAssignID()
!2333 = !DILocation(line: 889, column: 5, scope: !2316)
!2334 = !DILocation(line: 889, column: 14, scope: !2316, atomGroup: 1, atomRank: 1)
!2335 = distinct !DIAssignID()
!2336 = !DILocation(line: 890, column: 5, scope: !2316)
!2337 = !DILocation(line: 890, column: 14, scope: !2316, atomGroup: 2, atomRank: 1)
!2338 = distinct !DIAssignID()
!2339 = !DILocation(line: 892, column: 9, scope: !2329)
!2340 = !DILocation(line: 892, column: 21, scope: !2329, atomGroup: 3, atomRank: 2)
!2341 = !DILocation(line: 892, column: 26, scope: !2329, atomGroup: 3, atomRank: 1)
!2342 = !DILocation(line: 892, column: 42, scope: !2329)
!2343 = !DILocation(line: 892, column: 46, scope: !2329, atomGroup: 4, atomRank: 2)
!2344 = !DILocation(line: 892, column: 26, scope: !2329, atomGroup: 4, atomRank: 1)
!2345 = !DILocation(line: 893, column: 32, scope: !2327)
!2346 = !DILocation(line: 893, column: 26, scope: !2327)
!2347 = !DILocation(line: 893, column: 39, scope: !2327, atomGroup: 6, atomRank: 2)
!2348 = !DILocation(line: 893, column: 23, scope: !2327, atomGroup: 6, atomRank: 1)
!2349 = !DILocation(line: 894, column: 51, scope: !2326)
!2350 = !DILocation(line: 894, column: 51, scope: !2326, atomGroup: 7, atomRank: 2)
!2351 = !DILocation(line: 0, scope: !2326)
!2352 = !DILocation(line: 896, column: 19, scope: !2353, atomGroup: 8, atomRank: 2)
!2353 = distinct !DILexicalBlock(scope: !2326, file: !28, line: 896, column: 17)
!2354 = !DILocation(line: 896, column: 19, scope: !2353, atomGroup: 8, atomRank: 1)
!2355 = !DILocation(line: 897, column: 24, scope: !2356)
!2356 = distinct !DILexicalBlock(scope: !2357, file: !28, line: 897, column: 21)
!2357 = distinct !DILexicalBlock(scope: !2353, file: !28, line: 896, column: 25)
!2358 = !DILocation(line: 897, column: 30, scope: !2356)
!2359 = !DILocation(line: 897, column: 30, scope: !2356, atomGroup: 9, atomRank: 2)
!2360 = !DILocation(line: 897, column: 30, scope: !2356, atomGroup: 9, atomRank: 1)
!2361 = !DILocation(line: 898, column: 34, scope: !2362)
!2362 = distinct !DILexicalBlock(scope: !2363, file: !28, line: 898, column: 25)
!2363 = distinct !DILexicalBlock(scope: !2356, file: !28, line: 897, column: 39)
!2364 = !DILocation(line: 898, column: 34, scope: !2362, atomGroup: 10, atomRank: 2)
!2365 = !DILocation(line: 898, column: 34, scope: !2362, atomGroup: 10, atomRank: 1)
!2366 = !DILocation(line: 899, column: 39, scope: !2367)
!2367 = distinct !DILexicalBlock(scope: !2362, file: !28, line: 898, column: 43)
!2368 = !DILocation(line: 899, column: 35, scope: !2367)
!2369 = !DILocation(line: 899, column: 52, scope: !2367)
!2370 = !DILocation(line: 899, column: 48, scope: !2367)
!2371 = !DILocation(line: 899, column: 25, scope: !2367)
!2372 = !DILocation(line: 900, column: 21, scope: !2367)
!2373 = !DILocation(line: 901, column: 54, scope: !2374)
!2374 = distinct !DILexicalBlock(scope: !2362, file: !28, line: 900, column: 28)
!2375 = !DILocation(line: 901, column: 47, scope: !2374)
!2376 = !DILocation(line: 901, column: 25, scope: !2374)
!2377 = !DILocation(line: 902, column: 54, scope: !2374)
!2378 = !DILocation(line: 902, column: 47, scope: !2374)
!2379 = !DILocation(line: 902, column: 65, scope: !2374)
!2380 = !DILocation(line: 902, column: 25, scope: !2374)
!2381 = !DILocation(line: 903, column: 25, scope: !2374)
!2382 = !DILocation(line: 904, column: 25, scope: !2374)
!2383 = !DILocation(line: 905, column: 38, scope: !2374)
!2384 = !DILocation(line: 905, column: 34, scope: !2374)
!2385 = !DILocation(line: 905, column: 25, scope: !2374)
!2386 = !DILocation(line: 906, column: 34, scope: !2374)
!2387 = !DILocation(line: 906, column: 34, scope: !2374, atomGroup: 11, atomRank: 2)
!2388 = !DILocation(line: 906, column: 34, scope: !2374, atomGroup: 11, atomRank: 1)
!2389 = !DILocation(line: 908, column: 35, scope: !2363)
!2390 = !DILocation(line: 908, column: 31, scope: !2363)
!2391 = !DILocation(line: 908, column: 21, scope: !2363)
!2392 = !DILocation(line: 909, column: 17, scope: !2363)
!2393 = !DILocation(line: 913, column: 1, scope: !2316)
!2394 = !DILocation(line: 913, column: 1, scope: !2316, atomGroup: 12, atomRank: 1)
!2395 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !28, file: !28, line: 77, type: !2396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2396 = !DISubroutineType(types: !2397)
!2397 = !{null, !3, !3, !487}
!2398 = distinct !DISubprogram(name: "EftOrbTail_IsActive", scope: !28, file: !28, line: 916, type: !2216, scopeLine: 916, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2399, keyInstructions: true)
!2399 = !{!2400, !2401}
!2400 = !DILocalVariable(name: "task", arg: 1, scope: !2398, file: !28, line: 916, type: !229)
!2401 = !DILocalVariable(name: "w", scope: !2398, file: !28, line: 917, type: !259)
!2402 = !DILocation(line: 0, scope: !2398)
!2403 = !DILocation(line: 919, column: 9, scope: !2404)
!2404 = distinct !DILexicalBlock(scope: !2398, file: !28, line: 919, column: 9)
!2405 = !DILocation(line: 919, column: 21, scope: !2404, atomGroup: 1, atomRank: 2)
!2406 = !DILocation(line: 919, column: 21, scope: !2404, atomGroup: 1, atomRank: 1)
!2407 = !DILocation(line: 922, column: 22, scope: !2408)
!2408 = distinct !DILexicalBlock(scope: !2398, file: !28, line: 922, column: 9)
!2409 = !DILocation(line: 922, column: 26, scope: !2408, atomGroup: 3, atomRank: 2)
!2410 = !DILocation(line: 922, column: 26, scope: !2408, atomGroup: 3, atomRank: 1)
!2411 = !DILocation(line: 928, column: 15, scope: !2412)
!2412 = distinct !DILexicalBlock(scope: !2398, file: !28, line: 928, column: 9)
!2413 = !DILocation(line: 928, column: 9, scope: !2412)
!2414 = !DILocation(line: 928, column: 22, scope: !2412, atomGroup: 7, atomRank: 2)
!2415 = !DILocation(line: 928, column: 22, scope: !2412, atomGroup: 7, atomRank: 1)
!2416 = !DILocation(line: 931, column: 15, scope: !2398)
!2417 = !DILocation(line: 931, column: 15, scope: !2398, atomGroup: 9, atomRank: 2)
!2418 = !DILocation(line: 932, column: 11, scope: !2419, atomGroup: 10, atomRank: 2)
!2419 = distinct !DILexicalBlock(scope: !2398, file: !28, line: 932, column: 9)
!2420 = !DILocation(line: 932, column: 11, scope: !2419, atomGroup: 10, atomRank: 1)
!2421 = !DILocation(line: 935, column: 14, scope: !2422)
!2422 = distinct !DILexicalBlock(scope: !2398, file: !28, line: 935, column: 9)
!2423 = !DILocation(line: 935, column: 20, scope: !2422)
!2424 = !DILocation(line: 939, column: 1, scope: !2398, atomGroup: 15, atomRank: 1)
!2425 = distinct !DISubprogram(name: "EftOrbTail_Stub0", scope: !28, file: !28, line: 942, type: !220, scopeLine: 942, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2426 = !DILocation(line: 943, column: 5, scope: !2425, atomGroup: 1, atomRank: 1)
!2427 = distinct !DISubprogram(name: "EftOrbTail_Stub1", scope: !28, file: !28, line: 946, type: !220, scopeLine: 946, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2428 = !DILocation(line: 947, column: 5, scope: !2427, atomGroup: 1, atomRank: 1)
!2429 = distinct !DISubprogram(name: "EftOrbTail_Stub2", scope: !28, file: !28, line: 950, type: !220, scopeLine: 950, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2430 = !DILocation(line: 951, column: 5, scope: !2429, atomGroup: 1, atomRank: 1)
!2431 = distinct !DISubprogram(name: "EftOrbTail_Stub3", scope: !28, file: !28, line: 954, type: !29, scopeLine: 954, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2432 = !DILocation(line: 955, column: 1, scope: !2431, atomGroup: 1, atomRank: 1)
!2433 = distinct !DISubprogram(name: "EftOrbTail_Stub4", scope: !28, file: !28, line: 957, type: !29, scopeLine: 957, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2434 = !DILocation(line: 958, column: 1, scope: !2433, atomGroup: 1, atomRank: 1)

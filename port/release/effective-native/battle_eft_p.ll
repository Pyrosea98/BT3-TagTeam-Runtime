; ModuleID = '/src/src/battle/eft_p.c'
source_filename = "/src/src/battle/eft_p.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.PortBigDisc = type { i32, i32, i32, [4 x i8], [80 x i8] }
%union.EftPVec = type { %struct.anon }
%struct.anon = type { float, float, float, float }
%struct.EftPGroup = type { i32, i32, i8, [7 x i8] }
%struct.EftPPart = type { [8 x i8], i8, i8, i8, [53 x i8] }
%struct.EftPTexEntry = type { i64, i64 }
%struct.EftDiscNode = type { i32, i32, i32 }
%struct.EftDiscArg = type { i32, i32, [8 x i8], %union.EftPVec, %union.EftPVec, float, float, float, float, float, float, float, float, float, i8, i8, i8, i8, i32, i32 }
%struct.Mtx44 = type { [4 x [4 x float]] }

@sBigDisc = internal global [128 x %struct.PortBigDisc] zeroinitializer, align 16, !dbg !0
@sBigDiscEpoch = internal unnamed_addr global i32 1, align 4, !dbg !229
@.str = private unnamed_addr constant [45 x i8] c"big disc redirected original/new/tier/effect\00", align 1, !dbg !193
@gEftDisc = external local_unnamed_addr global i32, align 4
@D_002C3B38 = external global [0 x i32], align 4
@sStoryDisc = internal unnamed_addr global i32 0, align 4, !dbg !200
@sStoryDiscScale = internal unnamed_addr global float 0.000000e+00, align 4, !dbg !227
@sStoryDiscPos = internal global %union.EftPVec zeroinitializer, align 16, !dbg !225

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_BigDiscSource(ptr noundef readnone captures(address) %0) local_unnamed_addr #0 !dbg !252 {
    #dbg_value(ptr %0, !256, !DIExpression(), !258)
    #dbg_value(i32 0, !257, !DIExpression(), !258)
  %2 = load i32, ptr @sBigDiscEpoch, align 4
  br label %3, !dbg !259

3:                                                ; preds = %27, %1
  %4 = phi i64 [ 0, %1 ], [ %28, %27 ]
    #dbg_value(i64 %4, !257, !DIExpression(), !258)
  %5 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %4, !dbg !260
  %6 = load i32, ptr %5, align 16, !dbg !263
  %7 = icmp eq i32 %6, 0, !dbg !264
  br i1 %7, label %15, label %8, !dbg !265

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !266
  %10 = load i32, ptr %9, align 8, !dbg !266
  %11 = icmp eq i32 %10, %2, !dbg !267
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %13 = icmp eq ptr %0, %12
  %14 = select i1 %11, i1 %13, i1 false, !dbg !268
  br i1 %14, label %30, label %15, !dbg !268

15:                                               ; preds = %3, %8
    #dbg_value(i64 %4, !257, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !258)
  %16 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %4, !dbg !260
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 96, !dbg !260
  %18 = load i32, ptr %17, align 16, !dbg !263
  %19 = icmp eq i32 %18, 0, !dbg !269
  br i1 %19, label %27, label %20, !dbg !270

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr %16, i64 104, !dbg !266
  %22 = load i32, ptr %21, align 8, !dbg !266
  %23 = icmp eq i32 %22, %2, !dbg !271
  %24 = getelementptr inbounds nuw i8, ptr %16, i64 112
  %25 = icmp eq ptr %0, %24
  %26 = select i1 %23, i1 %25, i1 false, !dbg !272
  br i1 %26, label %30, label %27, !dbg !272

27:                                               ; preds = %20, %15
  %28 = add nuw nsw i64 %4, 2, !dbg !273
    #dbg_value(i64 %28, !257, !DIExpression(), !258)
  %29 = icmp eq i64 %28, 128, !dbg !274
  br i1 %29, label %30, label %3, !dbg !275, !llvm.loop !276

30:                                               ; preds = %27, %20, %8
  %31 = phi i32 [ 1, %8 ], [ 0, %27 ], [ 1, %20 ], !dbg !279
  ret i32 %31, !dbg !280
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_BigDiscReset() local_unnamed_addr #2 !dbg !281 {
  %1 = load i32, ptr @sBigDiscEpoch, align 4, !dbg !284
  %2 = add i32 %1, 1, !dbg !286
  %3 = tail call i32 @llvm.umax.i32(i32 %2, i32 1), !dbg !287
  store i32 %3, ptr @sBigDiscEpoch, align 4, !dbg !288
  ret void, !dbg !289
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_BigDiscForget(ptr noundef %0) local_unnamed_addr #3 !dbg !290 {
    #dbg_value(ptr %0, !294, !DIExpression(), !297)
    #dbg_value(ptr %0, !298, !DIExpression(), !304)
    #dbg_value(i32 0, !303, !DIExpression(), !304)
  %2 = ptrtoint ptr %0 to i64
  %3 = trunc i64 %2 to i32
  br label %22, !dbg !306

4:                                                ; preds = %22
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !304)
  %5 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %23, !dbg !307
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 96, !dbg !307
  %7 = load i32, ptr %6, align 16, !dbg !310
  %8 = icmp eq i32 %7, %3, !dbg !311
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !304)
  br i1 %8, label %31, label %9, !dbg !312

9:                                                ; preds = %4
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !304)
  %10 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %23, !dbg !307
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 192, !dbg !307
  %12 = load i32, ptr %11, align 16, !dbg !310
  %13 = icmp eq i32 %12, %3, !dbg !313
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !304)
  br i1 %13, label %29, label %14, !dbg !314

14:                                               ; preds = %9
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !304)
  %15 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %23, !dbg !307
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 288, !dbg !307
  %17 = load i32, ptr %16, align 16, !dbg !310
  %18 = icmp eq i32 %17, %3, !dbg !315
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !304)
  br i1 %18, label %27, label %19, !dbg !316

19:                                               ; preds = %14
  %20 = add nuw nsw i64 %23, 4, !dbg !317
    #dbg_value(i64 %20, !303, !DIExpression(), !304)
  %21 = icmp eq i64 %20, 128, !dbg !318
  br i1 %21, label %35, label %22, !dbg !319, !llvm.loop !320

22:                                               ; preds = %19, %1
  %23 = phi i64 [ 0, %1 ], [ %20, %19 ]
    #dbg_value(i64 %23, !303, !DIExpression(), !304)
  %24 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %23, !dbg !307
  %25 = load i32, ptr %24, align 16, !dbg !310
  %26 = icmp eq i32 %25, %3, !dbg !323
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !304)
  br i1 %26, label %33, label %4, !dbg !324

27:                                               ; preds = %14
  %28 = getelementptr inbounds nuw i8, ptr %15, i64 288
  br label %33, !dbg !325

29:                                               ; preds = %9
  %30 = getelementptr inbounds nuw i8, ptr %10, i64 192
  br label %33, !dbg !325

31:                                               ; preds = %4
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 96
  br label %33, !dbg !325

33:                                               ; preds = %22, %31, %29, %27
  %34 = phi ptr [ %32, %31 ], [ %30, %29 ], [ %28, %27 ], [ %24, %22 ], !dbg !307
    #dbg_value(ptr %34, !295, !DIExpression(), !297)
  store i32 0, ptr %34, align 16, !dbg !325
  br label %35, !dbg !327

35:                                               ; preds = %19, %33
  ret void, !dbg !328
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_BigDiscReady(ptr noundef %0) local_unnamed_addr #4 !dbg !329 {
    #dbg_value(ptr %0, !331, !DIExpression(), !337)
    #dbg_value(ptr %0, !332, !DIExpression(), !337)
  %2 = tail call i32 @Port_BloodReviewEnabled(i32 noundef 2) #15, !dbg !338
  %3 = icmp ne i32 %2, 0, !dbg !340
  %4 = icmp ne ptr %0, null
  %5 = and i1 %4, %3, !dbg !341
  br i1 %5, label %6, label %70, !dbg !341

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !342
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !342
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !343
  br i1 %9, label %70, label %10, !dbg !344

10:                                               ; preds = %6
  %11 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !345
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftDisc_Update to ptr addrspace(271)), !dbg !346
  br i1 %12, label %13, label %70, !dbg !347

13:                                               ; preds = %10
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !348
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !348
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !349
  br i1 %16, label %70, label %17, !dbg !350

17:                                               ; preds = %13
    #dbg_value(ptr %0, !298, !DIExpression(), !351)
    #dbg_value(i32 0, !303, !DIExpression(), !351)
  %18 = ptrtoint ptr %0 to i64
  %19 = trunc i64 %18 to i32
  br label %38, !dbg !354

20:                                               ; preds = %38
    #dbg_value(i64 %39, !303, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !351)
  %21 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %39, !dbg !355
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 96, !dbg !355
  %23 = load i32, ptr %22, align 16, !dbg !356
  %24 = icmp eq i32 %23, %19, !dbg !357
    #dbg_value(i64 %39, !303, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !351)
  br i1 %24, label %70, label %25, !dbg !358

25:                                               ; preds = %20
    #dbg_value(i64 %39, !303, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !351)
  %26 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %39, !dbg !355
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 192, !dbg !355
  %28 = load i32, ptr %27, align 16, !dbg !356
  %29 = icmp eq i32 %28, %19, !dbg !359
    #dbg_value(i64 %39, !303, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !351)
  br i1 %29, label %70, label %30, !dbg !360

30:                                               ; preds = %25
    #dbg_value(i64 %39, !303, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !351)
  %31 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %39, !dbg !355
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 288, !dbg !355
  %33 = load i32, ptr %32, align 16, !dbg !356
  %34 = icmp eq i32 %33, %19, !dbg !361
    #dbg_value(i64 %39, !303, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !351)
  br i1 %34, label %70, label %35, !dbg !362

35:                                               ; preds = %30
  %36 = add nuw nsw i64 %39, 4, !dbg !363
    #dbg_value(i64 %36, !303, !DIExpression(), !351)
  %37 = icmp eq i64 %36, 128, !dbg !364
  br i1 %37, label %43, label %38, !dbg !365, !llvm.loop !366

38:                                               ; preds = %35, %17
  %39 = phi i64 [ 0, %17 ], [ %36, %35 ]
    #dbg_value(i64 %39, !303, !DIExpression(), !351)
  %40 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %39, !dbg !355
  %41 = load i32, ptr %40, align 16, !dbg !356
  %42 = icmp eq i32 %41, %19, !dbg !369
    #dbg_value(i64 %39, !303, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !351)
  br i1 %42, label %70, label %20, !dbg !370

43:                                               ; preds = %35
  %44 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !371
    #dbg_value(ptr %44, !334, !DIExpression(), !337)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 1212, !dbg !372
  %46 = load i32, ptr %45, align 4, !dbg !372
  %47 = and i32 %46, 175, !dbg !374
  %48 = icmp eq i32 %47, 161, !dbg !374
  br i1 %48, label %49, label %70, !dbg !374

49:                                               ; preds = %43
  %50 = getelementptr inbounds nuw i8, ptr %44, i64 48, !dbg !375
  %51 = load ptr addrspace(271), ptr %50, align 16, !dbg !376
  %52 = icmp eq ptr addrspace(271) %51, null, !dbg !377
  br i1 %52, label %70, label %53, !dbg !378

53:                                               ; preds = %49
  %54 = getelementptr inbounds nuw i8, ptr %44, i64 135, !dbg !379
  %55 = load i8, ptr %54, align 1, !dbg !379
  %56 = icmp ult i8 %55, 2, !dbg !380
  br i1 %56, label %70, label %57, !dbg !381

57:                                               ; preds = %53
  %58 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !382
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 4, !dbg !382
  %60 = load i32, ptr %59, align 4, !dbg !383
    #dbg_value(i32 %60, !336, !DIExpression(), !337)
  %61 = add i32 %60, -2, !dbg !384
  %62 = icmp ult i32 %61, 3, !dbg !384
  br i1 %62, label %63, label %70, !dbg !384

63:                                               ; preds = %57
  %64 = getelementptr inbounds nuw i8, ptr %44, i64 100, !dbg !385
  %65 = load float, ptr %64, align 4, !dbg !385
  %66 = fcmp ogt float %65, 0x3F50624DC0000000, !dbg !386
  br i1 %66, label %67, label %70, !dbg !387

67:                                               ; preds = %63
  %68 = fcmp olt float %65, 1.000000e+03, !dbg !388
  %69 = zext i1 %68 to i32, !dbg !389
  br label %70

70:                                               ; preds = %38, %20, %25, %30, %57, %63, %67, %43, %49, %53, %1, %6, %10, %13
  %71 = phi i32 [ 0, %43 ], [ 0, %1 ], [ 0, %57 ], [ 0, %13 ], [ 0, %10 ], [ 0, %6 ], [ 0, %53 ], [ 0, %49 ], [ 0, %63 ], [ %69, %67 ], [ 0, %30 ], [ 0, %25 ], [ 0, %20 ], [ 0, %38 ], !dbg !337
  ret i32 %71, !dbg !390
}

; Function Attrs: noimplicitfloat
declare !dbg !391 dso_local i32 @Port_BloodReviewEnabled(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare dso_local void @EftDisc_Update(ptr noundef) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 3) i32 @Port_BigDiscTry(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef readonly captures(address_is_null) %3) local_unnamed_addr #4 !dbg !394 {
  %5 = alloca %union.EftPVec, align 16, !DIAssignID !418
    #dbg_assign(i1 poison, !408, !DIExpression(), !418, ptr %5, !DIExpression(), !419)
  %6 = alloca %union.EftPVec, align 16, !DIAssignID !420
    #dbg_assign(i1 poison, !409, !DIExpression(), !420, ptr %6, !DIExpression(), !419)
    #dbg_value(ptr %0, !400, !DIExpression(), !419)
    #dbg_value(i32 %1, !401, !DIExpression(), !419)
    #dbg_value(ptr %2, !402, !DIExpression(), !419)
    #dbg_value(ptr %3, !403, !DIExpression(), !419)
    #dbg_value(ptr %0, !404, !DIExpression(), !419)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #16, !dbg !421
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #16, !dbg !421
    #dbg_value(ptr %3, !415, !DIExpression(), !419)
    #dbg_value(ptr %0, !331, !DIExpression(), !422)
    #dbg_value(ptr %0, !332, !DIExpression(), !422)
  %7 = tail call i32 @Port_BloodReviewEnabled(i32 noundef 2) #15, !dbg !425
  %8 = icmp ne i32 %7, 0, !dbg !426
  %9 = icmp ne ptr %0, null
  %10 = and i1 %9, %8, !dbg !427
  br i1 %10, label %11, label %297, !dbg !427

11:                                               ; preds = %4
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !428
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !428
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !429
  br i1 %14, label %297, label %15, !dbg !430

15:                                               ; preds = %11
  %16 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !431
  %17 = icmp eq ptr addrspace(271) %16, addrspacecast (ptr @EftDisc_Update to ptr addrspace(271)), !dbg !432
  br i1 %17, label %18, label %297, !dbg !433

18:                                               ; preds = %15
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !434
  %20 = load ptr addrspace(271), ptr %19, align 4, !dbg !434
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !435
  br i1 %21, label %297, label %22, !dbg !436

22:                                               ; preds = %18
    #dbg_value(ptr %0, !298, !DIExpression(), !437)
    #dbg_value(i32 0, !303, !DIExpression(), !437)
  %23 = ptrtoint ptr %0 to i64
  %24 = trunc i64 %23 to i32
  br label %43, !dbg !439

25:                                               ; preds = %43
    #dbg_value(i64 %44, !303, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !437)
  %26 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %44, !dbg !440
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 96, !dbg !440
  %28 = load i32, ptr %27, align 16, !dbg !441
  %29 = icmp eq i32 %28, %24, !dbg !442
    #dbg_value(i64 %44, !303, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !437)
  br i1 %29, label %297, label %30, !dbg !443

30:                                               ; preds = %25
    #dbg_value(i64 %44, !303, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !437)
  %31 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %44, !dbg !440
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 192, !dbg !440
  %33 = load i32, ptr %32, align 16, !dbg !441
  %34 = icmp eq i32 %33, %24, !dbg !444
    #dbg_value(i64 %44, !303, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !437)
  br i1 %34, label %297, label %35, !dbg !445

35:                                               ; preds = %30
    #dbg_value(i64 %44, !303, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !437)
  %36 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %44, !dbg !440
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 288, !dbg !440
  %38 = load i32, ptr %37, align 16, !dbg !441
  %39 = icmp eq i32 %38, %24, !dbg !446
    #dbg_value(i64 %44, !303, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !437)
  br i1 %39, label %297, label %40, !dbg !447

40:                                               ; preds = %35
  %41 = add nuw nsw i64 %44, 4, !dbg !448
    #dbg_value(i64 %41, !303, !DIExpression(), !437)
  %42 = icmp eq i64 %41, 128, !dbg !449
  br i1 %42, label %48, label %43, !dbg !450, !llvm.loop !451

43:                                               ; preds = %40, %22
  %44 = phi i64 [ 0, %22 ], [ %41, %40 ]
    #dbg_value(i64 %44, !303, !DIExpression(), !437)
  %45 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %44, !dbg !440
  %46 = load i32, ptr %45, align 16, !dbg !441
  %47 = icmp eq i32 %46, %24, !dbg !454
    #dbg_value(i64 %44, !303, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !437)
  br i1 %47, label %297, label %25, !dbg !455

48:                                               ; preds = %40
  %49 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !456
    #dbg_value(ptr %49, !334, !DIExpression(), !422)
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 1212, !dbg !457
  %51 = load i32, ptr %50, align 4, !dbg !457
  %52 = and i32 %51, 175, !dbg !458
  %53 = icmp eq i32 %52, 161, !dbg !458
  br i1 %53, label %54, label %297, !dbg !458

54:                                               ; preds = %48
  %55 = getelementptr inbounds nuw i8, ptr %49, i64 48, !dbg !459
  %56 = load ptr addrspace(271), ptr %55, align 16, !dbg !460
  %57 = icmp eq ptr addrspace(271) %56, null, !dbg !461
  br i1 %57, label %297, label %58, !dbg !462

58:                                               ; preds = %54
  %59 = getelementptr inbounds nuw i8, ptr %49, i64 135, !dbg !463
  %60 = load i8, ptr %59, align 1, !dbg !463
  %61 = icmp ult i8 %60, 2, !dbg !464
  br i1 %61, label %297, label %62, !dbg !465

62:                                               ; preds = %58
  %63 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !466
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 4, !dbg !466
  %65 = load i32, ptr %64, align 4, !dbg !467
    #dbg_value(i32 %65, !336, !DIExpression(), !422)
  %66 = add i32 %65, -2, !dbg !468
  %67 = icmp ult i32 %66, 3, !dbg !468
  br i1 %67, label %68, label %297, !dbg !468

68:                                               ; preds = %62
  %69 = getelementptr inbounds nuw i8, ptr %49, i64 100, !dbg !469
  %70 = load float, ptr %69, align 4, !dbg !469
  %71 = fcmp ogt float %70, 0x3F50624DC0000000, !dbg !470
  br i1 %71, label %72, label %297, !dbg !471

72:                                               ; preds = %68
  %73 = fcmp uge float %70, 1.000000e+03, !dbg !472
  %74 = icmp eq ptr %3, null
  %75 = or i1 %74, %73, !dbg !473
  %76 = icmp ugt i32 %1, 15, !dbg !473
  %77 = or i1 %76, %75, !dbg !473
  br i1 %77, label %297, label %78, !dbg !473

78:                                               ; preds = %72
  %79 = load float, ptr %3, align 16, !dbg !474
  %80 = tail call float @llvm.fabs.f32(float %79), !dbg !476
  %81 = fcmp ugt float %80, 1.000000e+06, !dbg !476
  br i1 %81, label %297, label %82, !dbg !476

82:                                               ; preds = %78
  %83 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !477
  %84 = load float, ptr %83, align 4, !dbg !477
  %85 = tail call float @llvm.fabs.f32(float %84), !dbg !478
  %86 = fcmp ugt float %85, 1.000000e+06, !dbg !478
  br i1 %86, label %297, label %87, !dbg !478

87:                                               ; preds = %82
  %88 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !479
  %89 = load float, ptr %88, align 8, !dbg !479
  %90 = tail call float @llvm.fabs.f32(float %89), !dbg !480
  %91 = fcmp ugt float %90, 1.000000e+06, !dbg !480
  br i1 %91, label %297, label %92, !dbg !480

92:                                               ; preds = %87, %112
  %93 = phi i64 [ %113, %112 ], [ 0, %87 ]
    #dbg_value(i64 %93, !411, !DIExpression(), !419)
  %94 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %93, !dbg !481
  %95 = load i32, ptr %94, align 16, !dbg !483
  %96 = icmp eq i32 %95, 0, !dbg !484
  br i1 %96, label %115, label %97, !dbg !485

97:                                               ; preds = %92
  %98 = or disjoint i64 %93, 1, !dbg !486
    #dbg_value(i64 %98, !411, !DIExpression(), !419)
  %99 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %98, !dbg !481
  %100 = load i32, ptr %99, align 16, !dbg !483
  %101 = icmp eq i32 %100, 0, !dbg !484
  br i1 %101, label %115, label %102, !dbg !487

102:                                              ; preds = %97
  %103 = or disjoint i64 %93, 2, !dbg !488
    #dbg_value(i64 %103, !411, !DIExpression(), !419)
  %104 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %103, !dbg !481
  %105 = load i32, ptr %104, align 16, !dbg !483
  %106 = icmp eq i32 %105, 0, !dbg !484
  br i1 %106, label %115, label %107, !dbg !489

107:                                              ; preds = %102
  %108 = or disjoint i64 %93, 3, !dbg !490
    #dbg_value(i64 %108, !411, !DIExpression(), !419)
  %109 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %108, !dbg !481
  %110 = load i32, ptr %109, align 16, !dbg !483
  %111 = icmp eq i32 %110, 0, !dbg !484
  br i1 %111, label %115, label %112, !dbg !491

112:                                              ; preds = %107
  %113 = add nuw nsw i64 %93, 4, !dbg !492
    #dbg_value(i64 %113, !411, !DIExpression(), !419)
  %114 = icmp eq i64 %113, 128, !dbg !493
  br i1 %114, label %297, label %92, !dbg !494, !llvm.loop !495

115:                                              ; preds = %107, %102, %97, %92
  %116 = phi i64 [ %93, %92 ], [ %98, %97 ], [ %103, %102 ], [ %108, %107 ]
  %117 = and i64 %116, 4294967295, !dbg !498
  %118 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %117, !dbg !499
    #dbg_value(ptr %118, !407, !DIExpression(), !419)
    #dbg_value(ptr %49, !405, !DIExpression(), !419)
    #dbg_value(ptr %63, !406, !DIExpression(), !419)
  %119 = load i32, ptr %63, align 4, !dbg !500
    #dbg_value(i32 %119, !413, !DIExpression(), !419)
  %120 = icmp ugt i32 %119, 15, !dbg !501
  %121 = icmp eq i32 %119, %1
  %122 = or i1 %120, %121, !dbg !501
  br i1 %122, label %297, label %123, !dbg !501

123:                                              ; preds = %115
  %124 = getelementptr inbounds nuw i8, ptr %49, i64 134, !dbg !503
  %125 = load i8, ptr %124, align 2, !dbg !503
  %126 = zext i8 %125 to i32, !dbg !504
  %127 = icmp eq i32 %119, %126, !dbg !505
  br i1 %127, label %128, label %297, !dbg !506

128:                                              ; preds = %123
  %129 = tail call i32 @Port_BigBeamAccept(i32 noundef %1, ptr noundef %2, i32 noundef 1) #15, !dbg !507
  %130 = icmp eq i32 %129, 0, !dbg !508
  br i1 %130, label %131, label %134, !dbg !509

131:                                              ; preds = %128
  %132 = tail call i32 @Port_BigBeamAccept(i32 noundef %1, ptr noundef %2, i32 noundef 2) #15, !dbg !510
  %133 = icmp eq i32 %132, 0, !dbg !510
  br i1 %133, label %297, label %134, !dbg !511

134:                                              ; preds = %131, %128
  %135 = phi i32 [ 1, %128 ], [ 2, %131 ]
    #dbg_value(i32 %135, !414, !DIExpression(), !419)
  store i32 %24, ptr %118, align 16, !dbg !512
  %136 = ptrtoint ptr %49 to i64, !dbg !513
  %137 = trunc i64 %136 to i32, !dbg !513
  %138 = getelementptr inbounds nuw i8, ptr %118, i64 4, !dbg !514
  store i32 %137, ptr %138, align 4, !dbg !515
  %139 = load i32, ptr @sBigDiscEpoch, align 4, !dbg !516
  %140 = getelementptr inbounds nuw i8, ptr %118, i64 8, !dbg !517
  store i32 %139, ptr %140, align 8, !dbg !518
    #dbg_value(i32 0, !412, !DIExpression(), !419)
  %141 = getelementptr inbounds nuw i8, ptr %118, i64 16
    #dbg_value(i64 0, !412, !DIExpression(), !419)
  %142 = load i32, ptr %63, align 4, !dbg !519
  store i32 %142, ptr %141, align 16, !dbg !521
    #dbg_value(i64 1, !412, !DIExpression(), !419)
  %143 = load i32, ptr %64, align 4, !dbg !522
  %144 = getelementptr inbounds nuw i8, ptr %118, i64 20, !dbg !523
  store i32 %143, ptr %144, align 4, !dbg !524
    #dbg_value(i64 2, !412, !DIExpression(), !419)
  %145 = getelementptr inbounds nuw i8, ptr %63, i64 8, !dbg !525
  %146 = load i32, ptr %145, align 4, !dbg !526
  %147 = getelementptr inbounds nuw i8, ptr %118, i64 24, !dbg !523
  store i32 %146, ptr %147, align 8, !dbg !527
    #dbg_value(i64 3, !412, !DIExpression(), !419)
  %148 = getelementptr inbounds nuw i8, ptr %63, i64 12, !dbg !525
  %149 = load i32, ptr %148, align 4, !dbg !528
  %150 = getelementptr inbounds nuw i8, ptr %118, i64 28, !dbg !523
  store i32 %149, ptr %150, align 4, !dbg !529
    #dbg_value(i64 4, !412, !DIExpression(), !419)
  %151 = getelementptr inbounds nuw i8, ptr %63, i64 16, !dbg !525
  %152 = load i32, ptr %151, align 4, !dbg !530
  %153 = getelementptr inbounds nuw i8, ptr %118, i64 32, !dbg !523
  store i32 %152, ptr %153, align 16, !dbg !531
    #dbg_value(i64 5, !412, !DIExpression(), !419)
  %154 = getelementptr inbounds nuw i8, ptr %63, i64 20, !dbg !525
  %155 = load i32, ptr %154, align 4, !dbg !532
  %156 = getelementptr inbounds nuw i8, ptr %118, i64 36, !dbg !523
  store i32 %155, ptr %156, align 4, !dbg !533
    #dbg_value(i64 6, !412, !DIExpression(), !419)
  %157 = getelementptr inbounds nuw i8, ptr %63, i64 24, !dbg !525
  %158 = load i32, ptr %157, align 4, !dbg !534
  %159 = getelementptr inbounds nuw i8, ptr %118, i64 40, !dbg !523
  store i32 %158, ptr %159, align 8, !dbg !535
    #dbg_value(i64 7, !412, !DIExpression(), !419)
  %160 = getelementptr inbounds nuw i8, ptr %63, i64 28, !dbg !525
  %161 = load i32, ptr %160, align 4, !dbg !536
  %162 = getelementptr inbounds nuw i8, ptr %118, i64 44, !dbg !523
  store i32 %161, ptr %162, align 4, !dbg !537
    #dbg_value(i64 8, !412, !DIExpression(), !419)
  %163 = getelementptr inbounds nuw i8, ptr %63, i64 32, !dbg !525
  %164 = load i32, ptr %163, align 4, !dbg !538
  %165 = getelementptr inbounds nuw i8, ptr %118, i64 48, !dbg !523
  store i32 %164, ptr %165, align 16, !dbg !539
    #dbg_value(i64 9, !412, !DIExpression(), !419)
  %166 = getelementptr inbounds nuw i8, ptr %63, i64 36, !dbg !525
  %167 = load i32, ptr %166, align 4, !dbg !540
  %168 = getelementptr inbounds nuw i8, ptr %118, i64 52, !dbg !523
  store i32 %167, ptr %168, align 4, !dbg !541
    #dbg_value(i64 10, !412, !DIExpression(), !419)
  %169 = getelementptr inbounds nuw i8, ptr %63, i64 40, !dbg !525
  %170 = load i32, ptr %169, align 4, !dbg !542
  %171 = getelementptr inbounds nuw i8, ptr %118, i64 56, !dbg !523
  store i32 %170, ptr %171, align 8, !dbg !543
    #dbg_value(i64 11, !412, !DIExpression(), !419)
  %172 = getelementptr inbounds nuw i8, ptr %63, i64 44, !dbg !525
  %173 = load i32, ptr %172, align 4, !dbg !544
  %174 = getelementptr inbounds nuw i8, ptr %118, i64 60, !dbg !523
  store i32 %173, ptr %174, align 4, !dbg !545
    #dbg_value(i64 12, !412, !DIExpression(), !419)
  %175 = getelementptr inbounds nuw i8, ptr %63, i64 48, !dbg !525
  %176 = load i32, ptr %175, align 4, !dbg !546
  %177 = getelementptr inbounds nuw i8, ptr %118, i64 64, !dbg !523
  store i32 %176, ptr %177, align 16, !dbg !547
    #dbg_value(i64 13, !412, !DIExpression(), !419)
  %178 = getelementptr inbounds nuw i8, ptr %63, i64 52, !dbg !525
  %179 = load i32, ptr %178, align 4, !dbg !548
  %180 = getelementptr inbounds nuw i8, ptr %118, i64 68, !dbg !523
  store i32 %179, ptr %180, align 4, !dbg !549
    #dbg_value(i64 14, !412, !DIExpression(), !419)
  %181 = getelementptr inbounds nuw i8, ptr %63, i64 56, !dbg !525
  %182 = load i32, ptr %181, align 4, !dbg !550
  %183 = getelementptr inbounds nuw i8, ptr %118, i64 72, !dbg !523
  store i32 %182, ptr %183, align 8, !dbg !551
    #dbg_value(i64 15, !412, !DIExpression(), !419)
  %184 = getelementptr inbounds nuw i8, ptr %63, i64 60, !dbg !525
  %185 = load i32, ptr %184, align 4, !dbg !552
  %186 = getelementptr inbounds nuw i8, ptr %118, i64 76, !dbg !523
  store i32 %185, ptr %186, align 4, !dbg !553
    #dbg_value(i64 16, !412, !DIExpression(), !419)
  %187 = getelementptr inbounds nuw i8, ptr %63, i64 64, !dbg !525
  %188 = load i32, ptr %187, align 4, !dbg !554
  %189 = getelementptr inbounds nuw i8, ptr %118, i64 80, !dbg !523
  store i32 %188, ptr %189, align 16, !dbg !555
    #dbg_value(i64 17, !412, !DIExpression(), !419)
  %190 = getelementptr inbounds nuw i8, ptr %63, i64 68, !dbg !525
  %191 = load i32, ptr %190, align 4, !dbg !556
  %192 = getelementptr inbounds nuw i8, ptr %118, i64 84, !dbg !523
  store i32 %191, ptr %192, align 4, !dbg !557
    #dbg_value(i64 18, !412, !DIExpression(), !419)
  %193 = getelementptr inbounds nuw i8, ptr %63, i64 72, !dbg !525
  %194 = load i32, ptr %193, align 4, !dbg !558
  %195 = getelementptr inbounds nuw i8, ptr %118, i64 88, !dbg !523
  store i32 %194, ptr %195, align 8, !dbg !559
    #dbg_value(i64 19, !412, !DIExpression(), !419)
  %196 = getelementptr inbounds nuw i8, ptr %63, i64 76, !dbg !525
  %197 = load i32, ptr %196, align 4, !dbg !560
  %198 = getelementptr inbounds nuw i8, ptr %118, i64 92, !dbg !523
  store i32 %197, ptr %198, align 4, !dbg !561
    #dbg_value(i64 20, !412, !DIExpression(), !419)
  %199 = addrspacecast ptr %141 to ptr addrspace(271), !dbg !562
  store ptr addrspace(271) %199, ptr %55, align 16, !dbg !563
  store i32 %1, ptr addrspace(271) %199, align 16, !dbg !564
  %200 = trunc nuw nsw i32 %1 to i8, !dbg !565
  store i8 %200, ptr %124, align 2, !dbg !566
  call void @BtlCharApi_GetDeflectDir(i32 noundef %1, ptr noundef nonnull %5) #15, !dbg !567
  br i1 %130, label %207, label %201, !dbg !568

201:                                              ; preds = %134
  %202 = load float, ptr %5, align 16, !dbg !570
  %203 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %204 = load float, ptr %203, align 4, !dbg !571
  %205 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %206 = load float, ptr %205, align 8, !dbg !572
  br label %221, !dbg !568

207:                                              ; preds = %134
  call void @BtlCharApi_GetNodePos(i32 noundef %119, i32 noundef 17, ptr noundef nonnull %6) #15, !dbg !573
  %208 = load float, ptr %6, align 16, !dbg !575
  %209 = load float, ptr %3, align 16, !dbg !576
  %210 = fsub float %208, %209, !dbg !577
  store float %210, ptr %5, align 16, !dbg !578, !DIAssignID !579
    #dbg_assign(float %210, !408, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !579, ptr %5, !DIExpression(), !419)
  %211 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !580
  %212 = load float, ptr %211, align 4, !dbg !580
  %213 = load float, ptr %83, align 4, !dbg !581
  %214 = fsub float %212, %213, !dbg !582
  %215 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !583
  store float %214, ptr %215, align 4, !dbg !584, !DIAssignID !585
    #dbg_assign(float %214, !408, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !585, ptr %215, !DIExpression(), !419)
  %216 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !586
  %217 = load float, ptr %216, align 8, !dbg !586
  %218 = load float, ptr %88, align 8, !dbg !587
  %219 = fsub float %217, %218, !dbg !588
  %220 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !589
  store float %219, ptr %220, align 8, !dbg !590, !DIAssignID !591
    #dbg_assign(float %219, !408, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !591, ptr %220, !DIExpression(), !419)
  br label %221, !dbg !592

221:                                              ; preds = %201, %207
  %222 = phi float [ %206, %201 ], [ %219, %207 ], !dbg !572
  %223 = phi float [ %204, %201 ], [ %214, %207 ], !dbg !571
  %224 = phi float [ %202, %201 ], [ %210, %207 ], !dbg !570
  %225 = fmul float %224, %224, !dbg !593
  %226 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !571
  %227 = fmul float %223, %223, !dbg !594
  %228 = fadd float %225, %227, !dbg !595
  %229 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !572
  %230 = fmul float %222, %222, !dbg !596
  %231 = fadd float %228, %230, !dbg !597
  %232 = call float @Port_sqrtf(float noundef %231) #15, !dbg !598
    #dbg_value(float %232, !410, !DIExpression(), !419)
  %233 = fcmp ogt float %232, 0x3F50624DC0000000, !dbg !599
  br i1 %233, label %250, label %234, !dbg !601

234:                                              ; preds = %221
  %235 = getelementptr inbounds nuw i8, ptr %49, i64 64, !dbg !602
  %236 = load float, ptr %235, align 16, !dbg !604
  %237 = fneg float %236, !dbg !605
  store float %237, ptr %5, align 16, !dbg !606, !DIAssignID !607
    #dbg_assign(float %237, !408, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !607, ptr %5, !DIExpression(), !419)
  %238 = getelementptr inbounds nuw i8, ptr %49, i64 68, !dbg !608
  %239 = load float, ptr %238, align 4, !dbg !608
  %240 = fneg float %239, !dbg !609
  store float %240, ptr %226, align 4, !dbg !610, !DIAssignID !611
    #dbg_assign(float %240, !408, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !611, ptr %226, !DIExpression(), !419)
  %241 = getelementptr inbounds nuw i8, ptr %49, i64 72, !dbg !612
  %242 = load float, ptr %241, align 8, !dbg !612
  %243 = fneg float %242, !dbg !613
  store float %243, ptr %229, align 8, !dbg !614, !DIAssignID !615
    #dbg_assign(float %243, !408, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !615, ptr %229, !DIExpression(), !419)
  %244 = fmul float %236, %236, !dbg !616
  %245 = fmul float %239, %239, !dbg !617
  %246 = fadd float %244, %245, !dbg !618
  %247 = fmul float %242, %242, !dbg !619
  %248 = fadd float %246, %247, !dbg !620
  %249 = call float @Port_sqrtf(float noundef %248) #15, !dbg !621
    #dbg_value(float %249, !410, !DIExpression(), !419)
  br label %250, !dbg !622

250:                                              ; preds = %234, %221
  %251 = phi float [ %232, %221 ], [ %249, %234 ], !dbg !419
    #dbg_value(float %251, !410, !DIExpression(), !419)
  %252 = fcmp ogt float %251, 0x3F50624DC0000000, !dbg !623
  br i1 %252, label %253, label %260, !dbg !625

253:                                              ; preds = %250
  %254 = load float, ptr %5, align 16, !dbg !626
  %255 = fdiv float %254, %251, !dbg !628
    #dbg_assign(float %255, !408, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !629, ptr %5, !DIExpression(), !419)
  %256 = load float, ptr %226, align 4, !dbg !630
  %257 = fdiv float %256, %251, !dbg !631
    #dbg_assign(float %257, !408, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !632, ptr %226, !DIExpression(), !419)
  %258 = load float, ptr %229, align 8, !dbg !633
  %259 = fdiv float %258, %251, !dbg !634
    #dbg_assign(float %259, !408, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !635, ptr %229, !DIExpression(), !419)
  br label %260, !dbg !636

260:                                              ; preds = %250, %253
  %261 = phi float [ %255, %253 ], [ 0.000000e+00, %250 ], !dbg !637
  %262 = phi float [ %257, %253 ], [ 0.000000e+00, %250 ], !dbg !638
  %263 = phi float [ %259, %253 ], [ -1.000000e+00, %250 ], !dbg !639
  store float %261, ptr %5, align 16, !dbg !637, !DIAssignID !629
  store float %262, ptr %226, align 4, !dbg !638, !DIAssignID !632
  store float %263, ptr %229, align 8, !dbg !639, !DIAssignID !635
  %264 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !640
  store float 0.000000e+00, ptr %264, align 4, !dbg !641, !DIAssignID !642
    #dbg_assign(float 0.000000e+00, !408, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !642, ptr %264, !DIExpression(), !419)
  %265 = getelementptr inbounds nuw i8, ptr %49, i64 64, !dbg !643
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %265, ptr noundef nonnull align 16 dereferenceable(16) %5, i64 16, i1 false), !dbg !644
  %266 = getelementptr inbounds nuw i8, ptr %49, i64 1104, !dbg !645
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %266, ptr noundef nonnull align 16 dereferenceable(16) %5, i64 16, i1 false), !dbg !646
  %267 = getelementptr inbounds nuw i8, ptr %49, i64 80, !dbg !647
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %267, ptr noundef nonnull align 16 dereferenceable(16) %3, i64 16, i1 false), !dbg !648
  %268 = getelementptr inbounds nuw i8, ptr %49, i64 1120, !dbg !649
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %268, ptr noundef nonnull align 16 dereferenceable(16) %3, i64 16, i1 false), !dbg !650
  %269 = getelementptr inbounds nuw i8, ptr %49, i64 1136, !dbg !651
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %269, ptr noundef nonnull align 16 dereferenceable(16) %3, i64 16, i1 false), !dbg !652
  br i1 %130, label %270, label %275, !dbg !653

270:                                              ; preds = %260
  %271 = getelementptr inbounds nuw i8, ptr %49, i64 116, !dbg !654
  %272 = load float, ptr %271, align 4, !dbg !654
  %273 = fcmp ogt float %272, 0x3FA9999980000000, !dbg !655
  br i1 %273, label %274, label %275, !dbg !656

274:                                              ; preds = %270
  br label %275, !dbg !657

275:                                              ; preds = %274, %270, %260
  %276 = phi float [ 0.000000e+00, %260 ], [ %272, %274 ], [ 0x3FA9999980000000, %270 ], !dbg !658
  %277 = getelementptr inbounds nuw i8, ptr %49, i64 116, !dbg !659
  store float %276, ptr %277, align 4, !dbg !660
  %278 = getelementptr inbounds nuw i8, ptr %49, i64 1200, !dbg !661
  store float 0.000000e+00, ptr %278, align 16, !dbg !662
  %279 = getelementptr inbounds nuw i8, ptr %49, i64 1196, !dbg !663
  %280 = load float, ptr %279, align 4, !dbg !663
  %281 = fcmp ogt float %280, 0.000000e+00, !dbg !664
  %282 = select i1 %281, float %280, float 1.800000e+02, !dbg !665
  %283 = fcmp ogt float %282, 6.000000e+02, !dbg !666
  %284 = select i1 %283, float 6.000000e+02, float %282, !dbg !668
  store float %284, ptr %279, align 4, !dbg !669
  %285 = getelementptr inbounds nuw i8, ptr %49, i64 1188, !dbg !670
  %286 = load float, ptr %285, align 4, !dbg !670
  %287 = fcmp ogt float %286, 0.000000e+00, !dbg !672
  br i1 %287, label %289, label %288, !dbg !673

288:                                              ; preds = %275
  store float 3.000000e+01, ptr %285, align 4, !dbg !674
  br label %289, !dbg !675

289:                                              ; preds = %288, %275
  %290 = phi float [ 3.000000e+01, %288 ], [ %286, %275 ], !dbg !676
  %291 = getelementptr inbounds nuw i8, ptr %49, i64 1192, !dbg !677
  store float %290, ptr %291, align 8, !dbg !678
  %292 = load i32, ptr %50, align 4, !dbg !679
  %293 = or i32 %292, 8192, !dbg !680
  store i32 %293, ptr %50, align 4, !dbg !681
  call void @Port_TargetHit(i32 noundef %1, i32 noundef %119) #15, !dbg !682
  %294 = load ptr addrspace(271), ptr %166, align 4, !dbg !683
  %295 = load i16, ptr addrspace(271) %294, align 4, !dbg !684
  %296 = sext i16 %295 to i32, !dbg !685
  call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %119, i32 noundef %1, i32 noundef %135, i32 noundef %296) #15, !dbg !686
  br label %297, !dbg !687

297:                                              ; preds = %43, %25, %30, %35, %112, %68, %54, %58, %11, %15, %18, %62, %4, %48, %131, %115, %123, %78, %82, %87, %72, %289
  %298 = phi i32 [ 0, %72 ], [ 0, %78 ], [ 0, %112 ], [ %135, %289 ], [ 0, %115 ], [ 0, %87 ], [ 0, %82 ], [ 0, %123 ], [ 0, %131 ], [ 0, %48 ], [ 0, %4 ], [ 0, %62 ], [ 0, %18 ], [ 0, %15 ], [ 0, %11 ], [ 0, %58 ], [ 0, %54 ], [ 0, %68 ], [ 0, %35 ], [ 0, %30 ], [ 0, %25 ], [ 0, %43 ], !dbg !419
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #16, !dbg !688
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #16, !dbg !688
  ret i32 %298, !dbg !689
}

; Function Attrs: noimplicitfloat
declare !dbg !690 dso_local i32 @Port_BigBeamAccept(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !693 dso_local void @BtlCharApi_GetDeflectDir(i32 noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local void @Port_TargetHit(i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDisc_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !710 {
    #dbg_value(ptr %0, !714, !DIExpression(), !719)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !720
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !721
    #dbg_value(ptr addrspace(271) %3, !715, !DIExpression(), !719)
    #dbg_value(ptr addrspace(271) %3, !716, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !719)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1212, !dbg !722
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !722
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 134, !dbg !724
  %7 = load i8, ptr addrspace(271) %6, align 2, !dbg !724
  %8 = zext i8 %7 to i32, !dbg !724
    #dbg_value(i32 %11, !718, !DIExpression(), !719)
    #dbg_value(i32 %11, !718, !DIExpression(), !719)
  %9 = lshr i32 %5, 7
  %10 = and i32 %9, 1
  %11 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %8, i32 noundef %10) #15, !dbg !724
    #dbg_value(i32 %11, !718, !DIExpression(), !719)
  %12 = icmp eq i32 %11, 0, !dbg !725
  br i1 %12, label %13, label %36, !dbg !727

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !728
  %15 = load i32, ptr %14, align 4, !dbg !728
  %16 = and i32 %15, 63, !dbg !731
  %17 = icmp eq i32 %16, 0, !dbg !732
  %18 = load i32, ptr addrspace(271) %4, align 4, !dbg !733
  br i1 %17, label %21, label %19, !dbg !735

19:                                               ; preds = %13
  %20 = or i32 %18, 4, !dbg !736
  store i32 %20, ptr addrspace(271) %4, align 4, !dbg !738
  br label %21, !dbg !739

21:                                               ; preds = %19, %13
  %22 = phi i32 [ %20, %19 ], [ %18, %13 ], !dbg !733
  %23 = and i32 %22, 128, !dbg !740
  %24 = icmp eq i32 %23, 0, !dbg !741
  br i1 %24, label %36, label %25, !dbg !742

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !743
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !743
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !745
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224, !dbg !746
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !747
  tail call void @EftEmit_UpdateAlive(ptr noundef %28, ptr noundef %30) #15, !dbg !748
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !749
  %32 = load i16, ptr %31, align 4, !dbg !749
  %33 = and i16 %32, 1, !dbg !751
  %34 = icmp eq i16 %33, 0, !dbg !752
  br i1 %34, label %36, label %35, !dbg !753

35:                                               ; preds = %25
  tail call void @EftDisc_SpawnParts(ptr noundef nonnull %0, i32 noundef 1) #17, !dbg !754
  br label %36, !dbg !756

36:                                               ; preds = %21, %35, %25, %1
  ret void, !dbg !757
}

; Function Attrs: noimplicitfloat
declare !dbg !758 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !761 dso_local void @EftEmit_UpdateAlive(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDisc_SpawnParts(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !765 {
  %3 = alloca [592 x i8], align 16, !DIAssignID !789
    #dbg_assign(i1 poison, !771, !DIExpression(), !789, ptr %3, !DIExpression(), !790)
    #dbg_value(ptr %0, !769, !DIExpression(), !790)
    #dbg_value(i32 %1, !770, !DIExpression(), !790)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !791
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !792
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !793
    #dbg_value(ptr addrspace(271) %5, !775, !DIExpression(), !790)
    #dbg_value(ptr addrspace(271) %5, !776, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !790)
  %6 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 592) #15, !dbg !794
    #dbg_value(i32 0, !777, !DIExpression(), !790)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 52
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1212
  %9 = icmp eq i32 %1, 0
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 224
  %11 = addrspacecast ptr addrspace(271) %10 to ptr
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 134
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64
  %16 = addrspacecast ptr addrspace(271) %15 to ptr
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96
  br label %18, !dbg !795

18:                                               ; preds = %2, %94
  %19 = phi i32 [ 0, %2 ], [ %95, %94 ]
    #dbg_value(i32 %19, !777, !DIExpression(), !790)
  %20 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !796
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !797
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !798
  %23 = shl nuw nsw i32 1, %19, !dbg !799
  %24 = and i32 %22, %23, !dbg !800
  %25 = icmp eq i32 %24, 0, !dbg !801
  br i1 %25, label %94, label %26, !dbg !802

26:                                               ; preds = %18
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !803
  %28 = getelementptr inbounds nuw %struct.EftPGroup, ptr addrspace(271) %27, i32 %19, !dbg !804
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !805
    #dbg_value(ptr addrspace(271) %29, !778, !DIExpression(), !806)
    #dbg_value(i32 0, !783, !DIExpression(), !806)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 1
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !807
  %32 = icmp eq i8 %31, 0, !dbg !808
  br i1 %32, label %94, label %33, !dbg !809

33:                                               ; preds = %26, %89
  %34 = phi i32 [ %90, %89 ], [ 0, %26 ]
    #dbg_value(i32 %34, !783, !DIExpression(), !806)
  %35 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !810
  %36 = getelementptr inbounds nuw %struct.EftPGroup, ptr addrspace(271) %35, i32 %19, !dbg !811
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 20, !dbg !812
  %38 = load i8, ptr addrspace(271) %37, align 4, !dbg !812
  %39 = zext i8 %38 to i32, !dbg !811
  %40 = add nuw nsw i32 %34, %39, !dbg !813
    #dbg_value(i32 %40, !784, !DIExpression(), !814)
    #dbg_value(i32 0, !787, !DIExpression(), !814)
  %41 = load i32, ptr addrspace(271) %8, align 4, !dbg !815
  %42 = and i32 %41, 8, !dbg !817
  %43 = icmp eq i32 %42, 0, !dbg !818
  br i1 %43, label %55, label %44, !dbg !819

44:                                               ; preds = %33
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !820
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !820
  %47 = getelementptr inbounds nuw %struct.EftPPart, ptr addrspace(271) %46, i32 %40, !dbg !823
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 8, !dbg !824
  %49 = load i8, ptr addrspace(271) %48, align 1, !dbg !824
  %50 = icmp eq i8 %49, 1, !dbg !825
  br i1 %50, label %55, label %51, !dbg !826

51:                                               ; preds = %44
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 10, !dbg !827
  %53 = load i8, ptr addrspace(271) %52, align 1, !dbg !827
  %54 = icmp ne i8 %53, 5, !dbg !829
    #dbg_value(i1 %54, !787, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !814)
  br label %55, !dbg !830

55:                                               ; preds = %44, %51, %33
  %56 = phi i1 [ %54, %51 ], [ true, %44 ], [ true, %33 ], !dbg !814
    #dbg_value(i32 poison, !787, !DIExpression(), !814)
  %57 = and i32 %41, 32, !dbg !831
  %58 = icmp eq i32 %57, 0, !dbg !833
  br i1 %58, label %71, label %59, !dbg !834

59:                                               ; preds = %55
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !835
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !835
  %62 = getelementptr inbounds nuw %struct.EftPPart, ptr addrspace(271) %61, i32 %40, !dbg !838
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 8, !dbg !839
  %64 = load i8, ptr addrspace(271) %63, align 1, !dbg !839
  %65 = icmp eq i8 %64, 0, !dbg !840
  br i1 %65, label %71, label %66, !dbg !841

66:                                               ; preds = %59
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 10, !dbg !842
  %68 = load i8, ptr addrspace(271) %67, align 1, !dbg !842
  %69 = icmp ne i8 %68, 5, !dbg !845
    #dbg_value(i32 poison, !787, !DIExpression(), !814)
  %70 = select i1 %69, i1 %56, i1 false, !dbg !846
  br i1 %70, label %89, label %72, !dbg !846

71:                                               ; preds = %59, %55
    #dbg_value(i32 poison, !787, !DIExpression(), !814)
  br i1 %56, label %89, label %72, !dbg !847

72:                                               ; preds = %66, %71
  %73 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !849
  br i1 %9, label %74, label %80, !dbg !852

74:                                               ; preds = %72
  %75 = load i8, ptr addrspace(271) %12, align 2, !dbg !853
  %76 = zext i8 %75 to i32, !dbg !855
  %77 = and i32 %41, 6, !dbg !856
  %78 = and i32 %41, 512, !dbg !857
  %79 = call i32 @EftEmit_GetFlagsFromReq(ptr noundef %73, ptr noundef %11, i32 noundef %76, i32 noundef %19, i32 noundef %34, i32 noundef %77, i32 noundef %78) #15, !dbg !858
    #dbg_value(i32 %79, !788, !DIExpression(), !814)
  br label %82, !dbg !859

80:                                               ; preds = %72
  %81 = call i32 @EftEmit_GetResetFlags(ptr noundef %73, ptr noundef %11, i32 noundef %19, i32 noundef %34) #15, !dbg !860
    #dbg_value(i32 %81, !788, !DIExpression(), !814)
  br label %82

82:                                               ; preds = %80, %74
  %83 = phi i32 [ %79, %74 ], [ %81, %80 ], !dbg !849
    #dbg_value(i32 %83, !788, !DIExpression(), !814)
  %84 = icmp eq i32 %83, 0, !dbg !862
  br i1 %84, label %89, label %85, !dbg !864

85:                                               ; preds = %82
  %86 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !865
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !867
  %88 = load float, ptr addrspace(271) %17, align 16, !dbg !868
  call void @EftEmit_SpawnOwn(ptr noundef %87, ptr noundef %11, ptr noundef nonnull %3, ptr noundef %14, ptr noundef %16, i32 noundef %19, i32 noundef %34, i32 noundef %83, float noundef %88) #15, !dbg !869
  br label %89, !dbg !870

89:                                               ; preds = %66, %82, %85, %71
  %90 = add nuw nsw i32 %34, 1, !dbg !871
    #dbg_value(i32 %90, !783, !DIExpression(), !806)
  %91 = load i8, ptr addrspace(271) %30, align 1, !dbg !807
  %92 = zext i8 %91 to i32, !dbg !807
  %93 = icmp samesign ult i32 %90, %92, !dbg !872
  br i1 %93, label %33, label %94, !dbg !873, !llvm.loop !874

94:                                               ; preds = %89, %26, %18
  %95 = add nuw nsw i32 %19, 1, !dbg !877
    #dbg_value(i32 %95, !777, !DIExpression(), !790)
  %96 = icmp eq i32 %95, 19, !dbg !878
  br i1 %96, label %97, label %18, !dbg !879, !llvm.loop !880

97:                                               ; preds = %94
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !883
  ret void, !dbg !884
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDisc_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !885 {
    #dbg_value(ptr %0, !887, !DIExpression(), !889)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !890
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !891
    #dbg_value(ptr addrspace(271) %3, !888, !DIExpression(), !889)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1212, !dbg !892
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !892
  %6 = and i32 %5, 4, !dbg !894
  %7 = icmp eq i32 %6, 0, !dbg !895
  br i1 %7, label %8, label %27, !dbg !896

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 944, !dbg !897
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !898
  tail call void @EftMesh_SetLayer(ptr noundef %10, i32 noundef 1) #15, !dbg !899
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1088, !dbg !900
  %12 = load float, ptr addrspace(271) %11, align 16, !dbg !901
  %13 = fptoui float %12 to i8, !dbg !902
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1092, !dbg !903
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !903
  %16 = fptoui float %15 to i8, !dbg !904
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1096, !dbg !905
  %18 = load float, ptr addrspace(271) %17, align 8, !dbg !905
  %19 = fptoui float %18 to i8, !dbg !906
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1100, !dbg !907
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !907
  %22 = fptoui float %21 to i8, !dbg !908
  tail call void @EftMesh_SetColor(ptr noundef %10, i8 noundef %13, i8 noundef %16, i8 noundef %19, i8 noundef %22) #15, !dbg !909
  %23 = load i32, ptr addrspace(271) %4, align 4, !dbg !910
  %24 = and i32 %23, 64, !dbg !912
  %25 = icmp eq i32 %24, 0, !dbg !913
  br i1 %25, label %27, label %26, !dbg !914

26:                                               ; preds = %8
  tail call void @EftMesh_Draw(ptr noundef %10) #15, !dbg !915
  br label %27, !dbg !917

27:                                               ; preds = %8, %26, %1
  ret void, !dbg !918
}

; Function Attrs: noimplicitfloat
declare !dbg !919 dso_local void @EftMesh_SetLayer(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !922 dso_local void @EftMesh_SetColor(ptr noundef, i8 noundef, i8 noundef, i8 noundef, i8 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !925 dso_local void @EftMesh_Draw(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDisc_Reset(ptr noundef %0) local_unnamed_addr #4 !dbg !926 {
    #dbg_value(ptr %0, !928, !DIExpression(), !931)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !932
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !933
    #dbg_value(ptr addrspace(271) %3, !929, !DIExpression(), !931)
    #dbg_value(ptr addrspace(271) %3, !930, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !931)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1212, !dbg !934
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !934
  %6 = and i32 %5, 128, !dbg !936
  %7 = icmp eq i32 %6, 0, !dbg !937
  br i1 %7, label %15, label %8, !dbg !938

8:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %3, !930, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !931)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !939
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !939
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !941
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224, !dbg !942
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !943
  tail call void @EftEmit_KillAll(ptr noundef %11, ptr noundef %13) #15, !dbg !944
  %14 = load i32, ptr addrspace(271) %4, align 4, !dbg !945
  br label %15, !dbg !946

15:                                               ; preds = %8, %1
  %16 = phi i32 [ %14, %8 ], [ %5, %1 ], !dbg !945
  %17 = or i32 %16, 4, !dbg !947
  store i32 %17, ptr addrspace(271) %4, align 4, !dbg !948
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #15, !dbg !949
  ret void, !dbg !950
}

; Function Attrs: noimplicitfloat
declare !dbg !951 dso_local void @EftEmit_KillAll(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !952 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDisc_Term(ptr noundef %0) local_unnamed_addr #4 !dbg !953 {
    #dbg_value(ptr %0, !955, !DIExpression(), !958)
    #dbg_value(ptr %0, !294, !DIExpression(), !959)
    #dbg_value(ptr %0, !298, !DIExpression(), !961)
    #dbg_value(i32 0, !303, !DIExpression(), !961)
  %2 = ptrtoint ptr %0 to i64
  %3 = trunc i64 %2 to i32
  br label %22, !dbg !963

4:                                                ; preds = %22
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !961)
  %5 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %23, !dbg !964
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 96, !dbg !964
  %7 = load i32, ptr %6, align 16, !dbg !965
  %8 = icmp eq i32 %7, %3, !dbg !966
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !961)
  br i1 %8, label %31, label %9, !dbg !967

9:                                                ; preds = %4
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !961)
  %10 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %23, !dbg !964
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 192, !dbg !964
  %12 = load i32, ptr %11, align 16, !dbg !965
  %13 = icmp eq i32 %12, %3, !dbg !968
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !961)
  br i1 %13, label %29, label %14, !dbg !969

14:                                               ; preds = %9
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !961)
  %15 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %23, !dbg !964
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 288, !dbg !964
  %17 = load i32, ptr %16, align 16, !dbg !965
  %18 = icmp eq i32 %17, %3, !dbg !970
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !961)
  br i1 %18, label %27, label %19, !dbg !971

19:                                               ; preds = %14
  %20 = add nuw nsw i64 %23, 4, !dbg !972
    #dbg_value(i64 %20, !303, !DIExpression(), !961)
  %21 = icmp eq i64 %20, 128, !dbg !973
  br i1 %21, label %35, label %22, !dbg !974, !llvm.loop !975

22:                                               ; preds = %19, %1
  %23 = phi i64 [ 0, %1 ], [ %20, %19 ]
    #dbg_value(i64 %23, !303, !DIExpression(), !961)
  %24 = getelementptr inbounds nuw %struct.PortBigDisc, ptr @sBigDisc, i64 %23, !dbg !964
  %25 = load i32, ptr %24, align 16, !dbg !965
  %26 = icmp eq i32 %25, %3, !dbg !978
    #dbg_value(i64 %23, !303, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !961)
  br i1 %26, label %33, label %4, !dbg !979

27:                                               ; preds = %14
  %28 = getelementptr inbounds nuw i8, ptr %15, i64 288
  br label %33, !dbg !980

29:                                               ; preds = %9
  %30 = getelementptr inbounds nuw i8, ptr %10, i64 192
  br label %33, !dbg !980

31:                                               ; preds = %4
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 96
  br label %33, !dbg !980

33:                                               ; preds = %22, %31, %29, %27
  %34 = phi ptr [ %32, %31 ], [ %30, %29 ], [ %28, %27 ], [ %24, %22 ], !dbg !964
    #dbg_value(ptr %34, !295, !DIExpression(), !959)
  store i32 0, ptr %34, align 16, !dbg !980
  br label %35, !dbg !981

35:                                               ; preds = %19, %33
    #dbg_value(ptr %0, !982, !DIExpression(), !985)
  %36 = load ptr addrspace(271), ptr @sStoryDisc, align 4, !dbg !987
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !987
  %38 = icmp eq ptr %0, %37, !dbg !989
  br i1 %38, label %39, label %40, !dbg !990

39:                                               ; preds = %35
  store ptr addrspace(271) null, ptr @sStoryDisc, align 4, !dbg !991
  br label %40, !dbg !992

40:                                               ; preds = %35, %39
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !993
  %42 = load ptr addrspace(271), ptr %41, align 4, !dbg !994
    #dbg_value(ptr addrspace(271) %42, !956, !DIExpression(), !958)
    #dbg_value(ptr addrspace(271) %42, !957, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !958)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 1212, !dbg !995
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !995
  %45 = and i32 %44, 128, !dbg !997
  %46 = icmp eq i32 %45, 0, !dbg !998
  br i1 %46, label %53, label %47, !dbg !999

47:                                               ; preds = %40
    #dbg_value(ptr addrspace(271) %42, !957, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !958)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 52, !dbg !1000
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !1000
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !1002
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 224, !dbg !1003
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !1004
  tail call void @EftEmit_TermState(ptr noundef %50, ptr noundef %52) #15, !dbg !1005
  br label %75, !dbg !1006

53:                                               ; preds = %40
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 135, !dbg !1007
  %55 = load i8, ptr addrspace(271) %54, align 1, !dbg !1007
  %56 = icmp ult i8 %55, 2, !dbg !1009
  br i1 %56, label %57, label %75, !dbg !1010

57:                                               ; preds = %53
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 134, !dbg !1011
  %59 = load i8, ptr addrspace(271) %58, align 2, !dbg !1011
  %60 = zext i8 %59 to i32, !dbg !1013
    #dbg_value(i32 %60, !1014, !DIExpression(), !1051)
  %61 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1053
  %62 = icmp eq ptr addrspace(271) %61, null, !dbg !1055
  br i1 %62, label %75, label %63, !dbg !1056

63:                                               ; preds = %57
  %64 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !1057
    #dbg_value(ptr addrspace(271) %64, !1019, !DIExpression(), !1051)
  %65 = icmp eq ptr addrspace(271) %64, null, !dbg !1058
  br i1 %65, label %75, label %66, !dbg !1060

66:                                               ; preds = %63
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 1364, !dbg !1061
  %68 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %67, i32 %60, !dbg !1062
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !1063
    #dbg_value(ptr addrspace(271) %69, !1050, !DIExpression(), !1051)
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !1064
  br i1 %70, label %75, label %71, !dbg !1066

71:                                               ; preds = %66
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 8, !dbg !1067
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !1069
  store ptr addrspace(271) %73, ptr addrspace(271) %68, align 4, !dbg !1070
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 4, !dbg !1071
  store i32 0, ptr addrspace(271) %74, align 4, !dbg !1072
  store ptr addrspace(271) null, ptr addrspace(271) %72, align 4, !dbg !1073
  store ptr addrspace(271) null, ptr addrspace(271) %69, align 4, !dbg !1074
  br label %75, !dbg !1075

75:                                               ; preds = %71, %66, %63, %57, %53, %47
  %76 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !1076
  %77 = tail call ptr @memset(ptr noundef %76, i32 noundef 0, i32 noundef 1216) #15, !dbg !1077
  ret void, !dbg !1078
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_StoryNativeDiscTerm(ptr noundef readnone captures(address) %0) local_unnamed_addr #2 !dbg !983 {
    #dbg_value(ptr %0, !982, !DIExpression(), !1079)
  %2 = load ptr addrspace(271), ptr @sStoryDisc, align 4, !dbg !1080
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1080
  %4 = icmp eq ptr %0, %3, !dbg !1081
  br i1 %4, label %5, label %6, !dbg !1082

5:                                                ; preds = %1
  store ptr addrspace(271) null, ptr @sStoryDisc, align 4, !dbg !1083
  br label %6, !dbg !1084

6:                                                ; preds = %5, %1
  ret void, !dbg !1085
}

; Function Attrs: noimplicitfloat
declare !dbg !1086 dso_local void @EftEmit_TermState(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftDiscMgr_PopHeld(i32 noundef %0) local_unnamed_addr #7 !dbg !1015 {
    #dbg_value(i32 %0, !1014, !DIExpression(), !1087)
  %2 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1088
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1089
  br i1 %3, label %16, label %4, !dbg !1090

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1091
    #dbg_value(ptr addrspace(271) %5, !1019, !DIExpression(), !1087)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1092
  br i1 %6, label %16, label %7, !dbg !1093

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1364, !dbg !1094
  %9 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %8, i32 %0, !dbg !1095
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1096
    #dbg_value(ptr addrspace(271) %10, !1050, !DIExpression(), !1087)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !1097
  br i1 %11, label %16, label %12, !dbg !1098

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !1099
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1100
  store ptr addrspace(271) %14, ptr addrspace(271) %9, align 4, !dbg !1101
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1102
  store i32 0, ptr addrspace(271) %15, align 4, !dbg !1103
  store ptr addrspace(271) null, ptr addrspace(271) %13, align 4, !dbg !1104
  store ptr addrspace(271) null, ptr addrspace(271) %10, align 4, !dbg !1105
  br label %16, !dbg !1106

16:                                               ; preds = %7, %12, %4, %1
  %17 = phi i32 [ 0, %4 ], [ 0, %1 ], [ 1, %12 ], [ 1, %7 ], !dbg !1087
  ret i32 %17, !dbg !1107
}

; Function Attrs: noimplicitfloat
declare !dbg !1108 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1111 dso_local i32 @EftEmit_GetFlagsFromReq(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1114 dso_local i32 @EftEmit_GetResetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1117 dso_local void @EftEmit_SpawnOwn(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDisc_AddHit(ptr noundef %0) local_unnamed_addr #4 !dbg !1120 {
    #dbg_value(ptr %0, !1122, !DIExpression(), !1151)
  %2 = tail call ptr @EftHit_GetNew() #15, !dbg !1152
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1153
    #dbg_value(ptr addrspace(271) %3, !1123, !DIExpression(), !1151)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1154
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !1155
    #dbg_value(ptr addrspace(271) %5, !1144, !DIExpression(), !1151)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !1156
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1157
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !1158
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1159
  tail call void @Vec4_Copy(ptr noundef %7, ptr noundef %9) #15, !dbg !1160
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1161
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1162
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !1163
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1164
  tail call void @Vec4_Copy(ptr noundef %11, ptr noundef %13) #15, !dbg !1165
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1166
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1167
  tail call void @Vec4_Copy(ptr noundef %15, ptr noundef %9) #15, !dbg !1168
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1169
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1170
  tail call void @Vec4_Copy(ptr noundef %17, ptr noundef %13) #15, !dbg !1171
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !1172
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1173
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1120, !dbg !1174
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1175
  tail call void @Vec4_Copy(ptr noundef %19, ptr noundef %21) #15, !dbg !1176
  %22 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1177
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !1178
  store ptr addrspace(271) %22, ptr addrspace(271) %23, align 16, !dbg !1179
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !1180
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !1181
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 134, !dbg !1182
  %26 = load i8, ptr addrspace(271) %25, align 2, !dbg !1183
  %27 = zext i8 %26 to i32, !dbg !1184
  store i32 %27, ptr addrspace(271) %3, align 16, !dbg !1185
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 133, !dbg !1186
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !1187
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1188
  %31 = add i8 %29, -1, !dbg !1190
  %32 = icmp ult i8 %31, 3, !dbg !1190
  %33 = zext i8 %31 to i32, !dbg !1190
  %34 = shl nuw nsw i32 %33, 1, !dbg !1190
  %35 = add nuw nsw i32 %34, 2, !dbg !1190
  %36 = select i1 %32, i32 %35, i32 1, !dbg !1190
  store i32 %36, ptr addrspace(271) %30, align 4, !dbg !1188
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1212, !dbg !1191
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1191
  %39 = and i32 %38, 128, !dbg !1192
  %40 = icmp eq i32 %39, 0, !dbg !1193
  br i1 %40, label %41, label %47, !dbg !1194

41:                                               ; preds = %1
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 104, !dbg !1195
  store ptr addrspace(271) %6, ptr addrspace(271) %42, align 8, !dbg !1197
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1198
  store i32 0, ptr addrspace(271) %43, align 4, !dbg !1199
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !1200
  %45 = load float, ptr addrspace(271) %44, align 16, !dbg !1200
  %46 = fmul float %45, 4.500000e+00, !dbg !1201
    #dbg_value(float %46, !1145, !DIExpression(), !1151)
  br label %70, !dbg !1202

47:                                               ; preds = %1
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !1203
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 16, !dbg !1204
    #dbg_value(ptr addrspace(271) %49, !1148, !DIExpression(), !1205)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 36, !dbg !1206
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !1206
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 60, !dbg !1208
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1208
  %54 = and i32 %53, 1, !dbg !1209
  %55 = icmp eq i32 %54, 0, !dbg !1210
  br i1 %55, label %74, label %56, !dbg !1211

56:                                               ; preds = %47
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !1212
  store ptr addrspace(271) %49, ptr addrspace(271) %57, align 4, !dbg !1213
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1214
  store i32 1, ptr addrspace(271) %58, align 4, !dbg !1215
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 224, !dbg !1216
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !1217
  %61 = tail call float @EftEmit_GetTrailWidth(ptr noundef %60) #15, !dbg !1218
  %62 = fmul float %61, 3.000000e+00, !dbg !1219
    #dbg_value(float %62, !1145, !DIExpression(), !1151)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 136, !dbg !1220
  %64 = load i32, ptr addrspace(271) %63, align 8, !dbg !1220
  %65 = icmp eq i32 %64, 0, !dbg !1222
  br i1 %65, label %70, label %66, !dbg !1223

66:                                               ; preds = %56
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !1224
  %68 = load i32, ptr addrspace(271) %67, align 16, !dbg !1226
  %69 = or i32 %68, 16, !dbg !1227
  store i32 %69, ptr addrspace(271) %67, align 16, !dbg !1228
  br label %70, !dbg !1229

70:                                               ; preds = %66, %56, %41
  %71 = phi float [ %46, %41 ], [ %62, %56 ], [ %62, %66 ], !dbg !1230
    #dbg_value(float %71, !1145, !DIExpression(), !1151)
  %72 = tail call ptr @EftHitArena_AllocSphere() #15, !dbg !1231
    #dbg_value(ptr addrspace(271) poison, !1146, !DIExpression(), !1151)
  %73 = tail call ptr @EftHitArena_AllocSphere() #15, !dbg !1232
    #dbg_value(ptr addrspace(271) poison, !1147, !DIExpression(), !1151)
  tail call void @ColSphere_Set(ptr noundef %72, ptr noundef %13, float noundef %71) #15, !dbg !1233
  tail call void @ColSphere_Set(ptr noundef %73, ptr noundef %21, float noundef %71) #15, !dbg !1234
  tail call void @EftHit_SetShapeSpheres(ptr noundef %2, ptr noundef %72, ptr noundef %73) #15, !dbg !1235
  tail call void @EftHit_Add(ptr noundef %2) #15, !dbg !1236
  br label %74, !dbg !1237

74:                                               ; preds = %47, %70
  ret void, !dbg !1238
}

; Function Attrs: noimplicitfloat
declare !dbg !1239 dso_local ptr @EftHit_GetNew() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1243 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1246 dso_local float @EftEmit_GetTrailWidth(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1249 dso_local ptr @EftHitArena_AllocSphere() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1252 dso_local void @ColSphere_Set(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1255 dso_local void @EftHit_SetShapeSpheres(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1258 dso_local void @EftHit_Add(ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftDisc_SetHeldAtk(ptr readnone captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #7 !dbg !1261 {
    #dbg_value(ptr poison, !1266, !DIExpression(), !1271)
    #dbg_value(ptr %1, !1267, !DIExpression(), !1271)
  %3 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1272
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1274
  br i1 %4, label %28, label %5, !dbg !1275

5:                                                ; preds = %2
  %6 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1276
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1364, !dbg !1277
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 18, !dbg !1278
  %9 = load i16, ptr %8, align 2, !dbg !1278
  %10 = sext i16 %9 to i32, !dbg !1279
  %11 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %7, i32 %10, !dbg !1279
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1280
    #dbg_value(ptr addrspace(271) %12, !1268, !DIExpression(), !1271)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !1281
  br i1 %13, label %28, label %14, !dbg !1283

14:                                               ; preds = %5
  %15 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1284
    #dbg_value(ptr addrspace(271) %15, !1269, !DIExpression(), !1271)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !1285
  br i1 %16, label %28, label %17, !dbg !1287

17:                                               ; preds = %14
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 56, !dbg !1288
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !1289
    #dbg_value(ptr addrspace(271) %19, !1270, !DIExpression(), !1271)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1290
  br i1 %20, label %28, label %21, !dbg !1292

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 1212, !dbg !1293
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1293
  %24 = and i32 %23, 1, !dbg !1295
  %25 = icmp eq i32 %24, 0, !dbg !1296
  br i1 %25, label %28, label %26, !dbg !1297

26:                                               ; preds = %21
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 144, !dbg !1298
  %p32fix.1 = addrspacecast ptr addrspace(271) %27 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %p32fix.1, ptr noundef nonnull align 16 dereferenceable(80) %1, i64 80, i1 false), !dbg !1300
  br label %28, !dbg !1301

28:                                               ; preds = %21, %26, %17, %14, %5, %2
  ret void, !dbg !1302
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftDisc_SetTex(ptr noundef writeonly captures(none) initializes((0, 4), (8, 40), (132, 133)) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #8 !dbg !1303 {
    #dbg_value(ptr %0, !1308, !DIExpression(), !1312)
    #dbg_value(ptr %1, !1309, !DIExpression(), !1312)
    #dbg_value(i32 %2, !1310, !DIExpression(), !1312)
    #dbg_value(i32 %3, !1311, !DIExpression(), !1312)
  %5 = trunc i32 %2 to i8, !dbg !1313
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1314
  store i8 %5, ptr %6, align 4, !dbg !1315
  %7 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1316
  store ptr addrspace(271) %7, ptr %0, align 16, !dbg !1317
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1318
  %9 = sext i32 %2 to i64, !dbg !1319
  %10 = getelementptr inbounds %struct.EftPTexEntry, ptr %1, i64 %9, !dbg !1319
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %8, ptr noundef nonnull align 8 dereferenceable(16) %10, i64 16, i1 false), !dbg !1320
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1321
  %12 = sext i32 %3 to i64, !dbg !1322
  %13 = getelementptr inbounds %struct.EftPTexEntry, ptr %1, i64 %12, !dbg !1322
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %11, ptr noundef nonnull align 8 dereferenceable(16) %13, i64 16, i1 false), !dbg !1323
  ret void, !dbg !1324
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDisc_Home(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, float noundef %4, float noundef %5, float noundef %6) local_unnamed_addr #4 !dbg !1325 {
  %8 = alloca %union.EftPVec, align 16, !DIAssignID !1351
    #dbg_assign(i1 poison, !1337, !DIExpression(), !1351, ptr %8, !DIExpression(), !1352)
  %9 = alloca %union.EftPVec, align 16, !DIAssignID !1353
    #dbg_assign(i1 poison, !1338, !DIExpression(), !1353, ptr %9, !DIExpression(), !1352)
  %10 = alloca %union.EftPVec, align 16, !DIAssignID !1354
    #dbg_assign(i1 poison, !1339, !DIExpression(), !1354, ptr %10, !DIExpression(), !1352)
  %11 = alloca %union.EftPVec, align 16, !DIAssignID !1355
    #dbg_assign(i1 poison, !1340, !DIExpression(), !1355, ptr %11, !DIExpression(), !1352)
  %12 = alloca %union.EftPVec, align 16, !DIAssignID !1356
    #dbg_assign(i1 poison, !1341, !DIExpression(), !1356, ptr %12, !DIExpression(), !1352)
  %13 = alloca %union.EftPVec, align 16, !DIAssignID !1357
    #dbg_assign(i1 poison, !1342, !DIExpression(), !1357, ptr %13, !DIExpression(), !1352)
  %14 = alloca %union.EftPVec, align 16, !DIAssignID !1358
    #dbg_assign(i1 poison, !1343, !DIExpression(), !1358, ptr %14, !DIExpression(), !1352)
    #dbg_value(ptr %0, !1330, !DIExpression(), !1352)
    #dbg_value(ptr %1, !1331, !DIExpression(), !1352)
    #dbg_value(ptr %2, !1332, !DIExpression(), !1352)
    #dbg_value(i32 %3, !1333, !DIExpression(), !1352)
    #dbg_value(float %4, !1334, !DIExpression(), !1352)
    #dbg_value(float %5, !1335, !DIExpression(), !1352)
    #dbg_value(float %6, !1336, !DIExpression(), !1352)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #16, !dbg !1359
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #16, !dbg !1360
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #16, !dbg !1361
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #16, !dbg !1362
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #16, !dbg !1363
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #16, !dbg !1364
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #16, !dbg !1365
  %15 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %3) #15, !dbg !1366
    #dbg_value(i32 %15, !1344, !DIExpression(), !1352)
  tail call void @Vec3_Normalize(ptr noundef %2, ptr noundef %2) #15, !dbg !1367
  %16 = tail call i32 @BtlCharApi_IsLockedOn(i32 noundef %3) #15, !dbg !1368
  %17 = icmp eq i32 %16, 0, !dbg !1370
  br i1 %17, label %18, label %19, !dbg !1371

18:                                               ; preds = %7
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %2) #15, !dbg !1372
  br label %59, !dbg !1374

19:                                               ; preds = %7
  call void @BtlCharApi_GetNodePos(i32 noundef %15, i32 noundef 17, ptr noundef nonnull %8) #15, !dbg !1375
  call void @Vec4_Sub(ptr noundef nonnull %13, ptr noundef nonnull %8, ptr noundef %1) #15, !dbg !1376
  %20 = call float @Vec3_Dot(ptr noundef nonnull %13, ptr noundef nonnull %13) #15, !dbg !1377
  %21 = call float @Port_sqrtf(float noundef %20) #15, !dbg !1378
  %22 = fdiv float %21, %4, !dbg !1379
    #dbg_value(float %22, !1345, !DIExpression(), !1352)
    #dbg_value(float %22, !1334, !DIExpression(), !1352)
  %23 = fcmp ogt float %22, 1.500000e+01, !dbg !1380
  %24 = select i1 %23, float 1.500000e+01, float %22, !dbg !1382
    #dbg_value(float %24, !1334, !DIExpression(), !1352)
  call void @BtlCharApi_GetFrameMove(i32 noundef %15, ptr noundef nonnull %9) #15, !dbg !1383
  %25 = fmul float %24, 5.000000e-01, !dbg !1384
  call void @Vec4_Scale(ptr noundef nonnull %10, ptr noundef nonnull %9, float noundef %25) #15, !dbg !1385
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %10) #15, !dbg !1386
  call void @Vec4_Sub(ptr noundef nonnull %13, ptr noundef nonnull %8, ptr noundef %1) #15, !dbg !1387
  call void @Vec3_Normalize(ptr noundef nonnull %13, ptr noundef nonnull %13) #15, !dbg !1388
  call void @Vec3_Normalize(ptr noundef nonnull %12, ptr noundef %2) #15, !dbg !1389
  %26 = call float @Vec3_Dot(ptr noundef nonnull %13, ptr noundef nonnull %12) #15, !dbg !1390
    #dbg_value(float %26, !1347, !DIExpression(), !1352)
    #dbg_value(float 0.000000e+00, !1350, !DIExpression(), !1352)
  %27 = fcmp ogt float %26, 0.000000e+00, !dbg !1391
  br i1 %27, label %28, label %57, !dbg !1393

28:                                               ; preds = %19
  %29 = fcmp ogt float %26, 1.000000e+00, !dbg !1394
  %30 = select i1 %29, float 1.000000e+00, float %26, !dbg !1397
    #dbg_value(float %30, !1347, !DIExpression(), !1352)
  %31 = call float @Port_acosf(float noundef %30) #15, !dbg !1398
    #dbg_value(float %31, !1348, !DIExpression(), !1352)
  %32 = fcmp ogt float %22, 2.000000e+00, !dbg !1399
  br i1 %32, label %33, label %36, !dbg !1401

33:                                               ; preds = %28
  %34 = fmul float %22, 5.000000e-01, !dbg !1402
  %35 = fdiv float %31, %34, !dbg !1404
    #dbg_value(float %35, !1348, !DIExpression(), !1352)
  br label %36, !dbg !1405

36:                                               ; preds = %33, %28
  %37 = phi float [ %35, %33 ], [ %31, %28 ], !dbg !1406
    #dbg_value(float %37, !1348, !DIExpression(), !1352)
  %38 = fcmp olt float %5, %37, !dbg !1407
  %39 = select i1 %38, float %5, float %37, !dbg !1408
    #dbg_value(float %39, !1346, !DIExpression(), !1352)
  call void @Vec3_Cross(ptr noundef nonnull %14, ptr noundef nonnull %12, ptr noundef nonnull %13) #15, !dbg !1409
  call void @Vec3_Normalize(ptr noundef nonnull %14, ptr noundef nonnull %14) #15, !dbg !1410
  %40 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !1411
  %41 = load float, ptr %40, align 4, !dbg !1411
  %42 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !1412
  %43 = load float, ptr %42, align 8, !dbg !1412
  %44 = fmul float %41, %43, !dbg !1413
  %45 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !1414
  %46 = load float, ptr %45, align 8, !dbg !1414
  %47 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !1415
  %48 = load float, ptr %47, align 4, !dbg !1415
  %49 = fmul float %46, %48, !dbg !1416
  %50 = fsub float %44, %49, !dbg !1417
  %51 = fmul float %6, %50, !dbg !1418
    #dbg_value(float %51, !1349, !DIExpression(), !1352)
    #dbg_value(float poison, !1350, !DIExpression(), !1352)
  %52 = call float @llvm.fabs.f32(float %51), !dbg !1419
  %53 = fcmp ogt float %52, 1.000000e+00, !dbg !1419
    #dbg_value(float poison, !1349, !DIExpression(), !1352)
  %54 = fsub float 1.000000e+00, %52, !dbg !1420
  %55 = select i1 %53, float 0.000000e+00, float %54, !dbg !1419
    #dbg_value(float %55, !1350, !DIExpression(), !1352)
  %56 = fmul float %39, %55, !dbg !1421
  call void @EftDisc_RotateAboutAxis(ptr noundef nonnull %11, ptr noundef nonnull %12, ptr noundef nonnull %14, float noundef %56) #17, !dbg !1422
  call void @Vec3_Normalize(ptr noundef nonnull %11, ptr noundef nonnull %11) #15, !dbg !1423
  br label %58, !dbg !1424

57:                                               ; preds = %19
  call void @Vec4_Copy(ptr noundef nonnull %11, ptr noundef nonnull %12) #15, !dbg !1425
  br label %58

58:                                               ; preds = %57, %36
  call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull %11) #15, !dbg !1427
  br label %59, !dbg !1428

59:                                               ; preds = %58, %18
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #16, !dbg !1428
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #16, !dbg !1428
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #16, !dbg !1428
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #16, !dbg !1428
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #16, !dbg !1428
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #16, !dbg !1428
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #16, !dbg !1428
  ret void, !dbg !1429
}

; Function Attrs: noimplicitfloat
declare !dbg !1430 dso_local i32 @BtlCharApi_GetOpponentObjId(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1431 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1434 dso_local i32 @BtlCharApi_IsLockedOn(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1435 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1438 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1441 dso_local void @BtlCharApi_GetFrameMove(i32 noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1444 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1447 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1448 dso_local float @Port_acosf(float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1449 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #9

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDisc_RotateAboutAxis(ptr noundef %0, ptr noundef %1, ptr noundef %2, float noundef %3) local_unnamed_addr #4 !dbg !1450 {
  %5 = alloca %union.EftPVec, align 16, !DIAssignID !1467
    #dbg_assign(i1 poison, !1458, !DIExpression(), !1467, ptr %5, !DIExpression(), !1468)
  %6 = alloca %union.EftPVec, align 16, !DIAssignID !1469
    #dbg_assign(i1 poison, !1459, !DIExpression(), !1469, ptr %6, !DIExpression(), !1468)
  %7 = alloca %union.EftPVec, align 16, !DIAssignID !1470
    #dbg_assign(i1 poison, !1460, !DIExpression(), !1470, ptr %7, !DIExpression(), !1468)
    #dbg_value(ptr %0, !1454, !DIExpression(), !1468)
    #dbg_value(ptr %1, !1455, !DIExpression(), !1468)
    #dbg_value(ptr %2, !1456, !DIExpression(), !1468)
    #dbg_value(float %3, !1457, !DIExpression(), !1468)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #16, !dbg !1471
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #16, !dbg !1472
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #16, !dbg !1473
  %8 = tail call float @Port_cosf(float noundef %3) #15, !dbg !1474
    #dbg_value(float %8, !1461, !DIExpression(), !1468)
  %9 = tail call float @Port_sinf(float noundef %3) #15, !dbg !1475
    #dbg_value(float %9, !1462, !DIExpression(), !1468)
  call void @Vec3_Scale(ptr noundef nonnull %5, ptr noundef %1, float noundef %8) #15, !dbg !1476
  call void @Vec3_Cross(ptr noundef nonnull %6, ptr noundef %2, ptr noundef %1) #15, !dbg !1477
  call void @Vec3_Scale(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %9) #15, !dbg !1478
  %10 = call float @Vec3_Dot(ptr noundef %2, ptr noundef %1) #15, !dbg !1479
  %11 = fsub float 1.000000e+00, %8, !dbg !1480
  %12 = fmul float %11, %10, !dbg !1481
    #dbg_value(float %12, !1463, !DIExpression(), !1482)
    #dbg_value(ptr %2, !1465, !DIExpression(), !1482)
    #dbg_value(ptr %7, !1466, !DIExpression(), !1482)
  call void @Vec3_Scale(ptr noundef nonnull %7, ptr noundef %2, float noundef %12) #15, !dbg !1483
  call void @Vec3_Add(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull %6) #15, !dbg !1484
  call void @Vec3_Add(ptr noundef %0, ptr noundef %0, ptr noundef nonnull %7) #15, !dbg !1485
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1486
  %14 = load float, ptr %13, align 4, !dbg !1487
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1488
  store float %14, ptr %15, align 4, !dbg !1489
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #16, !dbg !1490
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #16, !dbg !1490
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #16, !dbg !1490
  ret void, !dbg !1491
}

; Function Attrs: noimplicitfloat
declare !dbg !1492 dso_local float @Port_cosf(float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1493 dso_local float @Port_sinf(float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1494 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1495 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDisc_StepTex(ptr noundef %0) local_unnamed_addr #4 !dbg !1496 {
    #dbg_value(ptr %0, !1500, !DIExpression(), !1512)
  %2 = load ptr addrspace(271), ptr %0, align 16, !dbg !1513
    #dbg_value(ptr addrspace(271) %2, !1501, !DIExpression(), !1512)
    #dbg_value(ptr addrspace(271) poison, !1502, !DIExpression(), !1512)
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1514
  br i1 %3, label %43, label %4, !dbg !1515

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1516
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1517
    #dbg_value(ptr addrspace(271) %6, !1502, !DIExpression(), !1512)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 87, !dbg !1518
  %8 = load i8, ptr addrspace(271) %7, align 1, !dbg !1518
  %9 = icmp ult i8 %8, 3, !dbg !1519
  br i1 %9, label %10, label %34, !dbg !1520

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1521
  %12 = load i8, ptr %11, align 4, !dbg !1521
  %13 = zext nneg i8 %12 to i32, !dbg !1522
  %14 = shl nuw i32 1, %13, !dbg !1523
    #dbg_value(i32 %14, !1503, !DIExpression(), !1524)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 516, !dbg !1525
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1525
  %17 = and i32 %14, %16, !dbg !1526
  %18 = icmp eq i32 %17, 0, !dbg !1527
  br i1 %18, label %19, label %43, !dbg !1528

19:                                               ; preds = %10
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1529
  %21 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %20, i32 noundef 1, i32 noundef 0) #15, !dbg !1530
    #dbg_value(i64 %21, !1508, !DIExpression(), !1531)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1532
  %23 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %22) #15, !dbg !1533
    #dbg_value(i64 %23, !1511, !DIExpression(), !1531)
  %24 = shl i64 %23, 37, !dbg !1534
  %25 = or i64 %24, %21, !dbg !1535
  %26 = load i8, ptr %11, align 4, !dbg !1536
  %27 = zext i8 %26 to i32, !dbg !1537
  %28 = getelementptr inbounds nuw %struct.EftPTexEntry, ptr addrspace(271) %2, i32 %27, !dbg !1537
  store i64 %25, ptr addrspace(271) %28, align 8, !dbg !1538
  %29 = load i8, ptr %11, align 4, !dbg !1539
  %30 = zext nneg i8 %29 to i32, !dbg !1540
  %31 = shl nuw i32 1, %30, !dbg !1541
  %32 = load i32, ptr addrspace(271) %15, align 4, !dbg !1542
  %33 = or i32 %31, %32, !dbg !1543
  store i32 %33, ptr addrspace(271) %15, align 4, !dbg !1544
  br label %43, !dbg !1545

34:                                               ; preds = %4
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 516, !dbg !1546
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1546
  %37 = and i32 %36, 1, !dbg !1549
  %38 = icmp eq i32 %37, 0, !dbg !1550
  br i1 %38, label %39, label %43, !dbg !1551

39:                                               ; preds = %34
  %40 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1552
  tail call void @EftTexSet_Keep32(ptr noundef %40, i32 noundef 1, i32 noundef 0) #15, !dbg !1554
  %41 = load i32, ptr addrspace(271) %35, align 4, !dbg !1555
  %42 = or i32 %41, 1, !dbg !1556
  store i32 %42, ptr addrspace(271) %35, align 4, !dbg !1557
  br label %43, !dbg !1558

43:                                               ; preds = %10, %19, %39, %34, %1
  ret void, !dbg !1559
}

; Function Attrs: noimplicitfloat
declare !dbg !1560 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1564 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1567 dso_local void @EftTexSet_Keep32(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftDiscMgr_PushHeld(ptr noundef %0, i32 noundef %1, i8 noundef %2) local_unnamed_addr #10 !dbg !1570 {
    #dbg_value(ptr %0, !1574, !DIExpression(), !1579)
    #dbg_value(i32 %1, !1575, !DIExpression(), !1579)
    #dbg_value(i8 %2, !1576, !DIExpression(), !1579)
  %4 = icmp eq ptr %0, null, !dbg !1580
  br i1 %4, label %55, label %5, !dbg !1582

5:                                                ; preds = %3
  %6 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1583
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1585
  br i1 %7, label %55, label %8, !dbg !1586

8:                                                ; preds = %5
  %9 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1587
    #dbg_value(ptr addrspace(271) %9, !1577, !DIExpression(), !1579)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !1588
  br i1 %10, label %55, label %11, !dbg !1590

11:                                               ; preds = %8
    #dbg_value(ptr addrspace(271) %9, !1591, !DIExpression(), !1599)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1700, !dbg !1601
  %13 = load i8, ptr addrspace(271) %12, align 4, !dbg !1601
  %14 = icmp ugt i8 %13, 19, !dbg !1603
  br i1 %14, label %15, label %16, !dbg !1604

15:                                               ; preds = %11
  store i8 0, ptr addrspace(271) %12, align 4, !dbg !1605
  br label %16, !dbg !1607

16:                                               ; preds = %15, %11
  %17 = phi i8 [ 0, %15 ], [ %13, %11 ], !dbg !1608
    #dbg_value(i8 %17, !1597, !DIExpression(), !1599)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1460
  br label %19, !dbg !1609

19:                                               ; preds = %30, %16
  %20 = phi i8 [ %17, %16 ], [ %25, %30 ], !dbg !1599
    #dbg_value(i8 %20, !1597, !DIExpression(), !1599)
  %21 = zext i8 %20 to i32, !dbg !1610
  %22 = getelementptr inbounds nuw %struct.EftDiscNode, ptr addrspace(271) %18, i32 %21, !dbg !1610
    #dbg_value(ptr addrspace(271) %22, !1598, !DIExpression(), !1599)
  %23 = add i8 %20, 1, !dbg !1612
    #dbg_value(i8 %23, !1597, !DIExpression(), !1599)
  %24 = icmp ugt i8 %23, 19, !dbg !1613
  %25 = select i1 %24, i8 0, i8 %23, !dbg !1615
    #dbg_value(i8 %25, !1597, !DIExpression(), !1599)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !1616
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1616
  %28 = icmp eq i32 %27, 0, !dbg !1618
  br i1 %28, label %29, label %30, !dbg !1619

29:                                               ; preds = %19
  store i8 %25, ptr addrspace(271) %12, align 4, !dbg !1620
    #dbg_value(ptr addrspace(271) %22, !1578, !DIExpression(), !1579)
  br label %34, !dbg !1622

30:                                               ; preds = %19
  %31 = icmp eq i8 %25, %17, !dbg !1624
  br i1 %31, label %32, label %19, !dbg !1625, !llvm.loop !1626

32:                                               ; preds = %30
    #dbg_value(ptr addrspace(271) addrspacecast (ptr null to ptr addrspace(271)), !1578, !DIExpression(), !1579)
  %33 = icmp eq ptr addrspace(271) addrspacecast (ptr null to ptr addrspace(271)), null, !dbg !1628
  br i1 %33, label %55, label %34, !dbg !1629

34:                                               ; preds = %29, %32
  %35 = phi ptr addrspace(271) [ %22, %29 ], [ addrspacecast (ptr null to ptr addrspace(271)), %32 ]
  %36 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1630
  store ptr addrspace(271) %36, ptr addrspace(271) %35, align 4, !dbg !1631
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !1632
  store ptr addrspace(271) null, ptr addrspace(271) %37, align 4, !dbg !1633
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !1634
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1635
  %40 = icmp eq i8 %2, 1, !dbg !1636
  %41 = select i1 %40, i32 17, i32 1, !dbg !1638
  %42 = or i32 %39, %41, !dbg !1638
  store i32 %42, ptr addrspace(271) %38, align 4, !dbg !1579
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1364, !dbg !1639
  %44 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %43, i32 %1, !dbg !1641
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !1641
  %46 = icmp eq ptr addrspace(271) %45, null, !dbg !1642
  br i1 %46, label %47, label %50, !dbg !1643

47:                                               ; preds = %34
  store ptr addrspace(271) %35, ptr addrspace(271) %44, align 4, !dbg !1644
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1412, !dbg !1646
  %49 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %48, i32 %1, !dbg !1647
  store ptr addrspace(271) %35, ptr addrspace(271) %49, align 4, !dbg !1648
  br label %55, !dbg !1649

50:                                               ; preds = %34
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1412, !dbg !1650
  %52 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %51, i32 %1, !dbg !1652
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !1652
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 8, !dbg !1653
  store ptr addrspace(271) %35, ptr addrspace(271) %54, align 4, !dbg !1654
  store ptr addrspace(271) %35, ptr addrspace(271) %52, align 4, !dbg !1655
  br label %55

55:                                               ; preds = %47, %50, %32, %8, %5, %3
  %56 = phi i32 [ 0, %32 ], [ 0, %3 ], [ 0, %5 ], [ 0, %8 ], [ 1, %50 ], [ 1, %47 ], !dbg !1579
  ret i32 %56, !dbg !1656
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftDiscMgr_AllocNode() local_unnamed_addr #10 !dbg !1592 {
  %1 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1657
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !1658
    #dbg_value(ptr addrspace(271) %2, !1591, !DIExpression(), !1659)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1700, !dbg !1660
  %4 = load i8, ptr addrspace(271) %3, align 4, !dbg !1660
  %5 = icmp ugt i8 %4, 19, !dbg !1661
  br i1 %5, label %6, label %7, !dbg !1662

6:                                                ; preds = %0
  store i8 0, ptr addrspace(271) %3, align 4, !dbg !1663
  br label %7, !dbg !1664

7:                                                ; preds = %6, %0
  %8 = phi i8 [ 0, %6 ], [ %4, %0 ], !dbg !1665
    #dbg_value(i8 %8, !1597, !DIExpression(), !1659)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1460
  br label %10, !dbg !1666

10:                                               ; preds = %22, %7
  %11 = phi i8 [ %8, %7 ], [ %16, %22 ], !dbg !1659
    #dbg_value(i8 %11, !1597, !DIExpression(), !1659)
  %12 = zext i8 %11 to i32, !dbg !1667
  %13 = getelementptr inbounds nuw %struct.EftDiscNode, ptr addrspace(271) %9, i32 %12, !dbg !1667
    #dbg_value(ptr addrspace(271) %13, !1598, !DIExpression(), !1659)
  %14 = add i8 %11, 1, !dbg !1668
    #dbg_value(i8 %14, !1597, !DIExpression(), !1659)
  %15 = icmp ugt i8 %14, 19, !dbg !1669
  %16 = select i1 %15, i8 0, i8 %14, !dbg !1670
    #dbg_value(i8 %16, !1597, !DIExpression(), !1659)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !1671
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1671
  %19 = icmp eq i32 %18, 0, !dbg !1672
  br i1 %19, label %20, label %22, !dbg !1673

20:                                               ; preds = %10
  store i8 %16, ptr addrspace(271) %3, align 4, !dbg !1674
  %21 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1675
  br label %24, !dbg !1676

22:                                               ; preds = %10
  %23 = icmp eq i8 %16, %8, !dbg !1677
  br i1 %23, label %24, label %10, !dbg !1678, !llvm.loop !1679

24:                                               ; preds = %22, %20
  %25 = phi ptr [ %21, %20 ], [ null, %22 ], !dbg !1659
  ret ptr %25, !dbg !1681
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftDisc_SpawnHeld(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !1682 {
  %3 = alloca %struct.EftDiscArg, align 16, !DIAssignID !1698
    #dbg_assign(i1 poison, !1697, !DIExpression(), !1698, ptr %3, !DIExpression(), !1699)
    #dbg_value(ptr %0, !1695, !DIExpression(), !1699)
    #dbg_value(i32 %1, !1696, !DIExpression(), !1699)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !1700
  %4 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1701
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1703
  %6 = icmp eq ptr %0, null
  %7 = or i1 %6, %5, !dbg !1704
  br i1 %7, label %61, label %8, !dbg !1704

8:                                                ; preds = %2
  %9 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1705
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !1707
  br i1 %10, label %61, label %11, !dbg !1708

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1360, !dbg !1709
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1709
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1711
  br i1 %14, label %61, label %15, !dbg !1712

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !1713
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %16, ptr noundef nonnull align 16 dereferenceable(16) %0, i64 16, i1 false), !dbg !1714
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !1713
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %17, i8 0, i64 16, i1 false), !dbg !1715
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1716
  %19 = load float, ptr %18, align 4, !dbg !1717
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1718
  %21 = load i32, ptr %20, align 16, !dbg !1719
  %22 = trunc i32 %21 to i8, !dbg !1720
  store ptr addrspace(271) null, ptr %3, align 16, !dbg !1713, !DIAssignID !1721
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1713
  store ptr addrspace(271) null, ptr %23, align 4, !dbg !1713, !DIAssignID !1722
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1713
  store i64 0, ptr %24, align 8, !dbg !1713, !DIAssignID !1723
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !1713
  store float %19, ptr %25, align 16, !dbg !1713, !DIAssignID !1724
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !1713
  store float 0.000000e+00, ptr %26, align 4, !dbg !1713, !DIAssignID !1725
  %27 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !1713
  store float 1.000000e+00, ptr %27, align 8, !dbg !1713, !DIAssignID !1726
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !1713
  store float 0x3FD3333320000000, ptr %28, align 4, !dbg !1713, !DIAssignID !1727
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 64, !dbg !1713
  store float 0x3FE6666660000000, ptr %29, align 16, !dbg !1713, !DIAssignID !1728
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 68, !dbg !1713
  store float 1.000000e+00, ptr %30, align 4, !dbg !1713, !DIAssignID !1729
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 72, !dbg !1713
  store float 1.500000e+00, ptr %31, align 8, !dbg !1713, !DIAssignID !1730
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 76, !dbg !1713
  store float 0.000000e+00, ptr %32, align 4, !dbg !1713, !DIAssignID !1731
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 80, !dbg !1713
  store float 0.000000e+00, ptr %33, align 16, !dbg !1713, !DIAssignID !1732
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 84, !dbg !1713
  store i8 0, ptr %34, align 4, !dbg !1713, !DIAssignID !1733
  %35 = getelementptr inbounds nuw i8, ptr %3, i64 85, !dbg !1713
  %36 = getelementptr inbounds nuw i8, ptr %3, i64 86, !dbg !1713
  store i8 %22, ptr %36, align 2, !dbg !1713, !DIAssignID !1734
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 87, !dbg !1713
  store i8 0, ptr %37, align 1, !dbg !1713, !DIAssignID !1735
  %38 = getelementptr inbounds nuw i8, ptr %3, i64 88, !dbg !1713
  store i32 0, ptr %38, align 8, !dbg !1713, !DIAssignID !1736
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 92, !dbg !1713
    #dbg_assign(ptr addrspace(271) null, !1697, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1721, ptr %3, !DIExpression(), !1699)
    #dbg_assign(ptr addrspace(271) null, !1697, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1722, ptr %23, !DIExpression(), !1699)
    #dbg_assign(i64 0, !1697, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1723, ptr %24, !DIExpression(), !1699)
    #dbg_assign(i1 poison, !1697, !DIExpression(DW_OP_LLVM_fragment, 128, 128), !1737, ptr %16, !DIExpression(), !1699)
    #dbg_assign(i1 poison, !1697, !DIExpression(DW_OP_LLVM_fragment, 256, 128), !1738, ptr %17, !DIExpression(), !1699)
    #dbg_assign(float %19, !1697, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1724, ptr %25, !DIExpression(), !1699)
    #dbg_assign(float 0.000000e+00, !1697, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1725, ptr %26, !DIExpression(), !1699)
    #dbg_assign(float 1.000000e+00, !1697, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1726, ptr %27, !DIExpression(), !1699)
    #dbg_assign(float 0x3FD3333320000000, !1697, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1727, ptr %28, !DIExpression(), !1699)
    #dbg_assign(float 0x3FE6666660000000, !1697, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !1728, ptr %29, !DIExpression(), !1699)
    #dbg_assign(float 1.000000e+00, !1697, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !1729, ptr %30, !DIExpression(), !1699)
    #dbg_assign(float 1.500000e+00, !1697, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !1730, ptr %31, !DIExpression(), !1699)
    #dbg_assign(float 0.000000e+00, !1697, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !1731, ptr %32, !DIExpression(), !1699)
    #dbg_assign(float 0.000000e+00, !1697, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !1732, ptr %33, !DIExpression(), !1699)
    #dbg_assign(i8 0, !1697, !DIExpression(DW_OP_LLVM_fragment, 672, 8), !1733, ptr %34, !DIExpression(), !1699)
    #dbg_assign(i8 0, !1697, !DIExpression(DW_OP_LLVM_fragment, 680, 8), !1739, ptr %35, !DIExpression(), !1699)
    #dbg_assign(i8 %22, !1697, !DIExpression(DW_OP_LLVM_fragment, 688, 8), !1734, ptr %36, !DIExpression(), !1699)
    #dbg_assign(i8 0, !1697, !DIExpression(DW_OP_LLVM_fragment, 696, 8), !1735, ptr %37, !DIExpression(), !1699)
    #dbg_assign(i32 0, !1697, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !1736, ptr %38, !DIExpression(), !1699)
    #dbg_assign(i32 %1, !1697, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !1740, ptr %39, !DIExpression(), !1699)
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1741
  %41 = load i32, ptr %40, align 8, !dbg !1742
  %42 = icmp ult i32 %41, 7, !dbg !1743
  %43 = zext i32 %41 to i56, !dbg !1743
  %44 = shl nuw nsw i56 %43, 3, !dbg !1743
  %45 = lshr i56 844433520132096, %44, !dbg !1743
  %46 = trunc i56 %45 to i8, !dbg !1743
  %47 = select i1 %42, i8 %46, i8 0, !dbg !1743
  store i8 %47, ptr %35, align 1, !dbg !1744, !DIAssignID !1746
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1747
  %49 = load i32, ptr %48, align 4, !dbg !1747
  %50 = tail call i32 @BtlObj_GetNodeSide(i32 noundef %49) #15, !dbg !1749
  %51 = icmp ne i32 %50, 0, !dbg !1750
  %52 = zext i1 %51 to i32
  store i32 %52, ptr %39, align 4, !dbg !1751, !DIAssignID !1752
  %53 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1753
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !1754
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 1360, !dbg !1755
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !1755
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1753
  %58 = call ptr @BtlTaskList_AddTail(ptr noundef %57, ptr noundef nonnull @D_002C3B38, ptr noundef nonnull %3) #15, !dbg !1756
  %59 = icmp ne ptr %58, null, !dbg !1757
  %60 = zext i1 %59 to i32, !dbg !1758
  br label %61, !dbg !1759

61:                                               ; preds = %11, %8, %2, %15
  %62 = phi i32 [ %60, %15 ], [ 0, %2 ], [ 0, %8 ], [ 0, %11 ], !dbg !1699
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !1760
  ret i32 %62, !dbg !1761
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #11

; Function Attrs: noimplicitfloat
declare !dbg !1762 dso_local i32 @BtlObj_GetNodeSide(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1763 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftDisc_Throw(ptr noundef %0) local_unnamed_addr #4 !dbg !1766 {
    #dbg_value(ptr %0, !1770, !DIExpression(), !1774)
  %2 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1775
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1777
  br i1 %3, label %81, label %4, !dbg !1778

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1779
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1364, !dbg !1780
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !1781
  %8 = load i16, ptr %7, align 2, !dbg !1781
  %9 = sext i16 %8 to i32, !dbg !1782
  %10 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %6, i32 %9, !dbg !1782
    #dbg_value(ptr addrspace(271) poison, !1771, !DIExpression(), !1774)
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1774
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !1783
  br i1 %12, label %23, label %13, !dbg !1783

13:                                               ; preds = %4, %19
  %14 = phi ptr addrspace(271) [ %21, %19 ], [ %11, %4 ]
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !1784
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1784
  %17 = and i32 %16, 48, !dbg !1785
  %18 = icmp eq i32 %17, 0, !dbg !1786
  br i1 %18, label %25, label %19, !dbg !1787

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !1788
    #dbg_value(ptr addrspace(271) poison, !1771, !DIExpression(), !1774)
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !1774
    #dbg_value(ptr addrspace(271) %21, !1771, !DIExpression(), !1774)
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !1790
  br i1 %22, label %23, label %13, !dbg !1790, !llvm.loop !1791

23:                                               ; preds = %19, %4
  %24 = tail call i32 @EftDisc_SpawnThrown(ptr noundef %0) #17, !dbg !1794
  br label %81, !dbg !1797

25:                                               ; preds = %13
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4
  %27 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1798
    #dbg_value(ptr addrspace(271) %27, !1772, !DIExpression(), !1774)
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !1799
  br i1 %28, label %29, label %31, !dbg !1801

29:                                               ; preds = %25
  %30 = tail call i32 @EftDisc_SpawnThrown(ptr noundef %0) #17, !dbg !1802
  br label %81, !dbg !1804

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 56, !dbg !1805
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !1806
    #dbg_value(ptr addrspace(271) %33, !1773, !DIExpression(), !1774)
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !1807
  br i1 %34, label %35, label %37, !dbg !1809

35:                                               ; preds = %31
  %36 = tail call i32 @EftDisc_SpawnThrown(ptr noundef %0) #17, !dbg !1810
  br label %81, !dbg !1812

37:                                               ; preds = %31
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1212, !dbg !1813
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1813
  %40 = and i32 %39, 1024, !dbg !1815
  %41 = icmp eq i32 %40, 0, !dbg !1816
  br i1 %41, label %44, label %42, !dbg !1817

42:                                               ; preds = %37
  %43 = tail call i32 @EftDisc_SpawnThrown(ptr noundef %0) #17, !dbg !1818
  br label %81, !dbg !1820

44:                                               ; preds = %37
  %45 = and i32 %39, 1, !dbg !1821
  %46 = icmp eq i32 %45, 0, !dbg !1823
  br i1 %46, label %81, label %47, !dbg !1824

47:                                               ; preds = %44
  tail call void @EftDisc_SetHeldAtk(ptr poison, ptr noundef %0) #17, !dbg !1825
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 64, !dbg !1827
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1828
  tail call void @Vec4_Copy(ptr noundef %49, ptr noundef %0) #15, !dbg !1829
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1104, !dbg !1830
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !1831
  tail call void @Vec4_Copy(ptr noundef %51, ptr noundef %0) #15, !dbg !1832
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1833
  %53 = load i16, ptr %52, align 4, !dbg !1833
  %54 = sitofp i16 %53 to float, !dbg !1834
  %55 = fdiv float %54, 3.000000e+01, !dbg !1835
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 104, !dbg !1836
  store float %55, ptr addrspace(271) %56, align 8, !dbg !1837
  %57 = load i16, ptr %52, align 4, !dbg !1838
  %58 = sitofp i16 %57 to float, !dbg !1839
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1196, !dbg !1840
  store float %58, ptr addrspace(271) %59, align 4, !dbg !1841
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1200, !dbg !1842
  store float 0.000000e+00, ptr addrspace(271) %60, align 16, !dbg !1843
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1844
  %62 = load float, ptr %61, align 16, !dbg !1845
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 100, !dbg !1846
  store float %62, ptr addrspace(271) %63, align 4, !dbg !1847
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1848
  %65 = load float, ptr %64, align 4, !dbg !1849
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 116, !dbg !1850
  store float %65, ptr addrspace(271) %66, align 4, !dbg !1851
  %67 = load i16, ptr %52, align 4, !dbg !1852
  %68 = sitofp i16 %67 to float, !dbg !1853
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 112, !dbg !1854
  %70 = load float, ptr addrspace(271) %69, align 16, !dbg !1854
  %71 = fsub float 1.000000e+00, %70, !dbg !1855
  %72 = fmul float %71, %68, !dbg !1856
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1188, !dbg !1857
  store float %72, ptr addrspace(271) %73, align 4, !dbg !1858
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1192, !dbg !1859
  store float %72, ptr addrspace(271) %74, align 8, !dbg !1860
  %75 = load i32, ptr addrspace(271) %38, align 4, !dbg !1861
  %76 = or i32 %75, 32, !dbg !1862
  store i32 %76, ptr addrspace(271) %38, align 4, !dbg !1863
  %77 = load i32, ptr addrspace(271) %26, align 4, !dbg !1864
  %78 = or i32 %77, 32, !dbg !1865
  store i32 %78, ptr addrspace(271) %26, align 4, !dbg !1866
  %79 = load i32, ptr addrspace(271) %38, align 4, !dbg !1867
  %80 = and i32 %79, -9, !dbg !1868
  store i32 %80, ptr addrspace(271) %38, align 4, !dbg !1869
  br label %81, !dbg !1870

81:                                               ; preds = %44, %1, %47, %42, %35, %29, %23
  %82 = phi i32 [ 0, %1 ], [ %24, %23 ], [ %30, %29 ], [ %36, %35 ], [ %43, %42 ], [ 1, %47 ], [ 0, %44 ], !dbg !1774
  ret i32 %82, !dbg !1871
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftDisc_SpawnThrown(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #4 !dbg !1872 {
  %2 = alloca %struct.EftDiscArg, align 16, !DIAssignID !1877
    #dbg_assign(i1 poison, !1875, !DIExpression(), !1877, ptr %2, !DIExpression(), !1878)
    #dbg_value(ptr %0, !1874, !DIExpression(), !1878)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !1879
  %3 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1880
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1882
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !1883
  br i1 %6, label %94, label %7, !dbg !1883

7:                                                ; preds = %1
  %8 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1884
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1886
  br i1 %9, label %94, label %10, !dbg !1887

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1360, !dbg !1888
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1888
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !1890
  br i1 %13, label %94, label %14, !dbg !1891

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1892
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %15, ptr noundef nonnull align 16 dereferenceable(16) %0, i64 16, i1 false), !dbg !1893
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1892
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %16, i8 0, i64 16, i1 false), !dbg !1894
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1895
  %18 = load float, ptr %17, align 8, !dbg !1896
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1897
  %20 = load float, ptr %19, align 16, !dbg !1898
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1899
  %22 = load i16, ptr %21, align 4, !dbg !1899
  %23 = sitofp i16 %22 to float, !dbg !1900
  %24 = fdiv float %23, 3.000000e+01, !dbg !1901
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1902
  %26 = load float, ptr %25, align 4, !dbg !1903
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !1904
  %28 = load i16, ptr %27, align 2, !dbg !1905
  %29 = trunc i16 %28 to i8, !dbg !1906
  store ptr addrspace(271) null, ptr %2, align 16, !dbg !1892, !DIAssignID !1907
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1892
  store ptr addrspace(271) null, ptr %30, align 4, !dbg !1892, !DIAssignID !1908
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1892
  store i64 0, ptr %31, align 8, !dbg !1892, !DIAssignID !1909
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !1892
  store float %18, ptr %32, align 16, !dbg !1892, !DIAssignID !1910
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !1892
  store float %20, ptr %33, align 4, !dbg !1892, !DIAssignID !1911
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !1892
  store float %24, ptr %34, align 8, !dbg !1892, !DIAssignID !1912
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !1892
  store float 0.000000e+00, ptr %35, align 4, !dbg !1892, !DIAssignID !1913
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !1892
  store float 0x3FE6666660000000, ptr %36, align 16, !dbg !1892, !DIAssignID !1914
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 68, !dbg !1892
  store float %26, ptr %37, align 4, !dbg !1892, !DIAssignID !1915
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !1892
  store float 1.500000e+00, ptr %38, align 8, !dbg !1892, !DIAssignID !1916
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 76, !dbg !1892
  store float 0.000000e+00, ptr %39, align 4, !dbg !1892, !DIAssignID !1917
  %40 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !1892
  store float 0.000000e+00, ptr %40, align 16, !dbg !1892, !DIAssignID !1918
  %41 = getelementptr inbounds nuw i8, ptr %2, i64 84, !dbg !1892
  store i8 0, ptr %41, align 4, !dbg !1892, !DIAssignID !1919
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 85, !dbg !1892
  %43 = getelementptr inbounds nuw i8, ptr %2, i64 86, !dbg !1892
  store i8 %29, ptr %43, align 2, !dbg !1892, !DIAssignID !1920
  %44 = getelementptr inbounds nuw i8, ptr %2, i64 87, !dbg !1892
  store i8 1, ptr %44, align 1, !dbg !1892, !DIAssignID !1921
  %45 = getelementptr inbounds nuw i8, ptr %2, i64 88, !dbg !1892
  store i32 0, ptr %45, align 8, !dbg !1892, !DIAssignID !1922
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 92, !dbg !1892
    #dbg_assign(ptr addrspace(271) null, !1875, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1907, ptr %2, !DIExpression(), !1878)
    #dbg_assign(ptr addrspace(271) null, !1875, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1908, ptr %30, !DIExpression(), !1878)
    #dbg_assign(i64 0, !1875, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1909, ptr %31, !DIExpression(), !1878)
    #dbg_assign(i1 poison, !1875, !DIExpression(DW_OP_LLVM_fragment, 128, 128), !1923, ptr %15, !DIExpression(), !1878)
    #dbg_assign(i1 poison, !1875, !DIExpression(DW_OP_LLVM_fragment, 256, 128), !1924, ptr %16, !DIExpression(), !1878)
    #dbg_assign(float %18, !1875, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1910, ptr %32, !DIExpression(), !1878)
    #dbg_assign(float %20, !1875, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1911, ptr %33, !DIExpression(), !1878)
    #dbg_assign(float %24, !1875, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1912, ptr %34, !DIExpression(), !1878)
    #dbg_assign(float 0.000000e+00, !1875, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1913, ptr %35, !DIExpression(), !1878)
    #dbg_assign(float 0x3FE6666660000000, !1875, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !1914, ptr %36, !DIExpression(), !1878)
    #dbg_assign(float %26, !1875, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !1915, ptr %37, !DIExpression(), !1878)
    #dbg_assign(float 1.500000e+00, !1875, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !1916, ptr %38, !DIExpression(), !1878)
    #dbg_assign(float 0.000000e+00, !1875, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !1917, ptr %39, !DIExpression(), !1878)
    #dbg_assign(float 0.000000e+00, !1875, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !1918, ptr %40, !DIExpression(), !1878)
    #dbg_assign(i8 0, !1875, !DIExpression(DW_OP_LLVM_fragment, 672, 8), !1919, ptr %41, !DIExpression(), !1878)
    #dbg_assign(i8 0, !1875, !DIExpression(DW_OP_LLVM_fragment, 680, 8), !1925, ptr %42, !DIExpression(), !1878)
    #dbg_assign(i8 %29, !1875, !DIExpression(DW_OP_LLVM_fragment, 688, 8), !1920, ptr %43, !DIExpression(), !1878)
    #dbg_assign(i8 1, !1875, !DIExpression(DW_OP_LLVM_fragment, 696, 8), !1921, ptr %44, !DIExpression(), !1878)
    #dbg_assign(i32 0, !1875, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !1922, ptr %45, !DIExpression(), !1878)
    #dbg_assign(i32 0, !1875, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !1926, ptr %46, !DIExpression(), !1878)
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1927
  %48 = load i16, ptr %47, align 4, !dbg !1927
  %49 = sext i16 %48 to i32, !dbg !1929
  %50 = tail call i32 @BtlObj_GetNodeSide(i32 noundef %49) #15, !dbg !1930
  %51 = icmp ne i32 %50, 0, !dbg !1931
  %52 = zext i1 %51 to i32
  store i32 %52, ptr %46, align 4, !dbg !1932, !DIAssignID !1933
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 27, !dbg !1934
  %54 = load i8, ptr %53, align 1, !dbg !1935
  %55 = icmp ult i8 %54, 7, !dbg !1936
  %56 = zext i8 %54 to i56, !dbg !1936
  %57 = shl nuw nsw i56 %56, 3, !dbg !1936
  %58 = lshr i56 844433520132096, %57, !dbg !1936
  %59 = trunc i56 %58 to i8, !dbg !1936
  %60 = select i1 %55, i8 %59, i8 0, !dbg !1936
  store i8 %60, ptr %42, align 1, !dbg !1937, !DIAssignID !1939
  %61 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1940
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !1941
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1360, !dbg !1942
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !1942
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !1940
  %66 = call ptr @BtlTaskList_AddTail(ptr noundef %65, ptr noundef nonnull @D_002C3B38, ptr noundef nonnull %2) #15, !dbg !1943
  %67 = addrspacecast ptr %66 to ptr addrspace(271), !dbg !1944
    #dbg_value(ptr addrspace(271) %67, !1876, !DIExpression(), !1878)
  %68 = icmp eq ptr addrspace(271) %67, null, !dbg !1945
  br i1 %68, label %94, label %69, !dbg !1947

69:                                               ; preds = %14
    #dbg_value(ptr %66, !1266, !DIExpression(), !1948)
    #dbg_value(ptr %0, !1267, !DIExpression(), !1948)
  %70 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1950
  %71 = icmp eq ptr addrspace(271) %70, null, !dbg !1951
  br i1 %71, label %94, label %72, !dbg !1952

72:                                               ; preds = %69
  %73 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !1953
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 1364, !dbg !1954
  %75 = load i16, ptr %27, align 2, !dbg !1955
  %76 = sext i16 %75 to i32, !dbg !1956
  %77 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %74, i32 %76, !dbg !1956
  %78 = load ptr addrspace(271), ptr addrspace(271) %77, align 4, !dbg !1957
    #dbg_value(ptr addrspace(271) %78, !1268, !DIExpression(), !1948)
  %79 = icmp eq ptr addrspace(271) %78, null, !dbg !1958
  br i1 %79, label %94, label %80, !dbg !1959

80:                                               ; preds = %72
  %81 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !1960
    #dbg_value(ptr addrspace(271) %81, !1269, !DIExpression(), !1948)
  %82 = icmp eq ptr addrspace(271) %81, null, !dbg !1961
  br i1 %82, label %94, label %83, !dbg !1962

83:                                               ; preds = %80
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 56, !dbg !1963
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !1964
    #dbg_value(ptr addrspace(271) %85, !1270, !DIExpression(), !1948)
  %86 = icmp eq ptr addrspace(271) %85, null, !dbg !1965
  br i1 %86, label %94, label %87, !dbg !1966

87:                                               ; preds = %83
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 1212, !dbg !1967
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !1967
  %90 = and i32 %89, 1, !dbg !1968
  %91 = icmp eq i32 %90, 0, !dbg !1969
  br i1 %91, label %94, label %92, !dbg !1970

92:                                               ; preds = %87
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 144, !dbg !1971
  %p32fix.2 = addrspacecast ptr addrspace(271) %93 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %p32fix.2, ptr noundef nonnull readonly align 16 dereferenceable(80) %0, i64 80, i1 false), !dbg !1972
  br label %94, !dbg !1973

94:                                               ; preds = %92, %87, %83, %80, %72, %69, %14, %10, %7, %1
  %95 = phi i32 [ 0, %14 ], [ 0, %1 ], [ 0, %7 ], [ 0, %10 ], [ 1, %69 ], [ 1, %72 ], [ 1, %80 ], [ 1, %83 ], [ 1, %87 ], [ 1, %92 ], !dbg !1878
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !1974
  ret i32 %95, !dbg !1975
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftDisc_DropHeld(i32 noundef %0) local_unnamed_addr #7 !dbg !1976 {
    #dbg_value(i32 %0, !1978, !DIExpression(), !1983)
  %2 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1984
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1986
  br i1 %3, label %27, label %4, !dbg !1987

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1988
    #dbg_value(ptr addrspace(271) %5, !1979, !DIExpression(), !1983)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1364, !dbg !1989
  %7 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %6, i32 %0, !dbg !1990
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1991
    #dbg_value(ptr addrspace(271) %8, !1980, !DIExpression(), !1983)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1992
  br i1 %9, label %27, label %10, !dbg !1994

10:                                               ; preds = %4
  %11 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1995
    #dbg_value(ptr addrspace(271) %11, !1981, !DIExpression(), !1983)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !1996
  br i1 %12, label %27, label %13, !dbg !1998

13:                                               ; preds = %10
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 56, !dbg !1999
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2000
    #dbg_value(ptr addrspace(271) %15, !1982, !DIExpression(), !1983)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !2001
  br i1 %16, label %27, label %17, !dbg !2003

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 1212, !dbg !2004
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2004
  %20 = and i32 %19, 1, !dbg !2006
  %21 = icmp eq i32 %20, 0, !dbg !2007
  br i1 %21, label %27, label %22, !dbg !2008

22:                                               ; preds = %17
  %23 = or i32 %19, 4, !dbg !2009
  store i32 %23, ptr addrspace(271) %18, align 4, !dbg !2011
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !2012
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !2013
  store ptr addrspace(271) %25, ptr addrspace(271) %7, align 4, !dbg !2014
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !2015
  store i32 0, ptr addrspace(271) %26, align 4, !dbg !2016
  store ptr addrspace(271) null, ptr addrspace(271) %24, align 4, !dbg !2017
  store ptr addrspace(271) null, ptr addrspace(271) %8, align 4, !dbg !2018
  br label %27, !dbg !2019

27:                                               ; preds = %17, %13, %10, %4, %1, %22
  %28 = phi i32 [ 0, %13 ], [ 0, %1 ], [ 0, %4 ], [ 0, %10 ], [ 1, %22 ], [ 0, %17 ], !dbg !1983
  ret i32 %28, !dbg !2020
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftDisc_SpawnFromNode(ptr noundef %0) local_unnamed_addr #4 !dbg !2021 {
  %2 = alloca %struct.EftDiscArg, align 16, !DIAssignID !2026
    #dbg_assign(i1 poison, !2024, !DIExpression(), !2026, ptr %2, !DIExpression(), !2027)
    #dbg_value(ptr %0, !2023, !DIExpression(), !2027)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !2028
  %3 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2029
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2031
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !2032
  br i1 %6, label %63, label %7, !dbg !2032

7:                                                ; preds = %1
  %8 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2033
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !2035
  br i1 %9, label %63, label %10, !dbg !2036

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1360, !dbg !2037
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2037
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !2039
  br i1 %13, label %63, label %14, !dbg !2040

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !2041
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !2041
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2042
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %15, i8 0, i64 32, i1 false), !dbg !2043
  %18 = load float, ptr %17, align 8, !dbg !2044
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2045
  %20 = load float, ptr %19, align 16, !dbg !2046
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !2047
  %22 = load i16, ptr %21, align 4, !dbg !2048
  %23 = sitofp i16 %22 to float, !dbg !2049
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !2050
  %25 = load float, ptr %24, align 4, !dbg !2051
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !2052
  %27 = load i16, ptr %26, align 2, !dbg !2053
  %28 = trunc i16 %27 to i8, !dbg !2054
  store ptr addrspace(271) null, ptr %2, align 16, !dbg !2041, !DIAssignID !2055
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2041
  store ptr addrspace(271) null, ptr %29, align 4, !dbg !2041, !DIAssignID !2056
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2041
  store i64 0, ptr %30, align 8, !dbg !2041, !DIAssignID !2057
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !2041
  store float %18, ptr %31, align 16, !dbg !2041, !DIAssignID !2058
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !2041
  store float %20, ptr %32, align 4, !dbg !2041, !DIAssignID !2059
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !2041
  store float %23, ptr %33, align 8, !dbg !2041, !DIAssignID !2060
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !2041
  store float 0x3FA9999980000000, ptr %34, align 4, !dbg !2041, !DIAssignID !2061
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !2041
  store float 0x3FE6666660000000, ptr %35, align 16, !dbg !2041, !DIAssignID !2062
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 68, !dbg !2041
  store float %25, ptr %36, align 4, !dbg !2041, !DIAssignID !2063
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !2041
  store float 0.000000e+00, ptr %37, align 8, !dbg !2041, !DIAssignID !2064
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 76, !dbg !2041
  store float 0xBFDAE147A0000000, ptr %38, align 4, !dbg !2041, !DIAssignID !2065
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !2041
  store float 0.000000e+00, ptr %39, align 16, !dbg !2041, !DIAssignID !2066
  %40 = getelementptr inbounds nuw i8, ptr %2, i64 84, !dbg !2041
  store i8 0, ptr %40, align 4, !dbg !2041, !DIAssignID !2067
  %41 = getelementptr inbounds nuw i8, ptr %2, i64 85, !dbg !2041
  store i8 0, ptr %41, align 1, !dbg !2041, !DIAssignID !2068
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 86, !dbg !2041
  store i8 %28, ptr %42, align 2, !dbg !2041, !DIAssignID !2069
  %43 = getelementptr inbounds nuw i8, ptr %2, i64 87, !dbg !2041
  store i8 3, ptr %43, align 1, !dbg !2041, !DIAssignID !2070
  %44 = getelementptr inbounds nuw i8, ptr %2, i64 88, !dbg !2041
  store i32 0, ptr %44, align 8, !dbg !2041, !DIAssignID !2071
  %45 = getelementptr inbounds nuw i8, ptr %2, i64 92, !dbg !2041
  store i32 0, ptr %45, align 4, !dbg !2041, !DIAssignID !2072
    #dbg_assign(ptr addrspace(271) null, !2024, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2055, ptr %2, !DIExpression(), !2027)
    #dbg_assign(ptr addrspace(271) null, !2024, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2056, ptr %29, !DIExpression(), !2027)
    #dbg_assign(i64 0, !2024, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !2057, ptr %30, !DIExpression(), !2027)
    #dbg_assign(i1 poison, !2024, !DIExpression(DW_OP_LLVM_fragment, 128, 128), !2073, ptr %15, !DIExpression(), !2027)
    #dbg_assign(i1 poison, !2024, !DIExpression(DW_OP_LLVM_fragment, 256, 128), !2074, ptr %16, !DIExpression(), !2027)
    #dbg_assign(float %18, !2024, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2058, ptr %31, !DIExpression(), !2027)
    #dbg_assign(float %20, !2024, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2059, ptr %32, !DIExpression(), !2027)
    #dbg_assign(float %23, !2024, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2060, ptr %33, !DIExpression(), !2027)
    #dbg_assign(float 0x3FA9999980000000, !2024, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2061, ptr %34, !DIExpression(), !2027)
    #dbg_assign(float 0x3FE6666660000000, !2024, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2062, ptr %35, !DIExpression(), !2027)
    #dbg_assign(float %25, !2024, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2063, ptr %36, !DIExpression(), !2027)
    #dbg_assign(float 0.000000e+00, !2024, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2064, ptr %37, !DIExpression(), !2027)
    #dbg_assign(float 0xBFDAE147A0000000, !2024, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2065, ptr %38, !DIExpression(), !2027)
    #dbg_assign(float 0.000000e+00, !2024, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !2066, ptr %39, !DIExpression(), !2027)
    #dbg_assign(i8 0, !2024, !DIExpression(DW_OP_LLVM_fragment, 672, 8), !2067, ptr %40, !DIExpression(), !2027)
    #dbg_assign(i8 0, !2024, !DIExpression(DW_OP_LLVM_fragment, 680, 8), !2068, ptr %41, !DIExpression(), !2027)
    #dbg_assign(i8 %28, !2024, !DIExpression(DW_OP_LLVM_fragment, 688, 8), !2069, ptr %42, !DIExpression(), !2027)
    #dbg_assign(i8 3, !2024, !DIExpression(DW_OP_LLVM_fragment, 696, 8), !2070, ptr %43, !DIExpression(), !2027)
    #dbg_assign(i32 0, !2024, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !2071, ptr %44, !DIExpression(), !2027)
    #dbg_assign(i32 0, !2024, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !2072, ptr %45, !DIExpression(), !2027)
  call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef nonnull %0) #15, !dbg !2075
  %46 = load i16, ptr %26, align 2, !dbg !2076
  %47 = sext i16 %46 to i32, !dbg !2077
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2078
  %49 = load i16, ptr %48, align 4, !dbg !2078
  %50 = sext i16 %49 to i32, !dbg !2079
  call void @BtlCharApi_GetNodePos(i32 noundef %47, i32 noundef %50, ptr noundef nonnull %16) #15, !dbg !2080
  %51 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2081
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !2082
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 1360, !dbg !2083
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !2083
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !2081
  %56 = call ptr @BtlTaskList_AddTail(ptr noundef %55, ptr noundef nonnull @D_002C3B38, ptr noundef nonnull %2) #15, !dbg !2084
  %57 = addrspacecast ptr %56 to ptr addrspace(271), !dbg !2085
    #dbg_value(ptr addrspace(271) %57, !2025, !DIExpression(), !2027)
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !2086
  br i1 %58, label %63, label %59, !dbg !2088

59:                                               ; preds = %14
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 56, !dbg !2089
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !2089
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 144, !dbg !2090
  %p32fix.3 = addrspacecast ptr addrspace(271) %62 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %p32fix.3, ptr noundef nonnull align 16 dereferenceable(80) %0, i64 80, i1 false), !dbg !2091
  br label %63, !dbg !2092

63:                                               ; preds = %14, %10, %7, %1, %59
  %64 = phi i32 [ 1, %59 ], [ 0, %1 ], [ 0, %7 ], [ 0, %10 ], [ 0, %14 ], !dbg !2027
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !2093
  ret i32 %64, !dbg !2094
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftDisc_Create(ptr noundef %0) local_unnamed_addr #4 !dbg !2095 {
    #dbg_value(ptr %0, !2100, !DIExpression(), !2101)
  %2 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2102
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2104
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !2105
  br i1 %5, label %16, label %6, !dbg !2105

6:                                                ; preds = %1
  %7 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2106
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !2108
  br i1 %8, label %16, label %9, !dbg !2109

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1360, !dbg !2110
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2110
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !2112
  br i1 %12, label %16, label %13, !dbg !2113

13:                                               ; preds = %9
  %14 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2114
  %15 = tail call ptr @BtlTaskList_AddTail(ptr noundef %14, ptr noundef nonnull @D_002C3B38, ptr noundef nonnull %0) #15, !dbg !2115
  br label %16, !dbg !2116

16:                                               ; preds = %9, %6, %1, %13
  %17 = phi ptr [ %15, %13 ], [ null, %1 ], [ null, %6 ], [ null, %9 ], !dbg !2101
  ret ptr %17, !dbg !2117
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDisc_Release(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #4 !dbg !2118 {
    #dbg_value(ptr %0, !2122, !DIExpression(), !2125)
    #dbg_value(ptr %1, !2123, !DIExpression(DW_OP_deref), !2125)
  %3 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2126
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2128
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !2129
  br i1 %6, label %54, label %7, !dbg !2129

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2130
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2130
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2132
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftDisc_Update to ptr addrspace(271)), !dbg !2133
  br i1 %11, label %12, label %54, !dbg !2134

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2135
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2136
    #dbg_value(ptr addrspace(271) %14, !2124, !DIExpression(), !2125)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2137
  br i1 %15, label %54, label %16, !dbg !2139

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1212, !dbg !2140
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2140
  %19 = and i32 %18, 1, !dbg !2142
  %20 = icmp eq i32 %19, 0, !dbg !2143
  br i1 %20, label %54, label %21, !dbg !2144

21:                                               ; preds = %16
  %22 = and i32 %18, 128, !dbg !2145
  %23 = icmp eq i32 %22, 0, !dbg !2147
  br i1 %23, label %24, label %27, !dbg !2148

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !2149
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !2151
  tail call void @Vec4_Copy(ptr noundef %26, ptr noundef %1) #15, !dbg !2152
  br label %50, !dbg !2153

27:                                               ; preds = %21
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1180, !dbg !2154
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !2154
  %30 = fcmp ugt float %29, 0.000000e+00, !dbg !2157
  br i1 %30, label %31, label %35, !dbg !2158

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1100, !dbg !2159
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !2159
  %34 = fcmp ugt float %33, 0.000000e+00, !dbg !2160
  br i1 %34, label %38, label %35, !dbg !2161

35:                                               ; preds = %31, %27
  store float 1.000000e+00, ptr addrspace(271) %28, align 4, !dbg !2162
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1100, !dbg !2164
  store float 1.270000e+02, ptr addrspace(271) %36, align 4, !dbg !2165
  %37 = or i32 %18, 64, !dbg !2166
  store i32 %37, ptr addrspace(271) %17, align 4, !dbg !2167
  br label %38, !dbg !2168

38:                                               ; preds = %35, %31
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48, !dbg !2169
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 16, !dbg !2170
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !2171
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !2172
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !2173
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 80, !dbg !2174
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !2175
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 134, !dbg !2176
  %47 = load i8, ptr addrspace(271) %46, align 2, !dbg !2176
  %48 = zext i8 %47 to i32, !dbg !2177
  %49 = tail call i32 @EftAim_GetDirKeep(ptr noundef %41, ptr noundef %43, ptr noundef %45, i32 noundef %48) #15, !dbg !2178
  br label %50

50:                                               ; preds = %38, %24
  %51 = load i32, ptr addrspace(271) %17, align 4, !dbg !2179
  %52 = and i32 %51, -41, !dbg !2180
  %53 = or disjoint i32 %52, 32, !dbg !2180
  store i32 %53, ptr addrspace(271) %17, align 4, !dbg !2181
  br label %54, !dbg !2182

54:                                               ; preds = %16, %12, %7, %2, %50
  ret void, !dbg !2183
}

; Function Attrs: noimplicitfloat
declare !dbg !2184 dso_local i32 @EftAim_GetDirKeep(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftDisc_RequestEnd(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !2187 {
    #dbg_value(ptr %0, !2189, !DIExpression(), !2191)
  %2 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2192
  %3 = icmp ne ptr addrspace(271) %2, null, !dbg !2194
  %4 = icmp ne ptr %0, null
  %5 = and i1 %4, %3, !dbg !2195
  br i1 %5, label %6, label %22, !dbg !2195

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2196
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2196
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2199
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftDisc_Update to ptr addrspace(271)), !dbg !2200
  br i1 %10, label %11, label %22, !dbg !2201

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2202
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !2204
    #dbg_value(ptr addrspace(271) %13, !2190, !DIExpression(), !2191)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !2205
  br i1 %14, label %22, label %15, !dbg !2207

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1212, !dbg !2208
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !2208
  %18 = and i32 %17, 1, !dbg !2211
  %19 = icmp eq i32 %18, 0, !dbg !2212
  br i1 %19, label %22, label %20, !dbg !2213

20:                                               ; preds = %15
  %21 = or i32 %17, 2, !dbg !2214
  store i32 %21, ptr addrspace(271) %16, align 4, !dbg !2216
  br label %22, !dbg !2217

22:                                               ; preds = %6, %15, %20, %11, %1
  ret void, !dbg !2218
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftDisc_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !2219 {
    #dbg_value(ptr %0, !2221, !DIExpression(), !2223)
  %2 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2224
  %3 = icmp ne ptr addrspace(271) %2, null, !dbg !2226
  %4 = icmp ne ptr %0, null
  %5 = and i1 %4, %3, !dbg !2227
  br i1 %5, label %6, label %22, !dbg !2227

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2228
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2228
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2231
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftDisc_Update to ptr addrspace(271)), !dbg !2232
  br i1 %10, label %11, label %22, !dbg !2233

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2234
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !2236
    #dbg_value(ptr addrspace(271) %13, !2222, !DIExpression(), !2223)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !2237
  br i1 %14, label %22, label %15, !dbg !2239

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1212, !dbg !2240
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !2240
  %18 = and i32 %17, 1, !dbg !2243
  %19 = icmp eq i32 %18, 0, !dbg !2244
  br i1 %19, label %22, label %20, !dbg !2245

20:                                               ; preds = %15
  %21 = or i32 %17, 4, !dbg !2246
  store i32 %21, ptr addrspace(271) %16, align 4, !dbg !2248
  br label %22, !dbg !2249

22:                                               ; preds = %6, %15, %20, %11, %1
  ret void, !dbg !2250
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftDisc_SetSpin(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #7 !dbg !2251 {
    #dbg_value(ptr %0, !2255, !DIExpression(), !2258)
    #dbg_value(float %1, !2256, !DIExpression(), !2258)
  %3 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2259
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !2261
  %5 = icmp ne ptr %0, null
  %6 = and i1 %5, %4, !dbg !2262
  br i1 %6, label %7, label %23, !dbg !2262

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2263
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2263
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2266
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftDisc_Update to ptr addrspace(271)), !dbg !2267
  br i1 %11, label %12, label %23, !dbg !2268

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2269
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2271
    #dbg_value(ptr addrspace(271) %14, !2257, !DIExpression(), !2258)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2272
  br i1 %15, label %23, label %16, !dbg !2274

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1212, !dbg !2275
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2275
  %19 = and i32 %18, 1, !dbg !2278
  %20 = icmp eq i32 %19, 0, !dbg !2279
  br i1 %20, label %23, label %21, !dbg !2280

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1152, !dbg !2281
  store float %1, ptr addrspace(271) %22, align 16, !dbg !2283
  br label %23, !dbg !2284

23:                                               ; preds = %7, %16, %21, %12, %2
  ret void, !dbg !2285
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftDisc_SetScale(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #7 !dbg !2286 {
    #dbg_value(ptr %0, !2288, !DIExpression(), !2291)
    #dbg_value(float %1, !2289, !DIExpression(), !2291)
  %3 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2292
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !2294
  %5 = icmp ne ptr %0, null
  %6 = and i1 %5, %4, !dbg !2295
  br i1 %6, label %7, label %23, !dbg !2295

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2296
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2296
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2299
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftDisc_Update to ptr addrspace(271)), !dbg !2300
  br i1 %11, label %12, label %23, !dbg !2301

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2302
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2304
    #dbg_value(ptr addrspace(271) %14, !2290, !DIExpression(), !2291)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2305
  br i1 %15, label %23, label %16, !dbg !2307

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1212, !dbg !2308
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2308
  %19 = and i32 %18, 1, !dbg !2311
  %20 = icmp eq i32 %19, 0, !dbg !2312
  br i1 %20, label %23, label %21, !dbg !2313

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 96, !dbg !2314
  store float %1, ptr addrspace(271) %22, align 16, !dbg !2316
  br label %23, !dbg !2317

23:                                               ; preds = %7, %16, %21, %12, %2
  ret void, !dbg !2318
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @EftDisc_SetModelTex(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #4 !dbg !2319 {
    #dbg_value(ptr %0, !2323, !DIExpression(), !2328)
    #dbg_value(ptr %1, !2324, !DIExpression(), !2328)
    #dbg_value(i32 %2, !2325, !DIExpression(), !2328)
    #dbg_value(i32 %3, !2326, !DIExpression(), !2328)
  %5 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2329
  %6 = icmp ne ptr addrspace(271) %5, null, !dbg !2331
  %7 = icmp ne ptr %0, null
  %8 = and i1 %7, %6, !dbg !2332
  br i1 %8, label %9, label %38, !dbg !2332

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2333
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2333
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2336
  %13 = icmp eq ptr addrspace(271) %12, addrspacecast (ptr @EftDisc_Update to ptr addrspace(271)), !dbg !2337
  br i1 %13, label %14, label %38, !dbg !2338

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2339
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !2341
    #dbg_value(ptr addrspace(271) %16, !2327, !DIExpression(), !2328)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2342
  br i1 %17, label %38, label %18, !dbg !2344

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 1212, !dbg !2345
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2345
  %21 = and i32 %20, 1, !dbg !2348
  %22 = icmp eq i32 %21, 0, !dbg !2349
  br i1 %22, label %38, label %23, !dbg !2350

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 944, !dbg !2351
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !2353
  tail call void @EftMesh_SetTex(ptr noundef %25, ptr noundef %1) #15, !dbg !2354
  tail call void @EftMesh_SetTexBase(ptr noundef %25, i32 noundef 0) #15, !dbg !2355
  %26 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2356
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 1016, !dbg !2357
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 8, !dbg !2357
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !2357
    #dbg_value(ptr %26, !1308, !DIExpression(), !2358)
    #dbg_value(ptr %29, !1309, !DIExpression(), !2358)
    #dbg_value(i32 %2, !1310, !DIExpression(), !2358)
    #dbg_value(i32 %3, !1311, !DIExpression(), !2358)
  %30 = trunc i32 %2 to i8, !dbg !2360
  %31 = getelementptr inbounds nuw i8, ptr %26, i64 132, !dbg !2361
  store i8 %30, ptr %31, align 4, !dbg !2362
  store ptr addrspace(271) %28, ptr %26, align 16, !dbg !2363
  %32 = getelementptr inbounds nuw i8, ptr %26, i64 8, !dbg !2364
  %33 = sext i32 %2 to i64, !dbg !2365
  %34 = getelementptr inbounds %struct.EftPTexEntry, ptr %29, i64 %33, !dbg !2365
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %32, ptr noundef nonnull align 8 dereferenceable(16) %34, i64 16, i1 false), !dbg !2366
  %35 = getelementptr inbounds nuw i8, ptr %26, i64 24, !dbg !2367
  %36 = sext i32 %3 to i64, !dbg !2368
  %37 = getelementptr inbounds %struct.EftPTexEntry, ptr %29, i64 %36, !dbg !2368
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %35, ptr noundef nonnull align 8 dereferenceable(16) %37, i64 16, i1 false), !dbg !2369
  br label %38, !dbg !2370

38:                                               ; preds = %9, %18, %23, %14, %4
  ret i32 undef, !dbg !2371
}

; Function Attrs: noimplicitfloat
declare !dbg !2372 dso_local void @EftMesh_SetTex(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2373 dso_local void @EftMesh_SetTexBase(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftDisc_SetLastHit(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !2374 {
    #dbg_value(ptr %0, !2376, !DIExpression(), !2379)
    #dbg_value(i32 %1, !2377, !DIExpression(), !2379)
  %3 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2380
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !2382
  %5 = icmp ne ptr %0, null
  %6 = and i1 %5, %4, !dbg !2383
  br i1 %6, label %7, label %23, !dbg !2383

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2384
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2384
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2387
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftDisc_Update to ptr addrspace(271)), !dbg !2388
  br i1 %11, label %12, label %23, !dbg !2389

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2390
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2392
    #dbg_value(ptr addrspace(271) %14, !2378, !DIExpression(), !2379)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2393
  br i1 %15, label %23, label %16, !dbg !2395

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1212, !dbg !2396
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2396
  %19 = and i32 %18, 1, !dbg !2399
  %20 = icmp eq i32 %19, 0, !dbg !2400
  br i1 %20, label %23, label %21, !dbg !2401

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 136, !dbg !2402
  store i32 %1, ptr addrspace(271) %22, align 8, !dbg !2404
  br label %23, !dbg !2405

23:                                               ; preds = %7, %16, %21, %12, %2
  ret void, !dbg !2406
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftDisc_SetFlag200(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !2407 {
    #dbg_value(ptr %0, !2409, !DIExpression(), !2411)
  %2 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2412
  %3 = icmp ne ptr addrspace(271) %2, null, !dbg !2414
  %4 = icmp ne ptr %0, null
  %5 = and i1 %4, %3, !dbg !2415
  br i1 %5, label %6, label %22, !dbg !2415

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2416
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2416
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2419
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftDisc_Update to ptr addrspace(271)), !dbg !2420
  br i1 %10, label %11, label %22, !dbg !2421

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2422
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !2424
    #dbg_value(ptr addrspace(271) %13, !2410, !DIExpression(), !2411)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !2425
  br i1 %14, label %22, label %15, !dbg !2427

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1212, !dbg !2428
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !2428
  %18 = and i32 %17, 1, !dbg !2431
  %19 = icmp eq i32 %18, 0, !dbg !2432
  br i1 %19, label %22, label %20, !dbg !2433

20:                                               ; preds = %15
  %21 = or i32 %17, 512, !dbg !2434
  store i32 %21, ptr addrspace(271) %16, align 4, !dbg !2436
  br label %22, !dbg !2437

22:                                               ; preds = %6, %15, %20, %11, %1
  ret void, !dbg !2438
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftDisc_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #12 !dbg !2439 {
    #dbg_value(ptr %0, !2443, !DIExpression(), !2445)
  %2 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2446
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2448
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !2449
  br i1 %5, label %19, label %6, !dbg !2449

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2450
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2450
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2452
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftDisc_Update to ptr addrspace(271)), !dbg !2453
  br i1 %10, label %11, label %19, !dbg !2454

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2455
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !2456
    #dbg_value(ptr addrspace(271) %13, !2444, !DIExpression(), !2445)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !2457
  br i1 %14, label %19, label %15, !dbg !2459

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1212, !dbg !2460
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !2460
  %18 = and i32 %17, 1, !dbg !2462
  br label %19, !dbg !2445

19:                                               ; preds = %15, %11, %6, %1
  %20 = phi i32 [ 0, %11 ], [ 0, %1 ], [ %18, %15 ], [ 0, %6 ], !dbg !2445
  ret i32 %20, !dbg !2463
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_StoryNativeDiscEnd() local_unnamed_addr #7 !dbg !2464 {
  %1 = load ptr addrspace(271), ptr @sStoryDisc, align 4, !dbg !2465
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2467
  br i1 %2, label %26, label %3, !dbg !2468

3:                                                ; preds = %0
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2469
    #dbg_value(ptr %4, !2221, !DIExpression(), !2471)
  %5 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2473
  %6 = icmp ne ptr addrspace(271) %5, null, !dbg !2474
  %7 = icmp ne ptr %4, null
  %8 = and i1 %7, %6, !dbg !2475
  br i1 %8, label %9, label %25, !dbg !2475

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !2476
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2476
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2477
  %13 = icmp eq ptr addrspace(271) %12, addrspacecast (ptr @EftDisc_Update to ptr addrspace(271)), !dbg !2478
  br i1 %13, label %14, label %25, !dbg !2479

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !2480
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !2481
    #dbg_value(ptr addrspace(271) %16, !2222, !DIExpression(), !2471)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2482
  br i1 %17, label %25, label %18, !dbg !2483

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 1212, !dbg !2484
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2484
  %21 = and i32 %20, 1, !dbg !2485
  %22 = icmp eq i32 %21, 0, !dbg !2486
  br i1 %22, label %25, label %23, !dbg !2487

23:                                               ; preds = %18
  %24 = or i32 %20, 4, !dbg !2488
  store i32 %24, ptr addrspace(271) %19, align 4, !dbg !2489
  br label %25, !dbg !2490

25:                                               ; preds = %3, %9, %14, %18, %23
  store ptr addrspace(271) null, ptr @sStoryDisc, align 4, !dbg !2491
  br label %26, !dbg !2492

26:                                               ; preds = %25, %0
  ret void, !dbg !2493
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryNativeDiscUpdate(ptr noundef readnone captures(address) %0) local_unnamed_addr #4 !dbg !2494 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !2508
    #dbg_assign(i1 poison, !2500, !DIExpression(), !2508, ptr %2, !DIExpression(), !2509)
    #dbg_value(ptr %0, !2496, !DIExpression(), !2509)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !2510
  %3 = load ptr addrspace(271), ptr @sStoryDisc, align 4, !dbg !2511
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !2513
  %5 = addrspacecast ptr addrspace(271) %3 to ptr
  %6 = icmp eq ptr %0, %5
  %7 = select i1 %4, i1 %6, i1 false, !dbg !2514
  br i1 %7, label %8, label %57, !dbg !2514

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !2515
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2516
    #dbg_value(ptr addrspace(271) %10, !2497, !DIExpression(), !2509)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !2517
  br i1 %11, label %57, label %12, !dbg !2519

12:                                               ; preds = %8
  %13 = load float, ptr @sStoryDiscScale, align 4, !dbg !2520
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1204, !dbg !2521
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !2521
  %16 = fmul float %13, %15, !dbg !2522
    #dbg_value(float %16, !2498, !DIExpression(), !2509)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1208, !dbg !2523
  %18 = load float, ptr addrspace(271) %17, align 8, !dbg !2523
  %19 = fmul float %18, 0x3FCAE147A0000000, !dbg !2524
    #dbg_value(float %19, !2499, !DIExpression(), !2509)
  %20 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 64) #15, !dbg !2525
  %21 = call float @Port_cosf(float noundef %19) #15, !dbg !2526
  %22 = fmul float %16, %21, !dbg !2527
  store float %22, ptr %2, align 4, !dbg !2528, !DIAssignID !2529
    #dbg_assign(float %22, !2500, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2529, ptr %2, !DIExpression(), !2509)
  %23 = call float @Port_sinf(float noundef %19) #15, !dbg !2530
  %24 = fneg float %23, !dbg !2531
  %25 = fmul float %16, %24, !dbg !2532
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2533
  store float %25, ptr %26, align 4, !dbg !2534, !DIAssignID !2535
    #dbg_assign(float %25, !2500, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2535, ptr %26, !DIExpression(), !2509)
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !2536
  store float %16, ptr %27, align 4, !dbg !2537, !DIAssignID !2538
    #dbg_assign(float %16, !2500, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2538, ptr %27, !DIExpression(), !2509)
  %28 = call float @Port_sinf(float noundef %19) #15, !dbg !2539
  %29 = fmul float %16, %28, !dbg !2540
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !2541
  store float %29, ptr %30, align 4, !dbg !2542, !DIAssignID !2543
    #dbg_assign(float %29, !2500, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2543, ptr %30, !DIExpression(), !2509)
  %31 = call float @Port_cosf(float noundef %19) #15, !dbg !2544
  %32 = fmul float %16, %31, !dbg !2545
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !2546
  store float %32, ptr %33, align 4, !dbg !2547, !DIAssignID !2548
    #dbg_assign(float %32, !2500, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2548, ptr %33, !DIExpression(), !2509)
  %34 = load float, ptr @sStoryDiscPos, align 16, !dbg !2549
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !2550
  store float %34, ptr %35, align 4, !dbg !2551, !DIAssignID !2552
    #dbg_assign(float %34, !2500, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2552, ptr %35, !DIExpression(), !2509)
  %36 = load float, ptr getelementptr inbounds nuw (i8, ptr @sStoryDiscPos, i64 4), align 4, !dbg !2553
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !2554
  store float %36, ptr %37, align 4, !dbg !2555, !DIAssignID !2556
    #dbg_assign(float %36, !2500, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2556, ptr %37, !DIExpression(), !2509)
  %38 = load float, ptr getelementptr inbounds nuw (i8, ptr @sStoryDiscPos, i64 8), align 8, !dbg !2557
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !2558
  store float %38, ptr %39, align 4, !dbg !2559, !DIAssignID !2560
    #dbg_assign(float %38, !2500, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2560, ptr %39, !DIExpression(), !2509)
  %40 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !2561
  store float 1.000000e+00, ptr %40, align 4, !dbg !2562, !DIAssignID !2563
    #dbg_assign(float 1.000000e+00, !2500, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2563, ptr %40, !DIExpression(), !2509)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 80, !dbg !2564
  %p32fix.4 = addrspacecast ptr addrspace(271) %41 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.4, ptr noundef nonnull align 16 dereferenceable(16) @sStoryDiscPos, i64 16, i1 false), !dbg !2565
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1212, !dbg !2566
  store i32 2121, ptr addrspace(271) %42, align 4, !dbg !2567
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1088, !dbg !2568
  store float 1.270000e+02, ptr addrspace(271) %43, align 16, !dbg !2569
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1092, !dbg !2569
  store float 1.180000e+02, ptr addrspace(271) %44, align 4, !dbg !2569
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1096, !dbg !2569
  store float 2.800000e+01, ptr addrspace(271) %45, align 8, !dbg !2569
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1100, !dbg !2569
  store float 1.270000e+02, ptr addrspace(271) %46, align 4, !dbg !2569
  %47 = load float, ptr addrspace(271) %17, align 8, !dbg !2570
  %48 = fadd float %47, 1.000000e+00, !dbg !2571
  store float %48, ptr addrspace(271) %17, align 8, !dbg !2572
  %49 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !2573
  call void @EftDisc_StepTex(ptr noundef %49) #17, !dbg !2574
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 944, !dbg !2575
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !2577
  %52 = load float, ptr @sStoryDiscScale, align 4, !dbg !2578
  %53 = fmul float %52, 2.000000e+00, !dbg !2579
  %54 = load float, ptr addrspace(271) %14, align 4, !dbg !2580
  %55 = fmul float %53, %54, !dbg !2581
  %56 = fmul float %55, 5.000000e+00, !dbg !2582
  call void @Port_StoryFitDiscMesh(ptr noundef %51, ptr noundef nonnull @sStoryDiscPos, float noundef %56, float noundef %19) #15, !dbg !2583
  br label %57, !dbg !2584

57:                                               ; preds = %8, %1, %12
  %58 = phi i32 [ 0, %1 ], [ 1, %12 ], [ 1, %8 ], !dbg !2509
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !2585
  ret i32 %58, !dbg !2586
}

; Function Attrs: noimplicitfloat
declare !dbg !2587 dso_local void @Port_StoryFitDiscMesh(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryNativeDiscPlace(i32 noundef %0, ptr noundef readonly captures(address_is_null) %1, float noundef %2, i32 noundef %3) local_unnamed_addr #4 !dbg !2590 {
  %5 = alloca %struct.EftDiscArg, align 16, !DIAssignID !2599
    #dbg_assign(i1 poison, !2598, !DIExpression(), !2599, ptr %5, !DIExpression(), !2600)
    #dbg_value(i32 %0, !2594, !DIExpression(), !2600)
    #dbg_value(ptr %1, !2595, !DIExpression(), !2600)
    #dbg_value(float %2, !2596, !DIExpression(), !2600)
    #dbg_value(i32 %3, !2597, !DIExpression(), !2600)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #16, !dbg !2601
  %6 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2602
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2604
  br i1 %7, label %41, label %8, !dbg !2605

8:                                                ; preds = %4
  %9 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2606
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2607
  br i1 %10, label %41, label %11, !dbg !2608

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1360, !dbg !2609
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2609
  %14 = icmp ne ptr addrspace(271) %13, null, !dbg !2610
  %15 = icmp ne ptr %1, null
  %16 = and i1 %15, %14, !dbg !2611
  br i1 %16, label %17, label %41, !dbg !2611

17:                                               ; preds = %11
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) @sStoryDiscPos, ptr noundef nonnull align 16 dereferenceable(16) %1, i64 16, i1 false), !dbg !2612
  store float %2, ptr @sStoryDiscScale, align 4, !dbg !2613
  %18 = load ptr addrspace(271), ptr @sStoryDisc, align 4, !dbg !2614
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !2616
  br i1 %19, label %20, label %41, !dbg !2617

20:                                               ; preds = %17
  %21 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 96) #15, !dbg !2618
  %22 = trunc i32 %0 to i8, !dbg !2620
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 86, !dbg !2621
  store i8 %22, ptr %23, align 2, !dbg !2622, !DIAssignID !2623
    #dbg_assign(i8 %22, !2598, !DIExpression(DW_OP_LLVM_fragment, 688, 8), !2623, ptr %23, !DIExpression(), !2600)
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 87, !dbg !2624
  store i8 0, ptr %24, align 1, !dbg !2625, !DIAssignID !2626
    #dbg_assign(i8 0, !2598, !DIExpression(DW_OP_LLVM_fragment, 696, 8), !2626, ptr %24, !DIExpression(), !2600)
  %25 = getelementptr inbounds nuw i8, ptr %5, i64 92, !dbg !2627
  store i32 1, ptr %25, align 4, !dbg !2628, !DIAssignID !2629
    #dbg_assign(i32 1, !2598, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !2629, ptr %25, !DIExpression(), !2600)
  %26 = trunc i32 %3 to i8, !dbg !2630
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 85, !dbg !2631
  store i8 %26, ptr %27, align 1, !dbg !2632, !DIAssignID !2633
    #dbg_assign(i8 %26, !2598, !DIExpression(DW_OP_LLVM_fragment, 680, 8), !2633, ptr %27, !DIExpression(), !2600)
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !2634
  store float 1.000000e+00, ptr %28, align 16, !dbg !2635, !DIAssignID !2636
    #dbg_assign(float 1.000000e+00, !2598, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2636, ptr %28, !DIExpression(), !2600)
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 56, !dbg !2637
  store float 1.000000e+01, ptr %29, align 8, !dbg !2638, !DIAssignID !2639
    #dbg_assign(float 1.000000e+01, !2598, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2639, ptr %29, !DIExpression(), !2600)
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 60, !dbg !2640
  store float 0x3FD3333320000000, ptr %30, align 4, !dbg !2641, !DIAssignID !2642
    #dbg_assign(float 0x3FD3333320000000, !2598, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2642, ptr %30, !DIExpression(), !2600)
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 64, !dbg !2643
  store float 0x3FE6666660000000, ptr %31, align 16, !dbg !2644, !DIAssignID !2645
    #dbg_assign(float 0x3FE6666660000000, !2598, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2645, ptr %31, !DIExpression(), !2600)
  %32 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !2646
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !2647
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1360, !dbg !2648
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !2648
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !2646
  %37 = call ptr @BtlTaskList_AddTail(ptr noundef %36, ptr noundef nonnull @D_002C3B38, ptr noundef nonnull %5) #15, !dbg !2649
  %38 = addrspacecast ptr %37 to ptr addrspace(271), !dbg !2650
  store ptr addrspace(271) %38, ptr @sStoryDisc, align 4, !dbg !2651
  %39 = icmp ne ptr addrspace(271) %38, null, !dbg !2652
  %40 = zext i1 %39 to i32, !dbg !2653
  br label %41, !dbg !2654

41:                                               ; preds = %17, %20, %4, %8, %11
  %42 = phi i32 [ 0, %4 ], [ 0, %11 ], [ 0, %8 ], [ %40, %20 ], [ 1, %17 ], !dbg !2600
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #16, !dbg !2655
  ret i32 %42, !dbg !2656
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_StoryNativeDiscReset() local_unnamed_addr #13 !dbg !2657 {
  store ptr addrspace(271) null, ptr @sStoryDisc, align 4, !dbg !2658
  ret void, !dbg !2659
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #14

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #12 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #13 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #14 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #16 = { nounwind }
attributes #17 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!244, !245, !246, !247, !248, !249, !250}
!llvm.ident = !{!251}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sBigDisc", scope: !2, file: !195, line: 7, type: !231, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !192, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/eft_p.c", directory: "/src")
!4 = !{!5, !6, !10, !12, !13, !38, !40, !190, !191}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !8, line: 17, baseType: !9)
!8 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !8, line: 18, baseType: !11)
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPSrc", file: !15, line: 49, baseType: !16)
!15 = !DIFile(filename: "include/battle/eft_p.h", directory: "/src")
!16 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPSrc", file: !15, line: 45, size: 320, elements: !17)
!17 = !{!18, !19, !25}
!18 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !16, file: !15, line: 46, baseType: !7, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !16, file: !15, line: 47, baseType: !20, size: 256, offset: 32)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 256, elements: !23)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !8, line: 14, baseType: !22)
!22 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 32)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !16, file: !15, line: 48, baseType: !26, size: 32, offset: 288)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPDef", file: !15, line: 43, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPDef", file: !15, line: 39, size: 512, elements: !29)
!29 = !{!30, !33, !37}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !28, file: !15, line: 40, baseType: !31, size: 16)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !8, line: 15, baseType: !32)
!32 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !28, file: !15, line: 41, baseType: !34, size: 464, offset: 16)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 464, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 58)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !28, file: !15, line: 42, baseType: !7, size: 32, offset: 480)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !8, line: 21, baseType: !39)
!39 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDisc", file: !15, line: 167, baseType: !42)
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDisc", file: !15, line: 139, size: 9728, elements: !43)
!43 = !{!44, !60, !61, !62, !138, !162, !166, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188, !189}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !42, file: !15, line: 140, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPTexSet", file: !15, line: 84, baseType: !47)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPTexSet", file: !15, line: 80, size: 4160, elements: !48)
!48 = !{!49, !58, !59}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !47, file: !15, line: 81, baseType: !50, size: 4096)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 4096, elements: !23)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPTexEntry", file: !15, line: 78, baseType: !52)
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPTexEntry", file: !15, line: 75, size: 128, elements: !53)
!53 = !{!54, !57}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !52, file: !15, line: 76, baseType: !55, size: 64)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !8, line: 20, baseType: !56)
!56 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !52, file: !15, line: 77, baseType: !55, size: 64, offset: 64)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !47, file: !15, line: 82, baseType: !7, size: 32, offset: 4096)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "stepped", scope: !47, file: !15, line: 83, baseType: !7, size: 32, offset: 4128)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !42, file: !15, line: 141, baseType: !51, size: 128, offset: 64)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !42, file: !15, line: 142, baseType: !51, size: 128, offset: 192)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !42, file: !15, line: 143, baseType: !63, size: 768, offset: 384)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDiscArg", file: !15, line: 108, baseType: !64)
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDiscArg", file: !15, line: 87, size: 768, elements: !65)
!65 = !{!66, !68, !107, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !64, file: !15, line: 88, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !64, file: !15, line: 89, baseType: !69, size: 32, offset: 32)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPSet", file: !15, line: 72, baseType: !71)
!71 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPSet", file: !15, line: 67, size: 2528, elements: !72)
!72 = !{!73, !75, !76, !92}
!73 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !71, file: !15, line: 68, baseType: !74, size: 32)
!74 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !71, file: !15, line: 69, baseType: !7, size: 32, offset: 32)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !71, file: !15, line: 70, baseType: !77, size: 32, offset: 64)
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !78, size: 32)
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPPart", file: !15, line: 58, baseType: !79)
!79 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPPart", file: !15, line: 52, size: 512, elements: !80)
!80 = !{!81, !85, !86, !87, !88}
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !79, file: !15, line: 53, baseType: !82, size: 64)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 64, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 8)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !79, file: !15, line: 54, baseType: !21, size: 8, offset: 64)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !79, file: !15, line: 55, baseType: !21, size: 8, offset: 72)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !79, file: !15, line: 56, baseType: !21, size: 8, offset: 80)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unkB", scope: !79, file: !15, line: 57, baseType: !89, size: 424, offset: 88)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 424, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 53)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "grp", scope: !71, file: !15, line: 71, baseType: !93, size: 2432, offset: 96)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !94, size: 2432, elements: !105)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPGroup", file: !15, line: 65, baseType: !95)
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPGroup", file: !15, line: 60, size: 128, elements: !96)
!96 = !{!97, !99, !100, !101}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "info", scope: !95, file: !15, line: 61, baseType: !98, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !95, file: !15, line: 62, baseType: !7, size: 32, offset: 32)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !95, file: !15, line: 63, baseType: !21, size: 8, offset: 64)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !95, file: !15, line: 64, baseType: !102, size: 56, offset: 72)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 56, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 7)
!105 = !{!106}
!106 = !DISubrange(count: 19)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !64, file: !15, line: 90, baseType: !108, size: 128, align: 128, offset: 128)
!108 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPVec", file: !15, line: 22, baseType: !109)
!109 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftPVec", file: !15, line: 14, size: 128, align: 128, elements: !110)
!110 = !{!111, !118}
!111 = !DIDerivedType(tag: DW_TAG_member, scope: !109, file: !15, line: 15, baseType: !112, size: 128)
!112 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !109, file: !15, line: 15, size: 128, elements: !113)
!113 = !{!114, !115, !116, !117}
!114 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !112, file: !15, line: 16, baseType: !38, size: 32)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !112, file: !15, line: 17, baseType: !38, size: 32, offset: 32)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !112, file: !15, line: 18, baseType: !38, size: 32, offset: 64)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !112, file: !15, line: 19, baseType: !38, size: 32, offset: 96)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !109, file: !15, line: 21, baseType: !119, size: 128)
!119 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 128, elements: !120)
!120 = !{!121}
!121 = !DISubrange(count: 4)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !64, file: !15, line: 91, baseType: !108, size: 128, align: 128, offset: 256)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !64, file: !15, line: 92, baseType: !38, size: 32, offset: 384)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !64, file: !15, line: 93, baseType: !38, size: 32, offset: 416)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !64, file: !15, line: 94, baseType: !38, size: 32, offset: 448)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "grow", scope: !64, file: !15, line: 95, baseType: !38, size: 32, offset: 480)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !64, file: !15, line: 96, baseType: !38, size: 32, offset: 512)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "turn", scope: !64, file: !15, line: 97, baseType: !38, size: 32, offset: 544)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "bank", scope: !64, file: !15, line: 98, baseType: !38, size: 32, offset: 576)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !64, file: !15, line: 99, baseType: !38, size: 32, offset: 608)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "rollTime", scope: !64, file: !15, line: 100, baseType: !38, size: 32, offset: 640)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !64, file: !15, line: 101, baseType: !21, size: 8, offset: 672)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !64, file: !15, line: 102, baseType: !21, size: 8, offset: 680)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !64, file: !15, line: 103, baseType: !21, size: 8, offset: 688)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !64, file: !15, line: 104, baseType: !21, size: 8, offset: 696)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "lastHit", scope: !64, file: !15, line: 106, baseType: !7, size: 32, offset: 704)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "hand", scope: !64, file: !15, line: 107, baseType: !7, size: 32, offset: 736)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "atk", scope: !42, file: !15, line: 144, baseType: !139, size: 640, offset: 1152)
!139 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDiscAtk", file: !15, line: 127, baseType: !140)
!140 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDiscAtk", file: !15, line: 112, size: 640, elements: !141)
!141 = !{!142, !143, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158}
!142 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !140, file: !15, line: 113, baseType: !108, size: 128, align: 128)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !140, file: !15, line: 114, baseType: !144, size: 16, offset: 128)
!144 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 16, elements: !145)
!145 = !{!146}
!146 = !DISubrange(count: 2)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !140, file: !15, line: 115, baseType: !31, size: 16, offset: 144)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !140, file: !15, line: 116, baseType: !31, size: 16, offset: 160)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !140, file: !15, line: 117, baseType: !31, size: 16, offset: 176)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !140, file: !15, line: 118, baseType: !31, size: 16, offset: 192)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unk1A", scope: !140, file: !15, line: 119, baseType: !21, size: 8, offset: 208)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !140, file: !15, line: 120, baseType: !21, size: 8, offset: 216)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !140, file: !15, line: 121, baseType: !31, size: 16, offset: 224)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unk1E", scope: !140, file: !15, line: 122, baseType: !31, size: 16, offset: 240)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !140, file: !15, line: 123, baseType: !38, size: 32, offset: 256)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "turn", scope: !140, file: !15, line: 124, baseType: !38, size: 32, offset: 288)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !140, file: !15, line: 125, baseType: !38, size: 32, offset: 320)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !140, file: !15, line: 126, baseType: !159, size: 288, offset: 352)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 288, elements: !160)
!160 = !{!161}
!161 = !DISubrange(count: 36)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "emit", scope: !42, file: !15, line: 145, baseType: !163, size: 5760, offset: 1792)
!163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 5760, elements: !164)
!164 = !{!165}
!165 = !DISubrange(count: 720)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !42, file: !15, line: 146, baseType: !167, size: 1152, offset: 7552)
!167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 1152, elements: !168)
!168 = !{!169}
!169 = !DISubrange(count: 144)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !42, file: !15, line: 147, baseType: !108, size: 128, align: 128, offset: 8704)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !42, file: !15, line: 148, baseType: !108, size: 128, align: 128, offset: 8832)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !42, file: !15, line: 149, baseType: !108, size: 128, align: 128, offset: 8960)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "prev2", scope: !42, file: !15, line: 150, baseType: !108, size: 128, align: 128, offset: 9088)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !42, file: !15, line: 151, baseType: !38, size: 32, offset: 9216)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "rotX", scope: !42, file: !15, line: 152, baseType: !38, size: 32, offset: 9248)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "rotY", scope: !42, file: !15, line: 153, baseType: !38, size: 32, offset: 9280)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "bankAngle", scope: !42, file: !15, line: 154, baseType: !38, size: 32, offset: 9312)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "rollAngle", scope: !42, file: !15, line: 155, baseType: !38, size: 32, offset: 9344)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "rollLeft", scope: !42, file: !15, line: 156, baseType: !38, size: 32, offset: 9376)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "rollTime", scope: !42, file: !15, line: 157, baseType: !38, size: 32, offset: 9408)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "grown", scope: !42, file: !15, line: 158, baseType: !38, size: 32, offset: 9440)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "growTime", scope: !42, file: !15, line: 159, baseType: !38, size: 32, offset: 9472)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !42, file: !15, line: 160, baseType: !38, size: 32, offset: 9504)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "fadeLeft", scope: !42, file: !15, line: 161, baseType: !38, size: 32, offset: 9536)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !42, file: !15, line: 162, baseType: !38, size: 32, offset: 9568)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !42, file: !15, line: 163, baseType: !38, size: 32, offset: 9600)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !42, file: !15, line: 164, baseType: !38, size: 32, offset: 9632)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !42, file: !15, line: 165, baseType: !38, size: 32, offset: 9664)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !42, file: !15, line: 166, baseType: !7, size: 32, offset: 9696)
!190 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!191 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!192 = !{!193, !0, !200, !225, !227, !229}
!193 = !DIGlobalVariableExpression(var: !194, expr: !DIExpression())
!194 = distinct !DIGlobalVariable(scope: null, file: !195, line: 49, type: !196, isLocal: true, isDefinition: true)
!195 = !DIFile(filename: "port/include/mod_big_disc.inc", directory: "/src")
!196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !197, size: 360, elements: !198)
!197 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!198 = !{!199}
!199 = !DISubrange(count: 45)
!200 = !DIGlobalVariableExpression(var: !201, expr: !DIExpression())
!201 = distinct !DIGlobalVariable(name: "sStoryDisc", scope: !2, file: !202, line: 891, type: !203, isLocal: true, isDefinition: true)
!202 = !DIFile(filename: "src/battle/eft_p.c", directory: "/src")
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !204, size: 32)
!204 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPTask", file: !15, line: 34, baseType: !205)
!205 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPTask", file: !15, line: 25, size: 512, elements: !206)
!206 = !{!207, !209, !210, !213, !217, !219, !223, !224}
!207 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !205, file: !15, line: 26, baseType: !208, size: 32)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 32, elements: !120)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !205, file: !15, line: 27, baseType: !7, size: 32, offset: 32)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !205, file: !15, line: 28, baseType: !211, size: 16, offset: 64)
!211 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !8, line: 16, baseType: !212)
!212 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !205, file: !15, line: 29, baseType: !214, size: 240, offset: 80)
!214 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 240, elements: !215)
!215 = !{!216}
!216 = !DISubrange(count: 30)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !205, file: !15, line: 30, baseType: !218, size: 32, offset: 320)
!218 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !190, size: 32)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !205, file: !15, line: 31, baseType: !220, size: 96, offset: 352)
!220 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 96, elements: !221)
!221 = !{!222}
!222 = !DISubrange(count: 12)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !205, file: !15, line: 32, baseType: !190, size: 32, offset: 448)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !205, file: !15, line: 33, baseType: !7, size: 32, offset: 480)
!225 = !DIGlobalVariableExpression(var: !226, expr: !DIExpression())
!226 = distinct !DIGlobalVariable(name: "sStoryDiscPos", scope: !2, file: !202, line: 891, type: !108, isLocal: true, isDefinition: true)
!227 = !DIGlobalVariableExpression(var: !228, expr: !DIExpression())
!228 = distinct !DIGlobalVariable(name: "sStoryDiscScale", scope: !2, file: !202, line: 891, type: !39, isLocal: true, isDefinition: true)
!229 = !DIGlobalVariableExpression(var: !230, expr: !DIExpression())
!230 = distinct !DIGlobalVariable(name: "sBigDiscEpoch", scope: !2, file: !195, line: 8, type: !10, isLocal: true, isDefinition: true)
!231 = !DICompositeType(tag: DW_TAG_array_type, baseType: !232, size: 98304, elements: !242)
!232 = !DIDerivedType(tag: DW_TAG_typedef, name: "PortBigDisc", file: !195, line: 6, baseType: !233)
!233 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PortBigDisc", file: !195, line: 3, size: 768, elements: !234)
!234 = !{!235, !236, !237, !238}
!235 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !233, file: !195, line: 4, baseType: !10, size: 32)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !233, file: !195, line: 4, baseType: !10, size: 32, offset: 32)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "epoch", scope: !233, file: !195, line: 4, baseType: !10, size: 32, offset: 64)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "source", scope: !233, file: !195, line: 5, baseType: !239, size: 640, align: 128, offset: 128)
!239 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 640, elements: !240)
!240 = !{!241}
!241 = !DISubrange(count: 80)
!242 = !{!243}
!243 = !DISubrange(count: 128)
!244 = !{i32 7, !"Dwarf Version", i32 4}
!245 = !{i32 2, !"Debug Info Version", i32 3}
!246 = !{i32 1, !"wchar_size", i32 2}
!247 = !{i32 8, !"PIC Level", i32 2}
!248 = !{i32 7, !"uwtable", i32 2}
!249 = !{i32 1, !"MaxTLSAlign", i32 65536}
!250 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!251 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!252 = distinct !DISubprogram(name: "Port_BigDiscSource", scope: !195, file: !195, line: 9, type: !253, scopeLine: 9, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !255, keyInstructions: true)
!253 = !DISubroutineType(types: !254)
!254 = !{!9, !5}
!255 = !{!256, !257}
!256 = !DILocalVariable(name: "src", arg: 1, scope: !252, file: !195, line: 9, type: !5)
!257 = !DILocalVariable(name: "i", scope: !252, file: !195, line: 9, type: !9)
!258 = !DILocation(line: 0, scope: !252)
!259 = !DILocation(line: 9, column: 41, scope: !252, atomGroup: 85, atomRank: 1)
!260 = !DILocation(line: 9, column: 62, scope: !261)
!261 = distinct !DILexicalBlock(scope: !262, file: !195, line: 9, column: 62)
!262 = distinct !DILexicalBlock(scope: !252, file: !195, line: 9, column: 41)
!263 = !DILocation(line: 9, column: 74, scope: !261)
!264 = !DILocation(line: 9, column: 62, scope: !261, atomGroup: 4, atomRank: 2)
!265 = !DILocation(line: 9, column: 78, scope: !261, atomGroup: 4, atomRank: 1)
!266 = !DILocation(line: 9, column: 92, scope: !261)
!267 = !DILocation(line: 9, column: 97, scope: !261, atomGroup: 5, atomRank: 2)
!268 = !DILocation(line: 9, column: 112, scope: !261, atomGroup: 5, atomRank: 1)
!269 = !DILocation(line: 9, column: 62, scope: !261, atomGroup: 182, atomRank: 2)
!270 = !DILocation(line: 9, column: 78, scope: !261, atomGroup: 182, atomRank: 1)
!271 = !DILocation(line: 9, column: 97, scope: !261, atomGroup: 183, atomRank: 2)
!272 = !DILocation(line: 9, column: 112, scope: !261, atomGroup: 183, atomRank: 1)
!273 = !DILocation(line: 9, column: 56, scope: !262, atomGroup: 184, atomRank: 2)
!274 = !DILocation(line: 9, column: 50, scope: !262, atomGroup: 185, atomRank: 1)
!275 = !DILocation(line: 9, column: 41, scope: !252, atomGroup: 186, atomRank: 1)
!276 = distinct !{!276, !277, !278}
!277 = !DILocation(line: 9, column: 41, scope: !252)
!278 = !DILocation(line: 9, column: 145, scope: !252)
!279 = !DILocation(line: 9, scope: !252, atomGroup: 7, atomRank: 1)
!280 = !DILocation(line: 9, column: 156, scope: !252, atomGroup: 11, atomRank: 1)
!281 = distinct !DISubprogram(name: "Port_BigDiscReset", scope: !195, file: !195, line: 10, type: !282, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!282 = !DISubroutineType(types: !283)
!283 = !{null}
!284 = !DILocation(line: 10, column: 33, scope: !285)
!285 = distinct !DILexicalBlock(scope: !281, file: !195, line: 10, column: 33)
!286 = !DILocation(line: 10, column: 33, scope: !285, atomGroup: 1, atomRank: 2)
!287 = !DILocation(line: 10, column: 48, scope: !285, atomGroup: 2, atomRank: 1)
!288 = !DILocation(line: 10, scope: !285, atomGroup: 2, atomRank: 1)
!289 = !DILocation(line: 10, column: 68, scope: !281, atomGroup: 4, atomRank: 1)
!290 = distinct !DISubprogram(name: "Port_BigDiscForget", scope: !195, file: !195, line: 12, type: !291, scopeLine: 12, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !293, keyInstructions: true)
!291 = !DISubroutineType(types: !292)
!292 = !{null, !5}
!293 = !{!294, !295}
!294 = !DILocalVariable(name: "ptr", arg: 1, scope: !290, file: !195, line: 12, type: !5)
!295 = !DILocalVariable(name: "b", scope: !290, file: !195, line: 12, type: !296)
!296 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !232, size: 64)
!297 = !DILocation(line: 0, scope: !290)
!298 = !DILocalVariable(name: "ptr", arg: 1, scope: !299, file: !195, line: 11, type: !5)
!299 = distinct !DISubprogram(name: "big_disc_find", scope: !195, file: !195, line: 11, type: !300, scopeLine: 11, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !302, keyInstructions: true)
!300 = !DISubroutineType(types: !301)
!301 = !{!296, !5}
!302 = !{!298, !303}
!303 = !DILocalVariable(name: "i", scope: !299, file: !195, line: 11, type: !9)
!304 = !DILocation(line: 0, scope: !299, inlinedAt: !305)
!305 = distinct !DILocation(line: 12, column: 51, scope: !290)
!306 = !DILocation(line: 11, column: 52, scope: !299, inlinedAt: !305, atomGroup: 87, atomRank: 1)
!307 = !DILocation(line: 11, column: 73, scope: !308, inlinedAt: !305)
!308 = distinct !DILexicalBlock(scope: !309, file: !195, line: 11, column: 73)
!309 = distinct !DILexicalBlock(scope: !299, file: !195, line: 11, column: 52)
!310 = !DILocation(line: 11, column: 85, scope: !308, inlinedAt: !305)
!311 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !305, atomGroup: 187, atomRank: 2)
!312 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !305, atomGroup: 187, atomRank: 1)
!313 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !305, atomGroup: 191, atomRank: 2)
!314 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !305, atomGroup: 191, atomRank: 1)
!315 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !305, atomGroup: 195, atomRank: 2)
!316 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !305, atomGroup: 195, atomRank: 1)
!317 = !DILocation(line: 11, column: 67, scope: !309, inlinedAt: !305, atomGroup: 196, atomRank: 2)
!318 = !DILocation(line: 11, column: 61, scope: !309, inlinedAt: !305, atomGroup: 197, atomRank: 1)
!319 = !DILocation(line: 11, column: 52, scope: !299, inlinedAt: !305, atomGroup: 198, atomRank: 1)
!320 = distinct !{!320, !321, !322}
!321 = !DILocation(line: 11, column: 52, scope: !299, inlinedAt: !305)
!322 = !DILocation(line: 11, column: 118, scope: !299, inlinedAt: !305)
!323 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !305, atomGroup: 4, atomRank: 2)
!324 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !305, atomGroup: 4, atomRank: 1)
!325 = !DILocation(line: 12, column: 82, scope: !326, atomGroup: 3, atomRank: 1)
!326 = distinct !DILexicalBlock(scope: !290, file: !195, line: 12, column: 73)
!327 = !DILocation(line: 12, column: 75, scope: !326)
!328 = !DILocation(line: 12, column: 85, scope: !290, atomGroup: 4, atomRank: 1)
!329 = distinct !DISubprogram(name: "Port_BigDiscReady", scope: !195, file: !195, line: 13, type: !253, scopeLine: 13, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !330, keyInstructions: true)
!330 = !{!331, !332, !334, !336}
!331 = !DILocalVariable(name: "ptr", arg: 1, scope: !329, file: !195, line: 13, type: !5)
!332 = !DILocalVariable(name: "task", scope: !329, file: !195, line: 14, type: !333)
!333 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !204, size: 64)
!334 = !DILocalVariable(name: "w", scope: !329, file: !195, line: 14, type: !335)
!335 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!336 = !DILocalVariable(name: "slot", scope: !329, file: !195, line: 14, type: !9)
!337 = !DILocation(line: 0, scope: !329)
!338 = !DILocation(line: 15, column: 9, scope: !339)
!339 = distinct !DILexicalBlock(scope: !329, file: !195, line: 15, column: 8)
!340 = !DILocation(line: 15, column: 9, scope: !339, atomGroup: 2, atomRank: 2)
!341 = !DILocation(line: 15, column: 35, scope: !339, atomGroup: 2, atomRank: 1)
!342 = !DILocation(line: 15, column: 51, scope: !339)
!343 = !DILocation(line: 15, column: 45, scope: !339, atomGroup: 4, atomRank: 2)
!344 = !DILocation(line: 15, column: 54, scope: !339, atomGroup: 4, atomRank: 1)
!345 = !DILocation(line: 15, column: 56, scope: !339)
!346 = !DILocation(line: 15, column: 66, scope: !339, atomGroup: 5, atomRank: 2)
!347 = !DILocation(line: 15, column: 89, scope: !339, atomGroup: 5, atomRank: 1)
!348 = !DILocation(line: 15, column: 98, scope: !339)
!349 = !DILocation(line: 15, column: 92, scope: !339, atomGroup: 6, atomRank: 2)
!350 = !DILocation(line: 15, column: 89, scope: !339, atomGroup: 6, atomRank: 1)
!351 = !DILocation(line: 0, scope: !299, inlinedAt: !352)
!352 = distinct !DILocation(line: 16, column: 8, scope: !353)
!353 = distinct !DILexicalBlock(scope: !329, file: !195, line: 16, column: 8)
!354 = !DILocation(line: 11, column: 52, scope: !299, inlinedAt: !352, atomGroup: 87, atomRank: 1)
!355 = !DILocation(line: 11, column: 73, scope: !308, inlinedAt: !352)
!356 = !DILocation(line: 11, column: 85, scope: !308, inlinedAt: !352)
!357 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !352, atomGroup: 199, atomRank: 2)
!358 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !352, atomGroup: 199, atomRank: 1)
!359 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !352, atomGroup: 203, atomRank: 2)
!360 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !352, atomGroup: 203, atomRank: 1)
!361 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !352, atomGroup: 207, atomRank: 2)
!362 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !352, atomGroup: 207, atomRank: 1)
!363 = !DILocation(line: 11, column: 67, scope: !309, inlinedAt: !352, atomGroup: 208, atomRank: 2)
!364 = !DILocation(line: 11, column: 61, scope: !309, inlinedAt: !352, atomGroup: 209, atomRank: 1)
!365 = !DILocation(line: 11, column: 52, scope: !299, inlinedAt: !352, atomGroup: 210, atomRank: 1)
!366 = distinct !{!366, !367, !368}
!367 = !DILocation(line: 11, column: 52, scope: !299, inlinedAt: !352)
!368 = !DILocation(line: 11, column: 118, scope: !299, inlinedAt: !352)
!369 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !352, atomGroup: 4, atomRank: 2)
!370 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !352, atomGroup: 4, atomRank: 1)
!371 = !DILocation(line: 17, column: 7, scope: !329, atomGroup: 10, atomRank: 2)
!372 = !DILocation(line: 18, column: 12, scope: !373)
!373 = distinct !DILexicalBlock(scope: !329, file: !195, line: 18, column: 8)
!374 = !DILocation(line: 18, column: 65, scope: !373, atomGroup: 11, atomRank: 1)
!375 = !DILocation(line: 19, column: 47, scope: !373)
!376 = !DILocation(line: 19, column: 51, scope: !373)
!377 = !DILocation(line: 19, column: 44, scope: !373, atomGroup: 13, atomRank: 2)
!378 = !DILocation(line: 19, column: 54, scope: !373, atomGroup: 13, atomRank: 1)
!379 = !DILocation(line: 19, column: 63, scope: !373)
!380 = !DILocation(line: 19, column: 67, scope: !373, atomGroup: 14, atomRank: 2)
!381 = !DILocation(line: 19, column: 54, scope: !373, atomGroup: 14, atomRank: 1)
!382 = !DILocation(line: 20, column: 10, scope: !329)
!383 = !DILocation(line: 20, column: 10, scope: !329, atomGroup: 16, atomRank: 2)
!384 = !DILocation(line: 21, column: 19, scope: !329, atomGroup: 18, atomRank: 1)
!385 = !DILocation(line: 21, column: 37, scope: !329)
!386 = !DILocation(line: 21, column: 42, scope: !329, atomGroup: 20, atomRank: 2)
!387 = !DILocation(line: 21, column: 56, scope: !329, atomGroup: 20, atomRank: 1)
!388 = !DILocation(line: 21, column: 70, scope: !329)
!389 = !DILocation(line: 21, column: 56, scope: !329, atomGroup: 17, atomRank: 2)
!390 = !DILocation(line: 22, column: 1, scope: !329, atomGroup: 21, atomRank: 1)
!391 = !DISubprogram(name: "Port_BloodReviewEnabled", scope: !195, file: !195, line: 14, type: !392, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!392 = !DISubroutineType(types: !393)
!393 = !{!9, !9}
!394 = distinct !DISubprogram(name: "Port_BigDiscTry", scope: !195, file: !195, line: 23, type: !395, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !399, keyInstructions: true)
!395 = !DISubroutineType(types: !396)
!396 = !{!9, !5, !9, !5, !397}
!397 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !398, size: 64)
!398 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!399 = !{!400, !401, !402, !403, !404, !405, !406, !407, !408, !409, !410, !411, !412, !413, !414, !415}
!400 = !DILocalVariable(name: "ptr", arg: 1, scope: !394, file: !195, line: 23, type: !5)
!401 = !DILocalVariable(name: "defender", arg: 2, scope: !394, file: !195, line: 23, type: !9)
!402 = !DILocalVariable(name: "hit", arg: 3, scope: !394, file: !195, line: 23, type: !5)
!403 = !DILocalVariable(name: "point", arg: 4, scope: !394, file: !195, line: 23, type: !397)
!404 = !DILocalVariable(name: "task", scope: !394, file: !195, line: 26, type: !333)
!405 = !DILocalVariable(name: "w", scope: !394, file: !195, line: 26, type: !335)
!406 = !DILocalVariable(name: "src", scope: !394, file: !195, line: 26, type: !13)
!407 = !DILocalVariable(name: "b", scope: !394, file: !195, line: 26, type: !296)
!408 = !DILocalVariable(name: "dir", scope: !394, file: !195, line: 26, type: !108)
!409 = !DILocalVariable(name: "target", scope: !394, file: !195, line: 26, type: !108)
!410 = !DILocalVariable(name: "len", scope: !394, file: !195, line: 26, type: !39)
!411 = !DILocalVariable(name: "i", scope: !394, file: !195, line: 26, type: !9)
!412 = !DILocalVariable(name: "j", scope: !394, file: !195, line: 26, type: !9)
!413 = !DILocalVariable(name: "owner", scope: !394, file: !195, line: 26, type: !9)
!414 = !DILocalVariable(name: "tier", scope: !394, file: !195, line: 26, type: !9)
!415 = !DILocalVariable(name: "p", scope: !394, file: !195, line: 27, type: !416)
!416 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !417, size: 64)
!417 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !108)
!418 = distinct !DIAssignID()
!419 = !DILocation(line: 0, scope: !394)
!420 = distinct !DIAssignID()
!421 = !DILocation(line: 26, column: 63, scope: !394)
!422 = !DILocation(line: 0, scope: !329, inlinedAt: !423)
!423 = distinct !DILocation(line: 28, column: 9, scope: !424)
!424 = distinct !DILexicalBlock(scope: !394, file: !195, line: 28, column: 8)
!425 = !DILocation(line: 15, column: 9, scope: !339, inlinedAt: !423)
!426 = !DILocation(line: 15, column: 9, scope: !339, inlinedAt: !423, atomGroup: 2, atomRank: 2)
!427 = !DILocation(line: 15, column: 35, scope: !339, inlinedAt: !423, atomGroup: 2, atomRank: 1)
!428 = !DILocation(line: 15, column: 51, scope: !339, inlinedAt: !423)
!429 = !DILocation(line: 15, column: 45, scope: !339, inlinedAt: !423, atomGroup: 4, atomRank: 2)
!430 = !DILocation(line: 15, column: 54, scope: !339, inlinedAt: !423, atomGroup: 4, atomRank: 1)
!431 = !DILocation(line: 15, column: 56, scope: !339, inlinedAt: !423)
!432 = !DILocation(line: 15, column: 66, scope: !339, inlinedAt: !423, atomGroup: 5, atomRank: 2)
!433 = !DILocation(line: 15, column: 89, scope: !339, inlinedAt: !423, atomGroup: 5, atomRank: 1)
!434 = !DILocation(line: 15, column: 98, scope: !339, inlinedAt: !423)
!435 = !DILocation(line: 15, column: 92, scope: !339, inlinedAt: !423, atomGroup: 6, atomRank: 2)
!436 = !DILocation(line: 15, column: 89, scope: !339, inlinedAt: !423, atomGroup: 6, atomRank: 1)
!437 = !DILocation(line: 0, scope: !299, inlinedAt: !438)
!438 = distinct !DILocation(line: 16, column: 8, scope: !353, inlinedAt: !423)
!439 = !DILocation(line: 11, column: 52, scope: !299, inlinedAt: !438, atomGroup: 87, atomRank: 1)
!440 = !DILocation(line: 11, column: 73, scope: !308, inlinedAt: !438)
!441 = !DILocation(line: 11, column: 85, scope: !308, inlinedAt: !438)
!442 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !438, atomGroup: 211, atomRank: 2)
!443 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !438, atomGroup: 211, atomRank: 1)
!444 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !438, atomGroup: 215, atomRank: 2)
!445 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !438, atomGroup: 215, atomRank: 1)
!446 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !438, atomGroup: 219, atomRank: 2)
!447 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !438, atomGroup: 219, atomRank: 1)
!448 = !DILocation(line: 11, column: 67, scope: !309, inlinedAt: !438, atomGroup: 220, atomRank: 2)
!449 = !DILocation(line: 11, column: 61, scope: !309, inlinedAt: !438, atomGroup: 221, atomRank: 1)
!450 = !DILocation(line: 11, column: 52, scope: !299, inlinedAt: !438, atomGroup: 222, atomRank: 1)
!451 = distinct !{!451, !452, !453}
!452 = !DILocation(line: 11, column: 52, scope: !299, inlinedAt: !438)
!453 = !DILocation(line: 11, column: 118, scope: !299, inlinedAt: !438)
!454 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !438, atomGroup: 4, atomRank: 2)
!455 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !438, atomGroup: 4, atomRank: 1)
!456 = !DILocation(line: 17, column: 7, scope: !329, inlinedAt: !423, atomGroup: 10, atomRank: 2)
!457 = !DILocation(line: 18, column: 12, scope: !373, inlinedAt: !423)
!458 = !DILocation(line: 18, column: 65, scope: !373, inlinedAt: !423, atomGroup: 11, atomRank: 1)
!459 = !DILocation(line: 19, column: 47, scope: !373, inlinedAt: !423)
!460 = !DILocation(line: 19, column: 51, scope: !373, inlinedAt: !423)
!461 = !DILocation(line: 19, column: 44, scope: !373, inlinedAt: !423, atomGroup: 13, atomRank: 2)
!462 = !DILocation(line: 19, column: 54, scope: !373, inlinedAt: !423, atomGroup: 13, atomRank: 1)
!463 = !DILocation(line: 19, column: 63, scope: !373, inlinedAt: !423)
!464 = !DILocation(line: 19, column: 67, scope: !373, inlinedAt: !423, atomGroup: 14, atomRank: 2)
!465 = !DILocation(line: 19, column: 54, scope: !373, inlinedAt: !423, atomGroup: 14, atomRank: 1)
!466 = !DILocation(line: 20, column: 10, scope: !329, inlinedAt: !423)
!467 = !DILocation(line: 20, column: 10, scope: !329, inlinedAt: !423, atomGroup: 16, atomRank: 2)
!468 = !DILocation(line: 21, column: 19, scope: !329, inlinedAt: !423, atomGroup: 18, atomRank: 1)
!469 = !DILocation(line: 21, column: 37, scope: !329, inlinedAt: !423)
!470 = !DILocation(line: 21, column: 42, scope: !329, inlinedAt: !423, atomGroup: 20, atomRank: 2)
!471 = !DILocation(line: 21, column: 56, scope: !329, inlinedAt: !423, atomGroup: 20, atomRank: 1)
!472 = !DILocation(line: 21, column: 70, scope: !329, inlinedAt: !423)
!473 = !DILocation(line: 28, column: 31, scope: !424, atomGroup: 3, atomRank: 1)
!474 = !DILocation(line: 29, column: 13, scope: !475)
!475 = distinct !DILexicalBlock(scope: !394, file: !195, line: 29, column: 8)
!476 = !DILocation(line: 29, column: 24, scope: !475, atomGroup: 8, atomRank: 1)
!477 = !DILocation(line: 29, column: 44, scope: !475)
!478 = !DILocation(line: 29, column: 55, scope: !475, atomGroup: 10, atomRank: 1)
!479 = !DILocation(line: 29, column: 75, scope: !475)
!480 = !DILocation(line: 29, column: 86, scope: !475, atomGroup: 12, atomRank: 1)
!481 = !DILocation(line: 30, column: 20, scope: !482)
!482 = distinct !DILexicalBlock(scope: !394, file: !195, line: 30, column: 5)
!483 = !DILocation(line: 30, column: 32, scope: !482)
!484 = !DILocation(line: 30, column: 18, scope: !482)
!485 = !DILocation(line: 30, column: 5, scope: !394, atomGroup: 17, atomRank: 1)
!486 = !DILocation(line: 30, column: 38, scope: !482, atomGroup: 18, atomRank: 2)
!487 = !DILocation(line: 30, column: 5, scope: !394, atomGroup: 223, atomRank: 1)
!488 = !DILocation(line: 30, column: 38, scope: !482, atomGroup: 224, atomRank: 2)
!489 = !DILocation(line: 30, column: 5, scope: !394, atomGroup: 226, atomRank: 1)
!490 = !DILocation(line: 30, column: 38, scope: !482, atomGroup: 227, atomRank: 2)
!491 = !DILocation(line: 30, column: 5, scope: !394, atomGroup: 229, atomRank: 1)
!492 = !DILocation(line: 30, column: 38, scope: !482, atomGroup: 230, atomRank: 2)
!493 = !DILocation(line: 30, column: 14, scope: !482, atomGroup: 231, atomRank: 2)
!494 = !DILocation(line: 30, column: 18, scope: !482, atomGroup: 231, atomRank: 1)
!495 = distinct !{!495, !496, !497}
!496 = !DILocation(line: 30, column: 5, scope: !394)
!497 = !DILocation(line: 30, column: 41, scope: !394)
!498 = !DILocation(line: 30, column: 64, scope: !394)
!499 = !DILocation(line: 30, column: 64, scope: !394, atomGroup: 22, atomRank: 2)
!500 = !DILocation(line: 31, column: 44, scope: !394, atomGroup: 25, atomRank: 2)
!501 = !DILocation(line: 32, column: 15, scope: !502, atomGroup: 26, atomRank: 1)
!502 = distinct !DILexicalBlock(scope: !394, file: !195, line: 32, column: 8)
!503 = !DILocation(line: 32, column: 52, scope: !502)
!504 = !DILocation(line: 32, column: 45, scope: !502)
!505 = !DILocation(line: 32, column: 57, scope: !502, atomGroup: 29, atomRank: 2)
!506 = !DILocation(line: 32, column: 43, scope: !502, atomGroup: 29, atomRank: 1)
!507 = !DILocation(line: 33, column: 10, scope: !394)
!508 = !DILocation(line: 33, column: 10, scope: !394, atomGroup: 32, atomRank: 2)
!509 = !DILocation(line: 33, column: 10, scope: !394, atomGroup: 32, atomRank: 1)
!510 = !DILocation(line: 33, column: 47, scope: !394)
!511 = !DILocation(line: 33, scope: !394)
!512 = !DILocation(line: 35, column: 12, scope: !394, atomGroup: 35, atomRank: 1)
!513 = !DILocation(line: 35, column: 31, scope: !394, atomGroup: 36, atomRank: 2)
!514 = !DILocation(line: 35, column: 26, scope: !394)
!515 = !DILocation(line: 35, column: 30, scope: !394, atomGroup: 36, atomRank: 1)
!516 = !DILocation(line: 35, column: 47, scope: !394, atomGroup: 37, atomRank: 2)
!517 = !DILocation(line: 35, column: 41, scope: !394)
!518 = !DILocation(line: 35, column: 46, scope: !394, atomGroup: 37, atomRank: 1)
!519 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 41, atomRank: 2)
!520 = distinct !DILexicalBlock(scope: !394, file: !195, line: 36, column: 5)
!521 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 41, atomRank: 1)
!522 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 99, atomRank: 2)
!523 = !DILocation(line: 36, column: 26, scope: !520)
!524 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 99, atomRank: 1)
!525 = !DILocation(line: 36, column: 47, scope: !520)
!526 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 103, atomRank: 2)
!527 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 103, atomRank: 1)
!528 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 107, atomRank: 2)
!529 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 107, atomRank: 1)
!530 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 111, atomRank: 2)
!531 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 111, atomRank: 1)
!532 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 115, atomRank: 2)
!533 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 115, atomRank: 1)
!534 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 119, atomRank: 2)
!535 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 119, atomRank: 1)
!536 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 123, atomRank: 2)
!537 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 123, atomRank: 1)
!538 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 127, atomRank: 2)
!539 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 127, atomRank: 1)
!540 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 131, atomRank: 2)
!541 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 131, atomRank: 1)
!542 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 135, atomRank: 2)
!543 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 135, atomRank: 1)
!544 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 139, atomRank: 2)
!545 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 139, atomRank: 1)
!546 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 143, atomRank: 2)
!547 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 143, atomRank: 1)
!548 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 147, atomRank: 2)
!549 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 147, atomRank: 1)
!550 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 151, atomRank: 2)
!551 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 151, atomRank: 1)
!552 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 155, atomRank: 2)
!553 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 155, atomRank: 1)
!554 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 159, atomRank: 2)
!555 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 159, atomRank: 1)
!556 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 163, atomRank: 2)
!557 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 163, atomRank: 1)
!558 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 167, atomRank: 2)
!559 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 167, atomRank: 1)
!560 = !DILocation(line: 36, column: 47, scope: !520, atomGroup: 171, atomRank: 2)
!561 = !DILocation(line: 36, column: 46, scope: !520, atomGroup: 171, atomRank: 1)
!562 = !DILocation(line: 37, column: 16, scope: !394, atomGroup: 44, atomRank: 2)
!563 = !DILocation(line: 37, column: 15, scope: !394, atomGroup: 44, atomRank: 1)
!564 = !DILocation(line: 37, column: 53, scope: !394, atomGroup: 45, atomRank: 1)
!565 = !DILocation(line: 37, column: 76, scope: !394, atomGroup: 46, atomRank: 2)
!566 = !DILocation(line: 37, column: 75, scope: !394, atomGroup: 46, atomRank: 1)
!567 = !DILocation(line: 38, column: 5, scope: !394)
!568 = !DILocation(line: 39, column: 12, scope: !569, atomGroup: 47, atomRank: 1)
!569 = distinct !DILexicalBlock(scope: !394, file: !195, line: 39, column: 8)
!570 = !DILocation(line: 40, column: 24, scope: !394)
!571 = !DILocation(line: 40, column: 36, scope: !394)
!572 = !DILocation(line: 40, column: 48, scope: !394)
!573 = !DILocation(line: 39, column: 17, scope: !574)
!574 = distinct !DILexicalBlock(scope: !569, file: !195, line: 39, column: 16)
!575 = !DILocation(line: 39, column: 72, scope: !574)
!576 = !DILocation(line: 39, column: 77, scope: !574)
!577 = !DILocation(line: 39, column: 73, scope: !574, atomGroup: 48, atomRank: 2)
!578 = !DILocation(line: 39, column: 64, scope: !574, atomGroup: 48, atomRank: 1)
!579 = distinct !DIAssignID()
!580 = !DILocation(line: 39, column: 92, scope: !574)
!581 = !DILocation(line: 39, column: 97, scope: !574)
!582 = !DILocation(line: 39, column: 93, scope: !574, atomGroup: 49, atomRank: 2)
!583 = !DILocation(line: 39, column: 83, scope: !574)
!584 = !DILocation(line: 39, column: 84, scope: !574, atomGroup: 49, atomRank: 1)
!585 = distinct !DIAssignID()
!586 = !DILocation(line: 39, column: 112, scope: !574)
!587 = !DILocation(line: 39, column: 117, scope: !574)
!588 = !DILocation(line: 39, column: 113, scope: !574, atomGroup: 50, atomRank: 2)
!589 = !DILocation(line: 39, column: 103, scope: !574)
!590 = !DILocation(line: 39, column: 104, scope: !574, atomGroup: 50, atomRank: 1)
!591 = distinct !DIAssignID()
!592 = !DILocation(line: 39, column: 119, scope: !574)
!593 = !DILocation(line: 40, column: 25, scope: !394)
!594 = !DILocation(line: 40, column: 37, scope: !394)
!595 = !DILocation(line: 40, column: 31, scope: !394)
!596 = !DILocation(line: 40, column: 49, scope: !394)
!597 = !DILocation(line: 40, column: 43, scope: !394)
!598 = !DILocation(line: 40, column: 9, scope: !394, atomGroup: 51, atomRank: 2)
!599 = !DILocation(line: 41, column: 13, scope: !600, atomGroup: 52, atomRank: 2)
!600 = distinct !DILexicalBlock(scope: !394, file: !195, line: 41, column: 8)
!601 = !DILocation(line: 41, column: 8, scope: !600, atomGroup: 52, atomRank: 1)
!602 = !DILocation(line: 41, column: 44, scope: !603)
!603 = distinct !DILexicalBlock(scope: !600, file: !195, line: 41, column: 29)
!604 = !DILocation(line: 41, column: 48, scope: !603)
!605 = !DILocation(line: 41, column: 36, scope: !603, atomGroup: 53, atomRank: 2)
!606 = !DILocation(line: 41, column: 35, scope: !603, atomGroup: 53, atomRank: 1)
!607 = distinct !DIAssignID()
!608 = !DILocation(line: 41, column: 68, scope: !603)
!609 = !DILocation(line: 41, column: 56, scope: !603, atomGroup: 54, atomRank: 2)
!610 = !DILocation(line: 41, column: 55, scope: !603, atomGroup: 54, atomRank: 1)
!611 = distinct !DIAssignID()
!612 = !DILocation(line: 41, column: 88, scope: !603)
!613 = !DILocation(line: 41, column: 76, scope: !603, atomGroup: 55, atomRank: 2)
!614 = !DILocation(line: 41, column: 75, scope: !603, atomGroup: 55, atomRank: 1)
!615 = distinct !DIAssignID()
!616 = !DILocation(line: 41, column: 110, scope: !603)
!617 = !DILocation(line: 41, column: 122, scope: !603)
!618 = !DILocation(line: 41, column: 116, scope: !603)
!619 = !DILocation(line: 41, column: 134, scope: !603)
!620 = !DILocation(line: 41, column: 128, scope: !603)
!621 = !DILocation(line: 41, column: 94, scope: !603, atomGroup: 56, atomRank: 2)
!622 = !DILocation(line: 41, column: 142, scope: !603)
!623 = !DILocation(line: 42, column: 11, scope: !624, atomGroup: 57, atomRank: 2)
!624 = distinct !DILexicalBlock(scope: !394, file: !195, line: 42, column: 8)
!625 = !DILocation(line: 42, column: 11, scope: !624, atomGroup: 57, atomRank: 1)
!626 = !DILocation(line: 42, column: 32, scope: !627)
!627 = distinct !DILexicalBlock(scope: !624, file: !195, line: 42, column: 26)
!628 = !DILocation(line: 42, column: 32, scope: !627, atomGroup: 58, atomRank: 2)
!629 = distinct !DIAssignID()
!630 = !DILocation(line: 42, column: 43, scope: !627)
!631 = !DILocation(line: 42, column: 43, scope: !627, atomGroup: 59, atomRank: 2)
!632 = distinct !DIAssignID()
!633 = !DILocation(line: 42, column: 54, scope: !627)
!634 = !DILocation(line: 42, column: 54, scope: !627, atomGroup: 60, atomRank: 2)
!635 = distinct !DIAssignID()
!636 = !DILocation(line: 42, column: 60, scope: !627)
!637 = !DILocation(line: 42, scope: !624, atomGroup: 58, atomRank: 1)
!638 = !DILocation(line: 42, scope: !624, atomGroup: 59, atomRank: 1)
!639 = !DILocation(line: 42, scope: !624, atomGroup: 60, atomRank: 1)
!640 = !DILocation(line: 43, column: 9, scope: !394)
!641 = !DILocation(line: 43, column: 10, scope: !394, atomGroup: 64, atomRank: 1)
!642 = distinct !DIAssignID()
!643 = !DILocation(line: 43, column: 20, scope: !394)
!644 = !DILocation(line: 43, column: 24, scope: !394, atomGroup: 65, atomRank: 1)
!645 = !DILocation(line: 43, column: 31, scope: !394)
!646 = !DILocation(line: 43, column: 35, scope: !394, atomGroup: 66, atomRank: 1)
!647 = !DILocation(line: 43, column: 46, scope: !394)
!648 = !DILocation(line: 43, column: 50, scope: !394, atomGroup: 67, atomRank: 1)
!649 = !DILocation(line: 43, column: 56, scope: !394)
!650 = !DILocation(line: 43, column: 61, scope: !394, atomGroup: 68, atomRank: 1)
!651 = !DILocation(line: 43, column: 67, scope: !394)
!652 = !DILocation(line: 43, column: 73, scope: !394, atomGroup: 69, atomRank: 1)
!653 = !DILocation(line: 44, column: 17, scope: !394, atomGroup: 71, atomRank: 1)
!654 = !DILocation(line: 44, column: 35, scope: !394)
!655 = !DILocation(line: 44, column: 39, scope: !394, atomGroup: 72, atomRank: 2)
!656 = !DILocation(line: 44, column: 28, scope: !394, atomGroup: 72, atomRank: 1)
!657 = !DILocation(line: 44, column: 28, scope: !394)
!658 = !DILocation(line: 44, column: 17, scope: !394, atomGroup: 70, atomRank: 2)
!659 = !DILocation(line: 44, column: 12, scope: !394)
!660 = !DILocation(line: 44, column: 16, scope: !394, atomGroup: 70, atomRank: 1)
!661 = !DILocation(line: 45, column: 8, scope: !394)
!662 = !DILocation(line: 45, column: 11, scope: !394, atomGroup: 73, atomRank: 1)
!663 = !DILocation(line: 45, column: 25, scope: !394)
!664 = !DILocation(line: 45, column: 29, scope: !394, atomGroup: 75, atomRank: 2)
!665 = !DILocation(line: 45, column: 22, scope: !394, atomGroup: 75, atomRank: 1)
!666 = !DILocation(line: 45, column: 54, scope: !667, atomGroup: 76, atomRank: 2)
!667 = distinct !DILexicalBlock(scope: !394, file: !195, line: 45, column: 47)
!668 = !DILocation(line: 45, column: 54, scope: !667, atomGroup: 76, atomRank: 1)
!669 = !DILocation(line: 45, scope: !394, atomGroup: 74, atomRank: 1)
!670 = !DILocation(line: 46, column: 13, scope: !671)
!671 = distinct !DILexicalBlock(scope: !394, file: !195, line: 46, column: 8)
!672 = !DILocation(line: 46, column: 21, scope: !671, atomGroup: 78, atomRank: 2)
!673 = !DILocation(line: 46, column: 8, scope: !671, atomGroup: 78, atomRank: 1)
!674 = !DILocation(line: 46, column: 36, scope: !671, atomGroup: 79, atomRank: 1)
!675 = !DILocation(line: 46, column: 25, scope: !671)
!676 = !DILocation(line: 46, column: 55, scope: !394, atomGroup: 80, atomRank: 2)
!677 = !DILocation(line: 46, column: 43, scope: !394)
!678 = !DILocation(line: 46, column: 51, scope: !394, atomGroup: 80, atomRank: 1)
!679 = !DILocation(line: 47, column: 13, scope: !394)
!680 = !DILocation(line: 47, column: 13, scope: !394, atomGroup: 81, atomRank: 2)
!681 = !DILocation(line: 47, column: 13, scope: !394, atomGroup: 81, atomRank: 1)
!682 = !DILocation(line: 48, column: 5, scope: !394)
!683 = !DILocation(line: 49, column: 87, scope: !394)
!684 = !DILocation(line: 49, column: 92, scope: !394)
!685 = !DILocation(line: 49, column: 82, scope: !394)
!686 = !DILocation(line: 49, column: 5, scope: !394)
!687 = !DILocation(line: 50, column: 5, scope: !394, atomGroup: 82, atomRank: 1)
!688 = !DILocation(line: 51, column: 1, scope: !394)
!689 = !DILocation(line: 51, column: 1, scope: !394, atomGroup: 83, atomRank: 1)
!690 = !DISubprogram(name: "Port_BigBeamAccept", scope: !195, file: !195, line: 24, type: !691, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!691 = !DISubroutineType(types: !692)
!692 = !{!9, !9, !5, !9}
!693 = !DISubprogram(name: "BtlCharApi_GetDeflectDir", scope: !195, file: !195, line: 25, type: !694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!694 = !DISubroutineType(types: !695)
!695 = !{null, !7, !5}
!696 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !202, file: !202, line: 58, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{null, !7, !7, !5}
!699 = !DISubprogram(name: "Port_sqrtf", scope: !202, file: !202, line: 36, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DISubroutineType(types: !701)
!701 = !{!39, !38}
!702 = !DISubprogram(name: "Port_TargetHit", scope: !195, file: !195, line: 25, type: !703, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DISubroutineType(types: !704)
!704 = !{null, !9, !9}
!705 = !DISubprogram(name: "Port_Dbg3", scope: !195, file: !195, line: 25, type: !706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = !DISubroutineType(types: !707)
!707 = !{null, !708, !9, !9, !9, !9}
!708 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !709, size: 64)
!709 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !197)
!710 = distinct !DISubprogram(name: "EftDisc_PostUpdate", scope: !202, file: !202, line: 123, type: !711, scopeLine: 123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !713, keyInstructions: true)
!711 = !DISubroutineType(types: !712)
!712 = !{null, !333}
!713 = !{!714, !715, !716, !718}
!714 = !DILocalVariable(name: "task", arg: 1, scope: !710, file: !202, line: 123, type: !333)
!715 = !DILocalVariable(name: "w", scope: !710, file: !202, line: 124, type: !40)
!716 = !DILocalVariable(name: "arg", scope: !710, file: !202, line: 125, type: !717)
!717 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 32)
!718 = !DILocalVariable(name: "stopped", scope: !710, file: !202, line: 126, type: !7)
!719 = !DILocation(line: 0, scope: !710)
!720 = !DILocation(line: 124, column: 40, scope: !710)
!721 = !DILocation(line: 124, column: 40, scope: !710, atomGroup: 1, atomRank: 2)
!722 = !DILocation(line: 128, column: 14, scope: !723)
!723 = distinct !DILexicalBlock(scope: !710, file: !202, line: 128, column: 9)
!724 = !DILocation(line: 0, scope: !723)
!725 = !DILocation(line: 133, column: 10, scope: !726, atomGroup: 6, atomRank: 2)
!726 = distinct !DILexicalBlock(scope: !710, file: !202, line: 133, column: 9)
!727 = !DILocation(line: 133, column: 9, scope: !726, atomGroup: 6, atomRank: 1)
!728 = !DILocation(line: 134, column: 19, scope: !729)
!729 = distinct !DILexicalBlock(scope: !730, file: !202, line: 134, column: 13)
!730 = distinct !DILexicalBlock(scope: !726, file: !202, line: 133, column: 19)
!731 = !DILocation(line: 134, column: 26, scope: !729)
!732 = !DILocation(line: 134, column: 26, scope: !729, atomGroup: 7, atomRank: 2)
!733 = !DILocation(line: 137, column: 16, scope: !734)
!734 = distinct !DILexicalBlock(scope: !730, file: !202, line: 137, column: 13)
!735 = !DILocation(line: 134, column: 26, scope: !729, atomGroup: 7, atomRank: 1)
!736 = !DILocation(line: 135, column: 22, scope: !737, atomGroup: 8, atomRank: 2)
!737 = distinct !DILexicalBlock(scope: !729, file: !202, line: 134, column: 34)
!738 = !DILocation(line: 135, column: 22, scope: !737, atomGroup: 8, atomRank: 1)
!739 = !DILocation(line: 136, column: 9, scope: !737)
!740 = !DILocation(line: 137, column: 22, scope: !734)
!741 = !DILocation(line: 137, column: 22, scope: !734, atomGroup: 9, atomRank: 2)
!742 = !DILocation(line: 137, column: 22, scope: !734, atomGroup: 9, atomRank: 1)
!743 = !DILocation(line: 138, column: 38, scope: !744)
!744 = distinct !DILexicalBlock(scope: !734, file: !202, line: 137, column: 32)
!745 = !DILocation(line: 138, column: 33, scope: !744)
!746 = !DILocation(line: 138, column: 46, scope: !744)
!747 = !DILocation(line: 138, column: 43, scope: !744)
!748 = !DILocation(line: 138, column: 13, scope: !744)
!749 = !DILocation(line: 139, column: 23, scope: !750)
!750 = distinct !DILexicalBlock(scope: !744, file: !202, line: 139, column: 17)
!751 = !DILocation(line: 139, column: 27, scope: !750)
!752 = !DILocation(line: 139, column: 27, scope: !750, atomGroup: 10, atomRank: 2)
!753 = !DILocation(line: 139, column: 27, scope: !750, atomGroup: 10, atomRank: 1)
!754 = !DILocation(line: 140, column: 17, scope: !755)
!755 = distinct !DILexicalBlock(scope: !750, file: !202, line: 139, column: 32)
!756 = !DILocation(line: 141, column: 13, scope: !755)
!757 = !DILocation(line: 144, column: 1, scope: !710, atomGroup: 11, atomRank: 1)
!758 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !202, file: !202, line: 51, type: !759, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!759 = !DISubroutineType(types: !760)
!760 = !{!7, !7, !7}
!761 = !DISubprogram(name: "EftEmit_UpdateAlive", scope: !202, file: !202, line: 61, type: !762, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!762 = !DISubroutineType(types: !763)
!763 = !{null, !764, !5}
!764 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!765 = distinct !DISubprogram(name: "EftDisc_SpawnParts", scope: !202, file: !202, line: 191, type: !766, scopeLine: 191, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !768, keyInstructions: true)
!766 = !DISubroutineType(types: !767)
!767 = !{null, !333, !7}
!768 = !{!769, !770, !771, !775, !776, !777, !778, !783, !784, !787, !788}
!769 = !DILocalVariable(name: "task", arg: 1, scope: !765, file: !202, line: 191, type: !333)
!770 = !DILocalVariable(name: "mode", arg: 2, scope: !765, file: !202, line: 191, type: !7)
!771 = !DILocalVariable(name: "nodes", scope: !765, file: !202, line: 192, type: !772)
!772 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 4736, elements: !773)
!773 = !{!774}
!774 = !DISubrange(count: 592)
!775 = !DILocalVariable(name: "w", scope: !765, file: !202, line: 193, type: !40)
!776 = !DILocalVariable(name: "arg", scope: !765, file: !202, line: 194, type: !717)
!777 = !DILocalVariable(name: "g", scope: !765, file: !202, line: 195, type: !7)
!778 = !DILocalVariable(name: "info", scope: !779, file: !202, line: 200, type: !98)
!779 = distinct !DILexicalBlock(scope: !780, file: !202, line: 199, column: 41)
!780 = distinct !DILexicalBlock(scope: !781, file: !202, line: 199, column: 13)
!781 = distinct !DILexicalBlock(scope: !782, file: !202, line: 198, column: 30)
!782 = distinct !DILexicalBlock(scope: !765, file: !202, line: 198, column: 5)
!783 = !DILocalVariable(name: "j", scope: !779, file: !202, line: 201, type: !7)
!784 = !DILocalVariable(name: "part", scope: !785, file: !202, line: 204, type: !7)
!785 = distinct !DILexicalBlock(scope: !786, file: !202, line: 203, column: 43)
!786 = distinct !DILexicalBlock(scope: !779, file: !202, line: 203, column: 13)
!787 = !DILocalVariable(name: "ok", scope: !785, file: !202, line: 205, type: !7)
!788 = !DILocalVariable(name: "res", scope: !785, file: !202, line: 206, type: !7)
!789 = distinct !DIAssignID()
!790 = !DILocation(line: 0, scope: !765)
!791 = !DILocation(line: 192, column: 5, scope: !765)
!792 = !DILocation(line: 193, column: 40, scope: !765)
!793 = !DILocation(line: 193, column: 40, scope: !765, atomGroup: 1, atomRank: 2)
!794 = !DILocation(line: 197, column: 5, scope: !765)
!795 = !DILocation(line: 198, column: 5, scope: !765, atomGroup: 179, atomRank: 1)
!796 = !DILocation(line: 199, column: 19, scope: !780)
!797 = !DILocation(line: 199, column: 24, scope: !780)
!798 = !DILocation(line: 199, column: 13, scope: !780)
!799 = !DILocation(line: 199, column: 34, scope: !780)
!800 = !DILocation(line: 199, column: 29, scope: !780)
!801 = !DILocation(line: 199, column: 29, scope: !780, atomGroup: 6, atomRank: 2)
!802 = !DILocation(line: 199, column: 29, scope: !780, atomGroup: 6, atomRank: 1)
!803 = !DILocation(line: 200, column: 50, scope: !779)
!804 = !DILocation(line: 200, column: 40, scope: !779)
!805 = !DILocation(line: 200, column: 57, scope: !779, atomGroup: 7, atomRank: 2)
!806 = !DILocation(line: 0, scope: !779)
!807 = !DILocation(line: 203, column: 29, scope: !786)
!808 = !DILocation(line: 203, column: 27, scope: !786, atomGroup: 176, atomRank: 1)
!809 = !DILocation(line: 203, column: 13, scope: !779, atomGroup: 177, atomRank: 1)
!810 = !DILocation(line: 204, column: 33, scope: !785)
!811 = !DILocation(line: 204, column: 28, scope: !785)
!812 = !DILocation(line: 204, column: 45, scope: !785)
!813 = !DILocation(line: 204, column: 50, scope: !785, atomGroup: 11, atomRank: 2)
!814 = !DILocation(line: 0, scope: !785)
!815 = !DILocation(line: 208, column: 24, scope: !816)
!816 = distinct !DILexicalBlock(scope: !785, file: !202, line: 208, column: 21)
!817 = !DILocation(line: 208, column: 30, scope: !816)
!818 = !DILocation(line: 208, column: 30, scope: !816, atomGroup: 13, atomRank: 2)
!819 = !DILocation(line: 208, column: 30, scope: !816, atomGroup: 13, atomRank: 1)
!820 = !DILocation(line: 209, column: 35, scope: !821)
!821 = distinct !DILexicalBlock(scope: !822, file: !202, line: 209, column: 25)
!822 = distinct !DILexicalBlock(scope: !816, file: !202, line: 208, column: 40)
!823 = !DILocation(line: 209, column: 25, scope: !821)
!824 = !DILocation(line: 209, column: 47, scope: !821)
!825 = !DILocation(line: 209, column: 52, scope: !821, atomGroup: 14, atomRank: 2)
!826 = !DILocation(line: 209, column: 52, scope: !821, atomGroup: 14, atomRank: 1)
!827 = !DILocation(line: 210, column: 52, scope: !828)
!828 = distinct !DILexicalBlock(scope: !821, file: !202, line: 209, column: 58)
!829 = !DILocation(line: 210, column: 57, scope: !828, atomGroup: 15, atomRank: 3)
!830 = !DILocation(line: 211, column: 21, scope: !828)
!831 = !DILocation(line: 213, column: 30, scope: !832)
!832 = distinct !DILexicalBlock(scope: !785, file: !202, line: 213, column: 21)
!833 = !DILocation(line: 213, column: 30, scope: !832, atomGroup: 16, atomRank: 2)
!834 = !DILocation(line: 213, column: 30, scope: !832, atomGroup: 16, atomRank: 1)
!835 = !DILocation(line: 214, column: 35, scope: !836)
!836 = distinct !DILexicalBlock(scope: !837, file: !202, line: 214, column: 25)
!837 = distinct !DILexicalBlock(scope: !832, file: !202, line: 213, column: 40)
!838 = !DILocation(line: 214, column: 25, scope: !836)
!839 = !DILocation(line: 214, column: 47, scope: !836)
!840 = !DILocation(line: 214, column: 52, scope: !836, atomGroup: 17, atomRank: 2)
!841 = !DILocation(line: 214, column: 52, scope: !836, atomGroup: 17, atomRank: 1)
!842 = !DILocation(line: 215, column: 51, scope: !843)
!843 = distinct !DILexicalBlock(scope: !844, file: !202, line: 215, column: 29)
!844 = distinct !DILexicalBlock(scope: !836, file: !202, line: 214, column: 58)
!845 = !DILocation(line: 215, column: 56, scope: !843, atomGroup: 18, atomRank: 2)
!846 = !DILocation(line: 215, column: 56, scope: !843, atomGroup: 18, atomRank: 1)
!847 = !DILocation(line: 220, column: 21, scope: !848, atomGroup: 20, atomRank: 1)
!848 = distinct !DILexicalBlock(scope: !785, file: !202, line: 220, column: 21)
!849 = !DILocation(line: 0, scope: !850)
!850 = distinct !DILexicalBlock(scope: !851, file: !202, line: 221, column: 25)
!851 = distinct !DILexicalBlock(scope: !848, file: !202, line: 220, column: 25)
!852 = !DILocation(line: 221, column: 30, scope: !850, atomGroup: 21, atomRank: 1)
!853 = !DILocation(line: 222, column: 79, scope: !854)
!854 = distinct !DILexicalBlock(scope: !850, file: !202, line: 221, column: 36)
!855 = !DILocation(line: 222, column: 74, scope: !854)
!856 = !DILocation(line: 222, column: 101, scope: !854)
!857 = !DILocation(line: 223, column: 64, scope: !854)
!858 = !DILocation(line: 222, column: 31, scope: !854, atomGroup: 22, atomRank: 2)
!859 = !DILocation(line: 224, column: 21, scope: !854)
!860 = !DILocation(line: 225, column: 31, scope: !861, atomGroup: 23, atomRank: 2)
!861 = distinct !DILexicalBlock(scope: !850, file: !202, line: 224, column: 28)
!862 = !DILocation(line: 227, column: 29, scope: !863, atomGroup: 24, atomRank: 2)
!863 = distinct !DILexicalBlock(scope: !851, file: !202, line: 227, column: 25)
!864 = !DILocation(line: 227, column: 29, scope: !863, atomGroup: 24, atomRank: 1)
!865 = !DILocation(line: 228, column: 47, scope: !866)
!866 = distinct !DILexicalBlock(scope: !863, file: !202, line: 227, column: 35)
!867 = !DILocation(line: 228, column: 42, scope: !866)
!868 = !DILocation(line: 228, column: 106, scope: !866)
!869 = !DILocation(line: 228, column: 25, scope: !866)
!870 = !DILocation(line: 229, column: 21, scope: !866)
!871 = !DILocation(line: 203, column: 39, scope: !786, atomGroup: 25, atomRank: 2)
!872 = !DILocation(line: 203, column: 27, scope: !786, atomGroup: 9, atomRank: 1)
!873 = !DILocation(line: 203, column: 13, scope: !779, atomGroup: 10, atomRank: 1)
!874 = distinct !{!874, !875, !876}
!875 = !DILocation(line: 203, column: 13, scope: !779)
!876 = !DILocation(line: 231, column: 13, scope: !779)
!877 = !DILocation(line: 198, column: 26, scope: !782, atomGroup: 27, atomRank: 2)
!878 = !DILocation(line: 198, column: 19, scope: !782, atomGroup: 4, atomRank: 1)
!879 = !DILocation(line: 198, column: 5, scope: !765, atomGroup: 5, atomRank: 1)
!880 = distinct !{!880, !881, !882}
!881 = !DILocation(line: 198, column: 5, scope: !765)
!882 = !DILocation(line: 233, column: 5, scope: !765)
!883 = !DILocation(line: 234, column: 1, scope: !765)
!884 = !DILocation(line: 234, column: 1, scope: !765, atomGroup: 29, atomRank: 1)
!885 = distinct !DISubprogram(name: "EftDisc_Draw", scope: !202, file: !202, line: 147, type: !711, scopeLine: 147, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !886, keyInstructions: true)
!886 = !{!887, !888}
!887 = !DILocalVariable(name: "task", arg: 1, scope: !885, file: !202, line: 147, type: !333)
!888 = !DILocalVariable(name: "w", scope: !885, file: !202, line: 148, type: !40)
!889 = !DILocation(line: 0, scope: !885)
!890 = !DILocation(line: 148, column: 40, scope: !885)
!891 = !DILocation(line: 148, column: 40, scope: !885, atomGroup: 1, atomRank: 2)
!892 = !DILocation(line: 150, column: 12, scope: !893)
!893 = distinct !DILexicalBlock(scope: !885, file: !202, line: 150, column: 9)
!894 = !DILocation(line: 150, column: 18, scope: !893)
!895 = !DILocation(line: 150, column: 18, scope: !893, atomGroup: 2, atomRank: 2)
!896 = !DILocation(line: 150, column: 18, scope: !893, atomGroup: 2, atomRank: 1)
!897 = !DILocation(line: 153, column: 25, scope: !885)
!898 = !DILocation(line: 153, column: 22, scope: !885)
!899 = !DILocation(line: 153, column: 5, scope: !885)
!900 = !DILocation(line: 154, column: 35, scope: !885)
!901 = !DILocation(line: 154, column: 41, scope: !885)
!902 = !DILocation(line: 154, column: 32, scope: !885)
!903 = !DILocation(line: 154, column: 53, scope: !885)
!904 = !DILocation(line: 154, column: 44, scope: !885)
!905 = !DILocation(line: 154, column: 65, scope: !885)
!906 = !DILocation(line: 154, column: 56, scope: !885)
!907 = !DILocation(line: 154, column: 77, scope: !885)
!908 = !DILocation(line: 154, column: 68, scope: !885)
!909 = !DILocation(line: 154, column: 5, scope: !885)
!910 = !DILocation(line: 155, column: 12, scope: !911)
!911 = distinct !DILexicalBlock(scope: !885, file: !202, line: 155, column: 9)
!912 = !DILocation(line: 155, column: 18, scope: !911)
!913 = !DILocation(line: 155, column: 18, scope: !911, atomGroup: 4, atomRank: 2)
!914 = !DILocation(line: 155, column: 18, scope: !911, atomGroup: 4, atomRank: 1)
!915 = !DILocation(line: 156, column: 9, scope: !916)
!916 = distinct !DILexicalBlock(scope: !911, file: !202, line: 155, column: 28)
!917 = !DILocation(line: 157, column: 5, scope: !916)
!918 = !DILocation(line: 158, column: 1, scope: !885, atomGroup: 5, atomRank: 1)
!919 = !DISubprogram(name: "EftMesh_SetLayer", scope: !202, file: !202, line: 96, type: !920, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!920 = !DISubroutineType(types: !921)
!921 = !{null, !5, !7}
!922 = !DISubprogram(name: "EftMesh_SetColor", scope: !202, file: !202, line: 98, type: !923, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!923 = !DISubroutineType(types: !924)
!924 = !{null, !5, !21, !21, !21, !21}
!925 = !DISubprogram(name: "EftMesh_Draw", scope: !202, file: !202, line: 99, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!926 = distinct !DISubprogram(name: "EftDisc_Reset", scope: !202, file: !202, line: 161, type: !711, scopeLine: 161, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !927, keyInstructions: true)
!927 = !{!928, !929, !930}
!928 = !DILocalVariable(name: "task", arg: 1, scope: !926, file: !202, line: 161, type: !333)
!929 = !DILocalVariable(name: "w", scope: !926, file: !202, line: 162, type: !40)
!930 = !DILocalVariable(name: "arg", scope: !926, file: !202, line: 163, type: !717)
!931 = !DILocation(line: 0, scope: !926)
!932 = !DILocation(line: 162, column: 40, scope: !926)
!933 = !DILocation(line: 162, column: 40, scope: !926, atomGroup: 1, atomRank: 2)
!934 = !DILocation(line: 165, column: 12, scope: !935)
!935 = distinct !DILexicalBlock(scope: !926, file: !202, line: 165, column: 9)
!936 = !DILocation(line: 165, column: 18, scope: !935)
!937 = !DILocation(line: 165, column: 18, scope: !935, atomGroup: 3, atomRank: 2)
!938 = !DILocation(line: 165, column: 18, scope: !935, atomGroup: 3, atomRank: 1)
!939 = !DILocation(line: 166, column: 30, scope: !940)
!940 = distinct !DILexicalBlock(scope: !935, file: !202, line: 165, column: 28)
!941 = !DILocation(line: 166, column: 25, scope: !940)
!942 = !DILocation(line: 166, column: 38, scope: !940)
!943 = !DILocation(line: 166, column: 35, scope: !940)
!944 = !DILocation(line: 166, column: 9, scope: !940)
!945 = !DILocation(line: 168, column: 14, scope: !926)
!946 = !DILocation(line: 167, column: 5, scope: !940)
!947 = !DILocation(line: 168, column: 14, scope: !926, atomGroup: 4, atomRank: 2)
!948 = !DILocation(line: 168, column: 14, scope: !926, atomGroup: 4, atomRank: 1)
!949 = !DILocation(line: 169, column: 5, scope: !926)
!950 = !DILocation(line: 170, column: 1, scope: !926, atomGroup: 5, atomRank: 1)
!951 = !DISubprogram(name: "EftEmit_KillAll", scope: !202, file: !202, line: 62, type: !762, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!952 = !DISubprogram(name: "BtlTask_SetDead", scope: !202, file: !202, line: 53, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!953 = distinct !DISubprogram(name: "EftDisc_Term", scope: !202, file: !202, line: 173, type: !711, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !954, keyInstructions: true)
!954 = !{!955, !956, !957}
!955 = !DILocalVariable(name: "task", arg: 1, scope: !953, file: !202, line: 173, type: !333)
!956 = !DILocalVariable(name: "w", scope: !953, file: !202, line: 178, type: !40)
!957 = !DILocalVariable(name: "arg", scope: !953, file: !202, line: 179, type: !717)
!958 = !DILocation(line: 0, scope: !953)
!959 = !DILocation(line: 0, scope: !290, inlinedAt: !960)
!960 = distinct !DILocation(line: 175, column: 5, scope: !953)
!961 = !DILocation(line: 0, scope: !299, inlinedAt: !962)
!962 = distinct !DILocation(line: 12, column: 51, scope: !290, inlinedAt: !960)
!963 = !DILocation(line: 11, column: 52, scope: !299, inlinedAt: !962, atomGroup: 87, atomRank: 1)
!964 = !DILocation(line: 11, column: 73, scope: !308, inlinedAt: !962)
!965 = !DILocation(line: 11, column: 85, scope: !308, inlinedAt: !962)
!966 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !962, atomGroup: 232, atomRank: 2)
!967 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !962, atomGroup: 232, atomRank: 1)
!968 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !962, atomGroup: 236, atomRank: 2)
!969 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !962, atomGroup: 236, atomRank: 1)
!970 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !962, atomGroup: 240, atomRank: 2)
!971 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !962, atomGroup: 240, atomRank: 1)
!972 = !DILocation(line: 11, column: 67, scope: !309, inlinedAt: !962, atomGroup: 241, atomRank: 2)
!973 = !DILocation(line: 11, column: 61, scope: !309, inlinedAt: !962, atomGroup: 242, atomRank: 1)
!974 = !DILocation(line: 11, column: 52, scope: !299, inlinedAt: !962, atomGroup: 243, atomRank: 1)
!975 = distinct !{!975, !976, !977}
!976 = !DILocation(line: 11, column: 52, scope: !299, inlinedAt: !962)
!977 = !DILocation(line: 11, column: 118, scope: !299, inlinedAt: !962)
!978 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !962, atomGroup: 4, atomRank: 2)
!979 = !DILocation(line: 11, column: 89, scope: !308, inlinedAt: !962, atomGroup: 4, atomRank: 1)
!980 = !DILocation(line: 12, column: 82, scope: !326, inlinedAt: !960, atomGroup: 3, atomRank: 1)
!981 = !DILocation(line: 12, column: 75, scope: !326, inlinedAt: !960)
!982 = !DILocalVariable(name: "t", arg: 1, scope: !983, file: !202, line: 893, type: !5)
!983 = distinct !DISubprogram(name: "Port_StoryNativeDiscTerm", scope: !202, file: !202, line: 893, type: !291, scopeLine: 893, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !984, keyInstructions: true)
!984 = !{!982}
!985 = !DILocation(line: 0, scope: !983, inlinedAt: !986)
!986 = distinct !DILocation(line: 176, column: 49, scope: !953)
!987 = !DILocation(line: 893, column: 45, scope: !988, inlinedAt: !986)
!988 = distinct !DILexicalBlock(scope: !983, file: !202, line: 893, column: 42)
!989 = !DILocation(line: 893, column: 43, scope: !988, inlinedAt: !986, atomGroup: 1, atomRank: 2)
!990 = !DILocation(line: 893, column: 43, scope: !988, inlinedAt: !986, atomGroup: 1, atomRank: 1)
!991 = !DILocation(line: 893, column: 66, scope: !988, inlinedAt: !986, atomGroup: 2, atomRank: 1)
!992 = !DILocation(line: 893, column: 56, scope: !988, inlinedAt: !986)
!993 = !DILocation(line: 178, column: 40, scope: !953)
!994 = !DILocation(line: 178, column: 40, scope: !953, atomGroup: 1, atomRank: 2)
!995 = !DILocation(line: 181, column: 12, scope: !996)
!996 = distinct !DILexicalBlock(scope: !953, file: !202, line: 181, column: 9)
!997 = !DILocation(line: 181, column: 18, scope: !996)
!998 = !DILocation(line: 181, column: 18, scope: !996, atomGroup: 3, atomRank: 2)
!999 = !DILocation(line: 181, column: 18, scope: !996, atomGroup: 3, atomRank: 1)
!1000 = !DILocation(line: 182, column: 32, scope: !1001)
!1001 = distinct !DILexicalBlock(scope: !996, file: !202, line: 181, column: 28)
!1002 = !DILocation(line: 182, column: 27, scope: !1001)
!1003 = !DILocation(line: 182, column: 40, scope: !1001)
!1004 = !DILocation(line: 182, column: 37, scope: !1001)
!1005 = !DILocation(line: 182, column: 9, scope: !1001)
!1006 = !DILocation(line: 183, column: 5, scope: !1001)
!1007 = !DILocation(line: 183, column: 21, scope: !1008)
!1008 = distinct !DILexicalBlock(scope: !996, file: !202, line: 183, column: 16)
!1009 = !DILocation(line: 183, column: 26, scope: !1008, atomGroup: 4, atomRank: 2)
!1010 = !DILocation(line: 183, column: 26, scope: !1008, atomGroup: 4, atomRank: 1)
!1011 = !DILocation(line: 184, column: 33, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1008, file: !202, line: 183, column: 31)
!1013 = !DILocation(line: 184, column: 28, scope: !1012)
!1014 = !DILocalVariable(name: "objId", arg: 1, scope: !1015, file: !202, line: 471, type: !7)
!1015 = distinct !DISubprogram(name: "EftDiscMgr_PopHeld", scope: !202, file: !202, line: 471, type: !1016, scopeLine: 471, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1018, keyInstructions: true)
!1016 = !DISubroutineType(types: !1017)
!1017 = !{!7, !7}
!1018 = !{!1014, !1019, !1050}
!1019 = !DILocalVariable(name: "mgr", scope: !1015, file: !202, line: 472, type: !1020)
!1020 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1021, size: 32)
!1021 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDiscMgr", file: !15, line: 204, baseType: !1022)
!1022 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDiscMgr", file: !15, line: 190, size: 13632, elements: !1023)
!1023 = !{!1024, !1028, !1029, !1033, !1034, !1044, !1045, !1049}
!1024 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1022, file: !15, line: 191, baseType: !1025, size: 8448)
!1025 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 8448, elements: !1026)
!1026 = !{!1027}
!1027 = !DISubrange(count: 1056)
!1028 = !DIDerivedType(tag: DW_TAG_member, name: "modelA", scope: !1022, file: !15, line: 192, baseType: !167, size: 1152, offset: 8448)
!1029 = !DIDerivedType(tag: DW_TAG_member, name: "modelB", scope: !1022, file: !15, line: 193, baseType: !1030, size: 1280, offset: 9600)
!1030 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 1280, elements: !1031)
!1031 = !{!1032}
!1032 = !DISubrange(count: 160)
!1033 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !1022, file: !15, line: 194, baseType: !190, size: 32, offset: 10880)
!1034 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1022, file: !15, line: 196, baseType: !1035, size: 384, offset: 10912)
!1035 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1036, size: 384, elements: !221)
!1036 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1037, size: 32)
!1037 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDiscNode", file: !15, line: 187, baseType: !1038)
!1038 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDiscNode", file: !15, line: 183, size: 96, elements: !1039)
!1039 = !{!1040, !1041, !1042}
!1040 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !1038, file: !15, line: 184, baseType: !203, size: 32)
!1041 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1038, file: !15, line: 185, baseType: !7, size: 32, offset: 32)
!1042 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1038, file: !15, line: 186, baseType: !1043, size: 32, offset: 64)
!1043 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1038, size: 32)
!1044 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !1022, file: !15, line: 197, baseType: !1035, size: 384, offset: 11296)
!1045 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !1022, file: !15, line: 202, baseType: !1046, size: 1920, offset: 11680)
!1046 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1037, size: 1920, elements: !1047)
!1047 = !{!1048}
!1048 = !DISubrange(count: 20)
!1049 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !1022, file: !15, line: 203, baseType: !21, size: 8, offset: 13600)
!1050 = !DILocalVariable(name: "n", scope: !1015, file: !202, line: 473, type: !1036)
!1051 = !DILocation(line: 0, scope: !1015, inlinedAt: !1052)
!1052 = distinct !DILocation(line: 184, column: 9, scope: !1012)
!1053 = !DILocation(line: 475, column: 9, scope: !1054, inlinedAt: !1052)
!1054 = distinct !DILexicalBlock(scope: !1015, file: !202, line: 475, column: 9)
!1055 = !DILocation(line: 475, column: 18, scope: !1054, inlinedAt: !1052, atomGroup: 1, atomRank: 2)
!1056 = !DILocation(line: 475, column: 18, scope: !1054, inlinedAt: !1052, atomGroup: 1, atomRank: 1)
!1057 = !DILocation(line: 478, column: 21, scope: !1015, inlinedAt: !1052, atomGroup: 3, atomRank: 2)
!1058 = !DILocation(line: 479, column: 13, scope: !1059, inlinedAt: !1052, atomGroup: 4, atomRank: 2)
!1059 = distinct !DILexicalBlock(scope: !1015, file: !202, line: 479, column: 9)
!1060 = !DILocation(line: 479, column: 13, scope: !1059, inlinedAt: !1052, atomGroup: 4, atomRank: 1)
!1061 = !DILocation(line: 482, column: 14, scope: !1015, inlinedAt: !1052)
!1062 = !DILocation(line: 482, column: 9, scope: !1015, inlinedAt: !1052)
!1063 = !DILocation(line: 482, column: 9, scope: !1015, inlinedAt: !1052, atomGroup: 6, atomRank: 2)
!1064 = !DILocation(line: 483, column: 11, scope: !1065, inlinedAt: !1052, atomGroup: 7, atomRank: 2)
!1065 = distinct !DILexicalBlock(scope: !1015, file: !202, line: 483, column: 9)
!1066 = !DILocation(line: 483, column: 11, scope: !1065, inlinedAt: !1052, atomGroup: 7, atomRank: 1)
!1067 = !DILocation(line: 484, column: 31, scope: !1068, inlinedAt: !1052)
!1068 = distinct !DILexicalBlock(scope: !1065, file: !202, line: 483, column: 17)
!1069 = !DILocation(line: 484, column: 31, scope: !1068, inlinedAt: !1052, atomGroup: 8, atomRank: 2)
!1070 = !DILocation(line: 484, column: 26, scope: !1068, inlinedAt: !1052, atomGroup: 8, atomRank: 1)
!1071 = !DILocation(line: 485, column: 12, scope: !1068, inlinedAt: !1052)
!1072 = !DILocation(line: 485, column: 18, scope: !1068, inlinedAt: !1052, atomGroup: 9, atomRank: 1)
!1073 = !DILocation(line: 486, column: 17, scope: !1068, inlinedAt: !1052, atomGroup: 10, atomRank: 1)
!1074 = !DILocation(line: 487, column: 17, scope: !1068, inlinedAt: !1052, atomGroup: 11, atomRank: 1)
!1075 = !DILocation(line: 488, column: 5, scope: !1068, inlinedAt: !1052)
!1076 = !DILocation(line: 186, column: 12, scope: !953)
!1077 = !DILocation(line: 186, column: 5, scope: !953)
!1078 = !DILocation(line: 187, column: 1, scope: !953, atomGroup: 5, atomRank: 1)
!1079 = !DILocation(line: 0, scope: !983)
!1080 = !DILocation(line: 893, column: 45, scope: !988)
!1081 = !DILocation(line: 893, column: 43, scope: !988, atomGroup: 1, atomRank: 2)
!1082 = !DILocation(line: 893, column: 43, scope: !988, atomGroup: 1, atomRank: 1)
!1083 = !DILocation(line: 893, column: 66, scope: !988, atomGroup: 2, atomRank: 1)
!1084 = !DILocation(line: 893, column: 56, scope: !988)
!1085 = !DILocation(line: 893, column: 69, scope: !983, atomGroup: 3, atomRank: 1)
!1086 = !DISubprogram(name: "EftEmit_TermState", scope: !202, file: !202, line: 63, type: !762, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1087 = !DILocation(line: 0, scope: !1015)
!1088 = !DILocation(line: 475, column: 9, scope: !1054)
!1089 = !DILocation(line: 475, column: 18, scope: !1054, atomGroup: 1, atomRank: 2)
!1090 = !DILocation(line: 475, column: 18, scope: !1054, atomGroup: 1, atomRank: 1)
!1091 = !DILocation(line: 478, column: 21, scope: !1015, atomGroup: 3, atomRank: 2)
!1092 = !DILocation(line: 479, column: 13, scope: !1059, atomGroup: 4, atomRank: 2)
!1093 = !DILocation(line: 479, column: 13, scope: !1059, atomGroup: 4, atomRank: 1)
!1094 = !DILocation(line: 482, column: 14, scope: !1015)
!1095 = !DILocation(line: 482, column: 9, scope: !1015)
!1096 = !DILocation(line: 482, column: 9, scope: !1015, atomGroup: 6, atomRank: 2)
!1097 = !DILocation(line: 483, column: 11, scope: !1065, atomGroup: 7, atomRank: 2)
!1098 = !DILocation(line: 483, column: 11, scope: !1065, atomGroup: 7, atomRank: 1)
!1099 = !DILocation(line: 484, column: 31, scope: !1068)
!1100 = !DILocation(line: 484, column: 31, scope: !1068, atomGroup: 8, atomRank: 2)
!1101 = !DILocation(line: 484, column: 26, scope: !1068, atomGroup: 8, atomRank: 1)
!1102 = !DILocation(line: 485, column: 12, scope: !1068)
!1103 = !DILocation(line: 485, column: 18, scope: !1068, atomGroup: 9, atomRank: 1)
!1104 = !DILocation(line: 486, column: 17, scope: !1068, atomGroup: 10, atomRank: 1)
!1105 = !DILocation(line: 487, column: 17, scope: !1068, atomGroup: 11, atomRank: 1)
!1106 = !DILocation(line: 488, column: 5, scope: !1068)
!1107 = !DILocation(line: 490, column: 1, scope: !1015, atomGroup: 13, atomRank: 1)
!1108 = !DISubprogram(name: "memset", scope: !202, file: !202, line: 35, type: !1109, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1109 = !DISubroutineType(types: !1110)
!1110 = !{!5, !5, !7, !10}
!1111 = !DISubprogram(name: "EftEmit_GetFlagsFromReq", scope: !202, file: !202, line: 64, type: !1112, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1112 = !DISubroutineType(types: !1113)
!1113 = !{!7, !764, !5, !7, !7, !7, !7, !7}
!1114 = !DISubprogram(name: "EftEmit_GetResetFlags", scope: !202, file: !202, line: 65, type: !1115, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1115 = !DISubroutineType(types: !1116)
!1116 = !{!7, !764, !5, !7, !7}
!1117 = !DISubprogram(name: "EftEmit_SpawnOwn", scope: !202, file: !202, line: 66, type: !1118, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1118 = !DISubroutineType(types: !1119)
!1119 = !{null, !764, !5, !5, !5, !5, !7, !7, !7, !38}
!1120 = distinct !DISubprogram(name: "EftDisc_AddHit", scope: !202, file: !202, line: 237, type: !711, scopeLine: 237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1121, keyInstructions: true)
!1121 = !{!1122, !1123, !1144, !1145, !1146, !1147, !1148}
!1122 = !DILocalVariable(name: "task", arg: 1, scope: !1120, file: !202, line: 237, type: !333)
!1123 = !DILocalVariable(name: "rec", scope: !1120, file: !202, line: 238, type: !1124)
!1124 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1125, size: 32)
!1125 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPHitRec", file: !202, line: 86, baseType: !1126)
!1126 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPHitRec", file: !202, line: 71, size: 896, elements: !1127)
!1127 = !{!1128, !1129, !1130, !1131, !1132, !1133, !1134, !1135, !1136, !1137, !1138, !1140, !1141, !1142}
!1128 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1126, file: !202, line: 72, baseType: !7, size: 32)
!1129 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1126, file: !202, line: 73, baseType: !7, size: 32, offset: 32)
!1130 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !1126, file: !202, line: 74, baseType: !7, size: 32, offset: 64)
!1131 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !1126, file: !202, line: 75, baseType: !7, size: 32, offset: 96)
!1132 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1126, file: !202, line: 76, baseType: !108, size: 128, align: 128, offset: 128)
!1133 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1126, file: !202, line: 77, baseType: !108, size: 128, align: 128, offset: 256)
!1134 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1126, file: !202, line: 78, baseType: !108, size: 128, align: 128, offset: 384)
!1135 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !1126, file: !202, line: 79, baseType: !108, size: 128, align: 128, offset: 512)
!1136 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1126, file: !202, line: 80, baseType: !7, size: 32, offset: 640)
!1137 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !1126, file: !202, line: 81, baseType: !7, size: 32, offset: 672)
!1138 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !1126, file: !202, line: 82, baseType: !1139, size: 64, offset: 704)
!1139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 64, elements: !145)
!1140 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !1126, file: !202, line: 83, baseType: !203, size: 32, offset: 768)
!1141 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !1126, file: !202, line: 84, baseType: !67, size: 32, offset: 800)
!1142 = !DIDerivedType(tag: DW_TAG_member, name: "atk", scope: !1126, file: !202, line: 85, baseType: !1143, size: 32, offset: 832)
!1143 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 32)
!1144 = !DILocalVariable(name: "w", scope: !1120, file: !202, line: 239, type: !40)
!1145 = !DILocalVariable(name: "r", scope: !1120, file: !202, line: 240, type: !38)
!1146 = !DILocalVariable(name: "a", scope: !1120, file: !202, line: 241, type: !190)
!1147 = !DILocalVariable(name: "b", scope: !1120, file: !202, line: 242, type: !190)
!1148 = !DILocalVariable(name: "src", scope: !1149, file: !202, line: 274, type: !67)
!1149 = distinct !DILexicalBlock(scope: !1150, file: !202, line: 273, column: 12)
!1150 = distinct !DILexicalBlock(scope: !1120, file: !202, line: 269, column: 9)
!1151 = !DILocation(line: 0, scope: !1120)
!1152 = !DILocation(line: 238, column: 39, scope: !1120, atomGroup: 1, atomRank: 3)
!1153 = !DILocation(line: 238, column: 39, scope: !1120, atomGroup: 1, atomRank: 2)
!1154 = !DILocation(line: 239, column: 40, scope: !1120)
!1155 = !DILocation(line: 239, column: 40, scope: !1120, atomGroup: 2, atomRank: 2)
!1156 = !DILocation(line: 244, column: 19, scope: !1120)
!1157 = !DILocation(line: 244, column: 15, scope: !1120)
!1158 = !DILocation(line: 244, column: 32, scope: !1120)
!1159 = !DILocation(line: 244, column: 24, scope: !1120)
!1160 = !DILocation(line: 244, column: 5, scope: !1120)
!1161 = !DILocation(line: 245, column: 21, scope: !1120)
!1162 = !DILocation(line: 245, column: 15, scope: !1120)
!1163 = !DILocation(line: 245, column: 36, scope: !1120)
!1164 = !DILocation(line: 245, column: 28, scope: !1120)
!1165 = !DILocation(line: 245, column: 5, scope: !1120)
!1166 = !DILocation(line: 246, column: 21, scope: !1120)
!1167 = !DILocation(line: 246, column: 15, scope: !1120)
!1168 = !DILocation(line: 246, column: 5, scope: !1120)
!1169 = !DILocation(line: 247, column: 21, scope: !1120)
!1170 = !DILocation(line: 247, column: 15, scope: !1120)
!1171 = !DILocation(line: 247, column: 5, scope: !1120)
!1172 = !DILocation(line: 248, column: 21, scope: !1120)
!1173 = !DILocation(line: 248, column: 15, scope: !1120)
!1174 = !DILocation(line: 248, column: 31, scope: !1120)
!1175 = !DILocation(line: 248, column: 27, scope: !1120)
!1176 = !DILocation(line: 248, column: 5, scope: !1120)
!1177 = !DILocation(line: 249, column: 17, scope: !1120, atomGroup: 3, atomRank: 2)
!1178 = !DILocation(line: 249, column: 10, scope: !1120)
!1179 = !DILocation(line: 249, column: 15, scope: !1120, atomGroup: 3, atomRank: 1)
!1180 = !DILocation(line: 250, column: 10, scope: !1120)
!1181 = !DILocation(line: 250, column: 16, scope: !1120, atomGroup: 4, atomRank: 1)
!1182 = !DILocation(line: 251, column: 25, scope: !1120)
!1183 = !DILocation(line: 251, column: 25, scope: !1120, atomGroup: 5, atomRank: 3)
!1184 = !DILocation(line: 251, column: 18, scope: !1120, atomGroup: 5, atomRank: 2)
!1185 = !DILocation(line: 251, column: 16, scope: !1120, atomGroup: 5, atomRank: 1)
!1186 = !DILocation(line: 252, column: 20, scope: !1120)
!1187 = !DILocation(line: 252, column: 20, scope: !1120, atomGroup: 6, atomRank: 3)
!1188 = !DILocation(line: 0, scope: !1189)
!1189 = distinct !DILexicalBlock(scope: !1120, file: !202, line: 252, column: 26)
!1190 = !DILocation(line: 252, column: 5, scope: !1120, atomGroup: 6, atomRank: 1)
!1191 = !DILocation(line: 269, column: 14, scope: !1150)
!1192 = !DILocation(line: 269, column: 20, scope: !1150)
!1193 = !DILocation(line: 269, column: 20, scope: !1150, atomGroup: 17, atomRank: 2)
!1194 = !DILocation(line: 269, column: 9, scope: !1150, atomGroup: 17, atomRank: 1)
!1195 = !DILocation(line: 270, column: 14, scope: !1196)
!1196 = distinct !DILexicalBlock(scope: !1150, file: !202, line: 269, column: 31)
!1197 = !DILocation(line: 270, column: 18, scope: !1196, atomGroup: 18, atomRank: 1)
!1198 = !DILocation(line: 271, column: 14, scope: !1196)
!1199 = !DILocation(line: 271, column: 19, scope: !1196, atomGroup: 19, atomRank: 1)
!1200 = !DILocation(line: 272, column: 20, scope: !1196)
!1201 = !DILocation(line: 272, column: 26, scope: !1196, atomGroup: 20, atomRank: 2)
!1202 = !DILocation(line: 273, column: 5, scope: !1196)
!1203 = !DILocation(line: 244, column: 28, scope: !1120)
!1204 = !DILocation(line: 274, column: 47, scope: !1149, atomGroup: 21, atomRank: 2)
!1205 = !DILocation(line: 0, scope: !1149)
!1206 = !DILocation(line: 276, column: 20, scope: !1207)
!1207 = distinct !DILexicalBlock(scope: !1149, file: !202, line: 276, column: 13)
!1208 = !DILocation(line: 276, column: 25, scope: !1207)
!1209 = !DILocation(line: 276, column: 31, scope: !1207)
!1210 = !DILocation(line: 276, column: 31, scope: !1207, atomGroup: 22, atomRank: 2)
!1211 = !DILocation(line: 276, column: 13, scope: !1207, atomGroup: 22, atomRank: 1)
!1212 = !DILocation(line: 279, column: 14, scope: !1149)
!1213 = !DILocation(line: 279, column: 18, scope: !1149, atomGroup: 24, atomRank: 1)
!1214 = !DILocation(line: 280, column: 14, scope: !1149)
!1215 = !DILocation(line: 280, column: 19, scope: !1149, atomGroup: 25, atomRank: 1)
!1216 = !DILocation(line: 281, column: 38, scope: !1149)
!1217 = !DILocation(line: 281, column: 35, scope: !1149)
!1218 = !DILocation(line: 281, column: 13, scope: !1149)
!1219 = !DILocation(line: 281, column: 44, scope: !1149, atomGroup: 26, atomRank: 2)
!1220 = !DILocation(line: 282, column: 20, scope: !1221)
!1221 = distinct !DILexicalBlock(scope: !1149, file: !202, line: 282, column: 13)
!1222 = !DILocation(line: 282, column: 28, scope: !1221, atomGroup: 27, atomRank: 2)
!1223 = !DILocation(line: 282, column: 28, scope: !1221, atomGroup: 27, atomRank: 1)
!1224 = !DILocation(line: 283, column: 18, scope: !1225)
!1225 = distinct !DILexicalBlock(scope: !1221, file: !202, line: 282, column: 34)
!1226 = !DILocation(line: 283, column: 24, scope: !1225)
!1227 = !DILocation(line: 283, column: 24, scope: !1225, atomGroup: 28, atomRank: 2)
!1228 = !DILocation(line: 283, column: 24, scope: !1225, atomGroup: 28, atomRank: 1)
!1229 = !DILocation(line: 284, column: 9, scope: !1225)
!1230 = !DILocation(line: 0, scope: !1150)
!1231 = !DILocation(line: 286, column: 9, scope: !1120, atomGroup: 29, atomRank: 3)
!1232 = !DILocation(line: 287, column: 9, scope: !1120, atomGroup: 30, atomRank: 3)
!1233 = !DILocation(line: 288, column: 5, scope: !1120)
!1234 = !DILocation(line: 289, column: 5, scope: !1120)
!1235 = !DILocation(line: 290, column: 5, scope: !1120)
!1236 = !DILocation(line: 291, column: 5, scope: !1120)
!1237 = !DILocation(line: 292, column: 1, scope: !1120)
!1238 = !DILocation(line: 292, column: 1, scope: !1120, atomGroup: 31, atomRank: 1)
!1239 = !DISubprogram(name: "EftHit_GetNew", scope: !202, file: !202, line: 88, type: !1240, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1240 = !DISubroutineType(types: !1241)
!1241 = !{!1242}
!1242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1125, size: 64)
!1243 = !DISubprogram(name: "Vec4_Copy", scope: !202, file: !202, line: 41, type: !1244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1244 = !DISubroutineType(types: !1245)
!1245 = !{null, !5, !5}
!1246 = !DISubprogram(name: "EftEmit_GetTrailWidth", scope: !202, file: !202, line: 68, type: !1247, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1247 = !DISubroutineType(types: !1248)
!1248 = !{!38, !5}
!1249 = !DISubprogram(name: "EftHitArena_AllocSphere", scope: !202, file: !202, line: 90, type: !1250, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1250 = !DISubroutineType(types: !1251)
!1251 = !{!5}
!1252 = !DISubprogram(name: "ColSphere_Set", scope: !202, file: !202, line: 92, type: !1253, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1253 = !DISubroutineType(types: !1254)
!1254 = !{null, !5, !5, !38}
!1255 = !DISubprogram(name: "EftHit_SetShapeSpheres", scope: !202, file: !202, line: 91, type: !1256, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1256 = !DISubroutineType(types: !1257)
!1257 = !{null, !1242, !5, !5}
!1258 = !DISubprogram(name: "EftHit_Add", scope: !202, file: !202, line: 89, type: !1259, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1259 = !DISubroutineType(types: !1260)
!1260 = !{null, !1242}
!1261 = distinct !DISubprogram(name: "EftDisc_SetHeldAtk", scope: !202, file: !202, line: 295, type: !1262, scopeLine: 295, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1265, keyInstructions: true)
!1262 = !DISubroutineType(types: !1263)
!1263 = !{null, !333, !1264}
!1264 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 64)
!1265 = !{!1266, !1267, !1268, !1269, !1270}
!1266 = !DILocalVariable(name: "task", arg: 1, scope: !1261, file: !202, line: 295, type: !333)
!1267 = !DILocalVariable(name: "atk", arg: 2, scope: !1261, file: !202, line: 295, type: !1264)
!1268 = !DILocalVariable(name: "n", scope: !1261, file: !202, line: 296, type: !1036)
!1269 = !DILocalVariable(name: "t", scope: !1261, file: !202, line: 297, type: !203)
!1270 = !DILocalVariable(name: "w", scope: !1261, file: !202, line: 298, type: !40)
!1271 = !DILocation(line: 0, scope: !1261)
!1272 = !DILocation(line: 300, column: 9, scope: !1273)
!1273 = distinct !DILexicalBlock(scope: !1261, file: !202, line: 300, column: 9)
!1274 = !DILocation(line: 300, column: 18, scope: !1273, atomGroup: 1, atomRank: 2)
!1275 = !DILocation(line: 300, column: 18, scope: !1273, atomGroup: 1, atomRank: 1)
!1276 = !DILocation(line: 303, column: 19, scope: !1261)
!1277 = !DILocation(line: 303, column: 24, scope: !1261)
!1278 = !DILocation(line: 303, column: 34, scope: !1261)
!1279 = !DILocation(line: 303, column: 9, scope: !1261)
!1280 = !DILocation(line: 303, column: 9, scope: !1261, atomGroup: 3, atomRank: 2)
!1281 = !DILocation(line: 304, column: 11, scope: !1282, atomGroup: 4, atomRank: 2)
!1282 = distinct !DILexicalBlock(scope: !1261, file: !202, line: 304, column: 9)
!1283 = !DILocation(line: 304, column: 11, scope: !1282, atomGroup: 4, atomRank: 1)
!1284 = !DILocation(line: 307, column: 12, scope: !1261, atomGroup: 6, atomRank: 2)
!1285 = !DILocation(line: 308, column: 11, scope: !1286, atomGroup: 7, atomRank: 2)
!1286 = distinct !DILexicalBlock(scope: !1261, file: !202, line: 308, column: 9)
!1287 = !DILocation(line: 308, column: 11, scope: !1286, atomGroup: 7, atomRank: 1)
!1288 = !DILocation(line: 311, column: 12, scope: !1261)
!1289 = !DILocation(line: 311, column: 12, scope: !1261, atomGroup: 9, atomRank: 2)
!1290 = !DILocation(line: 312, column: 11, scope: !1291, atomGroup: 10, atomRank: 2)
!1291 = distinct !DILexicalBlock(scope: !1261, file: !202, line: 312, column: 9)
!1292 = !DILocation(line: 312, column: 11, scope: !1291, atomGroup: 10, atomRank: 1)
!1293 = !DILocation(line: 315, column: 12, scope: !1294)
!1294 = distinct !DILexicalBlock(scope: !1261, file: !202, line: 315, column: 9)
!1295 = !DILocation(line: 315, column: 18, scope: !1294)
!1296 = !DILocation(line: 315, column: 18, scope: !1294, atomGroup: 12, atomRank: 2)
!1297 = !DILocation(line: 315, column: 18, scope: !1294, atomGroup: 12, atomRank: 1)
!1298 = !DILocation(line: 316, column: 12, scope: !1299)
!1299 = distinct !DILexicalBlock(scope: !1294, file: !202, line: 315, column: 28)
!1300 = !DILocation(line: 316, column: 18, scope: !1299, atomGroup: 13, atomRank: 1)
!1301 = !DILocation(line: 317, column: 5, scope: !1299)
!1302 = !DILocation(line: 318, column: 1, scope: !1261, atomGroup: 14, atomRank: 1)
!1303 = distinct !DISubprogram(name: "EftDisc_SetTex", scope: !202, file: !202, line: 321, type: !1304, scopeLine: 321, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1307, keyInstructions: true)
!1304 = !DISubroutineType(types: !1305)
!1305 = !{null, !335, !1306, !7, !7}
!1306 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!1307 = !{!1308, !1309, !1310, !1311}
!1308 = !DILocalVariable(name: "w", arg: 1, scope: !1303, file: !202, line: 321, type: !335)
!1309 = !DILocalVariable(name: "tex", arg: 2, scope: !1303, file: !202, line: 321, type: !1306)
!1310 = !DILocalVariable(name: "a", arg: 3, scope: !1303, file: !202, line: 321, type: !7)
!1311 = !DILocalVariable(name: "b", arg: 4, scope: !1303, file: !202, line: 321, type: !7)
!1312 = !DILocation(line: 0, scope: !1303)
!1313 = !DILocation(line: 322, column: 19, scope: !1303, atomGroup: 1, atomRank: 2)
!1314 = !DILocation(line: 322, column: 12, scope: !1303)
!1315 = !DILocation(line: 322, column: 17, scope: !1303, atomGroup: 1, atomRank: 1)
!1316 = !DILocation(line: 323, column: 14, scope: !1303, atomGroup: 2, atomRank: 2)
!1317 = !DILocation(line: 323, column: 12, scope: !1303, atomGroup: 2, atomRank: 1)
!1318 = !DILocation(line: 324, column: 8, scope: !1303)
!1319 = !DILocation(line: 324, column: 15, scope: !1303)
!1320 = !DILocation(line: 324, column: 15, scope: !1303, atomGroup: 3, atomRank: 1)
!1321 = !DILocation(line: 325, column: 8, scope: !1303)
!1322 = !DILocation(line: 325, column: 15, scope: !1303)
!1323 = !DILocation(line: 325, column: 15, scope: !1303, atomGroup: 4, atomRank: 1)
!1324 = !DILocation(line: 326, column: 1, scope: !1303, atomGroup: 5, atomRank: 1)
!1325 = distinct !DISubprogram(name: "EftDisc_Home", scope: !202, file: !202, line: 334, type: !1326, scopeLine: 334, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1329, keyInstructions: true)
!1326 = !DISubroutineType(types: !1327)
!1327 = !{null, !1328, !1328, !1328, !7, !38, !38, !38}
!1328 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 64)
!1329 = !{!1330, !1331, !1332, !1333, !1334, !1335, !1336, !1337, !1338, !1339, !1340, !1341, !1342, !1343, !1344, !1345, !1346, !1347, !1348, !1349, !1350}
!1330 = !DILocalVariable(name: "out", arg: 1, scope: !1325, file: !202, line: 334, type: !1328)
!1331 = !DILocalVariable(name: "pos", arg: 2, scope: !1325, file: !202, line: 334, type: !1328)
!1332 = !DILocalVariable(name: "dir", arg: 3, scope: !1325, file: !202, line: 334, type: !1328)
!1333 = !DILocalVariable(name: "objId", arg: 4, scope: !1325, file: !202, line: 334, type: !7)
!1334 = !DILocalVariable(name: "speed", arg: 5, scope: !1325, file: !202, line: 334, type: !38)
!1335 = !DILocalVariable(name: "maxTurn", arg: 6, scope: !1325, file: !202, line: 334, type: !38)
!1336 = !DILocalVariable(name: "bank", arg: 7, scope: !1325, file: !202, line: 334, type: !38)
!1337 = !DILocalVariable(name: "target", scope: !1325, file: !202, line: 335, type: !108)
!1338 = !DILocalVariable(name: "move", scope: !1325, file: !202, line: 336, type: !108)
!1339 = !DILocalVariable(name: "lead", scope: !1325, file: !202, line: 337, type: !108)
!1340 = !DILocalVariable(name: "newDir", scope: !1325, file: !202, line: 338, type: !108)
!1341 = !DILocalVariable(name: "cur", scope: !1325, file: !202, line: 339, type: !108)
!1342 = !DILocalVariable(name: "to", scope: !1325, file: !202, line: 340, type: !108)
!1343 = !DILocalVariable(name: "axis", scope: !1325, file: !202, line: 341, type: !108)
!1344 = !DILocalVariable(name: "opp", scope: !1325, file: !202, line: 342, type: !7)
!1345 = !DILocalVariable(name: "frames", scope: !1325, file: !202, line: 343, type: !38)
!1346 = !DILocalVariable(name: "t", scope: !1325, file: !202, line: 344, type: !38)
!1347 = !DILocalVariable(name: "d", scope: !1325, file: !202, line: 345, type: !38)
!1348 = !DILocalVariable(name: "angle", scope: !1325, file: !202, line: 346, type: !38)
!1349 = !DILocalVariable(name: "k", scope: !1325, file: !202, line: 347, type: !38)
!1350 = !DILocalVariable(name: "c", scope: !1325, file: !202, line: 348, type: !38)
!1351 = distinct !DIAssignID()
!1352 = !DILocation(line: 0, scope: !1325)
!1353 = distinct !DIAssignID()
!1354 = distinct !DIAssignID()
!1355 = distinct !DIAssignID()
!1356 = distinct !DIAssignID()
!1357 = distinct !DIAssignID()
!1358 = distinct !DIAssignID()
!1359 = !DILocation(line: 335, column: 5, scope: !1325)
!1360 = !DILocation(line: 336, column: 5, scope: !1325)
!1361 = !DILocation(line: 337, column: 5, scope: !1325)
!1362 = !DILocation(line: 338, column: 5, scope: !1325)
!1363 = !DILocation(line: 339, column: 5, scope: !1325)
!1364 = !DILocation(line: 340, column: 5, scope: !1325)
!1365 = !DILocation(line: 341, column: 5, scope: !1325)
!1366 = !DILocation(line: 342, column: 15, scope: !1325, atomGroup: 1, atomRank: 2)
!1367 = !DILocation(line: 350, column: 5, scope: !1325)
!1368 = !DILocation(line: 351, column: 10, scope: !1369)
!1369 = distinct !DILexicalBlock(scope: !1325, file: !202, line: 351, column: 9)
!1370 = !DILocation(line: 351, column: 10, scope: !1369, atomGroup: 2, atomRank: 2)
!1371 = !DILocation(line: 351, column: 9, scope: !1369, atomGroup: 2, atomRank: 1)
!1372 = !DILocation(line: 352, column: 9, scope: !1373)
!1373 = distinct !DILexicalBlock(scope: !1369, file: !202, line: 351, column: 40)
!1374 = !DILocation(line: 353, column: 9, scope: !1373, atomGroup: 3, atomRank: 1)
!1375 = !DILocation(line: 355, column: 5, scope: !1325)
!1376 = !DILocation(line: 356, column: 5, scope: !1325)
!1377 = !DILocation(line: 357, column: 25, scope: !1325)
!1378 = !DILocation(line: 357, column: 14, scope: !1325)
!1379 = !DILocation(line: 357, column: 45, scope: !1325, atomGroup: 4, atomRank: 2)
!1380 = !DILocation(line: 359, column: 15, scope: !1381, atomGroup: 6, atomRank: 2)
!1381 = distinct !DILexicalBlock(scope: !1325, file: !202, line: 359, column: 9)
!1382 = !DILocation(line: 359, column: 15, scope: !1381, atomGroup: 6, atomRank: 1)
!1383 = !DILocation(line: 362, column: 5, scope: !1325)
!1384 = !DILocation(line: 363, column: 36, scope: !1325)
!1385 = !DILocation(line: 363, column: 5, scope: !1325)
!1386 = !DILocation(line: 364, column: 5, scope: !1325)
!1387 = !DILocation(line: 365, column: 5, scope: !1325)
!1388 = !DILocation(line: 366, column: 5, scope: !1325)
!1389 = !DILocation(line: 367, column: 5, scope: !1325)
!1390 = !DILocation(line: 368, column: 9, scope: !1325, atomGroup: 8, atomRank: 2)
!1391 = !DILocation(line: 370, column: 11, scope: !1392, atomGroup: 10, atomRank: 2)
!1392 = distinct !DILexicalBlock(scope: !1325, file: !202, line: 370, column: 9)
!1393 = !DILocation(line: 370, column: 11, scope: !1392, atomGroup: 10, atomRank: 1)
!1394 = !DILocation(line: 371, column: 15, scope: !1395, atomGroup: 11, atomRank: 2)
!1395 = distinct !DILexicalBlock(scope: !1396, file: !202, line: 371, column: 13)
!1396 = distinct !DILexicalBlock(scope: !1392, file: !202, line: 370, column: 21)
!1397 = !DILocation(line: 371, column: 15, scope: !1395, atomGroup: 11, atomRank: 1)
!1398 = !DILocation(line: 374, column: 17, scope: !1396, atomGroup: 13, atomRank: 2)
!1399 = !DILocation(line: 375, column: 20, scope: !1400, atomGroup: 14, atomRank: 2)
!1400 = distinct !DILexicalBlock(scope: !1396, file: !202, line: 375, column: 13)
!1401 = !DILocation(line: 375, column: 20, scope: !1400, atomGroup: 14, atomRank: 1)
!1402 = !DILocation(line: 376, column: 29, scope: !1403)
!1403 = distinct !DILexicalBlock(scope: !1400, file: !202, line: 375, column: 37)
!1404 = !DILocation(line: 376, column: 19, scope: !1403, atomGroup: 15, atomRank: 2)
!1405 = !DILocation(line: 377, column: 9, scope: !1403)
!1406 = !DILocation(line: 0, scope: !1396)
!1407 = !DILocation(line: 378, column: 21, scope: !1396, atomGroup: 17, atomRank: 2)
!1408 = !DILocation(line: 378, column: 13, scope: !1396, atomGroup: 17, atomRank: 1)
!1409 = !DILocation(line: 379, column: 9, scope: !1396)
!1410 = !DILocation(line: 380, column: 9, scope: !1396)
!1411 = !DILocation(line: 381, column: 18, scope: !1396)
!1412 = !DILocation(line: 381, column: 25, scope: !1396)
!1413 = !DILocation(line: 381, column: 20, scope: !1396)
!1414 = !DILocation(line: 381, column: 33, scope: !1396)
!1415 = !DILocation(line: 381, column: 40, scope: !1396)
!1416 = !DILocation(line: 381, column: 35, scope: !1396)
!1417 = !DILocation(line: 381, column: 27, scope: !1396)
!1418 = !DILocation(line: 381, column: 43, scope: !1396, atomGroup: 18, atomRank: 2)
!1419 = !DILocation(line: 383, column: 13, scope: !1396, atomGroup: 22, atomRank: 2)
!1420 = !DILocation(line: 384, column: 27, scope: !1396, atomGroup: 23, atomRank: 2)
!1421 = !DILocation(line: 385, column: 57, scope: !1396)
!1422 = !DILocation(line: 385, column: 9, scope: !1396)
!1423 = !DILocation(line: 386, column: 9, scope: !1396)
!1424 = !DILocation(line: 387, column: 5, scope: !1396)
!1425 = !DILocation(line: 388, column: 9, scope: !1426)
!1426 = distinct !DILexicalBlock(scope: !1392, file: !202, line: 387, column: 12)
!1427 = !DILocation(line: 390, column: 5, scope: !1325)
!1428 = !DILocation(line: 391, column: 1, scope: !1325)
!1429 = !DILocation(line: 391, column: 1, scope: !1325, atomGroup: 24, atomRank: 1)
!1430 = !DISubprogram(name: "BtlCharApi_GetOpponentObjId", scope: !202, file: !202, line: 56, type: !1016, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1431 = !DISubprogram(name: "Vec3_Normalize", scope: !202, file: !202, line: 47, type: !1432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1432 = !DISubroutineType(types: !1433)
!1433 = !{null, !1328, !1328}
!1434 = !DISubprogram(name: "BtlCharApi_IsLockedOn", scope: !202, file: !202, line: 57, type: !1016, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1435 = !DISubprogram(name: "Vec4_Sub", scope: !202, file: !202, line: 43, type: !1436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1436 = !DISubroutineType(types: !1437)
!1437 = !{null, !1328, !1328, !1328}
!1438 = !DISubprogram(name: "Vec3_Dot", scope: !202, file: !202, line: 49, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1439 = !DISubroutineType(types: !1440)
!1440 = !{!38, !1328, !1328}
!1441 = !DISubprogram(name: "BtlCharApi_GetFrameMove", scope: !202, file: !202, line: 59, type: !1442, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1442 = !DISubroutineType(types: !1443)
!1443 = !{null, !7, !1328}
!1444 = !DISubprogram(name: "Vec4_Scale", scope: !202, file: !202, line: 44, type: !1445, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1445 = !DISubroutineType(types: !1446)
!1446 = !{null, !1328, !1328, !38}
!1447 = !DISubprogram(name: "Vec4_Add", scope: !202, file: !202, line: 42, type: !1436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1448 = !DISubprogram(name: "Port_acosf", scope: !202, file: !202, line: 37, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1449 = !DISubprogram(name: "Vec3_Cross", scope: !202, file: !202, line: 48, type: !1436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1450 = distinct !DISubprogram(name: "EftDisc_RotateAboutAxis", scope: !202, file: !202, line: 394, type: !1451, scopeLine: 394, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1453, keyInstructions: true)
!1451 = !DISubroutineType(types: !1452)
!1452 = !{null, !1328, !1328, !1328, !38}
!1453 = !{!1454, !1455, !1456, !1457, !1458, !1459, !1460, !1461, !1462, !1463, !1465, !1466}
!1454 = !DILocalVariable(name: "out", arg: 1, scope: !1450, file: !202, line: 394, type: !1328)
!1455 = !DILocalVariable(name: "v", arg: 2, scope: !1450, file: !202, line: 394, type: !1328)
!1456 = !DILocalVariable(name: "axis", arg: 3, scope: !1450, file: !202, line: 394, type: !1328)
!1457 = !DILocalVariable(name: "angle", arg: 4, scope: !1450, file: !202, line: 394, type: !38)
!1458 = !DILocalVariable(name: "a", scope: !1450, file: !202, line: 395, type: !108)
!1459 = !DILocalVariable(name: "b", scope: !1450, file: !202, line: 396, type: !108)
!1460 = !DILocalVariable(name: "c", scope: !1450, file: !202, line: 397, type: !108)
!1461 = !DILocalVariable(name: "cs", scope: !1450, file: !202, line: 398, type: !38)
!1462 = !DILocalVariable(name: "sn", scope: !1450, file: !202, line: 399, type: !38)
!1463 = !DILocalVariable(name: "__r2l1", scope: !1464, file: !202, line: 404, type: !39)
!1464 = distinct !DILexicalBlock(scope: !1450, file: !202, line: 404, column: 6)
!1465 = !DILocalVariable(name: "__r2l2", scope: !1464, file: !202, line: 404, type: !1328)
!1466 = !DILocalVariable(name: "__r2l3", scope: !1464, file: !202, line: 404, type: !1328)
!1467 = distinct !DIAssignID()
!1468 = !DILocation(line: 0, scope: !1450)
!1469 = distinct !DIAssignID()
!1470 = distinct !DIAssignID()
!1471 = !DILocation(line: 395, column: 5, scope: !1450)
!1472 = !DILocation(line: 396, column: 5, scope: !1450)
!1473 = !DILocation(line: 397, column: 5, scope: !1450)
!1474 = !DILocation(line: 398, column: 14, scope: !1450, atomGroup: 1, atomRank: 2)
!1475 = !DILocation(line: 399, column: 14, scope: !1450, atomGroup: 2, atomRank: 2)
!1476 = !DILocation(line: 401, column: 5, scope: !1450)
!1477 = !DILocation(line: 402, column: 5, scope: !1450)
!1478 = !DILocation(line: 403, column: 5, scope: !1450)
!1479 = !DILocation(line: 404, column: 30, scope: !1464)
!1480 = !DILocation(line: 404, column: 65, scope: !1464)
!1481 = !DILocation(line: 404, column: 48, scope: !1464, atomGroup: 3, atomRank: 2)
!1482 = !DILocation(line: 0, scope: !1464)
!1483 = !DILocation(line: 404, column: 129, scope: !1464)
!1484 = !DILocation(line: 405, column: 5, scope: !1450)
!1485 = !DILocation(line: 406, column: 5, scope: !1450)
!1486 = !DILocation(line: 407, column: 17, scope: !1450)
!1487 = !DILocation(line: 407, column: 17, scope: !1450, atomGroup: 6, atomRank: 2)
!1488 = !DILocation(line: 407, column: 10, scope: !1450)
!1489 = !DILocation(line: 407, column: 12, scope: !1450, atomGroup: 6, atomRank: 1)
!1490 = !DILocation(line: 408, column: 1, scope: !1450)
!1491 = !DILocation(line: 408, column: 1, scope: !1450, atomGroup: 7, atomRank: 1)
!1492 = !DISubprogram(name: "Port_cosf", scope: !202, file: !202, line: 38, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1493 = !DISubprogram(name: "Port_sinf", scope: !202, file: !202, line: 39, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1494 = !DISubprogram(name: "Vec3_Scale", scope: !202, file: !202, line: 46, type: !1445, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1495 = !DISubprogram(name: "Vec3_Add", scope: !202, file: !202, line: 45, type: !1436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1496 = distinct !DISubprogram(name: "EftDisc_StepTex", scope: !202, file: !202, line: 411, type: !1497, scopeLine: 411, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1499, keyInstructions: true)
!1497 = !DISubroutineType(types: !1498)
!1498 = !{null, !335}
!1499 = !{!1500, !1501, !1502, !1503, !1508, !1511}
!1500 = !DILocalVariable(name: "w", arg: 1, scope: !1496, file: !202, line: 411, type: !335)
!1501 = !DILocalVariable(name: "tex", scope: !1496, file: !202, line: 412, type: !45)
!1502 = !DILocalVariable(name: "arg", scope: !1496, file: !202, line: 413, type: !717)
!1503 = !DILocalVariable(name: "bit", scope: !1504, file: !202, line: 417, type: !7)
!1504 = distinct !DILexicalBlock(scope: !1505, file: !202, line: 416, column: 28)
!1505 = distinct !DILexicalBlock(scope: !1506, file: !202, line: 416, column: 13)
!1506 = distinct !DILexicalBlock(scope: !1507, file: !202, line: 415, column: 19)
!1507 = distinct !DILexicalBlock(scope: !1496, file: !202, line: 415, column: 9)
!1508 = !DILocalVariable(name: "lo", scope: !1509, file: !202, line: 420, type: !55)
!1509 = distinct !DILexicalBlock(scope: !1510, file: !202, line: 419, column: 40)
!1510 = distinct !DILexicalBlock(scope: !1504, file: !202, line: 419, column: 17)
!1511 = !DILocalVariable(name: "hi", scope: !1509, file: !202, line: 421, type: !55)
!1512 = !DILocation(line: 0, scope: !1496)
!1513 = !DILocation(line: 412, column: 42, scope: !1496, atomGroup: 1, atomRank: 2)
!1514 = !DILocation(line: 415, column: 13, scope: !1507, atomGroup: 3, atomRank: 2)
!1515 = !DILocation(line: 415, column: 13, scope: !1507, atomGroup: 3, atomRank: 1)
!1516 = !DILocation(line: 413, column: 43, scope: !1496, atomGroup: 2, atomRank: 3)
!1517 = !DILocation(line: 413, column: 39, scope: !1496, atomGroup: 2, atomRank: 2)
!1518 = !DILocation(line: 416, column: 18, scope: !1505)
!1519 = !DILocation(line: 416, column: 23, scope: !1505, atomGroup: 4, atomRank: 2)
!1520 = !DILocation(line: 416, column: 23, scope: !1505, atomGroup: 4, atomRank: 1)
!1521 = !DILocation(line: 417, column: 35, scope: !1504)
!1522 = !DILocation(line: 417, column: 28, scope: !1504)
!1523 = !DILocation(line: 417, column: 25, scope: !1504, atomGroup: 5, atomRank: 2)
!1524 = !DILocation(line: 0, scope: !1504)
!1525 = !DILocation(line: 419, column: 24, scope: !1510)
!1526 = !DILocation(line: 419, column: 32, scope: !1510)
!1527 = !DILocation(line: 419, column: 32, scope: !1510, atomGroup: 6, atomRank: 2)
!1528 = !DILocation(line: 419, column: 17, scope: !1510, atomGroup: 6, atomRank: 1)
!1529 = !DILocation(line: 420, column: 47, scope: !1509)
!1530 = !DILocation(line: 420, column: 26, scope: !1509, atomGroup: 7, atomRank: 2)
!1531 = !DILocation(line: 0, scope: !1509)
!1532 = !DILocation(line: 421, column: 46, scope: !1509)
!1533 = !DILocation(line: 421, column: 26, scope: !1509, atomGroup: 8, atomRank: 2)
!1534 = !DILocation(line: 423, column: 57, scope: !1509)
!1535 = !DILocation(line: 423, column: 51, scope: !1509, atomGroup: 9, atomRank: 2)
!1536 = !DILocation(line: 423, column: 35, scope: !1509)
!1537 = !DILocation(line: 423, column: 17, scope: !1509)
!1538 = !DILocation(line: 423, column: 46, scope: !1509, atomGroup: 9, atomRank: 1)
!1539 = !DILocation(line: 424, column: 45, scope: !1509)
!1540 = !DILocation(line: 424, column: 38, scope: !1509)
!1541 = !DILocation(line: 424, column: 35, scope: !1509)
!1542 = !DILocation(line: 424, column: 30, scope: !1509)
!1543 = !DILocation(line: 424, column: 30, scope: !1509, atomGroup: 10, atomRank: 2)
!1544 = !DILocation(line: 424, column: 30, scope: !1509, atomGroup: 10, atomRank: 1)
!1545 = !DILocation(line: 425, column: 13, scope: !1509)
!1546 = !DILocation(line: 427, column: 24, scope: !1547)
!1547 = distinct !DILexicalBlock(scope: !1548, file: !202, line: 427, column: 17)
!1548 = distinct !DILexicalBlock(scope: !1505, file: !202, line: 426, column: 16)
!1549 = !DILocation(line: 427, column: 32, scope: !1547)
!1550 = !DILocation(line: 427, column: 32, scope: !1547, atomGroup: 11, atomRank: 2)
!1551 = !DILocation(line: 427, column: 17, scope: !1547, atomGroup: 11, atomRank: 1)
!1552 = !DILocation(line: 428, column: 34, scope: !1553)
!1553 = distinct !DILexicalBlock(scope: !1547, file: !202, line: 427, column: 38)
!1554 = !DILocation(line: 428, column: 17, scope: !1553)
!1555 = !DILocation(line: 429, column: 30, scope: !1553)
!1556 = !DILocation(line: 429, column: 30, scope: !1553, atomGroup: 12, atomRank: 2)
!1557 = !DILocation(line: 429, column: 30, scope: !1553, atomGroup: 12, atomRank: 1)
!1558 = !DILocation(line: 430, column: 13, scope: !1553)
!1559 = !DILocation(line: 433, column: 1, scope: !1496, atomGroup: 13, atomRank: 1)
!1560 = !DISubprogram(name: "EftVram_AddImage", scope: !202, file: !202, line: 100, type: !1561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1561 = !DISubroutineType(types: !1562)
!1562 = !{!55, !1563, !7, !7}
!1563 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!1564 = !DISubprogram(name: "EftVram_AddClut", scope: !202, file: !202, line: 101, type: !1565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1565 = !DISubroutineType(types: !1566)
!1566 = !{!55, !1563}
!1567 = !DISubprogram(name: "EftTexSet_Keep32", scope: !202, file: !202, line: 102, type: !1568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1568 = !DISubroutineType(types: !1569)
!1569 = !{null, !5, !7, !7}
!1570 = distinct !DISubprogram(name: "EftDiscMgr_PushHeld", scope: !202, file: !202, line: 436, type: !1571, scopeLine: 436, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1573, keyInstructions: true)
!1571 = !DISubroutineType(types: !1572)
!1572 = !{!7, !333, !7, !21}
!1573 = !{!1574, !1575, !1576, !1577, !1578}
!1574 = !DILocalVariable(name: "task", arg: 1, scope: !1570, file: !202, line: 436, type: !333)
!1575 = !DILocalVariable(name: "objId", arg: 2, scope: !1570, file: !202, line: 436, type: !7)
!1576 = !DILocalVariable(name: "kind", arg: 3, scope: !1570, file: !202, line: 436, type: !21)
!1577 = !DILocalVariable(name: "mgr", scope: !1570, file: !202, line: 437, type: !1020)
!1578 = !DILocalVariable(name: "n", scope: !1570, file: !202, line: 438, type: !1036)
!1579 = !DILocation(line: 0, scope: !1570)
!1580 = !DILocation(line: 440, column: 14, scope: !1581, atomGroup: 1, atomRank: 2)
!1581 = distinct !DILexicalBlock(scope: !1570, file: !202, line: 440, column: 9)
!1582 = !DILocation(line: 440, column: 14, scope: !1581, atomGroup: 1, atomRank: 1)
!1583 = !DILocation(line: 443, column: 9, scope: !1584)
!1584 = distinct !DILexicalBlock(scope: !1570, file: !202, line: 443, column: 9)
!1585 = !DILocation(line: 443, column: 18, scope: !1584, atomGroup: 3, atomRank: 2)
!1586 = !DILocation(line: 443, column: 18, scope: !1584, atomGroup: 3, atomRank: 1)
!1587 = !DILocation(line: 446, column: 21, scope: !1570, atomGroup: 5, atomRank: 2)
!1588 = !DILocation(line: 447, column: 13, scope: !1589, atomGroup: 6, atomRank: 2)
!1589 = distinct !DILexicalBlock(scope: !1570, file: !202, line: 447, column: 9)
!1590 = !DILocation(line: 447, column: 13, scope: !1589, atomGroup: 6, atomRank: 1)
!1591 = !DILocalVariable(name: "mgr", scope: !1592, file: !202, line: 494, type: !1020)
!1592 = distinct !DISubprogram(name: "EftDiscMgr_AllocNode", scope: !202, file: !202, line: 493, type: !1593, scopeLine: 493, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1596, keyInstructions: true)
!1593 = !DISubroutineType(types: !1594)
!1594 = !{!1595}
!1595 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1037, size: 64)
!1596 = !{!1591, !1597, !1598}
!1597 = !DILocalVariable(name: "i", scope: !1592, file: !202, line: 495, type: !21)
!1598 = !DILocalVariable(name: "n", scope: !1592, file: !202, line: 496, type: !1036)
!1599 = !DILocation(line: 0, scope: !1592, inlinedAt: !1600)
!1600 = distinct !DILocation(line: 450, column: 9, scope: !1570)
!1601 = !DILocation(line: 498, column: 14, scope: !1602, inlinedAt: !1600)
!1602 = distinct !DILexicalBlock(scope: !1592, file: !202, line: 498, column: 9)
!1603 = !DILocation(line: 498, column: 21, scope: !1602, inlinedAt: !1600, atomGroup: 2, atomRank: 2)
!1604 = !DILocation(line: 498, column: 21, scope: !1602, inlinedAt: !1600, atomGroup: 2, atomRank: 1)
!1605 = !DILocation(line: 499, column: 21, scope: !1606, inlinedAt: !1600, atomGroup: 3, atomRank: 1)
!1606 = distinct !DILexicalBlock(scope: !1602, file: !202, line: 498, column: 28)
!1607 = !DILocation(line: 500, column: 5, scope: !1606, inlinedAt: !1600)
!1608 = !DILocation(line: 501, column: 14, scope: !1592, inlinedAt: !1600, atomGroup: 4, atomRank: 2)
!1609 = !DILocation(line: 502, column: 5, scope: !1592, inlinedAt: !1600)
!1610 = !DILocation(line: 503, column: 14, scope: !1611, inlinedAt: !1600, atomGroup: 5, atomRank: 2)
!1611 = distinct !DILexicalBlock(scope: !1592, file: !202, line: 502, column: 8)
!1612 = !DILocation(line: 504, column: 10, scope: !1611, inlinedAt: !1600, atomGroup: 6, atomRank: 2)
!1613 = !DILocation(line: 505, column: 15, scope: !1614, inlinedAt: !1600, atomGroup: 7, atomRank: 2)
!1614 = distinct !DILexicalBlock(scope: !1611, file: !202, line: 505, column: 13)
!1615 = !DILocation(line: 505, column: 15, scope: !1614, inlinedAt: !1600, atomGroup: 7, atomRank: 1)
!1616 = !DILocation(line: 508, column: 16, scope: !1617, inlinedAt: !1600)
!1617 = distinct !DILexicalBlock(scope: !1611, file: !202, line: 508, column: 13)
!1618 = !DILocation(line: 508, column: 22, scope: !1617, inlinedAt: !1600, atomGroup: 9, atomRank: 2)
!1619 = !DILocation(line: 508, column: 22, scope: !1617, inlinedAt: !1600, atomGroup: 9, atomRank: 1)
!1620 = !DILocation(line: 509, column: 25, scope: !1621, inlinedAt: !1600, atomGroup: 10, atomRank: 1)
!1621 = distinct !DILexicalBlock(scope: !1617, file: !202, line: 508, column: 28)
!1622 = !DILocation(line: 451, column: 11, scope: !1623, atomGroup: 180, atomRank: 1)
!1623 = distinct !DILexicalBlock(scope: !1570, file: !202, line: 451, column: 9)
!1624 = !DILocation(line: 512, column: 16, scope: !1592, inlinedAt: !1600, atomGroup: 12, atomRank: 1)
!1625 = !DILocation(line: 512, column: 5, scope: !1611, inlinedAt: !1600, atomGroup: 13, atomRank: 1)
!1626 = distinct !{!1626, !1609, !1627}
!1627 = !DILocation(line: 512, column: 30, scope: !1592, inlinedAt: !1600)
!1628 = !DILocation(line: 451, column: 11, scope: !1623, atomGroup: 9, atomRank: 2)
!1629 = !DILocation(line: 451, column: 11, scope: !1623, atomGroup: 9, atomRank: 1)
!1630 = !DILocation(line: 454, column: 15, scope: !1570, atomGroup: 11, atomRank: 2)
!1631 = !DILocation(line: 454, column: 13, scope: !1570, atomGroup: 11, atomRank: 1)
!1632 = !DILocation(line: 455, column: 8, scope: !1570)
!1633 = !DILocation(line: 455, column: 13, scope: !1570, atomGroup: 12, atomRank: 1)
!1634 = !DILocation(line: 456, column: 8, scope: !1570)
!1635 = !DILocation(line: 456, column: 14, scope: !1570)
!1636 = !DILocation(line: 457, column: 14, scope: !1637, atomGroup: 14, atomRank: 2)
!1637 = distinct !DILexicalBlock(scope: !1570, file: !202, line: 457, column: 9)
!1638 = !DILocation(line: 457, column: 14, scope: !1637, atomGroup: 14, atomRank: 1)
!1639 = !DILocation(line: 460, column: 14, scope: !1640)
!1640 = distinct !DILexicalBlock(scope: !1570, file: !202, line: 460, column: 9)
!1641 = !DILocation(line: 460, column: 9, scope: !1640)
!1642 = !DILocation(line: 460, column: 26, scope: !1640, atomGroup: 16, atomRank: 2)
!1643 = !DILocation(line: 460, column: 26, scope: !1640, atomGroup: 16, atomRank: 1)
!1644 = !DILocation(line: 461, column: 26, scope: !1645, atomGroup: 17, atomRank: 1)
!1645 = distinct !DILexicalBlock(scope: !1640, file: !202, line: 460, column: 32)
!1646 = !DILocation(line: 462, column: 14, scope: !1645)
!1647 = !DILocation(line: 462, column: 9, scope: !1645)
!1648 = !DILocation(line: 462, column: 26, scope: !1645, atomGroup: 18, atomRank: 1)
!1649 = !DILocation(line: 463, column: 5, scope: !1645)
!1650 = !DILocation(line: 464, column: 14, scope: !1651)
!1651 = distinct !DILexicalBlock(scope: !1640, file: !202, line: 463, column: 12)
!1652 = !DILocation(line: 464, column: 9, scope: !1651)
!1653 = !DILocation(line: 464, column: 27, scope: !1651)
!1654 = !DILocation(line: 464, column: 32, scope: !1651, atomGroup: 19, atomRank: 1)
!1655 = !DILocation(line: 465, column: 26, scope: !1651, atomGroup: 20, atomRank: 1)
!1656 = !DILocation(line: 468, column: 1, scope: !1570, atomGroup: 22, atomRank: 1)
!1657 = !DILocation(line: 494, column: 39, scope: !1592)
!1658 = !DILocation(line: 494, column: 49, scope: !1592, atomGroup: 1, atomRank: 2)
!1659 = !DILocation(line: 0, scope: !1592)
!1660 = !DILocation(line: 498, column: 14, scope: !1602)
!1661 = !DILocation(line: 498, column: 21, scope: !1602, atomGroup: 2, atomRank: 2)
!1662 = !DILocation(line: 498, column: 21, scope: !1602, atomGroup: 2, atomRank: 1)
!1663 = !DILocation(line: 499, column: 21, scope: !1606, atomGroup: 3, atomRank: 1)
!1664 = !DILocation(line: 500, column: 5, scope: !1606)
!1665 = !DILocation(line: 501, column: 14, scope: !1592, atomGroup: 4, atomRank: 2)
!1666 = !DILocation(line: 502, column: 5, scope: !1592)
!1667 = !DILocation(line: 503, column: 14, scope: !1611, atomGroup: 5, atomRank: 2)
!1668 = !DILocation(line: 504, column: 10, scope: !1611, atomGroup: 6, atomRank: 2)
!1669 = !DILocation(line: 505, column: 15, scope: !1614, atomGroup: 7, atomRank: 2)
!1670 = !DILocation(line: 505, column: 15, scope: !1614, atomGroup: 7, atomRank: 1)
!1671 = !DILocation(line: 508, column: 16, scope: !1617)
!1672 = !DILocation(line: 508, column: 22, scope: !1617, atomGroup: 9, atomRank: 2)
!1673 = !DILocation(line: 508, column: 22, scope: !1617, atomGroup: 9, atomRank: 1)
!1674 = !DILocation(line: 509, column: 25, scope: !1621, atomGroup: 10, atomRank: 1)
!1675 = !DILocation(line: 510, column: 20, scope: !1621, atomGroup: 11, atomRank: 2)
!1676 = !DILocation(line: 510, column: 13, scope: !1621, atomGroup: 11, atomRank: 1)
!1677 = !DILocation(line: 512, column: 16, scope: !1592, atomGroup: 12, atomRank: 1)
!1678 = !DILocation(line: 512, column: 5, scope: !1611, atomGroup: 13, atomRank: 1)
!1679 = distinct !{!1679, !1666, !1680}
!1680 = !DILocation(line: 512, column: 30, scope: !1592)
!1681 = !DILocation(line: 514, column: 1, scope: !1592, atomGroup: 15, atomRank: 1)
!1682 = distinct !DISubprogram(name: "EftDisc_SpawnHeld", scope: !202, file: !202, line: 517, type: !1683, scopeLine: 517, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1694, keyInstructions: true)
!1683 = !DISubroutineType(types: !1684)
!1684 = !{!7, !1685, !7}
!1685 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1686, size: 64)
!1686 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDiscHeldArg", file: !15, line: 136, baseType: !1687)
!1687 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDiscHeldArg", file: !15, line: 130, size: 256, elements: !1688)
!1688 = !{!1689, !1690, !1691, !1692, !1693}
!1689 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1687, file: !15, line: 131, baseType: !108, size: 128, align: 128)
!1690 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1687, file: !15, line: 132, baseType: !7, size: 32, offset: 128)
!1691 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !1687, file: !15, line: 133, baseType: !7, size: 32, offset: 160)
!1692 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !1687, file: !15, line: 134, baseType: !7, size: 32, offset: 192)
!1693 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !1687, file: !15, line: 135, baseType: !38, size: 32, offset: 224)
!1694 = !{!1695, !1696, !1697}
!1695 = !DILocalVariable(name: "a", arg: 1, scope: !1682, file: !202, line: 517, type: !1685)
!1696 = !DILocalVariable(name: "hand", arg: 2, scope: !1682, file: !202, line: 517, type: !7)
!1697 = !DILocalVariable(name: "arg", scope: !1682, file: !202, line: 518, type: !63)
!1698 = distinct !DIAssignID()
!1699 = !DILocation(line: 0, scope: !1682)
!1700 = !DILocation(line: 518, column: 5, scope: !1682)
!1701 = !DILocation(line: 520, column: 9, scope: !1702)
!1702 = distinct !DILexicalBlock(scope: !1682, file: !202, line: 520, column: 9)
!1703 = !DILocation(line: 520, column: 18, scope: !1702, atomGroup: 1, atomRank: 2)
!1704 = !DILocation(line: 520, column: 23, scope: !1702, atomGroup: 1, atomRank: 1)
!1705 = !DILocation(line: 523, column: 19, scope: !1706)
!1706 = distinct !DILexicalBlock(scope: !1682, file: !202, line: 523, column: 9)
!1707 = !DILocation(line: 523, column: 23, scope: !1706, atomGroup: 4, atomRank: 2)
!1708 = !DILocation(line: 523, column: 23, scope: !1706, atomGroup: 4, atomRank: 1)
!1709 = !DILocation(line: 526, column: 24, scope: !1710)
!1710 = distinct !DILexicalBlock(scope: !1682, file: !202, line: 526, column: 9)
!1711 = !DILocation(line: 526, column: 29, scope: !1710, atomGroup: 6, atomRank: 2)
!1712 = !DILocation(line: 526, column: 29, scope: !1710, atomGroup: 6, atomRank: 1)
!1713 = !DILocation(line: 529, column: 11, scope: !1682, atomGroup: 8, atomRank: 1)
!1714 = !DILocation(line: 529, column: 34, scope: !1682, atomGroup: 8, atomRank: 1)
!1715 = !DILocation(line: 529, column: 39, scope: !1682)
!1716 = !DILocation(line: 529, column: 46, scope: !1682)
!1717 = !DILocation(line: 529, column: 46, scope: !1682, atomGroup: 8, atomRank: 2)
!1718 = !DILocation(line: 530, column: 28, scope: !1682)
!1719 = !DILocation(line: 530, column: 28, scope: !1682, atomGroup: 8, atomRank: 3)
!1720 = !DILocation(line: 530, column: 25, scope: !1682, atomGroup: 8, atomRank: 2)
!1721 = distinct !DIAssignID()
!1722 = distinct !DIAssignID()
!1723 = distinct !DIAssignID()
!1724 = distinct !DIAssignID()
!1725 = distinct !DIAssignID()
!1726 = distinct !DIAssignID()
!1727 = distinct !DIAssignID()
!1728 = distinct !DIAssignID()
!1729 = distinct !DIAssignID()
!1730 = distinct !DIAssignID()
!1731 = distinct !DIAssignID()
!1732 = distinct !DIAssignID()
!1733 = distinct !DIAssignID()
!1734 = distinct !DIAssignID()
!1735 = distinct !DIAssignID()
!1736 = distinct !DIAssignID()
!1737 = distinct !DIAssignID()
!1738 = distinct !DIAssignID()
!1739 = distinct !DIAssignID()
!1740 = distinct !DIAssignID()
!1741 = !DILocation(line: 531, column: 16, scope: !1682)
!1742 = !DILocation(line: 531, column: 16, scope: !1682, atomGroup: 9, atomRank: 2)
!1743 = !DILocation(line: 531, column: 5, scope: !1682, atomGroup: 9, atomRank: 1)
!1744 = !DILocation(line: 0, scope: !1745)
!1745 = distinct !DILexicalBlock(scope: !1682, file: !202, line: 531, column: 23)
!1746 = distinct !DIAssignID()
!1747 = !DILocation(line: 548, column: 31, scope: !1748)
!1748 = distinct !DILexicalBlock(scope: !1682, file: !202, line: 548, column: 9)
!1749 = !DILocation(line: 548, column: 9, scope: !1748)
!1750 = !DILocation(line: 548, column: 37, scope: !1748, atomGroup: 20, atomRank: 2)
!1751 = !DILocation(line: 0, scope: !1748)
!1752 = distinct !DIAssignID()
!1753 = !DILocation(line: 553, column: 32, scope: !1682)
!1754 = !DILocation(line: 553, column: 42, scope: !1682)
!1755 = !DILocation(line: 553, column: 47, scope: !1682)
!1756 = !DILocation(line: 553, column: 12, scope: !1682)
!1757 = !DILocation(line: 553, column: 71, scope: !1682, atomGroup: 23, atomRank: 3)
!1758 = !DILocation(line: 553, column: 71, scope: !1682, atomGroup: 23, atomRank: 2)
!1759 = !DILocation(line: 553, column: 5, scope: !1682, atomGroup: 23, atomRank: 1)
!1760 = !DILocation(line: 554, column: 1, scope: !1682)
!1761 = !DILocation(line: 554, column: 1, scope: !1682, atomGroup: 24, atomRank: 1)
!1762 = !DISubprogram(name: "BtlObj_GetNodeSide", scope: !202, file: !202, line: 103, type: !1016, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1763 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !202, file: !202, line: 52, type: !1764, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1764 = !DISubroutineType(types: !1765)
!1765 = !{!5, !5, !5, !5}
!1766 = distinct !DISubprogram(name: "EftDisc_Throw", scope: !202, file: !202, line: 558, type: !1767, scopeLine: 558, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1769, keyInstructions: true)
!1767 = !DISubroutineType(types: !1768)
!1768 = !{!7, !1264}
!1769 = !{!1770, !1771, !1772, !1773}
!1770 = !DILocalVariable(name: "a", arg: 1, scope: !1766, file: !202, line: 558, type: !1264)
!1771 = !DILocalVariable(name: "n", scope: !1766, file: !202, line: 559, type: !1036)
!1772 = !DILocalVariable(name: "task", scope: !1766, file: !202, line: 560, type: !203)
!1773 = !DILocalVariable(name: "w", scope: !1766, file: !202, line: 561, type: !40)
!1774 = !DILocation(line: 0, scope: !1766)
!1775 = !DILocation(line: 563, column: 9, scope: !1776)
!1776 = distinct !DILexicalBlock(scope: !1766, file: !202, line: 563, column: 9)
!1777 = !DILocation(line: 563, column: 18, scope: !1776, atomGroup: 1, atomRank: 2)
!1778 = !DILocation(line: 563, column: 18, scope: !1776, atomGroup: 1, atomRank: 1)
!1779 = !DILocation(line: 566, column: 19, scope: !1766)
!1780 = !DILocation(line: 566, column: 24, scope: !1766)
!1781 = !DILocation(line: 566, column: 32, scope: !1766)
!1782 = !DILocation(line: 566, column: 9, scope: !1766)
!1783 = !DILocation(line: 567, column: 19, scope: !1766, atomGroup: 181, atomRank: 1)
!1784 = !DILocation(line: 567, column: 26, scope: !1766)
!1785 = !DILocation(line: 567, column: 32, scope: !1766)
!1786 = !DILocation(line: 567, column: 19, scope: !1766)
!1787 = !DILocation(line: 567, column: 5, scope: !1766, atomGroup: 5, atomRank: 1)
!1788 = !DILocation(line: 568, column: 16, scope: !1789)
!1789 = distinct !DILexicalBlock(scope: !1766, file: !202, line: 567, column: 41)
!1790 = !DILocation(line: 567, column: 19, scope: !1766, atomGroup: 4, atomRank: 1)
!1791 = distinct !{!1791, !1792, !1793}
!1792 = !DILocation(line: 567, column: 5, scope: !1766)
!1793 = !DILocation(line: 569, column: 5, scope: !1766)
!1794 = !DILocation(line: 571, column: 16, scope: !1795, atomGroup: 8, atomRank: 2)
!1795 = distinct !DILexicalBlock(scope: !1796, file: !202, line: 570, column: 17)
!1796 = distinct !DILexicalBlock(scope: !1766, file: !202, line: 570, column: 9)
!1797 = !DILocation(line: 571, column: 9, scope: !1795, atomGroup: 8, atomRank: 1)
!1798 = !DILocation(line: 573, column: 15, scope: !1766, atomGroup: 9, atomRank: 2)
!1799 = !DILocation(line: 574, column: 14, scope: !1800, atomGroup: 10, atomRank: 2)
!1800 = distinct !DILexicalBlock(scope: !1766, file: !202, line: 574, column: 9)
!1801 = !DILocation(line: 574, column: 14, scope: !1800, atomGroup: 10, atomRank: 1)
!1802 = !DILocation(line: 575, column: 16, scope: !1803, atomGroup: 11, atomRank: 2)
!1803 = distinct !DILexicalBlock(scope: !1800, file: !202, line: 574, column: 20)
!1804 = !DILocation(line: 575, column: 9, scope: !1803, atomGroup: 11, atomRank: 1)
!1805 = !DILocation(line: 577, column: 15, scope: !1766)
!1806 = !DILocation(line: 577, column: 15, scope: !1766, atomGroup: 12, atomRank: 2)
!1807 = !DILocation(line: 578, column: 11, scope: !1808, atomGroup: 13, atomRank: 2)
!1808 = distinct !DILexicalBlock(scope: !1766, file: !202, line: 578, column: 9)
!1809 = !DILocation(line: 578, column: 11, scope: !1808, atomGroup: 13, atomRank: 1)
!1810 = !DILocation(line: 579, column: 16, scope: !1811, atomGroup: 14, atomRank: 2)
!1811 = distinct !DILexicalBlock(scope: !1808, file: !202, line: 578, column: 17)
!1812 = !DILocation(line: 579, column: 9, scope: !1811, atomGroup: 14, atomRank: 1)
!1813 = !DILocation(line: 581, column: 12, scope: !1814)
!1814 = distinct !DILexicalBlock(scope: !1766, file: !202, line: 581, column: 9)
!1815 = !DILocation(line: 581, column: 18, scope: !1814)
!1816 = !DILocation(line: 581, column: 18, scope: !1814, atomGroup: 15, atomRank: 2)
!1817 = !DILocation(line: 581, column: 18, scope: !1814, atomGroup: 15, atomRank: 1)
!1818 = !DILocation(line: 582, column: 16, scope: !1819, atomGroup: 16, atomRank: 2)
!1819 = distinct !DILexicalBlock(scope: !1814, file: !202, line: 581, column: 28)
!1820 = !DILocation(line: 582, column: 9, scope: !1819, atomGroup: 16, atomRank: 1)
!1821 = !DILocation(line: 584, column: 18, scope: !1822)
!1822 = distinct !DILexicalBlock(scope: !1766, file: !202, line: 584, column: 9)
!1823 = !DILocation(line: 584, column: 18, scope: !1822, atomGroup: 17, atomRank: 2)
!1824 = !DILocation(line: 584, column: 18, scope: !1822, atomGroup: 17, atomRank: 1)
!1825 = !DILocation(line: 585, column: 9, scope: !1826)
!1826 = distinct !DILexicalBlock(scope: !1822, file: !202, line: 584, column: 28)
!1827 = !DILocation(line: 586, column: 27, scope: !1826)
!1828 = !DILocation(line: 586, column: 19, scope: !1826)
!1829 = !DILocation(line: 586, column: 9, scope: !1826)
!1830 = !DILocation(line: 587, column: 23, scope: !1826)
!1831 = !DILocation(line: 587, column: 19, scope: !1826)
!1832 = !DILocation(line: 587, column: 9, scope: !1826)
!1833 = !DILocation(line: 588, column: 31, scope: !1826)
!1834 = !DILocation(line: 588, column: 23, scope: !1826)
!1835 = !DILocation(line: 588, column: 36, scope: !1826, atomGroup: 18, atomRank: 2)
!1836 = !DILocation(line: 588, column: 16, scope: !1826)
!1837 = !DILocation(line: 588, column: 21, scope: !1826, atomGroup: 18, atomRank: 1)
!1838 = !DILocation(line: 589, column: 22, scope: !1826, atomGroup: 19, atomRank: 3)
!1839 = !DILocation(line: 589, column: 19, scope: !1826, atomGroup: 19, atomRank: 2)
!1840 = !DILocation(line: 589, column: 12, scope: !1826)
!1841 = !DILocation(line: 589, column: 17, scope: !1826, atomGroup: 19, atomRank: 1)
!1842 = !DILocation(line: 590, column: 12, scope: !1826)
!1843 = !DILocation(line: 590, column: 16, scope: !1826, atomGroup: 20, atomRank: 1)
!1844 = !DILocation(line: 591, column: 27, scope: !1826)
!1845 = !DILocation(line: 591, column: 27, scope: !1826, atomGroup: 21, atomRank: 2)
!1846 = !DILocation(line: 591, column: 16, scope: !1826)
!1847 = !DILocation(line: 591, column: 22, scope: !1826, atomGroup: 21, atomRank: 1)
!1848 = !DILocation(line: 592, column: 26, scope: !1826)
!1849 = !DILocation(line: 592, column: 26, scope: !1826, atomGroup: 22, atomRank: 2)
!1850 = !DILocation(line: 592, column: 16, scope: !1826)
!1851 = !DILocation(line: 592, column: 21, scope: !1826, atomGroup: 22, atomRank: 1)
!1852 = !DILocation(line: 593, column: 45, scope: !1826)
!1853 = !DILocation(line: 593, column: 37, scope: !1826)
!1854 = !DILocation(line: 593, column: 76, scope: !1826)
!1855 = !DILocation(line: 593, column: 67, scope: !1826)
!1856 = !DILocation(line: 593, column: 50, scope: !1826, atomGroup: 23, atomRank: 2)
!1857 = !DILocation(line: 593, column: 26, scope: !1826)
!1858 = !DILocation(line: 593, column: 35, scope: !1826, atomGroup: 24, atomRank: 1)
!1859 = !DILocation(line: 593, column: 12, scope: !1826)
!1860 = !DILocation(line: 593, column: 21, scope: !1826, atomGroup: 23, atomRank: 1)
!1861 = !DILocation(line: 594, column: 18, scope: !1826)
!1862 = !DILocation(line: 594, column: 18, scope: !1826, atomGroup: 25, atomRank: 2)
!1863 = !DILocation(line: 594, column: 18, scope: !1826, atomGroup: 25, atomRank: 1)
!1864 = !DILocation(line: 595, column: 18, scope: !1826)
!1865 = !DILocation(line: 595, column: 18, scope: !1826, atomGroup: 26, atomRank: 2)
!1866 = !DILocation(line: 595, column: 18, scope: !1826, atomGroup: 26, atomRank: 1)
!1867 = !DILocation(line: 596, column: 18, scope: !1826)
!1868 = !DILocation(line: 596, column: 18, scope: !1826, atomGroup: 27, atomRank: 2)
!1869 = !DILocation(line: 596, column: 18, scope: !1826, atomGroup: 27, atomRank: 1)
!1870 = !DILocation(line: 597, column: 9, scope: !1826, atomGroup: 28, atomRank: 1)
!1871 = !DILocation(line: 600, column: 1, scope: !1766, atomGroup: 30, atomRank: 1)
!1872 = distinct !DISubprogram(name: "EftDisc_SpawnThrown", scope: !202, file: !202, line: 603, type: !1767, scopeLine: 603, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1873, keyInstructions: true)
!1873 = !{!1874, !1875, !1876}
!1874 = !DILocalVariable(name: "a", arg: 1, scope: !1872, file: !202, line: 603, type: !1264)
!1875 = !DILocalVariable(name: "arg", scope: !1872, file: !202, line: 604, type: !63)
!1876 = !DILocalVariable(name: "task", scope: !1872, file: !202, line: 605, type: !203)
!1877 = distinct !DIAssignID()
!1878 = !DILocation(line: 0, scope: !1872)
!1879 = !DILocation(line: 604, column: 5, scope: !1872)
!1880 = !DILocation(line: 607, column: 9, scope: !1881)
!1881 = distinct !DILexicalBlock(scope: !1872, file: !202, line: 607, column: 9)
!1882 = !DILocation(line: 607, column: 18, scope: !1881, atomGroup: 1, atomRank: 2)
!1883 = !DILocation(line: 607, column: 23, scope: !1881, atomGroup: 1, atomRank: 1)
!1884 = !DILocation(line: 610, column: 19, scope: !1885)
!1885 = distinct !DILexicalBlock(scope: !1872, file: !202, line: 610, column: 9)
!1886 = !DILocation(line: 610, column: 23, scope: !1885, atomGroup: 4, atomRank: 2)
!1887 = !DILocation(line: 610, column: 23, scope: !1885, atomGroup: 4, atomRank: 1)
!1888 = !DILocation(line: 613, column: 24, scope: !1889)
!1889 = distinct !DILexicalBlock(scope: !1872, file: !202, line: 613, column: 9)
!1890 = !DILocation(line: 613, column: 29, scope: !1889, atomGroup: 6, atomRank: 2)
!1891 = !DILocation(line: 613, column: 29, scope: !1889, atomGroup: 6, atomRank: 1)
!1892 = !DILocation(line: 616, column: 11, scope: !1872, atomGroup: 8, atomRank: 1)
!1893 = !DILocation(line: 616, column: 34, scope: !1872, atomGroup: 8, atomRank: 1)
!1894 = !DILocation(line: 616, column: 39, scope: !1872)
!1895 = !DILocation(line: 616, column: 46, scope: !1872)
!1896 = !DILocation(line: 616, column: 46, scope: !1872, atomGroup: 8, atomRank: 2)
!1897 = !DILocation(line: 616, column: 56, scope: !1872)
!1898 = !DILocation(line: 616, column: 56, scope: !1872, atomGroup: 8, atomRank: 2)
!1899 = !DILocation(line: 616, column: 71, scope: !1872)
!1900 = !DILocation(line: 616, column: 63, scope: !1872)
!1901 = !DILocation(line: 616, column: 76, scope: !1872, atomGroup: 8, atomRank: 2)
!1902 = !DILocation(line: 616, column: 119, scope: !1872)
!1903 = !DILocation(line: 616, column: 119, scope: !1872, atomGroup: 8, atomRank: 2)
!1904 = !DILocation(line: 617, column: 50, scope: !1872)
!1905 = !DILocation(line: 617, column: 50, scope: !1872, atomGroup: 8, atomRank: 3)
!1906 = !DILocation(line: 617, column: 47, scope: !1872, atomGroup: 8, atomRank: 2)
!1907 = distinct !DIAssignID()
!1908 = distinct !DIAssignID()
!1909 = distinct !DIAssignID()
!1910 = distinct !DIAssignID()
!1911 = distinct !DIAssignID()
!1912 = distinct !DIAssignID()
!1913 = distinct !DIAssignID()
!1914 = distinct !DIAssignID()
!1915 = distinct !DIAssignID()
!1916 = distinct !DIAssignID()
!1917 = distinct !DIAssignID()
!1918 = distinct !DIAssignID()
!1919 = distinct !DIAssignID()
!1920 = distinct !DIAssignID()
!1921 = distinct !DIAssignID()
!1922 = distinct !DIAssignID()
!1923 = distinct !DIAssignID()
!1924 = distinct !DIAssignID()
!1925 = distinct !DIAssignID()
!1926 = distinct !DIAssignID()
!1927 = !DILocation(line: 618, column: 31, scope: !1928)
!1928 = distinct !DILexicalBlock(scope: !1872, file: !202, line: 618, column: 9)
!1929 = !DILocation(line: 618, column: 28, scope: !1928)
!1930 = !DILocation(line: 618, column: 9, scope: !1928)
!1931 = !DILocation(line: 618, column: 37, scope: !1928, atomGroup: 9, atomRank: 2)
!1932 = !DILocation(line: 0, scope: !1928)
!1933 = distinct !DIAssignID()
!1934 = !DILocation(line: 623, column: 16, scope: !1872)
!1935 = !DILocation(line: 623, column: 16, scope: !1872, atomGroup: 12, atomRank: 3)
!1936 = !DILocation(line: 623, column: 5, scope: !1872, atomGroup: 12, atomRank: 1)
!1937 = !DILocation(line: 0, scope: !1938)
!1938 = distinct !DILexicalBlock(scope: !1872, file: !202, line: 623, column: 23)
!1939 = distinct !DIAssignID()
!1940 = !DILocation(line: 640, column: 32, scope: !1872)
!1941 = !DILocation(line: 640, column: 42, scope: !1872)
!1942 = !DILocation(line: 640, column: 47, scope: !1872)
!1943 = !DILocation(line: 640, column: 12, scope: !1872, atomGroup: 23, atomRank: 3)
!1944 = !DILocation(line: 640, column: 12, scope: !1872, atomGroup: 23, atomRank: 2)
!1945 = !DILocation(line: 641, column: 14, scope: !1946, atomGroup: 24, atomRank: 2)
!1946 = distinct !DILexicalBlock(scope: !1872, file: !202, line: 641, column: 9)
!1947 = !DILocation(line: 641, column: 14, scope: !1946, atomGroup: 24, atomRank: 1)
!1948 = !DILocation(line: 0, scope: !1261, inlinedAt: !1949)
!1949 = distinct !DILocation(line: 644, column: 5, scope: !1872)
!1950 = !DILocation(line: 300, column: 9, scope: !1273, inlinedAt: !1949)
!1951 = !DILocation(line: 300, column: 18, scope: !1273, inlinedAt: !1949, atomGroup: 1, atomRank: 2)
!1952 = !DILocation(line: 300, column: 18, scope: !1273, inlinedAt: !1949, atomGroup: 1, atomRank: 1)
!1953 = !DILocation(line: 303, column: 19, scope: !1261, inlinedAt: !1949)
!1954 = !DILocation(line: 303, column: 24, scope: !1261, inlinedAt: !1949)
!1955 = !DILocation(line: 303, column: 34, scope: !1261, inlinedAt: !1949)
!1956 = !DILocation(line: 303, column: 9, scope: !1261, inlinedAt: !1949)
!1957 = !DILocation(line: 303, column: 9, scope: !1261, inlinedAt: !1949, atomGroup: 3, atomRank: 2)
!1958 = !DILocation(line: 304, column: 11, scope: !1282, inlinedAt: !1949, atomGroup: 4, atomRank: 2)
!1959 = !DILocation(line: 304, column: 11, scope: !1282, inlinedAt: !1949, atomGroup: 4, atomRank: 1)
!1960 = !DILocation(line: 307, column: 12, scope: !1261, inlinedAt: !1949, atomGroup: 6, atomRank: 2)
!1961 = !DILocation(line: 308, column: 11, scope: !1286, inlinedAt: !1949, atomGroup: 7, atomRank: 2)
!1962 = !DILocation(line: 308, column: 11, scope: !1286, inlinedAt: !1949, atomGroup: 7, atomRank: 1)
!1963 = !DILocation(line: 311, column: 12, scope: !1261, inlinedAt: !1949)
!1964 = !DILocation(line: 311, column: 12, scope: !1261, inlinedAt: !1949, atomGroup: 9, atomRank: 2)
!1965 = !DILocation(line: 312, column: 11, scope: !1291, inlinedAt: !1949, atomGroup: 10, atomRank: 2)
!1966 = !DILocation(line: 312, column: 11, scope: !1291, inlinedAt: !1949, atomGroup: 10, atomRank: 1)
!1967 = !DILocation(line: 315, column: 12, scope: !1294, inlinedAt: !1949)
!1968 = !DILocation(line: 315, column: 18, scope: !1294, inlinedAt: !1949)
!1969 = !DILocation(line: 315, column: 18, scope: !1294, inlinedAt: !1949, atomGroup: 12, atomRank: 2)
!1970 = !DILocation(line: 315, column: 18, scope: !1294, inlinedAt: !1949, atomGroup: 12, atomRank: 1)
!1971 = !DILocation(line: 316, column: 12, scope: !1299, inlinedAt: !1949)
!1972 = !DILocation(line: 316, column: 18, scope: !1299, inlinedAt: !1949, atomGroup: 13, atomRank: 1)
!1973 = !DILocation(line: 317, column: 5, scope: !1299, inlinedAt: !1949)
!1974 = !DILocation(line: 646, column: 1, scope: !1872)
!1975 = !DILocation(line: 646, column: 1, scope: !1872, atomGroup: 27, atomRank: 1)
!1976 = distinct !DISubprogram(name: "EftDisc_DropHeld", scope: !202, file: !202, line: 649, type: !1016, scopeLine: 649, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1977, keyInstructions: true)
!1977 = !{!1978, !1979, !1980, !1981, !1982}
!1978 = !DILocalVariable(name: "objId", arg: 1, scope: !1976, file: !202, line: 649, type: !7)
!1979 = !DILocalVariable(name: "mgr", scope: !1976, file: !202, line: 650, type: !1020)
!1980 = !DILocalVariable(name: "n", scope: !1976, file: !202, line: 651, type: !1036)
!1981 = !DILocalVariable(name: "t", scope: !1976, file: !202, line: 652, type: !203)
!1982 = !DILocalVariable(name: "w", scope: !1976, file: !202, line: 653, type: !40)
!1983 = !DILocation(line: 0, scope: !1976)
!1984 = !DILocation(line: 655, column: 9, scope: !1985)
!1985 = distinct !DILexicalBlock(scope: !1976, file: !202, line: 655, column: 9)
!1986 = !DILocation(line: 655, column: 18, scope: !1985, atomGroup: 1, atomRank: 2)
!1987 = !DILocation(line: 655, column: 18, scope: !1985, atomGroup: 1, atomRank: 1)
!1988 = !DILocation(line: 658, column: 21, scope: !1976, atomGroup: 3, atomRank: 2)
!1989 = !DILocation(line: 659, column: 14, scope: !1976)
!1990 = !DILocation(line: 659, column: 9, scope: !1976)
!1991 = !DILocation(line: 659, column: 9, scope: !1976, atomGroup: 4, atomRank: 2)
!1992 = !DILocation(line: 660, column: 11, scope: !1993, atomGroup: 5, atomRank: 2)
!1993 = distinct !DILexicalBlock(scope: !1976, file: !202, line: 660, column: 9)
!1994 = !DILocation(line: 660, column: 11, scope: !1993, atomGroup: 5, atomRank: 1)
!1995 = !DILocation(line: 663, column: 12, scope: !1976, atomGroup: 7, atomRank: 2)
!1996 = !DILocation(line: 664, column: 11, scope: !1997, atomGroup: 8, atomRank: 2)
!1997 = distinct !DILexicalBlock(scope: !1976, file: !202, line: 664, column: 9)
!1998 = !DILocation(line: 664, column: 11, scope: !1997, atomGroup: 8, atomRank: 1)
!1999 = !DILocation(line: 667, column: 12, scope: !1976)
!2000 = !DILocation(line: 667, column: 12, scope: !1976, atomGroup: 10, atomRank: 2)
!2001 = !DILocation(line: 668, column: 11, scope: !2002, atomGroup: 11, atomRank: 2)
!2002 = distinct !DILexicalBlock(scope: !1976, file: !202, line: 668, column: 9)
!2003 = !DILocation(line: 668, column: 11, scope: !2002, atomGroup: 11, atomRank: 1)
!2004 = !DILocation(line: 671, column: 12, scope: !2005)
!2005 = distinct !DILexicalBlock(scope: !1976, file: !202, line: 671, column: 9)
!2006 = !DILocation(line: 671, column: 18, scope: !2005)
!2007 = !DILocation(line: 671, column: 18, scope: !2005, atomGroup: 13, atomRank: 2)
!2008 = !DILocation(line: 671, column: 18, scope: !2005, atomGroup: 13, atomRank: 1)
!2009 = !DILocation(line: 672, column: 18, scope: !2010, atomGroup: 14, atomRank: 2)
!2010 = distinct !DILexicalBlock(scope: !2005, file: !202, line: 671, column: 28)
!2011 = !DILocation(line: 672, column: 18, scope: !2010, atomGroup: 14, atomRank: 1)
!2012 = !DILocation(line: 673, column: 31, scope: !2010)
!2013 = !DILocation(line: 673, column: 31, scope: !2010, atomGroup: 15, atomRank: 2)
!2014 = !DILocation(line: 673, column: 26, scope: !2010, atomGroup: 15, atomRank: 1)
!2015 = !DILocation(line: 674, column: 12, scope: !2010)
!2016 = !DILocation(line: 674, column: 18, scope: !2010, atomGroup: 16, atomRank: 1)
!2017 = !DILocation(line: 675, column: 17, scope: !2010, atomGroup: 17, atomRank: 1)
!2018 = !DILocation(line: 676, column: 17, scope: !2010, atomGroup: 18, atomRank: 1)
!2019 = !DILocation(line: 677, column: 9, scope: !2010, atomGroup: 19, atomRank: 1)
!2020 = !DILocation(line: 680, column: 1, scope: !1976, atomGroup: 21, atomRank: 1)
!2021 = distinct !DISubprogram(name: "EftDisc_SpawnFromNode", scope: !202, file: !202, line: 683, type: !1767, scopeLine: 683, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2022, keyInstructions: true)
!2022 = !{!2023, !2024, !2025}
!2023 = !DILocalVariable(name: "a", arg: 1, scope: !2021, file: !202, line: 683, type: !1264)
!2024 = !DILocalVariable(name: "arg", scope: !2021, file: !202, line: 684, type: !63)
!2025 = !DILocalVariable(name: "task", scope: !2021, file: !202, line: 685, type: !203)
!2026 = distinct !DIAssignID()
!2027 = !DILocation(line: 0, scope: !2021)
!2028 = !DILocation(line: 684, column: 5, scope: !2021)
!2029 = !DILocation(line: 687, column: 9, scope: !2030)
!2030 = distinct !DILexicalBlock(scope: !2021, file: !202, line: 687, column: 9)
!2031 = !DILocation(line: 687, column: 18, scope: !2030, atomGroup: 1, atomRank: 2)
!2032 = !DILocation(line: 687, column: 23, scope: !2030, atomGroup: 1, atomRank: 1)
!2033 = !DILocation(line: 690, column: 19, scope: !2034)
!2034 = distinct !DILexicalBlock(scope: !2021, file: !202, line: 690, column: 9)
!2035 = !DILocation(line: 690, column: 23, scope: !2034, atomGroup: 4, atomRank: 2)
!2036 = !DILocation(line: 690, column: 23, scope: !2034, atomGroup: 4, atomRank: 1)
!2037 = !DILocation(line: 693, column: 24, scope: !2038)
!2038 = distinct !DILexicalBlock(scope: !2021, file: !202, line: 693, column: 9)
!2039 = !DILocation(line: 693, column: 29, scope: !2038, atomGroup: 6, atomRank: 2)
!2040 = !DILocation(line: 693, column: 29, scope: !2038, atomGroup: 6, atomRank: 1)
!2041 = !DILocation(line: 696, column: 11, scope: !2021, atomGroup: 8, atomRank: 1)
!2042 = !DILocation(line: 696, column: 42, scope: !2021)
!2043 = !DILocation(line: 696, column: 35, scope: !2021)
!2044 = !DILocation(line: 696, column: 42, scope: !2021, atomGroup: 8, atomRank: 2)
!2045 = !DILocation(line: 696, column: 52, scope: !2021)
!2046 = !DILocation(line: 696, column: 52, scope: !2021, atomGroup: 8, atomRank: 2)
!2047 = !DILocation(line: 696, column: 62, scope: !2021)
!2048 = !DILocation(line: 696, column: 62, scope: !2021, atomGroup: 8, atomRank: 3)
!2049 = !DILocation(line: 696, column: 59, scope: !2021, atomGroup: 8, atomRank: 2)
!2050 = !DILocation(line: 696, column: 101, scope: !2021)
!2051 = !DILocation(line: 696, column: 101, scope: !2021, atomGroup: 8, atomRank: 2)
!2052 = !DILocation(line: 697, column: 34, scope: !2021)
!2053 = !DILocation(line: 697, column: 34, scope: !2021, atomGroup: 8, atomRank: 3)
!2054 = !DILocation(line: 697, column: 31, scope: !2021, atomGroup: 8, atomRank: 2)
!2055 = distinct !DIAssignID()
!2056 = distinct !DIAssignID()
!2057 = distinct !DIAssignID()
!2058 = distinct !DIAssignID()
!2059 = distinct !DIAssignID()
!2060 = distinct !DIAssignID()
!2061 = distinct !DIAssignID()
!2062 = distinct !DIAssignID()
!2063 = distinct !DIAssignID()
!2064 = distinct !DIAssignID()
!2065 = distinct !DIAssignID()
!2066 = distinct !DIAssignID()
!2067 = distinct !DIAssignID()
!2068 = distinct !DIAssignID()
!2069 = distinct !DIAssignID()
!2070 = distinct !DIAssignID()
!2071 = distinct !DIAssignID()
!2072 = distinct !DIAssignID()
!2073 = distinct !DIAssignID()
!2074 = distinct !DIAssignID()
!2075 = !DILocation(line: 698, column: 5, scope: !2021)
!2076 = !DILocation(line: 699, column: 30, scope: !2021)
!2077 = !DILocation(line: 699, column: 27, scope: !2021)
!2078 = !DILocation(line: 699, column: 40, scope: !2021)
!2079 = !DILocation(line: 699, column: 37, scope: !2021)
!2080 = !DILocation(line: 699, column: 5, scope: !2021)
!2081 = !DILocation(line: 700, column: 32, scope: !2021)
!2082 = !DILocation(line: 700, column: 42, scope: !2021)
!2083 = !DILocation(line: 700, column: 47, scope: !2021)
!2084 = !DILocation(line: 700, column: 12, scope: !2021, atomGroup: 9, atomRank: 3)
!2085 = !DILocation(line: 700, column: 12, scope: !2021, atomGroup: 9, atomRank: 2)
!2086 = !DILocation(line: 701, column: 14, scope: !2087, atomGroup: 10, atomRank: 2)
!2087 = distinct !DILexicalBlock(scope: !2021, file: !202, line: 701, column: 9)
!2088 = !DILocation(line: 701, column: 14, scope: !2087, atomGroup: 10, atomRank: 1)
!2089 = !DILocation(line: 704, column: 39, scope: !2021)
!2090 = !DILocation(line: 704, column: 46, scope: !2021)
!2091 = !DILocation(line: 704, column: 52, scope: !2021, atomGroup: 12, atomRank: 1)
!2092 = !DILocation(line: 705, column: 5, scope: !2021, atomGroup: 13, atomRank: 1)
!2093 = !DILocation(line: 706, column: 1, scope: !2021)
!2094 = !DILocation(line: 706, column: 1, scope: !2021, atomGroup: 14, atomRank: 1)
!2095 = distinct !DISubprogram(name: "EftDisc_Create", scope: !202, file: !202, line: 709, type: !2096, scopeLine: 709, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2099, keyInstructions: true)
!2096 = !DISubroutineType(types: !2097)
!2097 = !{!333, !2098}
!2098 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!2099 = !{!2100}
!2100 = !DILocalVariable(name: "arg", arg: 1, scope: !2095, file: !202, line: 709, type: !2098)
!2101 = !DILocation(line: 0, scope: !2095)
!2102 = !DILocation(line: 710, column: 9, scope: !2103)
!2103 = distinct !DILexicalBlock(scope: !2095, file: !202, line: 710, column: 9)
!2104 = !DILocation(line: 710, column: 18, scope: !2103, atomGroup: 1, atomRank: 2)
!2105 = !DILocation(line: 710, column: 23, scope: !2103, atomGroup: 1, atomRank: 1)
!2106 = !DILocation(line: 713, column: 19, scope: !2107)
!2107 = distinct !DILexicalBlock(scope: !2095, file: !202, line: 713, column: 9)
!2108 = !DILocation(line: 713, column: 23, scope: !2107, atomGroup: 4, atomRank: 2)
!2109 = !DILocation(line: 713, column: 23, scope: !2107, atomGroup: 4, atomRank: 1)
!2110 = !DILocation(line: 716, column: 24, scope: !2111)
!2111 = distinct !DILexicalBlock(scope: !2095, file: !202, line: 716, column: 9)
!2112 = !DILocation(line: 716, column: 29, scope: !2111, atomGroup: 6, atomRank: 2)
!2113 = !DILocation(line: 716, column: 29, scope: !2111, atomGroup: 6, atomRank: 1)
!2114 = !DILocation(line: 719, column: 32, scope: !2095)
!2115 = !DILocation(line: 719, column: 12, scope: !2095, atomGroup: 8, atomRank: 2)
!2116 = !DILocation(line: 719, column: 5, scope: !2095, atomGroup: 8, atomRank: 1)
!2117 = !DILocation(line: 720, column: 1, scope: !2095, atomGroup: 9, atomRank: 1)
!2118 = distinct !DISubprogram(name: "EftDisc_Release", scope: !202, file: !202, line: 723, type: !2119, scopeLine: 723, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2121, keyInstructions: true)
!2119 = !DISubroutineType(types: !2120)
!2120 = !{null, !333, !108}
!2121 = !{!2122, !2123, !2124}
!2122 = !DILocalVariable(name: "task", arg: 1, scope: !2118, file: !202, line: 723, type: !333)
!2123 = !DILocalVariable(name: "dir", arg: 2, scope: !2118, file: !202, line: 723, type: !108)
!2124 = !DILocalVariable(name: "w", scope: !2118, file: !202, line: 724, type: !40)
!2125 = !DILocation(line: 0, scope: !2118)
!2126 = !DILocation(line: 726, column: 9, scope: !2127)
!2127 = distinct !DILexicalBlock(scope: !2118, file: !202, line: 726, column: 9)
!2128 = !DILocation(line: 726, column: 18, scope: !2127, atomGroup: 1, atomRank: 2)
!2129 = !DILocation(line: 726, column: 23, scope: !2127, atomGroup: 1, atomRank: 1)
!2130 = !DILocation(line: 729, column: 16, scope: !2131)
!2131 = distinct !DILexicalBlock(scope: !2118, file: !202, line: 729, column: 9)
!2132 = !DILocation(line: 729, column: 9, scope: !2131)
!2133 = !DILocation(line: 729, column: 20, scope: !2131, atomGroup: 4, atomRank: 2)
!2134 = !DILocation(line: 729, column: 20, scope: !2131, atomGroup: 4, atomRank: 1)
!2135 = !DILocation(line: 732, column: 15, scope: !2118)
!2136 = !DILocation(line: 732, column: 15, scope: !2118, atomGroup: 6, atomRank: 2)
!2137 = !DILocation(line: 733, column: 11, scope: !2138, atomGroup: 7, atomRank: 2)
!2138 = distinct !DILexicalBlock(scope: !2118, file: !202, line: 733, column: 9)
!2139 = !DILocation(line: 733, column: 11, scope: !2138, atomGroup: 7, atomRank: 1)
!2140 = !DILocation(line: 736, column: 14, scope: !2141)
!2141 = distinct !DILexicalBlock(scope: !2118, file: !202, line: 736, column: 9)
!2142 = !DILocation(line: 736, column: 20, scope: !2141)
!2143 = !DILocation(line: 736, column: 20, scope: !2141, atomGroup: 9, atomRank: 2)
!2144 = !DILocation(line: 736, column: 9, scope: !2141, atomGroup: 9, atomRank: 1)
!2145 = !DILocation(line: 739, column: 20, scope: !2146)
!2146 = distinct !DILexicalBlock(scope: !2118, file: !202, line: 739, column: 9)
!2147 = !DILocation(line: 739, column: 20, scope: !2146, atomGroup: 11, atomRank: 2)
!2148 = !DILocation(line: 739, column: 9, scope: !2146, atomGroup: 11, atomRank: 1)
!2149 = !DILocation(line: 740, column: 27, scope: !2150)
!2150 = distinct !DILexicalBlock(scope: !2146, file: !202, line: 739, column: 31)
!2151 = !DILocation(line: 740, column: 19, scope: !2150)
!2152 = !DILocation(line: 740, column: 9, scope: !2150)
!2153 = !DILocation(line: 741, column: 5, scope: !2150)
!2154 = !DILocation(line: 742, column: 16, scope: !2155)
!2155 = distinct !DILexicalBlock(scope: !2156, file: !202, line: 742, column: 13)
!2156 = distinct !DILexicalBlock(scope: !2146, file: !202, line: 741, column: 12)
!2157 = !DILocation(line: 742, column: 22, scope: !2155, atomGroup: 12, atomRank: 2)
!2158 = !DILocation(line: 742, column: 32, scope: !2155, atomGroup: 12, atomRank: 1)
!2159 = !DILocation(line: 742, column: 44, scope: !2155)
!2160 = !DILocation(line: 742, column: 46, scope: !2155, atomGroup: 13, atomRank: 2)
!2161 = !DILocation(line: 742, column: 32, scope: !2155, atomGroup: 13, atomRank: 1)
!2162 = !DILocation(line: 743, column: 22, scope: !2163, atomGroup: 14, atomRank: 1)
!2163 = distinct !DILexicalBlock(scope: !2155, file: !202, line: 742, column: 57)
!2164 = !DILocation(line: 744, column: 22, scope: !2163)
!2165 = !DILocation(line: 744, column: 24, scope: !2163, atomGroup: 15, atomRank: 1)
!2166 = !DILocation(line: 745, column: 22, scope: !2163, atomGroup: 16, atomRank: 2)
!2167 = !DILocation(line: 745, column: 22, scope: !2163, atomGroup: 16, atomRank: 1)
!2168 = !DILocation(line: 746, column: 9, scope: !2163)
!2169 = !DILocation(line: 747, column: 30, scope: !2156)
!2170 = !DILocation(line: 747, column: 34, scope: !2156)
!2171 = !DILocation(line: 747, column: 27, scope: !2156)
!2172 = !DILocation(line: 747, column: 47, scope: !2156)
!2173 = !DILocation(line: 747, column: 39, scope: !2156)
!2174 = !DILocation(line: 747, column: 60, scope: !2156)
!2175 = !DILocation(line: 747, column: 52, scope: !2156)
!2176 = !DILocation(line: 747, column: 72, scope: !2156)
!2177 = !DILocation(line: 747, column: 65, scope: !2156)
!2178 = !DILocation(line: 747, column: 9, scope: !2156)
!2179 = !DILocation(line: 749, column: 14, scope: !2118)
!2180 = !DILocation(line: 750, column: 14, scope: !2118, atomGroup: 18, atomRank: 2)
!2181 = !DILocation(line: 750, column: 14, scope: !2118, atomGroup: 18, atomRank: 1)
!2182 = !DILocation(line: 751, column: 1, scope: !2118)
!2183 = !DILocation(line: 751, column: 1, scope: !2118, atomGroup: 19, atomRank: 1)
!2184 = !DISubprogram(name: "EftAim_GetDirKeep", scope: !202, file: !202, line: 93, type: !2185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2185 = !DISubroutineType(types: !2186)
!2186 = !{!7, !13, !1328, !1328, !7}
!2187 = distinct !DISubprogram(name: "EftDisc_RequestEnd", scope: !202, file: !202, line: 754, type: !711, scopeLine: 754, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2188, keyInstructions: true)
!2188 = !{!2189, !2190}
!2189 = !DILocalVariable(name: "task", arg: 1, scope: !2187, file: !202, line: 754, type: !333)
!2190 = !DILocalVariable(name: "w", scope: !2187, file: !202, line: 755, type: !40)
!2191 = !DILocation(line: 0, scope: !2187)
!2192 = !DILocation(line: 757, column: 9, scope: !2193)
!2193 = distinct !DILexicalBlock(scope: !2187, file: !202, line: 757, column: 9)
!2194 = !DILocation(line: 757, column: 18, scope: !2193, atomGroup: 1, atomRank: 2)
!2195 = !DILocation(line: 757, column: 23, scope: !2193, atomGroup: 1, atomRank: 1)
!2196 = !DILocation(line: 758, column: 20, scope: !2197)
!2197 = distinct !DILexicalBlock(scope: !2198, file: !202, line: 758, column: 13)
!2198 = distinct !DILexicalBlock(scope: !2193, file: !202, line: 757, column: 37)
!2199 = !DILocation(line: 758, column: 13, scope: !2197)
!2200 = !DILocation(line: 758, column: 24, scope: !2197, atomGroup: 3, atomRank: 2)
!2201 = !DILocation(line: 758, column: 24, scope: !2197, atomGroup: 3, atomRank: 1)
!2202 = !DILocation(line: 759, column: 23, scope: !2203)
!2203 = distinct !DILexicalBlock(scope: !2197, file: !202, line: 758, column: 67)
!2204 = !DILocation(line: 759, column: 23, scope: !2203, atomGroup: 4, atomRank: 2)
!2205 = !DILocation(line: 760, column: 19, scope: !2206, atomGroup: 5, atomRank: 2)
!2206 = distinct !DILexicalBlock(scope: !2203, file: !202, line: 760, column: 17)
!2207 = !DILocation(line: 760, column: 19, scope: !2206, atomGroup: 5, atomRank: 1)
!2208 = !DILocation(line: 761, column: 24, scope: !2209)
!2209 = distinct !DILexicalBlock(scope: !2210, file: !202, line: 761, column: 21)
!2210 = distinct !DILexicalBlock(scope: !2206, file: !202, line: 760, column: 25)
!2211 = !DILocation(line: 761, column: 30, scope: !2209)
!2212 = !DILocation(line: 761, column: 30, scope: !2209, atomGroup: 6, atomRank: 2)
!2213 = !DILocation(line: 761, column: 30, scope: !2209, atomGroup: 6, atomRank: 1)
!2214 = !DILocation(line: 762, column: 30, scope: !2215, atomGroup: 7, atomRank: 2)
!2215 = distinct !DILexicalBlock(scope: !2209, file: !202, line: 761, column: 40)
!2216 = !DILocation(line: 762, column: 30, scope: !2215, atomGroup: 7, atomRank: 1)
!2217 = !DILocation(line: 763, column: 17, scope: !2215)
!2218 = !DILocation(line: 767, column: 1, scope: !2187, atomGroup: 8, atomRank: 1)
!2219 = distinct !DISubprogram(name: "EftDisc_Kill", scope: !202, file: !202, line: 770, type: !711, scopeLine: 770, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2220, keyInstructions: true)
!2220 = !{!2221, !2222}
!2221 = !DILocalVariable(name: "task", arg: 1, scope: !2219, file: !202, line: 770, type: !333)
!2222 = !DILocalVariable(name: "w", scope: !2219, file: !202, line: 771, type: !40)
!2223 = !DILocation(line: 0, scope: !2219)
!2224 = !DILocation(line: 773, column: 9, scope: !2225)
!2225 = distinct !DILexicalBlock(scope: !2219, file: !202, line: 773, column: 9)
!2226 = !DILocation(line: 773, column: 18, scope: !2225, atomGroup: 1, atomRank: 2)
!2227 = !DILocation(line: 773, column: 23, scope: !2225, atomGroup: 1, atomRank: 1)
!2228 = !DILocation(line: 774, column: 20, scope: !2229)
!2229 = distinct !DILexicalBlock(scope: !2230, file: !202, line: 774, column: 13)
!2230 = distinct !DILexicalBlock(scope: !2225, file: !202, line: 773, column: 37)
!2231 = !DILocation(line: 774, column: 13, scope: !2229)
!2232 = !DILocation(line: 774, column: 24, scope: !2229, atomGroup: 3, atomRank: 2)
!2233 = !DILocation(line: 774, column: 24, scope: !2229, atomGroup: 3, atomRank: 1)
!2234 = !DILocation(line: 775, column: 23, scope: !2235)
!2235 = distinct !DILexicalBlock(scope: !2229, file: !202, line: 774, column: 67)
!2236 = !DILocation(line: 775, column: 23, scope: !2235, atomGroup: 4, atomRank: 2)
!2237 = !DILocation(line: 776, column: 19, scope: !2238, atomGroup: 5, atomRank: 2)
!2238 = distinct !DILexicalBlock(scope: !2235, file: !202, line: 776, column: 17)
!2239 = !DILocation(line: 776, column: 19, scope: !2238, atomGroup: 5, atomRank: 1)
!2240 = !DILocation(line: 777, column: 24, scope: !2241)
!2241 = distinct !DILexicalBlock(scope: !2242, file: !202, line: 777, column: 21)
!2242 = distinct !DILexicalBlock(scope: !2238, file: !202, line: 776, column: 25)
!2243 = !DILocation(line: 777, column: 30, scope: !2241)
!2244 = !DILocation(line: 777, column: 30, scope: !2241, atomGroup: 6, atomRank: 2)
!2245 = !DILocation(line: 777, column: 30, scope: !2241, atomGroup: 6, atomRank: 1)
!2246 = !DILocation(line: 778, column: 30, scope: !2247, atomGroup: 7, atomRank: 2)
!2247 = distinct !DILexicalBlock(scope: !2241, file: !202, line: 777, column: 40)
!2248 = !DILocation(line: 778, column: 30, scope: !2247, atomGroup: 7, atomRank: 1)
!2249 = !DILocation(line: 779, column: 17, scope: !2247)
!2250 = !DILocation(line: 783, column: 1, scope: !2219, atomGroup: 8, atomRank: 1)
!2251 = distinct !DISubprogram(name: "EftDisc_SetSpin", scope: !202, file: !202, line: 786, type: !2252, scopeLine: 786, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2254, keyInstructions: true)
!2252 = !DISubroutineType(types: !2253)
!2253 = !{null, !333, !38}
!2254 = !{!2255, !2256, !2257}
!2255 = !DILocalVariable(name: "task", arg: 1, scope: !2251, file: !202, line: 786, type: !333)
!2256 = !DILocalVariable(name: "spin", arg: 2, scope: !2251, file: !202, line: 786, type: !38)
!2257 = !DILocalVariable(name: "w", scope: !2251, file: !202, line: 787, type: !40)
!2258 = !DILocation(line: 0, scope: !2251)
!2259 = !DILocation(line: 789, column: 9, scope: !2260)
!2260 = distinct !DILexicalBlock(scope: !2251, file: !202, line: 789, column: 9)
!2261 = !DILocation(line: 789, column: 18, scope: !2260, atomGroup: 1, atomRank: 2)
!2262 = !DILocation(line: 789, column: 23, scope: !2260, atomGroup: 1, atomRank: 1)
!2263 = !DILocation(line: 790, column: 20, scope: !2264)
!2264 = distinct !DILexicalBlock(scope: !2265, file: !202, line: 790, column: 13)
!2265 = distinct !DILexicalBlock(scope: !2260, file: !202, line: 789, column: 37)
!2266 = !DILocation(line: 790, column: 13, scope: !2264)
!2267 = !DILocation(line: 790, column: 24, scope: !2264, atomGroup: 3, atomRank: 2)
!2268 = !DILocation(line: 790, column: 24, scope: !2264, atomGroup: 3, atomRank: 1)
!2269 = !DILocation(line: 791, column: 23, scope: !2270)
!2270 = distinct !DILexicalBlock(scope: !2264, file: !202, line: 790, column: 67)
!2271 = !DILocation(line: 791, column: 23, scope: !2270, atomGroup: 4, atomRank: 2)
!2272 = !DILocation(line: 792, column: 19, scope: !2273, atomGroup: 5, atomRank: 2)
!2273 = distinct !DILexicalBlock(scope: !2270, file: !202, line: 792, column: 17)
!2274 = !DILocation(line: 792, column: 19, scope: !2273, atomGroup: 5, atomRank: 1)
!2275 = !DILocation(line: 793, column: 24, scope: !2276)
!2276 = distinct !DILexicalBlock(scope: !2277, file: !202, line: 793, column: 21)
!2277 = distinct !DILexicalBlock(scope: !2273, file: !202, line: 792, column: 25)
!2278 = !DILocation(line: 793, column: 30, scope: !2276)
!2279 = !DILocation(line: 793, column: 30, scope: !2276, atomGroup: 6, atomRank: 2)
!2280 = !DILocation(line: 793, column: 30, scope: !2276, atomGroup: 6, atomRank: 1)
!2281 = !DILocation(line: 794, column: 24, scope: !2282)
!2282 = distinct !DILexicalBlock(scope: !2276, file: !202, line: 793, column: 40)
!2283 = !DILocation(line: 794, column: 29, scope: !2282, atomGroup: 7, atomRank: 1)
!2284 = !DILocation(line: 795, column: 17, scope: !2282)
!2285 = !DILocation(line: 799, column: 1, scope: !2251, atomGroup: 8, atomRank: 1)
!2286 = distinct !DISubprogram(name: "EftDisc_SetScale", scope: !202, file: !202, line: 802, type: !2252, scopeLine: 802, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2287, keyInstructions: true)
!2287 = !{!2288, !2289, !2290}
!2288 = !DILocalVariable(name: "task", arg: 1, scope: !2286, file: !202, line: 802, type: !333)
!2289 = !DILocalVariable(name: "scale", arg: 2, scope: !2286, file: !202, line: 802, type: !38)
!2290 = !DILocalVariable(name: "w", scope: !2286, file: !202, line: 803, type: !40)
!2291 = !DILocation(line: 0, scope: !2286)
!2292 = !DILocation(line: 805, column: 9, scope: !2293)
!2293 = distinct !DILexicalBlock(scope: !2286, file: !202, line: 805, column: 9)
!2294 = !DILocation(line: 805, column: 18, scope: !2293, atomGroup: 1, atomRank: 2)
!2295 = !DILocation(line: 805, column: 23, scope: !2293, atomGroup: 1, atomRank: 1)
!2296 = !DILocation(line: 806, column: 20, scope: !2297)
!2297 = distinct !DILexicalBlock(scope: !2298, file: !202, line: 806, column: 13)
!2298 = distinct !DILexicalBlock(scope: !2293, file: !202, line: 805, column: 37)
!2299 = !DILocation(line: 806, column: 13, scope: !2297)
!2300 = !DILocation(line: 806, column: 24, scope: !2297, atomGroup: 3, atomRank: 2)
!2301 = !DILocation(line: 806, column: 24, scope: !2297, atomGroup: 3, atomRank: 1)
!2302 = !DILocation(line: 807, column: 23, scope: !2303)
!2303 = distinct !DILexicalBlock(scope: !2297, file: !202, line: 806, column: 67)
!2304 = !DILocation(line: 807, column: 23, scope: !2303, atomGroup: 4, atomRank: 2)
!2305 = !DILocation(line: 808, column: 19, scope: !2306, atomGroup: 5, atomRank: 2)
!2306 = distinct !DILexicalBlock(scope: !2303, file: !202, line: 808, column: 17)
!2307 = !DILocation(line: 808, column: 19, scope: !2306, atomGroup: 5, atomRank: 1)
!2308 = !DILocation(line: 809, column: 24, scope: !2309)
!2309 = distinct !DILexicalBlock(scope: !2310, file: !202, line: 809, column: 21)
!2310 = distinct !DILexicalBlock(scope: !2306, file: !202, line: 808, column: 25)
!2311 = !DILocation(line: 809, column: 30, scope: !2309)
!2312 = !DILocation(line: 809, column: 30, scope: !2309, atomGroup: 6, atomRank: 2)
!2313 = !DILocation(line: 809, column: 30, scope: !2309, atomGroup: 6, atomRank: 1)
!2314 = !DILocation(line: 810, column: 28, scope: !2315)
!2315 = distinct !DILexicalBlock(scope: !2309, file: !202, line: 809, column: 40)
!2316 = !DILocation(line: 810, column: 34, scope: !2315, atomGroup: 7, atomRank: 1)
!2317 = !DILocation(line: 811, column: 17, scope: !2315)
!2318 = !DILocation(line: 815, column: 1, scope: !2286, atomGroup: 8, atomRank: 1)
!2319 = distinct !DISubprogram(name: "EftDisc_SetModelTex", scope: !202, file: !202, line: 818, type: !2320, scopeLine: 818, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2322, keyInstructions: true)
!2320 = !DISubroutineType(types: !2321)
!2321 = !{!7, !333, !5, !7, !7}
!2322 = !{!2323, !2324, !2325, !2326, !2327}
!2323 = !DILocalVariable(name: "task", arg: 1, scope: !2319, file: !202, line: 818, type: !333)
!2324 = !DILocalVariable(name: "tex", arg: 2, scope: !2319, file: !202, line: 818, type: !5)
!2325 = !DILocalVariable(name: "a", arg: 3, scope: !2319, file: !202, line: 818, type: !7)
!2326 = !DILocalVariable(name: "b", arg: 4, scope: !2319, file: !202, line: 818, type: !7)
!2327 = !DILocalVariable(name: "w", scope: !2319, file: !202, line: 819, type: !40)
!2328 = !DILocation(line: 0, scope: !2319)
!2329 = !DILocation(line: 821, column: 9, scope: !2330)
!2330 = distinct !DILexicalBlock(scope: !2319, file: !202, line: 821, column: 9)
!2331 = !DILocation(line: 821, column: 18, scope: !2330, atomGroup: 1, atomRank: 2)
!2332 = !DILocation(line: 821, column: 23, scope: !2330, atomGroup: 1, atomRank: 1)
!2333 = !DILocation(line: 822, column: 20, scope: !2334)
!2334 = distinct !DILexicalBlock(scope: !2335, file: !202, line: 822, column: 13)
!2335 = distinct !DILexicalBlock(scope: !2330, file: !202, line: 821, column: 37)
!2336 = !DILocation(line: 822, column: 13, scope: !2334)
!2337 = !DILocation(line: 822, column: 24, scope: !2334, atomGroup: 3, atomRank: 2)
!2338 = !DILocation(line: 822, column: 24, scope: !2334, atomGroup: 3, atomRank: 1)
!2339 = !DILocation(line: 823, column: 23, scope: !2340)
!2340 = distinct !DILexicalBlock(scope: !2334, file: !202, line: 822, column: 67)
!2341 = !DILocation(line: 823, column: 23, scope: !2340, atomGroup: 4, atomRank: 2)
!2342 = !DILocation(line: 824, column: 19, scope: !2343, atomGroup: 5, atomRank: 2)
!2343 = distinct !DILexicalBlock(scope: !2340, file: !202, line: 824, column: 17)
!2344 = !DILocation(line: 824, column: 19, scope: !2343, atomGroup: 5, atomRank: 1)
!2345 = !DILocation(line: 825, column: 24, scope: !2346)
!2346 = distinct !DILexicalBlock(scope: !2347, file: !202, line: 825, column: 21)
!2347 = distinct !DILexicalBlock(scope: !2343, file: !202, line: 824, column: 25)
!2348 = !DILocation(line: 825, column: 30, scope: !2346)
!2349 = !DILocation(line: 825, column: 30, scope: !2346, atomGroup: 6, atomRank: 2)
!2350 = !DILocation(line: 825, column: 30, scope: !2346, atomGroup: 6, atomRank: 1)
!2351 = !DILocation(line: 826, column: 39, scope: !2352)
!2352 = distinct !DILexicalBlock(scope: !2346, file: !202, line: 825, column: 40)
!2353 = !DILocation(line: 826, column: 36, scope: !2352)
!2354 = !DILocation(line: 826, column: 21, scope: !2352)
!2355 = !DILocation(line: 827, column: 21, scope: !2352)
!2356 = !DILocation(line: 828, column: 36, scope: !2352)
!2357 = !DILocation(line: 828, column: 39, scope: !2352)
!2358 = !DILocation(line: 0, scope: !1303, inlinedAt: !2359)
!2359 = distinct !DILocation(line: 828, column: 21, scope: !2352)
!2360 = !DILocation(line: 322, column: 19, scope: !1303, inlinedAt: !2359, atomGroup: 1, atomRank: 2)
!2361 = !DILocation(line: 322, column: 12, scope: !1303, inlinedAt: !2359)
!2362 = !DILocation(line: 322, column: 17, scope: !1303, inlinedAt: !2359, atomGroup: 1, atomRank: 1)
!2363 = !DILocation(line: 323, column: 12, scope: !1303, inlinedAt: !2359, atomGroup: 2, atomRank: 1)
!2364 = !DILocation(line: 324, column: 8, scope: !1303, inlinedAt: !2359)
!2365 = !DILocation(line: 324, column: 15, scope: !1303, inlinedAt: !2359)
!2366 = !DILocation(line: 324, column: 15, scope: !1303, inlinedAt: !2359, atomGroup: 3, atomRank: 1)
!2367 = !DILocation(line: 325, column: 8, scope: !1303, inlinedAt: !2359)
!2368 = !DILocation(line: 325, column: 15, scope: !1303, inlinedAt: !2359)
!2369 = !DILocation(line: 325, column: 15, scope: !1303, inlinedAt: !2359, atomGroup: 4, atomRank: 1)
!2370 = !DILocation(line: 829, column: 17, scope: !2352)
!2371 = !DILocation(line: 833, column: 1, scope: !2319, atomGroup: 7, atomRank: 1)
!2372 = !DISubprogram(name: "EftMesh_SetTex", scope: !202, file: !202, line: 95, type: !1244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2373 = !DISubprogram(name: "EftMesh_SetTexBase", scope: !202, file: !202, line: 97, type: !920, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2374 = distinct !DISubprogram(name: "EftDisc_SetLastHit", scope: !202, file: !202, line: 836, type: !766, scopeLine: 836, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2375, keyInstructions: true)
!2375 = !{!2376, !2377, !2378}
!2376 = !DILocalVariable(name: "task", arg: 1, scope: !2374, file: !202, line: 836, type: !333)
!2377 = !DILocalVariable(name: "on", arg: 2, scope: !2374, file: !202, line: 836, type: !7)
!2378 = !DILocalVariable(name: "w", scope: !2374, file: !202, line: 837, type: !40)
!2379 = !DILocation(line: 0, scope: !2374)
!2380 = !DILocation(line: 839, column: 9, scope: !2381)
!2381 = distinct !DILexicalBlock(scope: !2374, file: !202, line: 839, column: 9)
!2382 = !DILocation(line: 839, column: 18, scope: !2381, atomGroup: 1, atomRank: 2)
!2383 = !DILocation(line: 839, column: 23, scope: !2381, atomGroup: 1, atomRank: 1)
!2384 = !DILocation(line: 840, column: 20, scope: !2385)
!2385 = distinct !DILexicalBlock(scope: !2386, file: !202, line: 840, column: 13)
!2386 = distinct !DILexicalBlock(scope: !2381, file: !202, line: 839, column: 37)
!2387 = !DILocation(line: 840, column: 13, scope: !2385)
!2388 = !DILocation(line: 840, column: 24, scope: !2385, atomGroup: 3, atomRank: 2)
!2389 = !DILocation(line: 840, column: 24, scope: !2385, atomGroup: 3, atomRank: 1)
!2390 = !DILocation(line: 841, column: 23, scope: !2391)
!2391 = distinct !DILexicalBlock(scope: !2385, file: !202, line: 840, column: 67)
!2392 = !DILocation(line: 841, column: 23, scope: !2391, atomGroup: 4, atomRank: 2)
!2393 = !DILocation(line: 842, column: 19, scope: !2394, atomGroup: 5, atomRank: 2)
!2394 = distinct !DILexicalBlock(scope: !2391, file: !202, line: 842, column: 17)
!2395 = !DILocation(line: 842, column: 19, scope: !2394, atomGroup: 5, atomRank: 1)
!2396 = !DILocation(line: 843, column: 24, scope: !2397)
!2397 = distinct !DILexicalBlock(scope: !2398, file: !202, line: 843, column: 21)
!2398 = distinct !DILexicalBlock(scope: !2394, file: !202, line: 842, column: 25)
!2399 = !DILocation(line: 843, column: 30, scope: !2397)
!2400 = !DILocation(line: 843, column: 30, scope: !2397, atomGroup: 6, atomRank: 2)
!2401 = !DILocation(line: 843, column: 30, scope: !2397, atomGroup: 6, atomRank: 1)
!2402 = !DILocation(line: 844, column: 28, scope: !2403)
!2403 = distinct !DILexicalBlock(scope: !2397, file: !202, line: 843, column: 40)
!2404 = !DILocation(line: 844, column: 36, scope: !2403, atomGroup: 7, atomRank: 1)
!2405 = !DILocation(line: 845, column: 17, scope: !2403)
!2406 = !DILocation(line: 849, column: 1, scope: !2374, atomGroup: 8, atomRank: 1)
!2407 = distinct !DISubprogram(name: "EftDisc_SetFlag200", scope: !202, file: !202, line: 852, type: !711, scopeLine: 852, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2408, keyInstructions: true)
!2408 = !{!2409, !2410}
!2409 = !DILocalVariable(name: "task", arg: 1, scope: !2407, file: !202, line: 852, type: !333)
!2410 = !DILocalVariable(name: "w", scope: !2407, file: !202, line: 853, type: !40)
!2411 = !DILocation(line: 0, scope: !2407)
!2412 = !DILocation(line: 855, column: 9, scope: !2413)
!2413 = distinct !DILexicalBlock(scope: !2407, file: !202, line: 855, column: 9)
!2414 = !DILocation(line: 855, column: 18, scope: !2413, atomGroup: 1, atomRank: 2)
!2415 = !DILocation(line: 855, column: 23, scope: !2413, atomGroup: 1, atomRank: 1)
!2416 = !DILocation(line: 856, column: 20, scope: !2417)
!2417 = distinct !DILexicalBlock(scope: !2418, file: !202, line: 856, column: 13)
!2418 = distinct !DILexicalBlock(scope: !2413, file: !202, line: 855, column: 37)
!2419 = !DILocation(line: 856, column: 13, scope: !2417)
!2420 = !DILocation(line: 856, column: 24, scope: !2417, atomGroup: 3, atomRank: 2)
!2421 = !DILocation(line: 856, column: 24, scope: !2417, atomGroup: 3, atomRank: 1)
!2422 = !DILocation(line: 857, column: 23, scope: !2423)
!2423 = distinct !DILexicalBlock(scope: !2417, file: !202, line: 856, column: 67)
!2424 = !DILocation(line: 857, column: 23, scope: !2423, atomGroup: 4, atomRank: 2)
!2425 = !DILocation(line: 858, column: 19, scope: !2426, atomGroup: 5, atomRank: 2)
!2426 = distinct !DILexicalBlock(scope: !2423, file: !202, line: 858, column: 17)
!2427 = !DILocation(line: 858, column: 19, scope: !2426, atomGroup: 5, atomRank: 1)
!2428 = !DILocation(line: 859, column: 24, scope: !2429)
!2429 = distinct !DILexicalBlock(scope: !2430, file: !202, line: 859, column: 21)
!2430 = distinct !DILexicalBlock(scope: !2426, file: !202, line: 858, column: 25)
!2431 = !DILocation(line: 859, column: 30, scope: !2429)
!2432 = !DILocation(line: 859, column: 30, scope: !2429, atomGroup: 6, atomRank: 2)
!2433 = !DILocation(line: 859, column: 30, scope: !2429, atomGroup: 6, atomRank: 1)
!2434 = !DILocation(line: 860, column: 30, scope: !2435, atomGroup: 7, atomRank: 2)
!2435 = distinct !DILexicalBlock(scope: !2429, file: !202, line: 859, column: 40)
!2436 = !DILocation(line: 860, column: 30, scope: !2435, atomGroup: 7, atomRank: 1)
!2437 = !DILocation(line: 861, column: 17, scope: !2435)
!2438 = !DILocation(line: 865, column: 1, scope: !2407, atomGroup: 8, atomRank: 1)
!2439 = distinct !DISubprogram(name: "EftDisc_IsAlive", scope: !202, file: !202, line: 868, type: !2440, scopeLine: 868, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2442, keyInstructions: true)
!2440 = !DISubroutineType(types: !2441)
!2441 = !{!7, !333}
!2442 = !{!2443, !2444}
!2443 = !DILocalVariable(name: "task", arg: 1, scope: !2439, file: !202, line: 868, type: !333)
!2444 = !DILocalVariable(name: "w", scope: !2439, file: !202, line: 869, type: !40)
!2445 = !DILocation(line: 0, scope: !2439)
!2446 = !DILocation(line: 871, column: 9, scope: !2447)
!2447 = distinct !DILexicalBlock(scope: !2439, file: !202, line: 871, column: 9)
!2448 = !DILocation(line: 871, column: 18, scope: !2447, atomGroup: 1, atomRank: 2)
!2449 = !DILocation(line: 871, column: 18, scope: !2447, atomGroup: 1, atomRank: 1)
!2450 = !DILocation(line: 877, column: 16, scope: !2451)
!2451 = distinct !DILexicalBlock(scope: !2439, file: !202, line: 877, column: 9)
!2452 = !DILocation(line: 877, column: 9, scope: !2451)
!2453 = !DILocation(line: 877, column: 20, scope: !2451, atomGroup: 5, atomRank: 2)
!2454 = !DILocation(line: 877, column: 20, scope: !2451, atomGroup: 5, atomRank: 1)
!2455 = !DILocation(line: 880, column: 15, scope: !2439)
!2456 = !DILocation(line: 880, column: 15, scope: !2439, atomGroup: 7, atomRank: 2)
!2457 = !DILocation(line: 881, column: 11, scope: !2458, atomGroup: 8, atomRank: 2)
!2458 = distinct !DILexicalBlock(scope: !2439, file: !202, line: 881, column: 9)
!2459 = !DILocation(line: 881, column: 11, scope: !2458, atomGroup: 8, atomRank: 1)
!2460 = !DILocation(line: 884, column: 12, scope: !2461)
!2461 = distinct !DILexicalBlock(scope: !2439, file: !202, line: 884, column: 9)
!2462 = !DILocation(line: 884, column: 18, scope: !2461)
!2463 = !DILocation(line: 888, column: 1, scope: !2439, atomGroup: 13, atomRank: 1)
!2464 = distinct !DISubprogram(name: "Port_StoryNativeDiscEnd", scope: !202, file: !202, line: 894, type: !282, scopeLine: 894, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2465 = !DILocation(line: 894, column: 39, scope: !2466)
!2466 = distinct !DILexicalBlock(scope: !2464, file: !202, line: 894, column: 39)
!2467 = !DILocation(line: 894, column: 39, scope: !2466, atomGroup: 1, atomRank: 2)
!2468 = !DILocation(line: 894, column: 39, scope: !2466, atomGroup: 1, atomRank: 1)
!2469 = !DILocation(line: 894, column: 64, scope: !2470)
!2470 = distinct !DILexicalBlock(scope: !2466, file: !202, line: 894, column: 50)
!2471 = !DILocation(line: 0, scope: !2219, inlinedAt: !2472)
!2472 = distinct !DILocation(line: 894, column: 51, scope: !2470)
!2473 = !DILocation(line: 773, column: 9, scope: !2225, inlinedAt: !2472)
!2474 = !DILocation(line: 773, column: 18, scope: !2225, inlinedAt: !2472, atomGroup: 1, atomRank: 2)
!2475 = !DILocation(line: 773, column: 23, scope: !2225, inlinedAt: !2472, atomGroup: 1, atomRank: 1)
!2476 = !DILocation(line: 774, column: 20, scope: !2229, inlinedAt: !2472)
!2477 = !DILocation(line: 774, column: 13, scope: !2229, inlinedAt: !2472)
!2478 = !DILocation(line: 774, column: 24, scope: !2229, inlinedAt: !2472, atomGroup: 3, atomRank: 2)
!2479 = !DILocation(line: 774, column: 24, scope: !2229, inlinedAt: !2472, atomGroup: 3, atomRank: 1)
!2480 = !DILocation(line: 775, column: 23, scope: !2235, inlinedAt: !2472)
!2481 = !DILocation(line: 775, column: 23, scope: !2235, inlinedAt: !2472, atomGroup: 4, atomRank: 2)
!2482 = !DILocation(line: 776, column: 19, scope: !2238, inlinedAt: !2472, atomGroup: 5, atomRank: 2)
!2483 = !DILocation(line: 776, column: 19, scope: !2238, inlinedAt: !2472, atomGroup: 5, atomRank: 1)
!2484 = !DILocation(line: 777, column: 24, scope: !2241, inlinedAt: !2472)
!2485 = !DILocation(line: 777, column: 30, scope: !2241, inlinedAt: !2472)
!2486 = !DILocation(line: 777, column: 30, scope: !2241, inlinedAt: !2472, atomGroup: 6, atomRank: 2)
!2487 = !DILocation(line: 777, column: 30, scope: !2241, inlinedAt: !2472, atomGroup: 6, atomRank: 1)
!2488 = !DILocation(line: 778, column: 30, scope: !2247, inlinedAt: !2472, atomGroup: 7, atomRank: 2)
!2489 = !DILocation(line: 778, column: 30, scope: !2247, inlinedAt: !2472, atomGroup: 7, atomRank: 1)
!2490 = !DILocation(line: 779, column: 17, scope: !2247, inlinedAt: !2472)
!2491 = !DILocation(line: 894, column: 86, scope: !2470, atomGroup: 2, atomRank: 1)
!2492 = !DILocation(line: 894, column: 89, scope: !2470)
!2493 = !DILocation(line: 894, column: 90, scope: !2464, atomGroup: 3, atomRank: 1)
!2494 = distinct !DISubprogram(name: "Port_StoryNativeDiscUpdate", scope: !202, file: !202, line: 895, type: !253, scopeLine: 895, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2495, keyInstructions: true)
!2495 = !{!2496, !2497, !2498, !2499, !2500}
!2496 = !DILocalVariable(name: "t", arg: 1, scope: !2494, file: !202, line: 895, type: !5)
!2497 = !DILocalVariable(name: "w", scope: !2494, file: !202, line: 895, type: !40)
!2498 = !DILocalVariable(name: "k", scope: !2494, file: !202, line: 895, type: !39)
!2499 = !DILocalVariable(name: "a", scope: !2494, file: !202, line: 895, type: !39)
!2500 = !DILocalVariable(name: "m", scope: !2494, file: !202, line: 895, type: !2501)
!2501 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !2502, line: 27, baseType: !2503)
!2502 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!2503 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !2502, line: 25, size: 512, elements: !2504)
!2504 = !{!2505}
!2505 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !2503, file: !2502, line: 26, baseType: !2506, size: 512)
!2506 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 512, elements: !2507)
!2507 = !{!121, !121}
!2508 = distinct !DIAssignID()
!2509 = !DILocation(line: 0, scope: !2494)
!2510 = !DILocation(line: 895, column: 76, scope: !2494)
!2511 = !DILocation(line: 896, column: 6, scope: !2512)
!2512 = distinct !DILexicalBlock(scope: !2494, file: !202, line: 896, column: 5)
!2513 = !DILocation(line: 896, column: 6, scope: !2512, atomGroup: 1, atomRank: 2)
!2514 = !DILocation(line: 896, column: 16, scope: !2512, atomGroup: 1, atomRank: 1)
!2515 = !DILocation(line: 896, column: 55, scope: !2494)
!2516 = !DILocation(line: 896, column: 55, scope: !2494, atomGroup: 4, atomRank: 2)
!2517 = !DILocation(line: 896, column: 64, scope: !2518, atomGroup: 5, atomRank: 2)
!2518 = distinct !DILexicalBlock(scope: !2494, file: !202, line: 896, column: 63)
!2519 = !DILocation(line: 896, column: 63, scope: !2518, atomGroup: 5, atomRank: 1)
!2520 = !DILocation(line: 897, column: 4, scope: !2494)
!2521 = !DILocation(line: 897, column: 23, scope: !2494)
!2522 = !DILocation(line: 897, column: 19, scope: !2494, atomGroup: 7, atomRank: 2)
!2523 = !DILocation(line: 897, column: 33, scope: !2494)
!2524 = !DILocation(line: 897, column: 38, scope: !2494, atomGroup: 8, atomRank: 2)
!2525 = !DILocation(line: 897, column: 53, scope: !2494)
!2526 = !DILocation(line: 898, column: 12, scope: !2494)
!2527 = !DILocation(line: 898, column: 24, scope: !2494, atomGroup: 9, atomRank: 2)
!2528 = !DILocation(line: 898, column: 11, scope: !2494, atomGroup: 9, atomRank: 1)
!2529 = distinct !DIAssignID()
!2530 = !DILocation(line: 898, column: 38, scope: !2494)
!2531 = !DILocation(line: 898, column: 37, scope: !2494)
!2532 = !DILocation(line: 898, column: 50, scope: !2494, atomGroup: 10, atomRank: 2)
!2533 = !DILocation(line: 898, column: 27, scope: !2494)
!2534 = !DILocation(line: 898, column: 36, scope: !2494, atomGroup: 10, atomRank: 1)
!2535 = distinct !DIAssignID()
!2536 = !DILocation(line: 898, column: 53, scope: !2494)
!2537 = !DILocation(line: 898, column: 62, scope: !2494, atomGroup: 11, atomRank: 1)
!2538 = distinct !DIAssignID()
!2539 = !DILocation(line: 898, column: 75, scope: !2494)
!2540 = !DILocation(line: 898, column: 87, scope: !2494, atomGroup: 12, atomRank: 2)
!2541 = !DILocation(line: 898, column: 65, scope: !2494)
!2542 = !DILocation(line: 898, column: 74, scope: !2494, atomGroup: 12, atomRank: 1)
!2543 = distinct !DIAssignID()
!2544 = !DILocation(line: 898, column: 100, scope: !2494)
!2545 = !DILocation(line: 898, column: 112, scope: !2494, atomGroup: 13, atomRank: 2)
!2546 = !DILocation(line: 898, column: 90, scope: !2494)
!2547 = !DILocation(line: 898, column: 99, scope: !2494, atomGroup: 13, atomRank: 1)
!2548 = distinct !DIAssignID()
!2549 = !DILocation(line: 899, column: 26, scope: !2494, atomGroup: 14, atomRank: 2)
!2550 = !DILocation(line: 899, column: 2, scope: !2494)
!2551 = !DILocation(line: 899, column: 11, scope: !2494, atomGroup: 14, atomRank: 1)
!2552 = distinct !DIAssignID()
!2553 = !DILocation(line: 899, column: 52, scope: !2494, atomGroup: 15, atomRank: 2)
!2554 = !DILocation(line: 899, column: 28, scope: !2494)
!2555 = !DILocation(line: 899, column: 37, scope: !2494, atomGroup: 15, atomRank: 1)
!2556 = distinct !DIAssignID()
!2557 = !DILocation(line: 899, column: 78, scope: !2494, atomGroup: 16, atomRank: 2)
!2558 = !DILocation(line: 899, column: 54, scope: !2494)
!2559 = !DILocation(line: 899, column: 63, scope: !2494, atomGroup: 16, atomRank: 1)
!2560 = distinct !DIAssignID()
!2561 = !DILocation(line: 899, column: 80, scope: !2494)
!2562 = !DILocation(line: 899, column: 89, scope: !2494, atomGroup: 17, atomRank: 1)
!2563 = distinct !DIAssignID()
!2564 = !DILocation(line: 900, column: 9, scope: !2494)
!2565 = !DILocation(line: 900, column: 13, scope: !2494, atomGroup: 18, atomRank: 1)
!2566 = !DILocation(line: 900, column: 30, scope: !2494)
!2567 = !DILocation(line: 900, column: 35, scope: !2494, atomGroup: 19, atomRank: 1)
!2568 = !DILocation(line: 900, column: 67, scope: !2494)
!2569 = !DILocation(line: 900, column: 73, scope: !2494, atomGroup: 20, atomRank: 1)
!2570 = !DILocation(line: 900, column: 107, scope: !2494)
!2571 = !DILocation(line: 900, column: 107, scope: !2494, atomGroup: 21, atomRank: 2)
!2572 = !DILocation(line: 900, column: 107, scope: !2494, atomGroup: 21, atomRank: 1)
!2573 = !DILocation(line: 900, column: 126, scope: !2494)
!2574 = !DILocation(line: 900, column: 110, scope: !2494)
!2575 = !DILocation(line: 901, column: 135, scope: !2576)
!2576 = distinct !DILexicalBlock(scope: !2494, file: !202, line: 901, column: 2)
!2577 = !DILocation(line: 901, column: 132, scope: !2576)
!2578 = !DILocation(line: 901, column: 156, scope: !2576)
!2579 = !DILocation(line: 901, column: 171, scope: !2576)
!2580 = !DILocation(line: 901, column: 189, scope: !2576)
!2581 = !DILocation(line: 901, column: 185, scope: !2576)
!2582 = !DILocation(line: 901, column: 193, scope: !2576)
!2583 = !DILocation(line: 901, column: 110, scope: !2576)
!2584 = !DILocation(line: 901, column: 212, scope: !2494, atomGroup: 22, atomRank: 1)
!2585 = !DILocation(line: 902, column: 1, scope: !2494)
!2586 = !DILocation(line: 902, column: 1, scope: !2494, atomGroup: 23, atomRank: 1)
!2587 = !DISubprogram(name: "Port_StoryFitDiscMesh", scope: !202, file: !202, line: 901, type: !2588, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2588 = !DISubroutineType(types: !2589)
!2589 = !{null, !5, !416, !39, !39}
!2590 = distinct !DISubprogram(name: "Port_StoryNativeDiscPlace", scope: !202, file: !202, line: 903, type: !2591, scopeLine: 903, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2593, keyInstructions: true)
!2591 = !DISubroutineType(types: !2592)
!2592 = !{!9, !9, !416, !39, !9}
!2593 = !{!2594, !2595, !2596, !2597, !2598}
!2594 = !DILocalVariable(name: "obj", arg: 1, scope: !2590, file: !202, line: 903, type: !9)
!2595 = !DILocalVariable(name: "p", arg: 2, scope: !2590, file: !202, line: 903, type: !416)
!2596 = !DILocalVariable(name: "scale", arg: 3, scope: !2590, file: !202, line: 903, type: !39)
!2597 = !DILocalVariable(name: "palette", arg: 4, scope: !2590, file: !202, line: 903, type: !9)
!2598 = !DILocalVariable(name: "a", scope: !2590, file: !202, line: 903, type: !63)
!2599 = distinct !DIAssignID()
!2600 = !DILocation(line: 0, scope: !2590)
!2601 = !DILocation(line: 903, column: 80, scope: !2590)
!2602 = !DILocation(line: 904, column: 6, scope: !2603)
!2603 = distinct !DILexicalBlock(scope: !2590, file: !202, line: 904, column: 5)
!2604 = !DILocation(line: 904, column: 6, scope: !2603, atomGroup: 1, atomRank: 2)
!2605 = !DILocation(line: 904, column: 14, scope: !2603, atomGroup: 1, atomRank: 1)
!2606 = !DILocation(line: 904, column: 27, scope: !2603)
!2607 = !DILocation(line: 904, column: 17, scope: !2603, atomGroup: 2, atomRank: 2)
!2608 = !DILocation(line: 904, column: 30, scope: !2603, atomGroup: 2, atomRank: 1)
!2609 = !DILocation(line: 904, column: 48, scope: !2603)
!2610 = !DILocation(line: 904, column: 33, scope: !2603, atomGroup: 3, atomRank: 2)
!2611 = !DILocation(line: 904, column: 52, scope: !2603, atomGroup: 3, atomRank: 1)
!2612 = !DILocation(line: 905, column: 16, scope: !2590, atomGroup: 6, atomRank: 1)
!2613 = !DILocation(line: 905, column: 34, scope: !2590, atomGroup: 7, atomRank: 1)
!2614 = !DILocation(line: 906, column: 6, scope: !2615)
!2615 = distinct !DILexicalBlock(scope: !2590, file: !202, line: 906, column: 5)
!2616 = !DILocation(line: 906, column: 6, scope: !2615, atomGroup: 8, atomRank: 2)
!2617 = !DILocation(line: 906, column: 5, scope: !2615, atomGroup: 8, atomRank: 1)
!2618 = !DILocation(line: 906, column: 18, scope: !2619)
!2619 = distinct !DILexicalBlock(scope: !2615, file: !202, line: 906, column: 17)
!2620 = !DILocation(line: 906, column: 49, scope: !2619, atomGroup: 9, atomRank: 2)
!2621 = !DILocation(line: 906, column: 43, scope: !2619)
!2622 = !DILocation(line: 906, column: 48, scope: !2619, atomGroup: 9, atomRank: 1)
!2623 = distinct !DIAssignID()
!2624 = !DILocation(line: 906, column: 55, scope: !2619)
!2625 = !DILocation(line: 906, column: 59, scope: !2619, atomGroup: 10, atomRank: 1)
!2626 = distinct !DIAssignID()
!2627 = !DILocation(line: 906, column: 64, scope: !2619)
!2628 = !DILocation(line: 906, column: 68, scope: !2619, atomGroup: 11, atomRank: 1)
!2629 = distinct !DIAssignID()
!2630 = !DILocation(line: 906, column: 78, scope: !2619, atomGroup: 12, atomRank: 2)
!2631 = !DILocation(line: 906, column: 73, scope: !2619)
!2632 = !DILocation(line: 906, column: 77, scope: !2619, atomGroup: 12, atomRank: 1)
!2633 = distinct !DIAssignID()
!2634 = !DILocation(line: 906, column: 88, scope: !2619)
!2635 = !DILocation(line: 906, column: 93, scope: !2619, atomGroup: 13, atomRank: 1)
!2636 = distinct !DIAssignID()
!2637 = !DILocation(line: 906, column: 98, scope: !2619)
!2638 = !DILocation(line: 906, column: 102, scope: !2619, atomGroup: 14, atomRank: 1)
!2639 = distinct !DIAssignID()
!2640 = !DILocation(line: 906, column: 108, scope: !2619)
!2641 = !DILocation(line: 906, column: 112, scope: !2619, atomGroup: 15, atomRank: 1)
!2642 = distinct !DIAssignID()
!2643 = !DILocation(line: 906, column: 129, scope: !2619)
!2644 = !DILocation(line: 906, column: 133, scope: !2619, atomGroup: 16, atomRank: 1)
!2645 = distinct !DIAssignID()
!2646 = !DILocation(line: 907, column: 34, scope: !2619)
!2647 = !DILocation(line: 907, column: 44, scope: !2619)
!2648 = !DILocation(line: 907, column: 49, scope: !2619)
!2649 = !DILocation(line: 907, column: 14, scope: !2619, atomGroup: 17, atomRank: 3)
!2650 = !DILocation(line: 907, column: 14, scope: !2619, atomGroup: 17, atomRank: 2)
!2651 = !DILocation(line: 907, column: 13, scope: !2619, atomGroup: 17, atomRank: 1)
!2652 = !DILocation(line: 908, column: 19, scope: !2590, atomGroup: 18, atomRank: 3)
!2653 = !DILocation(line: 908, column: 19, scope: !2590, atomGroup: 18, atomRank: 2)
!2654 = !DILocation(line: 907, column: 69, scope: !2619)
!2655 = !DILocation(line: 909, column: 1, scope: !2590)
!2656 = !DILocation(line: 909, column: 1, scope: !2590, atomGroup: 19, atomRank: 1)
!2657 = distinct !DISubprogram(name: "Port_StoryNativeDiscReset", scope: !202, file: !202, line: 913, type: !282, scopeLine: 913, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2658 = !DILocation(line: 913, column: 48, scope: !2657, atomGroup: 1, atomRank: 1)
!2659 = !DILocation(line: 913, column: 51, scope: !2657, atomGroup: 2, atomRank: 1)

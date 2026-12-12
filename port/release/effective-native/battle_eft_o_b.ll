; ModuleID = '/src/src/battle/eft_o_b.c'
source_filename = "/src/src/battle/eft_o_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.PortBigShot = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, %struct.Vec4, [12 x i8], [80 x i8] }
%struct.Vec4 = type { float, float, float, float }
%struct.EftOVec = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftOGroup = type { i32, i32, i8, [7 x i8] }
%struct.EftOPart = type { [8 x i8], i8, i8, i8, [53 x i8] }
%struct.EftBlastObjSel = type { i32, i32 }
%struct.EftOEmitNode = type { i32, [3 x i32], %struct.Vec4 }
%struct.EftBlastObjArg = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, float, float, float, i32 }

@sBigShot = internal global [60 x %struct.PortBigShot] zeroinitializer, align 16, !dbg !0
@sBigShotEpoch = internal unnamed_addr global i32 1, align 4, !dbg !206
@.str = private unnamed_addr constant [45 x i8] c"big shot redirected original/new/tier/effect\00", align 1, !dbg !199
@__const.EftBlastObj_UpdateModel.ofs = private unnamed_addr constant %struct.EftOVec { float 0.000000e+00, float 5.500000e+00, float 0.000000e+00, float 1.000000e+00 }, align 16
@__const.EftBlastObj_Init.slots = private unnamed_addr constant [7 x i32] [i32 0, i32 1, i32 3, i32 4, i32 5, i32 -1, i32 -1], align 16
@__const.EftBlastObj_Init.bits = private unnamed_addr constant [6 x i32] [i32 2, i32 4, i32 8, i32 16, i32 32, i32 64], align 16
@gEftBlastObjMgr = external local_unnamed_addr global i32, align 4
@gEftBlastObjList = external local_unnamed_addr global i32, align 4
@gEftBlastObjClass = external global [6 x i32], align 16

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_BigShotSource(ptr noundef readnone captures(address) %0) local_unnamed_addr #0 !dbg !236 {
    #dbg_value(ptr %0, !241, !DIExpression(), !243)
    #dbg_value(i32 0, !242, !DIExpression(), !243)
  %2 = load i32, ptr @sBigShotEpoch, align 4
  br label %3, !dbg !244

3:                                                ; preds = %35, %1
  %4 = phi i64 [ 0, %1 ], [ %36, %35 ]
    #dbg_value(i64 %4, !242, !DIExpression(), !243)
  %5 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %4, !dbg !245
  %6 = load i32, ptr %5, align 16, !dbg !248
  %7 = icmp eq i32 %6, 0, !dbg !249
  br i1 %7, label %19, label %8, !dbg !250

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !251
  %10 = load i32, ptr %9, align 4, !dbg !251
  %11 = icmp eq i32 %10, %2, !dbg !252
  br i1 %11, label %12, label %19, !dbg !253

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !254
  %14 = load i32, ptr %13, align 16, !dbg !254
  %15 = icmp ne i32 %14, 0, !dbg !255
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 64
  %17 = icmp eq ptr %0, %16
  %18 = select i1 %15, i1 %17, i1 false, !dbg !256
  br i1 %18, label %38, label %19, !dbg !256

19:                                               ; preds = %3, %8, %12
    #dbg_value(i64 %4, !242, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !243)
  %20 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %4, !dbg !245
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 144, !dbg !245
  %22 = load i32, ptr %21, align 16, !dbg !248
  %23 = icmp eq i32 %22, 0, !dbg !257
  br i1 %23, label %35, label %24, !dbg !258

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr %20, i64 156, !dbg !251
  %26 = load i32, ptr %25, align 4, !dbg !251
  %27 = icmp eq i32 %26, %2, !dbg !259
  br i1 %27, label %28, label %35, !dbg !260

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 160, !dbg !254
  %30 = load i32, ptr %29, align 16, !dbg !254
  %31 = icmp ne i32 %30, 0, !dbg !261
  %32 = getelementptr inbounds nuw i8, ptr %20, i64 208
  %33 = icmp eq ptr %0, %32
  %34 = select i1 %31, i1 %33, i1 false, !dbg !262
  br i1 %34, label %38, label %35, !dbg !262

35:                                               ; preds = %28, %24, %19
  %36 = add nuw nsw i64 %4, 2, !dbg !263
    #dbg_value(i64 %36, !242, !DIExpression(), !243)
  %37 = icmp eq i64 %36, 60, !dbg !264
  br i1 %37, label %38, label %3, !dbg !265, !llvm.loop !266

38:                                               ; preds = %35, %28, %12
  %39 = phi i32 [ 1, %12 ], [ 0, %35 ], [ 1, %28 ], !dbg !269
  ret i32 %39, !dbg !270
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_BigShotReset() local_unnamed_addr #2 !dbg !271 {
  %1 = load i32, ptr @sBigShotEpoch, align 4, !dbg !274
  %2 = add i32 %1, 1, !dbg !276
  %3 = tail call i32 @llvm.umax.i32(i32 %2, i32 1), !dbg !277
  store i32 %3, ptr @sBigShotEpoch, align 4, !dbg !278
  ret void, !dbg !279
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_BigShotReady(ptr noundef %0) local_unnamed_addr #3 !dbg !280 {
    #dbg_value(ptr %0, !282, !DIExpression(), !310)
    #dbg_value(ptr %0, !311, !DIExpression(), !317)
    #dbg_value(i32 0, !316, !DIExpression(), !317)
  %2 = ptrtoint ptr %0 to i64
  %3 = trunc i64 %2 to i32
  br label %27, !dbg !319

4:                                                ; preds = %27
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !317)
  %5 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !320
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 144, !dbg !320
  %7 = load i32, ptr %6, align 16, !dbg !323
  %8 = icmp eq i32 %7, %3, !dbg !324
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !317)
  br i1 %8, label %38, label %9, !dbg !325

9:                                                ; preds = %4
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !317)
  %10 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !320
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 288, !dbg !320
  %12 = load i32, ptr %11, align 16, !dbg !323
  %13 = icmp eq i32 %12, %3, !dbg !326
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !317)
  br i1 %13, label %36, label %14, !dbg !327

14:                                               ; preds = %9
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !317)
  %15 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !320
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 432, !dbg !320
  %17 = load i32, ptr %16, align 16, !dbg !323
  %18 = icmp eq i32 %17, %3, !dbg !328
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !317)
  br i1 %18, label %34, label %19, !dbg !329

19:                                               ; preds = %14
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !317)
  %20 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !320
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 576, !dbg !320
  %22 = load i32, ptr %21, align 16, !dbg !323
  %23 = icmp eq i32 %22, %3, !dbg !330
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !317)
  br i1 %23, label %32, label %24, !dbg !331

24:                                               ; preds = %19
  %25 = add nuw nsw i64 %28, 5, !dbg !332
    #dbg_value(i64 %25, !316, !DIExpression(), !317)
  %26 = icmp eq i64 %25, 60, !dbg !333
  br i1 %26, label %91, label %27, !dbg !334, !llvm.loop !335

27:                                               ; preds = %24, %1
  %28 = phi i64 [ 0, %1 ], [ %25, %24 ]
    #dbg_value(i64 %28, !316, !DIExpression(), !317)
  %29 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !320
  %30 = load i32, ptr %29, align 16, !dbg !323
  %31 = icmp eq i32 %30, %3, !dbg !338
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !317)
  br i1 %31, label %40, label %4, !dbg !339

32:                                               ; preds = %19
  %33 = getelementptr inbounds nuw i8, ptr %20, i64 576
  br label %40

34:                                               ; preds = %14
  %35 = getelementptr inbounds nuw i8, ptr %15, i64 432
  br label %40

36:                                               ; preds = %9
  %37 = getelementptr inbounds nuw i8, ptr %10, i64 288
  br label %40

38:                                               ; preds = %4
  %39 = getelementptr inbounds nuw i8, ptr %5, i64 144
  br label %40

40:                                               ; preds = %27, %38, %36, %34, %32
  %41 = phi ptr [ %39, %38 ], [ %37, %36 ], [ %35, %34 ], [ %33, %32 ], [ %29, %27 ], !dbg !320
    #dbg_value(ptr %41, !283, !DIExpression(), !310)
    #dbg_value(ptr %0, !285, !DIExpression(), !310)
  %42 = icmp eq ptr %0, null
  br i1 %42, label %91, label %43, !dbg !340

43:                                               ; preds = %40
  %44 = getelementptr inbounds nuw i8, ptr %41, i64 16, !dbg !342
  %45 = load i32, ptr %44, align 16, !dbg !342
  %46 = icmp eq i32 %45, 0, !dbg !343
  br i1 %46, label %47, label %91, !dbg !344

47:                                               ; preds = %43
  %48 = getelementptr inbounds nuw i8, ptr %41, i64 12, !dbg !345
  %49 = load i32, ptr %48, align 4, !dbg !345
  %50 = load i32, ptr @sBigShotEpoch, align 4, !dbg !346
  %51 = icmp eq i32 %49, %50, !dbg !347
  br i1 %51, label %52, label %91, !dbg !348

52:                                               ; preds = %47
  %53 = getelementptr inbounds nuw i8, ptr %41, i64 4, !dbg !349
  %54 = load i32, ptr %53, align 4, !dbg !349
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !350
  %56 = load ptr addrspace(271), ptr %55, align 4, !dbg !350
  %57 = ptrtoint ptr addrspace(271) %56 to i32, !dbg !351
  %58 = icmp eq i32 %54, %57, !dbg !352
  br i1 %58, label %59, label %91, !dbg !353

59:                                               ; preds = %52
  %60 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !354
    #dbg_value(ptr %60, !307, !DIExpression(), !310)
  %61 = load ptr addrspace(271), ptr %60, align 16, !dbg !355
  %62 = icmp eq ptr addrspace(271) %61, null, !dbg !357
  br i1 %62, label %91, label %63, !dbg !358

63:                                               ; preds = %59
  %64 = ptrtoint ptr addrspace(271) %61 to i32, !dbg !359
  %65 = getelementptr inbounds nuw i8, ptr %41, i64 8, !dbg !360
  %66 = load i32, ptr %65, align 8, !dbg !360
  %67 = icmp eq i32 %66, %64, !dbg !361
  br i1 %67, label %68, label %91, !dbg !362

68:                                               ; preds = %63
  %69 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !363
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 4, !dbg !363
  %71 = load i32, ptr %70, align 4, !dbg !364
    #dbg_value(i32 %71, !309, !DIExpression(), !310)
  %72 = getelementptr inbounds nuw i8, ptr %60, i64 1408, !dbg !365
  %73 = load i32, ptr %72, align 16, !dbg !365
  %74 = and i32 %73, 407, !dbg !366
  %75 = icmp eq i32 %74, 1, !dbg !366
  br i1 %75, label %76, label %91, !dbg !366

76:                                               ; preds = %68
  %77 = getelementptr inbounds nuw i8, ptr %60, i64 1424, !dbg !367
  %78 = load float, ptr %77, align 16, !dbg !367
  %79 = fcmp ugt float %78, 0.000000e+00, !dbg !368
  br i1 %79, label %91, label %80, !dbg !369

80:                                               ; preds = %76
  %81 = getelementptr inbounds nuw i8, ptr %60, i64 28, !dbg !370
  %82 = load float, ptr %81, align 4, !dbg !370
  %83 = fcmp ogt float %82, 0x3F50624DC0000000, !dbg !371
  br i1 %83, label %84, label %91, !dbg !372

84:                                               ; preds = %80
  %85 = fcmp olt float %82, 1.000000e+03, !dbg !373
  %86 = icmp sgt i32 %71, 1
  %87 = select i1 %85, i1 %86, i1 false, !dbg !374
  br i1 %87, label %88, label %91, !dbg !374

88:                                               ; preds = %84
  %89 = icmp samesign ult i32 %71, 5, !dbg !375
  %90 = zext i1 %89 to i32, !dbg !376
  br label %91

91:                                               ; preds = %24, %68, %76, %80, %84, %88, %59, %63, %40, %43, %47, %52
  %92 = phi i32 [ 0, %59 ], [ 0, %40 ], [ 0, %52 ], [ 0, %47 ], [ 0, %43 ], [ 0, %63 ], [ %90, %88 ], [ 0, %84 ], [ 0, %80 ], [ 0, %76 ], [ 0, %68 ], [ 0, %24 ], !dbg !310
  ret i32 %92, !dbg !377
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 3) i32 @Port_BigShotTry(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef readonly captures(address_is_null) %3) local_unnamed_addr #4 !dbg !378 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !401
    #dbg_assign(i1 poison, !392, !DIExpression(), !401, ptr %5, !DIExpression(), !402)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !403
    #dbg_assign(i1 poison, !393, !DIExpression(), !403, ptr %6, !DIExpression(), !402)
    #dbg_value(ptr %0, !384, !DIExpression(), !402)
    #dbg_value(i32 %1, !385, !DIExpression(), !402)
    #dbg_value(ptr %2, !386, !DIExpression(), !402)
    #dbg_value(ptr %3, !387, !DIExpression(), !402)
    #dbg_value(ptr %0, !388, !DIExpression(), !402)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !404
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !404
    #dbg_value(ptr %3, !398, !DIExpression(), !402)
    #dbg_value(ptr %0, !282, !DIExpression(), !405)
    #dbg_value(ptr %0, !311, !DIExpression(), !408)
    #dbg_value(i32 0, !316, !DIExpression(), !408)
  %7 = ptrtoint ptr %0 to i64
  %8 = trunc i64 %7 to i32
  br label %32, !dbg !410

9:                                                ; preds = %32
    #dbg_value(i64 %33, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !408)
  %10 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %33, !dbg !411
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 144, !dbg !411
  %12 = load i32, ptr %11, align 16, !dbg !412
  %13 = icmp eq i32 %12, %8, !dbg !413
    #dbg_value(i64 %33, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !408)
  br i1 %13, label %43, label %14, !dbg !414

14:                                               ; preds = %9
    #dbg_value(i64 %33, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !408)
  %15 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %33, !dbg !411
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 288, !dbg !411
  %17 = load i32, ptr %16, align 16, !dbg !412
  %18 = icmp eq i32 %17, %8, !dbg !415
    #dbg_value(i64 %33, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !408)
  br i1 %18, label %41, label %19, !dbg !416

19:                                               ; preds = %14
    #dbg_value(i64 %33, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !408)
  %20 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %33, !dbg !411
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 432, !dbg !411
  %22 = load i32, ptr %21, align 16, !dbg !412
  %23 = icmp eq i32 %22, %8, !dbg !417
    #dbg_value(i64 %33, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !408)
  br i1 %23, label %39, label %24, !dbg !418

24:                                               ; preds = %19
    #dbg_value(i64 %33, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !408)
  %25 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %33, !dbg !411
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 576, !dbg !411
  %27 = load i32, ptr %26, align 16, !dbg !412
  %28 = icmp eq i32 %27, %8, !dbg !419
    #dbg_value(i64 %33, !316, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !408)
  br i1 %28, label %37, label %29, !dbg !420

29:                                               ; preds = %24
  %30 = add nuw nsw i64 %33, 5, !dbg !421
    #dbg_value(i64 %30, !316, !DIExpression(), !408)
  %31 = icmp eq i64 %30, 60, !dbg !422
  br i1 %31, label %317, label %32, !dbg !423, !llvm.loop !424

32:                                               ; preds = %29, %4
  %33 = phi i64 [ 0, %4 ], [ %30, %29 ]
    #dbg_value(i64 %33, !316, !DIExpression(), !408)
  %34 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %33, !dbg !411
  %35 = load i32, ptr %34, align 16, !dbg !412
  %36 = icmp eq i32 %35, %8, !dbg !427
    #dbg_value(i64 %33, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !408)
  br i1 %36, label %45, label %9, !dbg !428

37:                                               ; preds = %24
  %38 = getelementptr inbounds nuw i8, ptr %25, i64 576
  br label %45

39:                                               ; preds = %19
  %40 = getelementptr inbounds nuw i8, ptr %20, i64 432
  br label %45

41:                                               ; preds = %14
  %42 = getelementptr inbounds nuw i8, ptr %15, i64 288
  br label %45

43:                                               ; preds = %9
  %44 = getelementptr inbounds nuw i8, ptr %10, i64 144
  br label %45

45:                                               ; preds = %32, %43, %41, %39, %37
  %46 = phi ptr [ %44, %43 ], [ %42, %41 ], [ %40, %39 ], [ %38, %37 ], [ %34, %32 ], !dbg !411
    #dbg_value(ptr %46, !283, !DIExpression(), !405)
    #dbg_value(ptr %0, !285, !DIExpression(), !405)
  %47 = icmp eq ptr %0, null
  br i1 %47, label %317, label %48, !dbg !429

48:                                               ; preds = %45
  %49 = getelementptr inbounds nuw i8, ptr %46, i64 16, !dbg !430
  %50 = load i32, ptr %49, align 16, !dbg !430
  %51 = icmp eq i32 %50, 0, !dbg !431
  br i1 %51, label %52, label %317, !dbg !432

52:                                               ; preds = %48
  %53 = getelementptr inbounds nuw i8, ptr %46, i64 12, !dbg !433
  %54 = load i32, ptr %53, align 4, !dbg !433
  %55 = load i32, ptr @sBigShotEpoch, align 4, !dbg !434
  %56 = icmp eq i32 %54, %55, !dbg !435
  br i1 %56, label %57, label %317, !dbg !436

57:                                               ; preds = %52
  %58 = getelementptr inbounds nuw i8, ptr %46, i64 4, !dbg !437
  %59 = load i32, ptr %58, align 4, !dbg !437
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !438
  %61 = load ptr addrspace(271), ptr %60, align 4, !dbg !438
  %62 = ptrtoint ptr addrspace(271) %61 to i32, !dbg !439
  %63 = icmp eq i32 %59, %62, !dbg !440
  br i1 %63, label %64, label %317, !dbg !441

64:                                               ; preds = %57
  %65 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !442
    #dbg_value(ptr %65, !307, !DIExpression(), !405)
  %66 = load ptr addrspace(271), ptr %65, align 16, !dbg !443
  %67 = icmp eq ptr addrspace(271) %66, null, !dbg !444
  br i1 %67, label %317, label %68, !dbg !445

68:                                               ; preds = %64
  %69 = ptrtoint ptr addrspace(271) %66 to i32, !dbg !446
  %70 = getelementptr inbounds nuw i8, ptr %46, i64 8, !dbg !447
  %71 = load i32, ptr %70, align 8, !dbg !447
  %72 = icmp eq i32 %71, %69, !dbg !448
  br i1 %72, label %73, label %317, !dbg !449

73:                                               ; preds = %68
  %74 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !450
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 4, !dbg !450
  %76 = load i32, ptr %75, align 4, !dbg !451
    #dbg_value(i32 %76, !309, !DIExpression(), !405)
  %77 = getelementptr inbounds nuw i8, ptr %65, i64 1408, !dbg !452
  %78 = load i32, ptr %77, align 16, !dbg !452
  %79 = and i32 %78, 407, !dbg !453
  %80 = icmp eq i32 %79, 1, !dbg !453
  br i1 %80, label %81, label %317, !dbg !453

81:                                               ; preds = %73
  %82 = getelementptr inbounds nuw i8, ptr %65, i64 1424, !dbg !454
  %83 = load float, ptr %82, align 16, !dbg !454
  %84 = fcmp ugt float %83, 0.000000e+00, !dbg !455
  br i1 %84, label %317, label %85, !dbg !456

85:                                               ; preds = %81
  %86 = getelementptr inbounds nuw i8, ptr %65, i64 28, !dbg !457
  %87 = load float, ptr %86, align 4, !dbg !457
  %88 = fcmp ogt float %87, 0x3F50624DC0000000, !dbg !458
  br i1 %88, label %89, label %317, !dbg !459

89:                                               ; preds = %85
  %90 = fcmp olt float %87, 1.000000e+03, !dbg !460
  %91 = icmp sgt i32 %76, 1
  %92 = select i1 %90, i1 %91, i1 false, !dbg !461
  br i1 %92, label %93, label %317, !dbg !461

93:                                               ; preds = %89
  %94 = icmp samesign ugt i32 %76, 4, !dbg !462
  %95 = icmp eq ptr %3, null
  %96 = or i1 %95, %94, !dbg !463
  %97 = icmp ugt i32 %1, 15, !dbg !463
  %98 = or i1 %97, %96, !dbg !463
  br i1 %98, label %317, label %99, !dbg !463

99:                                               ; preds = %93
  %100 = load float, ptr %3, align 4, !dbg !464
  %101 = tail call float @llvm.fabs.f32(float %100), !dbg !466
  %102 = fcmp ugt float %101, 1.000000e+06, !dbg !466
  br i1 %102, label %317, label %103, !dbg !466

103:                                              ; preds = %99
  %104 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !467
  %105 = load float, ptr %104, align 4, !dbg !467
  %106 = tail call float @llvm.fabs.f32(float %105), !dbg !468
  %107 = fcmp ugt float %106, 1.000000e+06, !dbg !468
  br i1 %107, label %317, label %108, !dbg !468

108:                                              ; preds = %103
  %109 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !469
  %110 = load float, ptr %109, align 4, !dbg !469
  %111 = tail call float @llvm.fabs.f32(float %110), !dbg !470
  %112 = fcmp ugt float %111, 1.000000e+06, !dbg !470
  br i1 %112, label %317, label %136, !dbg !470

113:                                              ; preds = %136
    #dbg_value(i64 %137, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  %114 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %137, !dbg !473
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 144, !dbg !473
  %116 = load i32, ptr %115, align 16, !dbg !474
  %117 = icmp eq i32 %116, %8, !dbg !475
    #dbg_value(i64 %137, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !471)
  br i1 %117, label %147, label %118, !dbg !476

118:                                              ; preds = %113
    #dbg_value(i64 %137, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !471)
  %119 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %137, !dbg !473
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 288, !dbg !473
  %121 = load i32, ptr %120, align 16, !dbg !474
  %122 = icmp eq i32 %121, %8, !dbg !477
    #dbg_value(i64 %137, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !471)
  br i1 %122, label %145, label %123, !dbg !478

123:                                              ; preds = %118
    #dbg_value(i64 %137, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !471)
  %124 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %137, !dbg !473
  %125 = getelementptr inbounds nuw i8, ptr %124, i64 432, !dbg !473
  %126 = load i32, ptr %125, align 16, !dbg !474
  %127 = icmp eq i32 %126, %8, !dbg !479
    #dbg_value(i64 %137, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !471)
  br i1 %127, label %143, label %128, !dbg !480

128:                                              ; preds = %123
    #dbg_value(i64 %137, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !471)
  %129 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %137, !dbg !473
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 576, !dbg !473
  %131 = load i32, ptr %130, align 16, !dbg !474
  %132 = icmp eq i32 %131, %8, !dbg !481
    #dbg_value(i64 %137, !316, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !471)
  br i1 %132, label %141, label %133, !dbg !482

133:                                              ; preds = %128
  %134 = add nuw nsw i64 %137, 5, !dbg !483
    #dbg_value(i64 %134, !316, !DIExpression(), !471)
  %135 = icmp eq i64 %134, 60, !dbg !484
  br i1 %135, label %149, label %136, !dbg !485, !llvm.loop !486

136:                                              ; preds = %108, %133
  %137 = phi i64 [ %134, %133 ], [ 0, %108 ]
    #dbg_value(i64 %137, !316, !DIExpression(), !471)
  %138 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %137, !dbg !473
  %139 = load i32, ptr %138, align 16, !dbg !474
  %140 = icmp eq i32 %139, %8, !dbg !489
    #dbg_value(i64 %137, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %140, label %149, label %113, !dbg !490

141:                                              ; preds = %128
  %142 = getelementptr inbounds nuw i8, ptr %129, i64 576
  br label %149, !dbg !491

143:                                              ; preds = %123
  %144 = getelementptr inbounds nuw i8, ptr %124, i64 432
  br label %149, !dbg !491

145:                                              ; preds = %118
  %146 = getelementptr inbounds nuw i8, ptr %119, i64 288
  br label %149, !dbg !491

147:                                              ; preds = %113
  %148 = getelementptr inbounds nuw i8, ptr %114, i64 144
  br label %149, !dbg !491

149:                                              ; preds = %136, %133, %147, %145, %143, %141
  %150 = phi ptr [ %148, %147 ], [ %142, %141 ], [ %146, %145 ], [ null, %133 ], [ %144, %143 ], [ %138, %136 ], !dbg !492
    #dbg_value(ptr %150, !389, !DIExpression(), !402)
    #dbg_value(ptr %65, !390, !DIExpression(), !402)
    #dbg_value(ptr %74, !391, !DIExpression(), !402)
  %151 = load i32, ptr %74, align 4, !dbg !491
    #dbg_value(i32 %151, !395, !DIExpression(), !402)
  %152 = icmp ugt i32 %151, 15, !dbg !493
  %153 = icmp eq i32 %151, %1
  %154 = or i1 %152, %153, !dbg !493
  br i1 %154, label %317, label %155, !dbg !493

155:                                              ; preds = %149
  %156 = tail call i32 @Port_BigBeamAccept(i32 noundef %1, ptr noundef %2, i32 noundef 1) #12, !dbg !495
  %157 = icmp eq i32 %156, 0, !dbg !496
  br i1 %157, label %158, label %161, !dbg !497

158:                                              ; preds = %155
  %159 = tail call i32 @Port_BigBeamAccept(i32 noundef %1, ptr noundef %2, i32 noundef 2) #12, !dbg !498
  %160 = icmp eq i32 %159, 0, !dbg !498
  br i1 %160, label %317, label %161, !dbg !499

161:                                              ; preds = %158, %155
  %162 = phi i32 [ 2, %158 ], [ 1, %155 ], !dbg !500
    #dbg_value(i32 %162, !396, !DIExpression(), !402)
  %163 = getelementptr inbounds nuw i8, ptr %150, i64 64
    #dbg_value(i64 0, !397, !DIExpression(), !402)
  %164 = load i32, ptr %74, align 4, !dbg !501
  store i32 %164, ptr %163, align 4, !dbg !503
    #dbg_value(i64 1, !397, !DIExpression(), !402)
  %165 = load i32, ptr %75, align 4, !dbg !504
  %166 = getelementptr inbounds nuw i8, ptr %150, i64 68, !dbg !505
  store i32 %165, ptr %166, align 4, !dbg !506
    #dbg_value(i64 2, !397, !DIExpression(), !402)
  %167 = getelementptr inbounds nuw i8, ptr %74, i64 8, !dbg !507
  %168 = load i32, ptr %167, align 4, !dbg !508
  %169 = getelementptr inbounds nuw i8, ptr %150, i64 72, !dbg !505
  store i32 %168, ptr %169, align 4, !dbg !509
    #dbg_value(i64 3, !397, !DIExpression(), !402)
  %170 = getelementptr inbounds nuw i8, ptr %74, i64 12, !dbg !507
  %171 = load i32, ptr %170, align 4, !dbg !510
  %172 = getelementptr inbounds nuw i8, ptr %150, i64 76, !dbg !505
  store i32 %171, ptr %172, align 4, !dbg !511
    #dbg_value(i64 4, !397, !DIExpression(), !402)
  %173 = getelementptr inbounds nuw i8, ptr %74, i64 16, !dbg !507
  %174 = load i32, ptr %173, align 4, !dbg !512
  %175 = getelementptr inbounds nuw i8, ptr %150, i64 80, !dbg !505
  store i32 %174, ptr %175, align 4, !dbg !513
    #dbg_value(i64 5, !397, !DIExpression(), !402)
  %176 = getelementptr inbounds nuw i8, ptr %74, i64 20, !dbg !507
  %177 = load i32, ptr %176, align 4, !dbg !514
  %178 = getelementptr inbounds nuw i8, ptr %150, i64 84, !dbg !505
  store i32 %177, ptr %178, align 4, !dbg !515
    #dbg_value(i64 6, !397, !DIExpression(), !402)
  %179 = getelementptr inbounds nuw i8, ptr %74, i64 24, !dbg !507
  %180 = load i32, ptr %179, align 4, !dbg !516
  %181 = getelementptr inbounds nuw i8, ptr %150, i64 88, !dbg !505
  store i32 %180, ptr %181, align 4, !dbg !517
    #dbg_value(i64 7, !397, !DIExpression(), !402)
  %182 = getelementptr inbounds nuw i8, ptr %74, i64 28, !dbg !507
  %183 = load i32, ptr %182, align 4, !dbg !518
  %184 = getelementptr inbounds nuw i8, ptr %150, i64 92, !dbg !505
  store i32 %183, ptr %184, align 4, !dbg !519
    #dbg_value(i64 8, !397, !DIExpression(), !402)
  %185 = getelementptr inbounds nuw i8, ptr %74, i64 32, !dbg !507
  %186 = load i32, ptr %185, align 4, !dbg !520
  %187 = getelementptr inbounds nuw i8, ptr %150, i64 96, !dbg !505
  store i32 %186, ptr %187, align 4, !dbg !521
    #dbg_value(i64 9, !397, !DIExpression(), !402)
  %188 = getelementptr inbounds nuw i8, ptr %74, i64 36, !dbg !507
  %189 = load i32, ptr %188, align 4, !dbg !522
  %190 = getelementptr inbounds nuw i8, ptr %150, i64 100, !dbg !505
  store i32 %189, ptr %190, align 4, !dbg !523
    #dbg_value(i64 10, !397, !DIExpression(), !402)
  %191 = getelementptr inbounds nuw i8, ptr %74, i64 40, !dbg !507
  %192 = load i32, ptr %191, align 4, !dbg !524
  %193 = getelementptr inbounds nuw i8, ptr %150, i64 104, !dbg !505
  store i32 %192, ptr %193, align 4, !dbg !525
    #dbg_value(i64 11, !397, !DIExpression(), !402)
  %194 = getelementptr inbounds nuw i8, ptr %74, i64 44, !dbg !507
  %195 = load i32, ptr %194, align 4, !dbg !526
  %196 = getelementptr inbounds nuw i8, ptr %150, i64 108, !dbg !505
  store i32 %195, ptr %196, align 4, !dbg !527
    #dbg_value(i64 12, !397, !DIExpression(), !402)
  %197 = getelementptr inbounds nuw i8, ptr %74, i64 48, !dbg !507
  %198 = load i32, ptr %197, align 4, !dbg !528
  %199 = getelementptr inbounds nuw i8, ptr %150, i64 112, !dbg !505
  store i32 %198, ptr %199, align 4, !dbg !529
    #dbg_value(i64 13, !397, !DIExpression(), !402)
  %200 = getelementptr inbounds nuw i8, ptr %74, i64 52, !dbg !507
  %201 = load i32, ptr %200, align 4, !dbg !530
  %202 = getelementptr inbounds nuw i8, ptr %150, i64 116, !dbg !505
  store i32 %201, ptr %202, align 4, !dbg !531
    #dbg_value(i64 14, !397, !DIExpression(), !402)
  %203 = getelementptr inbounds nuw i8, ptr %74, i64 56, !dbg !507
  %204 = load i32, ptr %203, align 4, !dbg !532
  %205 = getelementptr inbounds nuw i8, ptr %150, i64 120, !dbg !505
  store i32 %204, ptr %205, align 4, !dbg !533
    #dbg_value(i64 15, !397, !DIExpression(), !402)
  %206 = getelementptr inbounds nuw i8, ptr %74, i64 60, !dbg !507
  %207 = load i32, ptr %206, align 4, !dbg !534
  %208 = getelementptr inbounds nuw i8, ptr %150, i64 124, !dbg !505
  store i32 %207, ptr %208, align 4, !dbg !535
    #dbg_value(i64 16, !397, !DIExpression(), !402)
  %209 = getelementptr inbounds nuw i8, ptr %74, i64 64, !dbg !507
  %210 = load i32, ptr %209, align 4, !dbg !536
  %211 = getelementptr inbounds nuw i8, ptr %150, i64 128, !dbg !505
  store i32 %210, ptr %211, align 4, !dbg !537
    #dbg_value(i64 17, !397, !DIExpression(), !402)
  %212 = getelementptr inbounds nuw i8, ptr %74, i64 68, !dbg !507
  %213 = load i32, ptr %212, align 4, !dbg !538
  %214 = getelementptr inbounds nuw i8, ptr %150, i64 132, !dbg !505
  store i32 %213, ptr %214, align 4, !dbg !539
    #dbg_value(i64 18, !397, !DIExpression(), !402)
  %215 = getelementptr inbounds nuw i8, ptr %74, i64 72, !dbg !507
  %216 = load i32, ptr %215, align 4, !dbg !540
  %217 = getelementptr inbounds nuw i8, ptr %150, i64 136, !dbg !505
  store i32 %216, ptr %217, align 4, !dbg !541
    #dbg_value(i64 19, !397, !DIExpression(), !402)
  %218 = getelementptr inbounds nuw i8, ptr %74, i64 76, !dbg !507
  %219 = load i32, ptr %218, align 4, !dbg !542
  %220 = getelementptr inbounds nuw i8, ptr %150, i64 140, !dbg !505
  store i32 %219, ptr %220, align 4, !dbg !543
    #dbg_value(i64 20, !397, !DIExpression(), !402)
  %221 = addrspacecast ptr %163 to ptr addrspace(271), !dbg !544
  store ptr addrspace(271) %221, ptr %65, align 16, !dbg !545
  store i32 %1, ptr addrspace(271) %221, align 4, !dbg !546
  call void @BtlCharApi_GetDeflectDir(i32 noundef %1, ptr noundef nonnull %5) #12, !dbg !547
  br i1 %157, label %228, label %222, !dbg !548

222:                                              ; preds = %161
  %223 = load float, ptr %5, align 4, !dbg !550
  %224 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %225 = load float, ptr %224, align 4, !dbg !551
  %226 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %227 = load float, ptr %226, align 4, !dbg !552
  br label %242, !dbg !548

228:                                              ; preds = %161
  call void @BtlCharApi_GetNodePos(i32 noundef %151, i32 noundef 17, ptr noundef nonnull %6) #12, !dbg !553
  %229 = load float, ptr %6, align 4, !dbg !555
  %230 = load float, ptr %3, align 4, !dbg !556
  %231 = fsub float %229, %230, !dbg !557
  store float %231, ptr %5, align 4, !dbg !558, !DIAssignID !559
    #dbg_assign(float %231, !392, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !559, ptr %5, !DIExpression(), !402)
  %232 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !560
  %233 = load float, ptr %232, align 4, !dbg !560
  %234 = load float, ptr %104, align 4, !dbg !561
  %235 = fsub float %233, %234, !dbg !562
  %236 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !563
  store float %235, ptr %236, align 4, !dbg !564, !DIAssignID !565
    #dbg_assign(float %235, !392, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !565, ptr %236, !DIExpression(), !402)
  %237 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !566
  %238 = load float, ptr %237, align 4, !dbg !566
  %239 = load float, ptr %109, align 4, !dbg !567
  %240 = fsub float %238, %239, !dbg !568
  %241 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !569
  store float %240, ptr %241, align 4, !dbg !570, !DIAssignID !571
    #dbg_assign(float %240, !392, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !571, ptr %241, !DIExpression(), !402)
  br label %242, !dbg !572

242:                                              ; preds = %222, %228
  %243 = phi float [ %227, %222 ], [ %240, %228 ], !dbg !552
  %244 = phi float [ %225, %222 ], [ %235, %228 ], !dbg !551
  %245 = phi float [ %223, %222 ], [ %231, %228 ], !dbg !550
  %246 = fmul float %245, %245, !dbg !573
  %247 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !551
  %248 = fmul float %244, %244, !dbg !574
  %249 = fadd float %246, %248, !dbg !575
  %250 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !552
  %251 = fmul float %243, %243, !dbg !576
  %252 = fadd float %249, %251, !dbg !577
  %253 = call float @Port_sqrtf(float noundef %252) #12, !dbg !578
    #dbg_value(float %253, !394, !DIExpression(), !402)
  %254 = fcmp ogt float %253, 0x3F50624DC0000000, !dbg !579
  br i1 %254, label %271, label %255, !dbg !581

255:                                              ; preds = %242
  %256 = getelementptr inbounds nuw i8, ptr %65, i64 1376, !dbg !582
  %257 = load float, ptr %256, align 16, !dbg !584
  %258 = fneg float %257, !dbg !585
  store float %258, ptr %5, align 4, !dbg !586, !DIAssignID !587
    #dbg_assign(float %258, !392, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !587, ptr %5, !DIExpression(), !402)
  %259 = getelementptr inbounds nuw i8, ptr %65, i64 1380, !dbg !588
  %260 = load float, ptr %259, align 4, !dbg !588
  %261 = fneg float %260, !dbg !589
  store float %261, ptr %247, align 4, !dbg !590, !DIAssignID !591
    #dbg_assign(float %261, !392, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !591, ptr %247, !DIExpression(), !402)
  %262 = getelementptr inbounds nuw i8, ptr %65, i64 1384, !dbg !592
  %263 = load float, ptr %262, align 8, !dbg !592
  %264 = fneg float %263, !dbg !593
  store float %264, ptr %250, align 4, !dbg !594, !DIAssignID !595
    #dbg_assign(float %264, !392, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !595, ptr %250, !DIExpression(), !402)
  %265 = fmul float %257, %257, !dbg !596
  %266 = fmul float %260, %260, !dbg !597
  %267 = fadd float %265, %266, !dbg !598
  %268 = fmul float %263, %263, !dbg !599
  %269 = fadd float %267, %268, !dbg !600
  %270 = call float @Port_sqrtf(float noundef %269) #12, !dbg !601
    #dbg_value(float %270, !394, !DIExpression(), !402)
  br label %271, !dbg !602

271:                                              ; preds = %255, %242
  %272 = phi float [ %253, %242 ], [ %270, %255 ], !dbg !402
    #dbg_value(float %272, !394, !DIExpression(), !402)
  %273 = fcmp ogt float %272, 0x3F50624DC0000000, !dbg !603
  br i1 %273, label %274, label %281, !dbg !605

274:                                              ; preds = %271
  %275 = load float, ptr %5, align 4, !dbg !606
  %276 = fdiv float %275, %272, !dbg !608
    #dbg_assign(float %276, !392, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !609, ptr %5, !DIExpression(), !402)
  %277 = load float, ptr %247, align 4, !dbg !610
  %278 = fdiv float %277, %272, !dbg !611
    #dbg_assign(float %278, !392, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !612, ptr %247, !DIExpression(), !402)
  %279 = load float, ptr %250, align 4, !dbg !613
  %280 = fdiv float %279, %272, !dbg !614
    #dbg_assign(float %280, !392, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !615, ptr %250, !DIExpression(), !402)
  br label %281, !dbg !616

281:                                              ; preds = %271, %274
  %282 = phi float [ %276, %274 ], [ 0.000000e+00, %271 ], !dbg !617
  %283 = phi float [ %278, %274 ], [ 0.000000e+00, %271 ], !dbg !618
  %284 = phi float [ %280, %274 ], [ -1.000000e+00, %271 ], !dbg !619
  store float %282, ptr %5, align 4, !dbg !617, !DIAssignID !609
  store float %283, ptr %247, align 4, !dbg !618, !DIAssignID !612
  store float %284, ptr %250, align 4, !dbg !619, !DIAssignID !615
  %285 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !620
  store float 0.000000e+00, ptr %285, align 4, !dbg !621, !DIAssignID !622
    #dbg_assign(float 0.000000e+00, !392, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !622, ptr %285, !DIExpression(), !402)
  %286 = getelementptr inbounds nuw i8, ptr %150, i64 36, !dbg !623
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %286, ptr noundef nonnull align 4 dereferenceable(16) %5, i64 16, i1 false), !dbg !624
  %287 = getelementptr inbounds nuw i8, ptr %65, i64 1376, !dbg !625
  call void @Vec4_Copy(ptr noundef nonnull %287, ptr noundef nonnull %5) #12, !dbg !626
  %288 = getelementptr inbounds nuw i8, ptr %65, i64 1440, !dbg !627
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %288, ptr noundef nonnull align 4 dereferenceable(16) %3, i64 16, i1 false), !dbg !628
  %289 = getelementptr inbounds nuw i8, ptr %65, i64 1456, !dbg !629
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %289, ptr noundef nonnull align 4 dereferenceable(16) %3, i64 16, i1 false), !dbg !630
  %290 = getelementptr inbounds nuw i8, ptr %65, i64 1472, !dbg !631
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %290, ptr noundef nonnull align 4 dereferenceable(16) %3, i64 16, i1 false), !dbg !632
  store float 0.000000e+00, ptr %82, align 16, !dbg !633
  %291 = load float, ptr %5, align 4, !dbg !634
  %292 = load float, ptr %86, align 4, !dbg !635
  %293 = fmul float %291, %292, !dbg !636
  %294 = getelementptr inbounds nuw i8, ptr %65, i64 1488, !dbg !637
  store float %293, ptr %294, align 16, !dbg !638
  %295 = load float, ptr %247, align 4, !dbg !639
  %296 = fmul float %292, %295, !dbg !640
  %297 = getelementptr inbounds nuw i8, ptr %65, i64 1492, !dbg !641
  store float %296, ptr %297, align 4, !dbg !642
  %298 = load float, ptr %250, align 4, !dbg !643
  %299 = fmul float %292, %298, !dbg !644
  %300 = getelementptr inbounds nuw i8, ptr %65, i64 1496, !dbg !645
  store float %299, ptr %300, align 8, !dbg !646
  %301 = getelementptr inbounds nuw i8, ptr %65, i64 1500, !dbg !647
  store float 0.000000e+00, ptr %301, align 4, !dbg !648
  %302 = getelementptr inbounds nuw i8, ptr %150, i64 16, !dbg !649
  store i32 1, ptr %302, align 16, !dbg !650
  %303 = getelementptr inbounds nuw i8, ptr %150, i64 20, !dbg !651
  store i32 %162, ptr %303, align 4, !dbg !652
  %304 = getelementptr inbounds nuw i8, ptr %150, i64 32, !dbg !653
  store i32 0, ptr %304, align 16, !dbg !654
  %305 = getelementptr inbounds nuw i8, ptr %150, i64 24, !dbg !655
  store i32 0, ptr %305, align 8, !dbg !656
  %306 = getelementptr inbounds nuw i8, ptr %65, i64 20, !dbg !657
  %307 = load float, ptr %306, align 4, !dbg !657
  %308 = fcmp ogt float %307, 0.000000e+00, !dbg !658
  %309 = fmul float %307, 3.000000e+01, !dbg !659
  %310 = fptosi float %309 to i32, !dbg !659
  %311 = getelementptr inbounds nuw i8, ptr %150, i64 28, !dbg !660
  %312 = call i32 @llvm.smin.i32(i32 %310, i32 600), !dbg !661
  %313 = select i1 %308, i32 %312, i32 180, !dbg !659
  store i32 %313, ptr %311, align 4, !dbg !663
  call void @Port_TargetHit(i32 noundef %1, i32 noundef %151) #12, !dbg !664
  %314 = load ptr addrspace(271), ptr %188, align 4, !dbg !665
  %315 = load i16, ptr addrspace(271) %314, align 4, !dbg !666
  %316 = sext i16 %315 to i32, !dbg !667
  call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %151, i32 noundef %1, i32 noundef %162, i32 noundef %316) #12, !dbg !668
  br label %317, !dbg !669

317:                                              ; preds = %29, %158, %73, %81, %85, %89, %68, %48, %52, %57, %45, %64, %149, %99, %103, %108, %93, %281
  %318 = phi i32 [ 0, %93 ], [ 0, %99 ], [ %162, %281 ], [ 0, %149 ], [ 0, %108 ], [ 0, %103 ], [ 0, %158 ], [ 0, %64 ], [ 0, %45 ], [ 0, %57 ], [ 0, %52 ], [ 0, %48 ], [ 0, %68 ], [ 0, %89 ], [ 0, %85 ], [ 0, %81 ], [ 0, %73 ], [ 0, %29 ], !dbg !402
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !670
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !670
  ret i32 %318, !dbg !671
}

; Function Attrs: noimplicitfloat
declare !dbg !672 dso_local i32 @Port_BigBeamAccept(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !675 dso_local void @BtlCharApi_GetDeflectDir(i32 noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !678 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !682 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !685 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !688 dso_local void @Port_TargetHit(i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !691 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastObj_AddHit(ptr noundef %0) local_unnamed_addr #4 !dbg !696 {
    #dbg_value(ptr %0, !700, !DIExpression(), !726)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !727
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !728
    #dbg_value(ptr addrspace(271) %3, !701, !DIExpression(), !726)
  %4 = tail call ptr @EftHit_GetNew() #12, !dbg !729
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !730
    #dbg_value(ptr addrspace(271) %5, !702, !DIExpression(), !726)
  %6 = load ptr addrspace(271), ptr addrspace(271) %3, align 16, !dbg !731
    #dbg_value(ptr addrspace(271) %6, !717, !DIExpression(), !726)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1420, !dbg !732
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !732
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 656, !dbg !733
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !734
  %11 = tail call float @EftEmit_GetTrailWidth(ptr noundef %10) #12, !dbg !735
  %12 = fmul float %8, %11, !dbg !736
    #dbg_value(float %12, !718, !DIExpression(), !726)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !737
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1440, !dbg !738
  %p32fix.1 = addrspacecast ptr addrspace(271) %13 to ptr
  %p32fix.2 = addrspacecast ptr addrspace(271) %14 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(64) %p32fix.1, ptr noundef nonnull align 16 dereferenceable(64) %p32fix.2, i64 64, i1 false), !dbg !739
  %15 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !740
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !741
  store ptr addrspace(271) %15, ptr addrspace(271) %16, align 8, !dbg !742
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 100, !dbg !743
  store ptr addrspace(271) %6, ptr addrspace(271) %17, align 4, !dbg !744
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1408, !dbg !745
  %19 = load i32, ptr addrspace(271) %18, align 16, !dbg !745
  %20 = and i32 %19, 256, !dbg !747
  %21 = icmp eq i32 %20, 0, !dbg !748
  br i1 %21, label %27, label %22, !dbg !749

22:                                               ; preds = %1
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !750
  %24 = load i32, ptr addrspace(271) %23, align 8, !dbg !752
  %25 = or i32 %24, 128, !dbg !753
  store i32 %25, ptr addrspace(271) %23, align 8, !dbg !754
  %26 = load i32, ptr addrspace(271) %18, align 16, !dbg !755
  br label %27, !dbg !757

27:                                               ; preds = %22, %1
  %28 = phi i32 [ %26, %22 ], [ %19, %1 ], !dbg !755
  %29 = and i32 %28, 2048, !dbg !758
  %30 = icmp eq i32 %29, 0, !dbg !759
  br i1 %30, label %35, label %31, !dbg !760

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !761
  %33 = load i32, ptr addrspace(271) %32, align 8, !dbg !763
  %34 = or i32 %33, 16, !dbg !764
  store i32 %34, ptr addrspace(271) %32, align 8, !dbg !765
  br label %35, !dbg !766

35:                                               ; preds = %31, %27
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !767
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !767
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 8, !dbg !768
  %39 = load i8, ptr addrspace(271) %38, align 4, !dbg !769
  switch i8 %39, label %56 [
    i8 1, label %40
    i8 0, label %48
  ], !dbg !770

40:                                               ; preds = %35
  %41 = tail call ptr @EftHitArena_AllocBox() #12, !dbg !771
    #dbg_value(ptr addrspace(271) poison, !719, !DIExpression(), !772)
  %42 = tail call ptr @EftHitArena_AllocBox() #12, !dbg !773
    #dbg_value(ptr addrspace(271) poison, !722, !DIExpression(), !772)
  %43 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !774
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456, !dbg !775
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !776
  tail call void @ColCapsule_Set(ptr noundef %41, ptr noundef %43, ptr noundef %45, float noundef %12) #12, !dbg !777
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1472, !dbg !778
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !779
  tail call void @ColCapsule_Set(ptr noundef %42, ptr noundef %43, ptr noundef %47, float noundef %12) #12, !dbg !780
  tail call void @EftHit_SetShapeBoxes(ptr noundef %4, ptr noundef %41, ptr noundef %42) #12, !dbg !781
  br label %55

48:                                               ; preds = %35
  %49 = tail call ptr @EftHitArena_AllocSphere() #12, !dbg !782
    #dbg_value(ptr addrspace(271) poison, !723, !DIExpression(), !783)
  %50 = tail call ptr @EftHitArena_AllocSphere() #12, !dbg !784
    #dbg_value(ptr addrspace(271) poison, !725, !DIExpression(), !783)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1456, !dbg !785
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !786
  tail call void @ColSphere_Set(ptr noundef %49, ptr noundef %52, float noundef %12) #12, !dbg !787
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1472, !dbg !788
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !789
  tail call void @ColSphere_Set(ptr noundef %50, ptr noundef %54, float noundef %12) #12, !dbg !790
  tail call void @EftHit_SetShapeSpheres(ptr noundef %4, ptr noundef %49, ptr noundef %50) #12, !dbg !791
  br label %55

55:                                               ; preds = %48, %40
  tail call void @EftHit_Add(ptr noundef %4) #12, !dbg !792
  br label %56, !dbg !793

56:                                               ; preds = %35, %55
  ret void, !dbg !794
}

; Function Attrs: noimplicitfloat
declare !dbg !795 dso_local ptr @EftHit_GetNew() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !799 dso_local float @EftEmit_GetTrailWidth(ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !802 dso_local ptr @EftHitArena_AllocBox() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !805 dso_local void @ColCapsule_Set(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !808 dso_local void @EftHit_SetShapeBoxes(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !811 dso_local ptr @EftHitArena_AllocSphere() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !812 dso_local void @ColSphere_Set(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !815 dso_local void @EftHit_SetShapeSpheres(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !816 dso_local void @EftHit_Add(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastObj_InitModel(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !819 {
    #dbg_value(ptr %0, !821, !DIExpression(), !824)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !825
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !825
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1504, !dbg !826
    #dbg_value(ptr addrspace(271) %4, !822, !DIExpression(), !824)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1508, !dbg !827
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !828
  %7 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !829
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !830
  %9 = tail call i32 @EftObj_Create(ptr noundef %6, ptr noundef %8) #12, !dbg !831
  %10 = trunc i32 %9 to i8, !dbg !832
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1557, !dbg !833
  store i8 %10, ptr addrspace(271) %11, align 1, !dbg !834
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1558, !dbg !835
  store i8 -1, ptr addrspace(271) %12, align 2, !dbg !836
  %13 = shl i32 %9, 24, !dbg !837
  %14 = ashr exact i32 %13, 24, !dbg !837
  tail call void @EftObj_SetVisible(i32 noundef %14, i32 noundef 0) #12, !dbg !838
  %15 = load i8, ptr addrspace(271) %11, align 1, !dbg !839
  %16 = sext i8 %15 to i32, !dbg !840
  tail call void @EftObj_Nop(i32 noundef %16, i32 noundef 0) #12, !dbg !841
  ret void, !dbg !842
}

; Function Attrs: noimplicitfloat
declare !dbg !843 dso_local i32 @EftObj_Create(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !846 dso_local void @EftObj_SetVisible(i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !849 dso_local void @EftObj_Nop(i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastObj_UpdateModel(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !850 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !889
    #dbg_assign(i1 poison, !853, !DIExpression(), !889, ptr %2, !DIExpression(), !890)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !891
    #dbg_assign(i1 poison, !860, !DIExpression(), !891, ptr %3, !DIExpression(), !890)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !892
    #dbg_assign(i1 poison, !861, !DIExpression(), !892, ptr %4, !DIExpression(), !890)
  %5 = alloca %struct.EftOVec, align 16, !DIAssignID !893
    #dbg_assign(i1 poison, !881, !DIExpression(), !893, ptr %5, !DIExpression(), !894)
    #dbg_value(ptr %0, !852, !DIExpression(), !890)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !895
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !896
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !897
    #dbg_value(i32 0, !862, !DIExpression(), !890)
    #dbg_value(i32 1, !863, !DIExpression(), !890)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !898
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !899
    #dbg_value(ptr addrspace(271) %7, !864, !DIExpression(), !890)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #12, !dbg !900
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1420, !dbg !901
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !901
  call void @Mtx_ScaleDiagUniform(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %9) #12, !dbg !902
    #dbg_value(ptr addrspace(271) %7, !865, !DIExpression(DW_OP_plus_uconst, 1504, DW_OP_stack_value), !890)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1408, !dbg !903
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !903
  %12 = and i32 %11, 8192, !dbg !904
  %13 = icmp eq i32 %12, 0, !dbg !905
  br i1 %13, label %107, label %14, !dbg !906

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1558, !dbg !907
  %16 = load i8, ptr addrspace(271) %15, align 2, !dbg !907
  %17 = icmp slt i8 %16, 0, !dbg !909
  br i1 %17, label %18, label %24, !dbg !910

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1560, !dbg !911
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !911
  %21 = fcmp ult float %20, 0.000000e+00, !dbg !914
  br i1 %21, label %72, label %22, !dbg !915

22:                                               ; preds = %18
    #dbg_value(i32 1, !862, !DIExpression(), !890)
  %23 = add nsw i8 %16, 1, !dbg !916
  store i8 %23, ptr addrspace(271) %15, align 2, !dbg !918
  br label %65, !dbg !919

24:                                               ; preds = %14
  switch i8 %16, label %53 [
    i8 0, label %25
    i8 1, label %35
    i8 2, label %41
  ], !dbg !920

25:                                               ; preds = %24
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1557, !dbg !922
  %27 = load i8, ptr addrspace(271) %26, align 1, !dbg !922
  %28 = sext i8 %27 to i32, !dbg !925
  %29 = call i32 @EftObj_IsAnimPlaying(i32 noundef %28) #12, !dbg !926
  %30 = icmp eq i32 %29, 0, !dbg !927
  br i1 %30, label %31, label %72, !dbg !928

31:                                               ; preds = %25
    #dbg_value(i32 1, !862, !DIExpression(), !890)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1560, !dbg !929
  store float 0.000000e+00, ptr addrspace(271) %32, align 4, !dbg !931
    #dbg_value(i32 2, !863, !DIExpression(), !890)
  %33 = load i8, ptr addrspace(271) %15, align 2, !dbg !932
  %34 = add i8 %33, 1, !dbg !933
  store i8 %34, ptr addrspace(271) %15, align 2, !dbg !934
  br label %65, !dbg !935

35:                                               ; preds = %24
  %36 = and i32 %11, 16384, !dbg !936
  %37 = icmp eq i32 %36, 0, !dbg !940
  br i1 %37, label %72, label %38, !dbg !941

38:                                               ; preds = %35
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1560, !dbg !942
  store float 0.000000e+00, ptr addrspace(271) %39, align 4, !dbg !944
  store i8 2, ptr addrspace(271) %15, align 2, !dbg !945
    #dbg_value(i32 1, !862, !DIExpression(), !890)
  %40 = and i32 %11, -129, !dbg !946
  store i32 %40, ptr addrspace(271) %10, align 16, !dbg !947
  br label %65, !dbg !948

41:                                               ; preds = %24
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1557, !dbg !949
  %43 = load i8, ptr addrspace(271) %42, align 1, !dbg !949
  %44 = sext i8 %43 to i32, !dbg !953
  %45 = call i32 @EftObj_IsAnimPlaying(i32 noundef %44) #12, !dbg !954
  %46 = icmp eq i32 %45, 0, !dbg !955
  br i1 %46, label %47, label %72, !dbg !956

47:                                               ; preds = %41
  %48 = load i8, ptr addrspace(271) %15, align 2, !dbg !957
  %49 = add i8 %48, 1, !dbg !959
  store i8 %49, ptr addrspace(271) %15, align 2, !dbg !960
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1560, !dbg !961
  store float 0.000000e+00, ptr addrspace(271) %50, align 4, !dbg !962
    #dbg_value(i32 1, !862, !DIExpression(), !890)
  %51 = load i32, ptr addrspace(271) %10, align 16, !dbg !963
  %52 = and i32 %51, -65, !dbg !964
  store i32 %52, ptr addrspace(271) %10, align 16, !dbg !965
  br label %65, !dbg !966

53:                                               ; preds = %24
  %54 = icmp samesign ult i8 %16, 4, !dbg !967
  br i1 %54, label %55, label %72, !dbg !969

55:                                               ; preds = %53
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1557, !dbg !970
  %57 = load i8, ptr addrspace(271) %56, align 1, !dbg !970
  %58 = sext i8 %57 to i32, !dbg !973
  %59 = call i32 @EftObj_IsAnimPlaying(i32 noundef %58) #12, !dbg !974
  %60 = icmp eq i32 %59, 0, !dbg !975
  br i1 %60, label %61, label %72, !dbg !976

61:                                               ; preds = %55
    #dbg_value(i32 1, !862, !DIExpression(), !890)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1560, !dbg !977
  store float 0.000000e+00, ptr addrspace(271) %62, align 4, !dbg !979
    #dbg_value(i32 2, !863, !DIExpression(), !890)
  %63 = load i8, ptr addrspace(271) %15, align 2, !dbg !980
  %64 = add i8 %63, 1, !dbg !981
  store i8 %64, ptr addrspace(271) %15, align 2, !dbg !982
  br label %65, !dbg !983

65:                                               ; preds = %22, %38, %61, %47, %31
  %66 = phi i8 [ %23, %22 ], [ %49, %47 ], [ %64, %61 ], [ %34, %31 ], [ 2, %38 ], !dbg !984
  %67 = phi i32 [ 1, %22 ], [ 1, %47 ], [ 2, %61 ], [ 2, %31 ], [ 1, %38 ], !dbg !890
    #dbg_value(i32 poison, !862, !DIExpression(), !890)
    #dbg_value(i32 %67, !863, !DIExpression(), !890)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1557, !dbg !987
  %69 = load i8, ptr addrspace(271) %68, align 1, !dbg !987
  %70 = sext i8 %69 to i32, !dbg !988
  %71 = sext i8 %66 to i32, !dbg !989
  call void @EftObj_PlayAnim(i32 noundef %70, i32 noundef %71, i32 noundef %67) #12, !dbg !990
  br label %72, !dbg !991

72:                                               ; preds = %18, %25, %35, %41, %55, %53, %65
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1376, !dbg !992
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !993
  call void @Vec3_Clamp(ptr noundef nonnull %3, ptr noundef %74, float noundef -1.000000e+00, float noundef 1.000000e+00) #12, !dbg !994
  %75 = load i32, ptr addrspace(271) %10, align 16, !dbg !995
  %76 = and i32 %75, 64, !dbg !996
  %77 = icmp eq i32 %76, 0, !dbg !997
  br i1 %77, label %78, label %83, !dbg !998

78:                                               ; preds = %72
  %79 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !999
  %80 = load float, ptr %79, align 4, !dbg !999
  %81 = call float @Mathf_Asin(float noundef %80) #12, !dbg !1000
  %82 = call float @EftMath_WrapAngle(float noundef %81) #12, !dbg !1001
    #dbg_value(float %82, !868, !DIExpression(), !1002)
    #dbg_value(ptr %2, !874, !DIExpression(), !1002)
    #dbg_value(ptr %2, !876, !DIExpression(), !1002)
  call void @Mtx_RotateX(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %82) #12, !dbg !1003
  br label %83, !dbg !1004

83:                                               ; preds = %78, %72
  %84 = load float, ptr %3, align 4, !dbg !1005
  %85 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1006
  %86 = load float, ptr %85, align 4, !dbg !1006
  %87 = call float @Port_atan2f(float noundef %84, float noundef %86) #12, !dbg !1007
  %88 = fadd float %87, 0x400921FB40000000, !dbg !1008
  %89 = call float @EftMath_WrapAngle(float noundef %88) #12, !dbg !1009
    #dbg_value(float %89, !877, !DIExpression(), !1010)
    #dbg_value(ptr %2, !879, !DIExpression(), !1010)
    #dbg_value(ptr %2, !880, !DIExpression(), !1010)
  call void @Mtx_RotateY(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %89) #12, !dbg !1011
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1456, !dbg !1012
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !1013
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %91) #12, !dbg !1014
  %92 = load i32, ptr addrspace(271) %10, align 16, !dbg !1015
  %93 = and i32 %92, 64, !dbg !1016
  %94 = icmp eq i32 %93, 0, !dbg !1017
  br i1 %94, label %95, label %122, !dbg !1018

95:                                               ; preds = %83
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1019
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftBlastObj_UpdateModel.ofs, i64 16, i1 false), !dbg !1020, !DIAssignID !1021
    #dbg_assign(i1 poison, !881, !DIExpression(), !1021, ptr %5, !DIExpression(), !894)
  %96 = load ptr addrspace(271), ptr addrspace(271) %7, align 16, !dbg !1022
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 36, !dbg !1024
  %98 = load ptr addrspace(271), ptr addrspace(271) %97, align 4, !dbg !1024
  %99 = load i16, ptr addrspace(271) %98, align 4, !dbg !1025
  switch i16 %99, label %106 [
    i16 622, label %101
    i16 623, label %100
  ], !dbg !1026

100:                                              ; preds = %95
    #dbg_assign(float %104, !881, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1027, ptr %105, !DIExpression(), !894)
  br label %101, !dbg !1028

101:                                              ; preds = %95, %100
  %102 = phi float [ 7.000000e+00, %100 ], [ 5.500000e+00, %95 ]
  %103 = load float, ptr addrspace(271) %8, align 4, !dbg !1031
  %104 = fmul float %103, %102, !dbg !1031
  %105 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1031
  store float %104, ptr %105, align 4, !dbg !1031, !DIAssignID !1027
  br label %106, !dbg !1032

106:                                              ; preds = %101, %95
  call void @Mtx_MulVec4(ptr noundef nonnull %5, ptr noundef nonnull %2, ptr noundef nonnull %5) #12, !dbg !1032
  call void @Vec3_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %5) #12, !dbg !1033
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1034
  br label %122, !dbg !1035

107:                                              ; preds = %1
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1376, !dbg !1036
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !1037
  call void @Vec3_Clamp(ptr noundef nonnull %3, ptr noundef %109, float noundef -1.000000e+00, float noundef 1.000000e+00) #12, !dbg !1038
  %110 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1039
  %111 = load float, ptr %110, align 4, !dbg !1039
  %112 = call float @Mathf_Asin(float noundef %111) #12, !dbg !1040
    #dbg_value(float %112, !866, !DIExpression(), !890)
  %113 = load float, ptr %3, align 4, !dbg !1041
  %114 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1042
  %115 = load float, ptr %114, align 4, !dbg !1042
  %116 = call float @Port_atan2f(float noundef %113, float noundef %115) #12, !dbg !1043
  %117 = fadd float %116, 0x400921FB40000000, !dbg !1044
    #dbg_value(float %117, !867, !DIExpression(), !890)
  %118 = call float @EftMath_WrapAngle(float noundef %112) #12, !dbg !1045
    #dbg_value(float %118, !866, !DIExpression(), !890)
  %119 = call float @EftMath_WrapAngle(float noundef %117) #12, !dbg !1046
    #dbg_value(float %119, !884, !DIExpression(), !1047)
    #dbg_value(ptr %2, !887, !DIExpression(), !1047)
    #dbg_value(ptr %2, !888, !DIExpression(), !1047)
  call void @Mtx_RotateY(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %119) #12, !dbg !1048
  call void @Mtx_RotateX(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %118) #12, !dbg !1049
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1456, !dbg !1050
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !1051
  br label %122

122:                                              ; preds = %83, %106, %107
  %123 = phi ptr [ %121, %107 ], [ %4, %106 ], [ %4, %83 ]
  call void @Mtx_Translate(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef %123) #12, !dbg !1052
    #dbg_value(ptr addrspace(271) %7, !865, !DIExpression(DW_OP_plus_uconst, 1504, DW_OP_stack_value), !890)
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1557, !dbg !1053
  %125 = load i8, ptr addrspace(271) %124, align 1, !dbg !1053
  %126 = sext i8 %125 to i32, !dbg !1054
  call void @EftObj_SetMtx(i32 noundef %126, ptr noundef nonnull %2) #12, !dbg !1055
  %127 = load i8, ptr addrspace(271) %124, align 1, !dbg !1056
  %128 = sext i8 %127 to i32, !dbg !1057
  call void @EftObj_SetVisible(i32 noundef %128, i32 noundef 1) #12, !dbg !1058
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1560, !dbg !1059
  %130 = load float, ptr addrspace(271) %129, align 4, !dbg !1060
  %131 = fadd float %130, 1.000000e+00, !dbg !1061
  store float %131, ptr addrspace(271) %129, align 4, !dbg !1062
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1063
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1063
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !1063
  ret void, !dbg !1064
}

; Function Attrs: noimplicitfloat
declare !dbg !1065 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1068 dso_local void @Mtx_ScaleDiagUniform(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1071 dso_local i32 @EftObj_IsAnimPlaying(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1074 dso_local void @EftObj_PlayAnim(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1077 dso_local void @Vec3_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1080 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1083 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1084 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1085 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1088 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1089 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1092 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1095 dso_local void @Mtx_Translate(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1098 dso_local void @EftObj_SetMtx(i32 noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastObj_TermModel(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !1101 {
    #dbg_value(ptr %0, !1103, !DIExpression(), !1104)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1105
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1105
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1557, !dbg !1106
  %5 = load i8, ptr addrspace(271) %4, align 1, !dbg !1106
  %6 = sext i8 %5 to i32, !dbg !1107
  tail call void @EftObj_Destroy(i32 noundef %6) #12, !dbg !1108
  ret void, !dbg !1109
}

; Function Attrs: noimplicitfloat
declare !dbg !1110 dso_local void @EftObj_Destroy(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastObj_UpdateParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #4 !dbg !1113 {
    #dbg_value(i32 %0, !1118, !DIExpression(), !1136)
    #dbg_value(ptr %1, !1119, !DIExpression(), !1136)
    #dbg_value(ptr %2, !1120, !DIExpression(), !1136)
    #dbg_value(i32 %3, !1121, !DIExpression(), !1136)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1137
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !1138
    #dbg_value(ptr addrspace(271) %6, !1122, !DIExpression(), !1136)
    #dbg_value(i32 0, !1123, !DIExpression(), !1136)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1412
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32
  %11 = icmp eq i32 %3, 0
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 656
  %13 = addrspacecast ptr addrspace(271) %12 to ptr
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1408
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64
  %16 = addrspacecast ptr addrspace(271) %15 to ptr
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1456
  %18 = addrspacecast ptr addrspace(271) %17 to ptr
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1376
  %20 = addrspacecast ptr addrspace(271) %19 to ptr
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1420
  br label %22, !dbg !1139

22:                                               ; preds = %4, %86
  %23 = phi i64 [ 0, %4 ], [ %87, %86 ]
    #dbg_value(i64 %23, !1123, !DIExpression(), !1136)
  %24 = load ptr addrspace(271), ptr %2, align 4, !dbg !1140
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1141
  %26 = trunc nuw nsw i64 %23 to i32, !dbg !1142
  %27 = shl nuw nsw i32 1, %26, !dbg !1142
  %28 = and i32 %25, %27, !dbg !1143
  %29 = icmp eq i32 %28, 0, !dbg !1144
  br i1 %29, label %86, label %30, !dbg !1145

30:                                               ; preds = %22
  %31 = getelementptr inbounds nuw %struct.EftOGroup, ptr %7, i64 %23, !dbg !1146
  %32 = load ptr addrspace(271), ptr %31, align 4, !dbg !1147
    #dbg_value(ptr addrspace(271) %32, !1125, !DIExpression(), !1148)
    #dbg_value(i32 0, !1124, !DIExpression(), !1136)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !1149
  %35 = icmp eq i8 %34, 0, !dbg !1150
  br i1 %35, label %86, label %36, !dbg !1151

36:                                               ; preds = %30
  %37 = getelementptr inbounds nuw i8, ptr %31, i64 8
  br label %38, !dbg !1151

38:                                               ; preds = %36, %81
  %39 = phi i32 [ 0, %36 ], [ %82, %81 ]
    #dbg_value(i32 %39, !1124, !DIExpression(), !1136)
    #dbg_value(!DIArgList(i32 poison, i8 poison), !1130, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_plus, DW_OP_stack_value), !1152)
    #dbg_value(i32 1, !1133, !DIExpression(), !1152)
    #dbg_value(i32 0, !1134, !DIExpression(), !1152)
  %40 = load i32, ptr addrspace(271) %8, align 4
  %41 = icmp sgt i32 %40, 0, !dbg !1153
  br i1 %41, label %42, label %81, !dbg !1155

42:                                               ; preds = %38
  %43 = load i8, ptr %37, align 4, !dbg !1156
    #dbg_value(!DIArgList(i32 %39, i8 %43), !1130, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_plus, DW_OP_stack_value), !1152)
  %44 = zext i8 %43 to i32, !dbg !1157
    #dbg_value(!DIArgList(i32 %39, i32 %44), !1130, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1152)
  %45 = load ptr addrspace(271), ptr %9, align 4
  %46 = getelementptr inbounds nuw %struct.EftOPart, ptr addrspace(271) %45, i32 %39
  %47 = getelementptr inbounds nuw %struct.EftOPart, ptr addrspace(271) %46, i32 %44
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 8
  %49 = load i8, ptr addrspace(271) %48, align 1
  %50 = zext i8 %49 to i32
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 10
  br label %52, !dbg !1155

52:                                               ; preds = %42, %65
  %53 = phi i32 [ 0, %42 ], [ %66, %65 ]
    #dbg_value(i32 %53, !1134, !DIExpression(), !1152)
  %54 = getelementptr inbounds nuw %struct.EftBlastObjSel, ptr addrspace(271) %10, i32 %53, !dbg !1158
  %55 = load i32, ptr addrspace(271) %54, align 8, !dbg !1161
  %56 = icmp eq i32 %55, %50, !dbg !1162
  br i1 %56, label %57, label %65, !dbg !1163

57:                                               ; preds = %52
  %58 = load i8, ptr addrspace(271) %51, align 1, !dbg !1164
  %59 = zext i8 %58 to i32, !dbg !1166
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 4, !dbg !1167
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1167
  %62 = icmp eq i32 %61, %59, !dbg !1168
  %63 = icmp eq i8 %58, 5
  %64 = or i1 %63, %62, !dbg !1169
  br i1 %64, label %68, label %65, !dbg !1169

65:                                               ; preds = %57, %52
  %66 = add nuw nsw i32 %53, 1, !dbg !1170
    #dbg_value(i32 %66, !1134, !DIExpression(), !1152)
  %67 = icmp eq i32 %66, %40, !dbg !1171
  br i1 %67, label %81, label %52, !dbg !1172, !llvm.loop !1173

68:                                               ; preds = %57
    #dbg_value(i32 poison, !1133, !DIExpression(), !1152)
  br i1 %11, label %69, label %74, !dbg !1176

69:                                               ; preds = %68
  %70 = load i32, ptr addrspace(271) %14, align 16, !dbg !1178
  %71 = and i32 %70, 2, !dbg !1180
  %72 = and i32 %70, 8, !dbg !1181
  %73 = tail call i32 @EftEmit_GetFlagsFromReq(ptr noundef nonnull %2, ptr noundef %13, i32 noundef %0, i32 noundef %26, i32 noundef %39, i32 noundef %71, i32 noundef %72) #12, !dbg !1182
    #dbg_value(i32 %73, !1135, !DIExpression(), !1152)
  br label %76, !dbg !1183

74:                                               ; preds = %68
  %75 = tail call i32 @EftEmit_GetResetFlags(ptr noundef nonnull %2, ptr noundef %13, i32 noundef %26, i32 noundef %39) #12, !dbg !1184
    #dbg_value(i32 %75, !1135, !DIExpression(), !1152)
  br label %76

76:                                               ; preds = %74, %69
  %77 = phi i32 [ %73, %69 ], [ %75, %74 ], !dbg !1186
    #dbg_value(i32 %77, !1135, !DIExpression(), !1152)
  %78 = icmp eq i32 %77, 0, !dbg !1187
  br i1 %78, label %81, label %79, !dbg !1189

79:                                               ; preds = %76
  %80 = load float, ptr addrspace(271) %21, align 4, !dbg !1190
  tail call void @EftEmit_SpawnOwn(ptr noundef nonnull %2, ptr noundef %13, ptr noundef %16, ptr noundef %18, ptr noundef %20, i32 noundef %26, i32 noundef %39, i32 noundef %77, float noundef %80) #12, !dbg !1192
  br label %81, !dbg !1193

81:                                               ; preds = %65, %38, %76, %79
  %82 = add nuw nsw i32 %39, 1, !dbg !1194
    #dbg_value(i32 %82, !1124, !DIExpression(), !1136)
  %83 = load i8, ptr addrspace(271) %33, align 1, !dbg !1149
  %84 = zext i8 %83 to i32, !dbg !1195
  %85 = icmp samesign ult i32 %82, %84, !dbg !1196
  br i1 %85, label %38, label %86, !dbg !1197, !llvm.loop !1198

86:                                               ; preds = %81, %30, %22
  %87 = add nuw nsw i64 %23, 1, !dbg !1201
    #dbg_value(i64 %87, !1123, !DIExpression(), !1136)
  %88 = icmp eq i64 %87, 19, !dbg !1202
  br i1 %88, label %89, label %22, !dbg !1203, !llvm.loop !1204

89:                                               ; preds = %86
  ret void, !dbg !1207
}

; Function Attrs: noimplicitfloat
declare !dbg !1208 dso_local i32 @EftEmit_GetFlagsFromReq(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1211 dso_local i32 @EftEmit_GetResetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1214 dso_local void @EftEmit_SpawnOwn(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastObj_Init(ptr noundef %0, ptr addrspace(271) noundef readonly captures(none) %1) local_unnamed_addr #4 !dbg !1218 {
    #dbg_value(ptr %0, !1240, !DIExpression(), !1253)
    #dbg_value(ptr addrspace(271) %1, !1241, !DIExpression(), !1253)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1254
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1255
    #dbg_value(ptr addrspace(271) %4, !1242, !DIExpression(), !1253)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1256
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 1568) #12, !dbg !1257
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !1258
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1259
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !1260
  store ptr addrspace(271) %8, ptr addrspace(271) %9, align 16, !dbg !1261
  %10 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !1262
    #dbg_value(ptr addrspace(271) %10, !1243, !DIExpression(), !1253)
  store ptr addrspace(271) %10, ptr addrspace(271) %4, align 16, !dbg !1263
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !1264
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1265
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1266
  store ptr addrspace(271) %12, ptr addrspace(271) %13, align 4, !dbg !1267
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !1268
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1269
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !1270
  store ptr addrspace(271) %15, ptr addrspace(271) %16, align 8, !dbg !1271
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1272
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1273
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !1274
  store i32 %18, ptr addrspace(271) %19, align 4, !dbg !1275
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !1276
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1277
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !1278
  store i32 %21, ptr addrspace(271) %22, align 16, !dbg !1279
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1280
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !1281
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !1282
  store float %24, ptr addrspace(271) %25, align 4, !dbg !1283
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !1284
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !1285
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !1286
  store float %27, ptr addrspace(271) %28, align 8, !dbg !1287
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 44, !dbg !1288
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !1289
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !1290
  store float %30, ptr addrspace(271) %31, align 4, !dbg !1291
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !1292
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1293
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !1294
  store i32 %33, ptr addrspace(271) %34, align 16, !dbg !1295
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 32, !dbg !1296
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1297
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !1298
  store i32 %36, ptr addrspace(271) %37, align 4, !dbg !1299
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1412, !dbg !1300
  store i32 1, ptr addrspace(271) %38, align 4, !dbg !1301
  %39 = sext i32 %36 to i64, !dbg !1302
  %40 = getelementptr inbounds i32, ptr @__const.EftBlastObj_Init.slots, i64 %39, !dbg !1302
  %41 = load i32, ptr %40, align 4, !dbg !1303
    #dbg_value(i32 %41, !1244, !DIExpression(), !1253)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !1304
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !1305
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !1305
  %p32fix.3 = addrspacecast ptr addrspace(271) %42 to ptr
  %p32fix.4 = addrspacecast ptr addrspace(271) %44 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(592) %p32fix.3, ptr noundef align 8 dereferenceable(592) %p32fix.4, i64 592, i1 false), !dbg !1306
  %45 = add i32 %36, -7, !dbg !1307
  %46 = icmp ult i32 %45, -2, !dbg !1307
  br i1 %46, label %47, label %60, !dbg !1308

47:                                               ; preds = %2
  %48 = load i32, ptr addrspace(271) %10, align 4, !dbg !1309
  %49 = zext nneg i32 %41 to i64, !dbg !1310
  %50 = getelementptr inbounds nuw i32, ptr @__const.EftBlastObj_Init.bits, i64 %49, !dbg !1310
  %51 = load i32, ptr %50, align 4, !dbg !1310
  %52 = sext i32 %51 to i64, !dbg !1310
  %53 = tail call i32 @EftShot_GetAttrKind(i32 noundef %48, i64 noundef %52) #12, !dbg !1311
    #dbg_value(i32 %53, !1250, !DIExpression(), !1312)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !1313
  %55 = getelementptr inbounds [2 x %struct.EftOEmitNode], ptr addrspace(271) %54, i32 %41, !dbg !1314
  store i32 %53, ptr addrspace(271) %55, align 16, !dbg !1315
  %56 = load i32, ptr addrspace(271) %10, align 4, !dbg !1316
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !1317
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1318
  tail call void @BtlCharApi_GetNodePos(i32 noundef %56, i32 noundef %53, ptr noundef %58) #12, !dbg !1319
  %59 = load float, ptr addrspace(271) %25, align 4, !dbg !1320
  br label %60, !dbg !1322

60:                                               ; preds = %47, %2
  %61 = phi float [ %59, %47 ], [ %24, %2 ], !dbg !1320
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1408, !dbg !1323
  %63 = load i32, ptr addrspace(271) %62, align 16, !dbg !1324
  %64 = or i32 %63, 1, !dbg !1325
  store i32 %64, ptr addrspace(271) %62, align 16, !dbg !1326
  %65 = fcmp ogt float %61, 0.000000e+00, !dbg !1327
  br i1 %65, label %66, label %70, !dbg !1328

66:                                               ; preds = %60
  %67 = or i32 %63, 1025, !dbg !1329
  store i32 %67, ptr addrspace(271) %62, align 16, !dbg !1331
  %68 = fmul float %61, 3.000000e+01, !dbg !1332
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1416, !dbg !1333
  store float %68, ptr addrspace(271) %69, align 8, !dbg !1334
  br label %70, !dbg !1335

70:                                               ; preds = %66, %60
  %71 = load float, ptr addrspace(271) %28, align 8, !dbg !1336
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1420, !dbg !1337
  store float %71, ptr addrspace(271) %72, align 4, !dbg !1338
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1440, !dbg !1339
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !1340
  %75 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1341
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !1342
  tail call void @Vec4_Copy(ptr noundef %74, ptr noundef %76) #12, !dbg !1343
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1456, !dbg !1344
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !1345
  tail call void @Vec4_Copy(ptr noundef %78, ptr noundef %74) #12, !dbg !1346
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1376, !dbg !1347
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !1348
  %81 = load ptr addrspace(271), ptr addrspace(271) %16, align 8, !dbg !1349
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !1350
  tail call void @Vec4_Copy(ptr noundef %80, ptr noundef %82) #12, !dbg !1351
  %83 = load i32, ptr addrspace(271) %10, align 4, !dbg !1352
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1472, !dbg !1353
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !1354
  tail call void @BtlCharApi_GetNodePos(i32 noundef %83, i32 noundef 17, ptr noundef %85) #12, !dbg !1355
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1488, !dbg !1356
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !1357
  %88 = load float, ptr addrspace(271) %31, align 4, !dbg !1358
  tail call void @Vec3_Scale(ptr noundef %87, ptr noundef %80, float noundef %88) #12, !dbg !1359
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1424, !dbg !1360
  store float 1.000000e+00, ptr addrspace(271) %89, align 16, !dbg !1361
  %90 = load ptr addrspace(271), ptr addrspace(271) %9, align 16, !dbg !1362
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !1363
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 656, !dbg !1364
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !1365
  tail call void @EftEmit_InitState(ptr noundef %91, ptr noundef %93) #12, !dbg !1366
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !1367
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !1367
  %96 = icmp eq ptr addrspace(271) %95, null, !dbg !1369
  br i1 %96, label %116, label %97, !dbg !1370

97:                                               ; preds = %70
  %98 = load i32, ptr addrspace(271) %62, align 16, !dbg !1371
  %99 = or i32 %98, 4096, !dbg !1373
  store i32 %99, ptr addrspace(271) %62, align 16, !dbg !1374
  %100 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !1375
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1504, !dbg !1376
  store ptr addrspace(271) %100, ptr addrspace(271) %101, align 16, !dbg !1377
    #dbg_value(ptr %0, !821, !DIExpression(), !1378)
  %102 = load ptr addrspace(271), ptr %3, align 4, !dbg !1380
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 1504, !dbg !1381
    #dbg_value(ptr addrspace(271) %103, !822, !DIExpression(), !1378)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 1508, !dbg !1382
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !1383
  %106 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !1384
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !1385
  %108 = tail call i32 @EftObj_Create(ptr noundef %105, ptr noundef %107) #12, !dbg !1386
  %109 = trunc i32 %108 to i8, !dbg !1387
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 1557, !dbg !1388
  store i8 %109, ptr addrspace(271) %110, align 1, !dbg !1389
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 1558, !dbg !1390
  store i8 -1, ptr addrspace(271) %111, align 2, !dbg !1391
  %112 = shl i32 %108, 24, !dbg !1392
  %113 = ashr exact i32 %112, 24, !dbg !1392
  tail call void @EftObj_SetVisible(i32 noundef %113, i32 noundef 0) #12, !dbg !1393
  %114 = load i8, ptr addrspace(271) %110, align 1, !dbg !1394
  %115 = sext i8 %114 to i32, !dbg !1395
  tail call void @EftObj_Nop(i32 noundef %115, i32 noundef 0) #12, !dbg !1396
  br label %116, !dbg !1397

116:                                              ; preds = %97, %70
  %117 = load i32, ptr addrspace(271) %10, align 4, !dbg !1398
  %118 = icmp eq i32 %117, 0, !dbg !1399
  br i1 %118, label %125, label %119, !dbg !1400

119:                                              ; preds = %116
  %120 = add i32 %117, -2, !dbg !1401
  %121 = icmp ult i32 %120, 14, !dbg !1402
  br i1 %121, label %122, label %125, !dbg !1403

122:                                              ; preds = %119
  %123 = shl nuw nsw i32 %117, 20, !dbg !1404
  %124 = add nsw i32 %123, -1048576, !dbg !1404
  br label %125, !dbg !1405

125:                                              ; preds = %122, %119, %116
  %126 = phi i32 [ 2048, %116 ], [ %124, %122 ], [ 4096, %119 ], !dbg !1406
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %126) #12, !dbg !1407
    #dbg_value(ptr %0, !1408, !DIExpression(), !1414)
  %127 = load ptr addrspace(271), ptr %3, align 4, !dbg !1416
  %128 = addrspacecast ptr addrspace(271) %127 to ptr, !dbg !1417
    #dbg_value(ptr %128, !1413, !DIExpression(), !1414)
  %129 = tail call i32 @Port_BloodReviewEnabled(i32 noundef 2) #12, !dbg !1418
  %130 = icmp eq i32 %129, 0, !dbg !1420
  br i1 %130, label %213, label %131, !dbg !1421

131:                                              ; preds = %125
    #dbg_value(ptr %0, !311, !DIExpression(), !1422)
    #dbg_value(i32 0, !316, !DIExpression(), !1422)
  %132 = ptrtoint ptr %0 to i64
  %133 = trunc i64 %132 to i32
  br label %157, !dbg !1424

134:                                              ; preds = %157
    #dbg_value(i64 %158, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1422)
  %135 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %158, !dbg !1425
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 144, !dbg !1425
  %137 = load i32, ptr %136, align 16, !dbg !1426
  %138 = icmp eq i32 %137, %133, !dbg !1427
    #dbg_value(i64 %158, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1422)
  br i1 %138, label %200, label %139, !dbg !1428

139:                                              ; preds = %134
    #dbg_value(i64 %158, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1422)
  %140 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %158, !dbg !1425
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 288, !dbg !1425
  %142 = load i32, ptr %141, align 16, !dbg !1426
  %143 = icmp eq i32 %142, %133, !dbg !1429
    #dbg_value(i64 %158, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1422)
  br i1 %143, label %198, label %144, !dbg !1430

144:                                              ; preds = %139
    #dbg_value(i64 %158, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1422)
  %145 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %158, !dbg !1425
  %146 = getelementptr inbounds nuw i8, ptr %145, i64 432, !dbg !1425
  %147 = load i32, ptr %146, align 16, !dbg !1426
  %148 = icmp eq i32 %147, %133, !dbg !1431
    #dbg_value(i64 %158, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1422)
  br i1 %148, label %196, label %149, !dbg !1432

149:                                              ; preds = %144
    #dbg_value(i64 %158, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1422)
  %150 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %158, !dbg !1425
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 576, !dbg !1425
  %152 = load i32, ptr %151, align 16, !dbg !1426
  %153 = icmp eq i32 %152, %133, !dbg !1433
    #dbg_value(i64 %158, !316, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !1422)
  br i1 %153, label %194, label %154, !dbg !1434

154:                                              ; preds = %149
  %155 = add nuw nsw i64 %158, 5, !dbg !1435
    #dbg_value(i64 %155, !316, !DIExpression(), !1422)
  %156 = icmp eq i64 %155, 60, !dbg !1436
  br i1 %156, label %162, label %157, !dbg !1437, !llvm.loop !1438

157:                                              ; preds = %154, %131
  %158 = phi i64 [ 0, %131 ], [ %155, %154 ]
    #dbg_value(i64 %158, !316, !DIExpression(), !1422)
  %159 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %158, !dbg !1425
  %160 = load i32, ptr %159, align 16, !dbg !1426
  %161 = icmp eq i32 %160, %133, !dbg !1441
    #dbg_value(i64 %158, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1422)
  br i1 %161, label %202, label %134, !dbg !1442

162:                                              ; preds = %154, %187
  %163 = phi i64 [ %188, %187 ], [ 0, %154 ]
    #dbg_value(i64 %163, !1411, !DIExpression(), !1414)
  %164 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %163, !dbg !1443
  %165 = load i32, ptr %164, align 16, !dbg !1447
  %166 = icmp eq i32 %165, 0, !dbg !1448
  br i1 %166, label %190, label %167, !dbg !1449

167:                                              ; preds = %162
  %168 = add nuw nsw i64 %163, 1, !dbg !1450
    #dbg_value(i64 %168, !1411, !DIExpression(), !1414)
  %169 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %168, !dbg !1443
  %170 = load i32, ptr %169, align 16, !dbg !1447
  %171 = icmp eq i32 %170, 0, !dbg !1448
  br i1 %171, label %190, label %172, !dbg !1451

172:                                              ; preds = %167
  %173 = add nuw nsw i64 %163, 2, !dbg !1452
    #dbg_value(i64 %173, !1411, !DIExpression(), !1414)
  %174 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %173, !dbg !1443
  %175 = load i32, ptr %174, align 16, !dbg !1447
  %176 = icmp eq i32 %175, 0, !dbg !1448
  br i1 %176, label %190, label %177, !dbg !1453

177:                                              ; preds = %172
  %178 = add nuw nsw i64 %163, 3, !dbg !1454
    #dbg_value(i64 %178, !1411, !DIExpression(), !1414)
  %179 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %178, !dbg !1443
  %180 = load i32, ptr %179, align 16, !dbg !1447
  %181 = icmp eq i32 %180, 0, !dbg !1448
  br i1 %181, label %190, label %182, !dbg !1455

182:                                              ; preds = %177
  %183 = add nuw nsw i64 %163, 4, !dbg !1456
    #dbg_value(i64 %183, !1411, !DIExpression(), !1414)
  %184 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %183, !dbg !1443
  %185 = load i32, ptr %184, align 16, !dbg !1447
  %186 = icmp eq i32 %185, 0, !dbg !1448
  br i1 %186, label %190, label %187, !dbg !1457

187:                                              ; preds = %182
  %188 = add nuw nsw i64 %163, 5, !dbg !1458
    #dbg_value(i64 %188, !1411, !DIExpression(), !1414)
  %189 = icmp eq i64 %188, 60, !dbg !1459
  br i1 %189, label %213, label %162, !dbg !1460, !llvm.loop !1461

190:                                              ; preds = %182, %177, %172, %167, %162
  %191 = phi i64 [ %163, %162 ], [ %168, %167 ], [ %173, %172 ], [ %178, %177 ], [ %183, %182 ]
  %192 = and i64 %191, 4294967295, !dbg !1464
  %193 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %192, !dbg !1465
    #dbg_value(ptr %193, !1412, !DIExpression(), !1414)
  br label %202, !dbg !1466

194:                                              ; preds = %149
  %195 = getelementptr inbounds nuw i8, ptr %150, i64 576
  br label %202, !dbg !1467

196:                                              ; preds = %144
  %197 = getelementptr inbounds nuw i8, ptr %145, i64 432
  br label %202, !dbg !1467

198:                                              ; preds = %139
  %199 = getelementptr inbounds nuw i8, ptr %140, i64 288
  br label %202, !dbg !1467

200:                                              ; preds = %134
  %201 = getelementptr inbounds nuw i8, ptr %135, i64 144
  br label %202, !dbg !1467

202:                                              ; preds = %194, %196, %198, %200, %157, %190
  %203 = phi ptr [ %193, %190 ], [ %201, %200 ], [ %199, %198 ], [ %197, %196 ], [ %195, %194 ], [ %159, %157 ], !dbg !1468
    #dbg_value(ptr %203, !1412, !DIExpression(), !1414)
  %204 = tail call ptr @memset(ptr noundef nonnull %203, i32 noundef 0, i32 noundef 144) #12, !dbg !1467
  store i32 %133, ptr %203, align 16, !dbg !1469
  %205 = ptrtoint ptr %128 to i64, !dbg !1470
  %206 = trunc i64 %205 to i32, !dbg !1470
  %207 = getelementptr inbounds nuw i8, ptr %203, i64 4, !dbg !1471
  store i32 %206, ptr %207, align 4, !dbg !1472
  %208 = load ptr addrspace(271), ptr %128, align 16, !dbg !1473
  %209 = ptrtoint ptr addrspace(271) %208 to i32, !dbg !1474
  %210 = getelementptr inbounds nuw i8, ptr %203, i64 8, !dbg !1475
  store i32 %209, ptr %210, align 8, !dbg !1476
  %211 = load i32, ptr @sBigShotEpoch, align 4, !dbg !1477
  %212 = getelementptr inbounds nuw i8, ptr %203, i64 12, !dbg !1478
  store i32 %211, ptr %212, align 4, !dbg !1479
  br label %213, !dbg !1480

213:                                              ; preds = %187, %125, %202
  ret void, !dbg !1481
}

; Function Attrs: noimplicitfloat
declare !dbg !1482 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1485 dso_local i32 @EftShot_GetAttrKind(i32 noundef, i64 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1490 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1491 dso_local void @EftEmit_InitState(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1494 dso_local void @BtlTask_SetOwnerTag(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastObj_Term(ptr noundef %0) local_unnamed_addr #4 !dbg !1497 {
    #dbg_value(ptr %0, !1499, !DIExpression(), !1501)
    #dbg_value(ptr %0, !1502, !DIExpression(), !1508)
    #dbg_value(ptr %0, !311, !DIExpression(), !1510)
    #dbg_value(i32 0, !316, !DIExpression(), !1510)
  %2 = ptrtoint ptr %0 to i64
  %3 = trunc i64 %2 to i32
  br label %27, !dbg !1512

4:                                                ; preds = %27
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1510)
  %5 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1513
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 144, !dbg !1513
  %7 = load i32, ptr %6, align 16, !dbg !1514
  %8 = icmp eq i32 %7, %3, !dbg !1515
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1510)
  br i1 %8, label %38, label %9, !dbg !1516

9:                                                ; preds = %4
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1510)
  %10 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1513
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 288, !dbg !1513
  %12 = load i32, ptr %11, align 16, !dbg !1514
  %13 = icmp eq i32 %12, %3, !dbg !1517
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1510)
  br i1 %13, label %36, label %14, !dbg !1518

14:                                               ; preds = %9
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1510)
  %15 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1513
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 432, !dbg !1513
  %17 = load i32, ptr %16, align 16, !dbg !1514
  %18 = icmp eq i32 %17, %3, !dbg !1519
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1510)
  br i1 %18, label %34, label %19, !dbg !1520

19:                                               ; preds = %14
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1510)
  %20 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1513
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 576, !dbg !1513
  %22 = load i32, ptr %21, align 16, !dbg !1514
  %23 = icmp eq i32 %22, %3, !dbg !1521
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !1510)
  br i1 %23, label %32, label %24, !dbg !1522

24:                                               ; preds = %19
  %25 = add nuw nsw i64 %28, 5, !dbg !1523
    #dbg_value(i64 %25, !316, !DIExpression(), !1510)
  %26 = icmp eq i64 %25, 60, !dbg !1524
  br i1 %26, label %42, label %27, !dbg !1525, !llvm.loop !1526

27:                                               ; preds = %24, %1
  %28 = phi i64 [ 0, %1 ], [ %25, %24 ]
    #dbg_value(i64 %28, !316, !DIExpression(), !1510)
  %29 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1513
  %30 = load i32, ptr %29, align 16, !dbg !1514
  %31 = icmp eq i32 %30, %3, !dbg !1529
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1510)
  br i1 %31, label %40, label %4, !dbg !1530

32:                                               ; preds = %19
  %33 = getelementptr inbounds nuw i8, ptr %20, i64 576
  br label %40, !dbg !1531

34:                                               ; preds = %14
  %35 = getelementptr inbounds nuw i8, ptr %15, i64 432
  br label %40, !dbg !1531

36:                                               ; preds = %9
  %37 = getelementptr inbounds nuw i8, ptr %10, i64 288
  br label %40, !dbg !1531

38:                                               ; preds = %4
  %39 = getelementptr inbounds nuw i8, ptr %5, i64 144
  br label %40, !dbg !1531

40:                                               ; preds = %27, %38, %36, %34, %32
  %41 = phi ptr [ %39, %38 ], [ %37, %36 ], [ %35, %34 ], [ %33, %32 ], [ %29, %27 ], !dbg !1513
    #dbg_value(ptr %41, !1507, !DIExpression(), !1508)
  store i32 0, ptr %41, align 16, !dbg !1531
  br label %42, !dbg !1533

42:                                               ; preds = %24, %40
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1534
  %44 = load ptr addrspace(271), ptr %43, align 4, !dbg !1535
    #dbg_value(ptr addrspace(271) %44, !1500, !DIExpression(), !1501)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 1408, !dbg !1536
  %46 = load i32, ptr addrspace(271) %45, align 16, !dbg !1536
  %47 = and i32 %46, 4096, !dbg !1538
  %48 = icmp eq i32 %47, 0, !dbg !1539
  br i1 %48, label %53, label %49, !dbg !1540

49:                                               ; preds = %42
    #dbg_value(ptr %0, !1103, !DIExpression(), !1541)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 1557, !dbg !1544
  %51 = load i8, ptr addrspace(271) %50, align 1, !dbg !1544
  %52 = sext i8 %51 to i32, !dbg !1545
  tail call void @EftObj_Destroy(i32 noundef %52) #12, !dbg !1546
  br label %53, !dbg !1547

53:                                               ; preds = %49, %42
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !1548
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 16, !dbg !1548
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !1549
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 656, !dbg !1550
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1551
  tail call void @EftEmit_TermState(ptr noundef %56, ptr noundef %58) #12, !dbg !1552
  store i32 0, ptr addrspace(271) %45, align 16, !dbg !1553
  ret void, !dbg !1554
}

; Function Attrs: noimplicitfloat
declare !dbg !1555 dso_local void @EftEmit_TermState(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastObj_Update(ptr noundef %0) #4 !dbg !1556 {
    #dbg_value(ptr %0, !1558, !DIExpression(), !1561)
    #dbg_value(ptr %0, !1562, !DIExpression(), !1572)
    #dbg_value(ptr %0, !311, !DIExpression(), !1575)
    #dbg_value(i32 0, !316, !DIExpression(), !1575)
  %2 = ptrtoint ptr %0 to i64
  %3 = trunc i64 %2 to i32
  br label %27, !dbg !1577

4:                                                ; preds = %27
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1575)
  %5 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1578
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 144, !dbg !1578
  %7 = load i32, ptr %6, align 16, !dbg !1579
  %8 = icmp eq i32 %7, %3, !dbg !1580
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1575)
  br i1 %8, label %38, label %9, !dbg !1581

9:                                                ; preds = %4
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1575)
  %10 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1578
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 288, !dbg !1578
  %12 = load i32, ptr %11, align 16, !dbg !1579
  %13 = icmp eq i32 %12, %3, !dbg !1582
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1575)
  br i1 %13, label %36, label %14, !dbg !1583

14:                                               ; preds = %9
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1575)
  %15 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1578
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 432, !dbg !1578
  %17 = load i32, ptr %16, align 16, !dbg !1579
  %18 = icmp eq i32 %17, %3, !dbg !1584
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1575)
  br i1 %18, label %34, label %19, !dbg !1585

19:                                               ; preds = %14
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1575)
  %20 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1578
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 576, !dbg !1578
  %22 = load i32, ptr %21, align 16, !dbg !1579
  %23 = icmp eq i32 %22, %3, !dbg !1586
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !1575)
  br i1 %23, label %32, label %24, !dbg !1587

24:                                               ; preds = %19
  %25 = add nuw nsw i64 %28, 5, !dbg !1588
    #dbg_value(i64 %25, !316, !DIExpression(), !1575)
  %26 = icmp eq i64 %25, 60, !dbg !1589
  br i1 %26, label %151, label %27, !dbg !1590, !llvm.loop !1591

27:                                               ; preds = %24, %1
  %28 = phi i64 [ 0, %1 ], [ %25, %24 ]
    #dbg_value(i64 %28, !316, !DIExpression(), !1575)
  %29 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1578
  %30 = load i32, ptr %29, align 16, !dbg !1579
  %31 = icmp eq i32 %30, %3, !dbg !1594
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1575)
  br i1 %31, label %40, label %4, !dbg !1595

32:                                               ; preds = %19
  %33 = getelementptr inbounds nuw i8, ptr %20, i64 576
  br label %40, !dbg !1596

34:                                               ; preds = %14
  %35 = getelementptr inbounds nuw i8, ptr %15, i64 432
  br label %40, !dbg !1596

36:                                               ; preds = %9
  %37 = getelementptr inbounds nuw i8, ptr %10, i64 288
  br label %40, !dbg !1596

38:                                               ; preds = %4
  %39 = getelementptr inbounds nuw i8, ptr %5, i64 144
  br label %40, !dbg !1596

40:                                               ; preds = %27, %38, %36, %34, %32
  %41 = phi ptr [ %39, %38 ], [ %37, %36 ], [ %35, %34 ], [ %33, %32 ], [ %29, %27 ], !dbg !1578
    #dbg_value(ptr %41, !1567, !DIExpression(), !1572)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1596
  %43 = load ptr addrspace(271), ptr %42, align 4, !dbg !1597
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !1598
    #dbg_value(ptr %44, !1568, !DIExpression(), !1572)
  %45 = getelementptr inbounds nuw i8, ptr %41, i64 16, !dbg !1599
  %46 = load i32, ptr %45, align 16, !dbg !1599
  %47 = icmp eq i32 %46, 0, !dbg !1601
  br i1 %47, label %154, label %48, !dbg !1602

48:                                               ; preds = %40
  %49 = getelementptr inbounds nuw i8, ptr %41, i64 12, !dbg !1603
  %50 = load i32, ptr %49, align 4, !dbg !1603
  %51 = load i32, ptr @sBigShotEpoch, align 4, !dbg !1605
  %52 = icmp eq i32 %50, %51, !dbg !1606
  br i1 %52, label %54, label %53, !dbg !1607

53:                                               ; preds = %48
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !1608
  br label %270, !dbg !1610

54:                                               ; preds = %48
  %55 = load ptr addrspace(271), ptr %44, align 16, !dbg !1611
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1613
  %57 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %56) #12, !dbg !1614
  %58 = icmp eq i32 %57, 0, !dbg !1615
  br i1 %58, label %59, label %270, !dbg !1616

59:                                               ; preds = %54
  %60 = getelementptr inbounds nuw i8, ptr %41, i64 8, !dbg !1617
  %61 = load i32, ptr %60, align 8, !dbg !1618
  %62 = zext i32 %61 to i64, !dbg !1619
  %63 = inttoptr i64 %62 to ptr, !dbg !1620
    #dbg_value(ptr %63, !1569, !DIExpression(), !1572)
  %64 = getelementptr inbounds nuw i8, ptr %44, i64 1408, !dbg !1621
  %65 = load i32, ptr %64, align 16, !dbg !1622
  %66 = and i32 %65, -999, !dbg !1623
  store i32 %66, ptr %64, align 16, !dbg !1624
  %67 = getelementptr inbounds nuw i8, ptr %44, i64 1376, !dbg !1625
  %68 = getelementptr inbounds nuw i8, ptr %41, i64 36, !dbg !1626
  tail call void @Vec4_Copy(ptr noundef nonnull %67, ptr noundef nonnull %68) #12, !dbg !1627
  %69 = getelementptr inbounds nuw i8, ptr %44, i64 1472, !dbg !1628
  %70 = getelementptr inbounds nuw i8, ptr %44, i64 1456, !dbg !1629
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %69, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1630
  %71 = getelementptr inbounds nuw i8, ptr %41, i64 32, !dbg !1631
  %72 = load i32, ptr %71, align 16, !dbg !1631
  %73 = icmp eq i32 %72, 0, !dbg !1633
  br i1 %73, label %74, label %110, !dbg !1634

74:                                               ; preds = %59
  %75 = getelementptr inbounds nuw i8, ptr %41, i64 20, !dbg !1635
  %76 = load i32, ptr %75, align 4, !dbg !1635
  %77 = icmp eq i32 %76, 2, !dbg !1638
  br i1 %77, label %78, label %89, !dbg !1639

78:                                               ; preds = %74
  %79 = load ptr addrspace(271), ptr %44, align 16, !dbg !1640
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !1641
  %81 = getelementptr inbounds nuw i8, ptr %44, i64 28, !dbg !1642
  %82 = load float, ptr %81, align 4, !dbg !1642
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 36, !dbg !1643
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !1643
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 56, !dbg !1644
  %86 = load float, ptr addrspace(271) %85, align 4, !dbg !1644
  %87 = fcmp ogt float %86, 0x3FA9999980000000, !dbg !1645
  %88 = select i1 %87, float %86, float 0x3FA9999980000000, !dbg !1646
  tail call void @EftAim_Home(ptr noundef nonnull %67, ptr noundef nonnull %70, ptr noundef nonnull %67, i32 noundef %80, float noundef %82, float noundef %88) #12, !dbg !1647
  br label %89, !dbg !1647

89:                                               ; preds = %78, %74
  tail call void @Vec4_Copy(ptr noundef nonnull %68, ptr noundef nonnull %67) #12, !dbg !1648
  %90 = load float, ptr %68, align 4, !dbg !1649
  %91 = getelementptr inbounds nuw i8, ptr %44, i64 28, !dbg !1650
  %92 = load float, ptr %91, align 4, !dbg !1650
  %93 = fmul float %90, %92, !dbg !1651
  %94 = getelementptr inbounds nuw i8, ptr %44, i64 1488, !dbg !1652
  store float %93, ptr %94, align 16, !dbg !1653
  %95 = getelementptr inbounds nuw i8, ptr %41, i64 40, !dbg !1654
  %96 = load float, ptr %95, align 4, !dbg !1654
  %97 = fmul float %92, %96, !dbg !1655
  %98 = getelementptr inbounds nuw i8, ptr %44, i64 1492, !dbg !1656
  store float %97, ptr %98, align 4, !dbg !1657
  %99 = getelementptr inbounds nuw i8, ptr %41, i64 44, !dbg !1658
  %100 = load float, ptr %99, align 4, !dbg !1658
  %101 = fmul float %92, %100, !dbg !1659
  %102 = getelementptr inbounds nuw i8, ptr %44, i64 1496, !dbg !1660
  store float %101, ptr %102, align 8, !dbg !1661
  tail call void @Vec3_Add(ptr noundef nonnull %70, ptr noundef nonnull %70, ptr noundef nonnull %94) #12, !dbg !1662
  %103 = getelementptr inbounds nuw i8, ptr %41, i64 24, !dbg !1663
  %104 = load i32, ptr %103, align 8, !dbg !1665
  %105 = add nsw i32 %104, 1, !dbg !1666
  store i32 %105, ptr %103, align 8, !dbg !1667
  %106 = getelementptr inbounds nuw i8, ptr %41, i64 28, !dbg !1668
  %107 = load i32, ptr %106, align 4, !dbg !1668
  %108 = icmp slt i32 %105, %107, !dbg !1669
  br i1 %108, label %110, label %109, !dbg !1670

109:                                              ; preds = %89
  store i32 1, ptr %71, align 16, !dbg !1671
  br label %110, !dbg !1672

110:                                              ; preds = %109, %89, %59
    #dbg_value(i64 0, !1570, !DIExpression(), !1572)
    #dbg_value(i64 0, !1571, !DIExpression(), !1572)
  %111 = getelementptr inbounds nuw i8, ptr %44, i64 96, !dbg !1673
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %111, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1677
    #dbg_value(i64 1, !1571, !DIExpression(), !1572)
  %112 = getelementptr inbounds nuw i8, ptr %44, i64 128, !dbg !1673
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %112, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1678
    #dbg_value(i64 2, !1571, !DIExpression(), !1572)
  %113 = getelementptr inbounds nuw i8, ptr %44, i64 480, !dbg !1679
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %113, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1680
    #dbg_value(i64 1, !1570, !DIExpression(), !1572)
    #dbg_value(i64 0, !1571, !DIExpression(), !1572)
  %114 = getelementptr inbounds nuw i8, ptr %44, i64 160, !dbg !1673
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %114, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1681
    #dbg_value(i64 1, !1571, !DIExpression(), !1572)
  %115 = getelementptr inbounds nuw i8, ptr %44, i64 192, !dbg !1673
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %115, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1682
    #dbg_value(i64 2, !1571, !DIExpression(), !1572)
  %116 = getelementptr inbounds nuw i8, ptr %44, i64 512, !dbg !1679
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %116, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1683
    #dbg_value(i64 2, !1570, !DIExpression(), !1572)
    #dbg_value(i64 0, !1571, !DIExpression(), !1572)
  %117 = getelementptr inbounds nuw i8, ptr %44, i64 224, !dbg !1673
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %117, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1684
    #dbg_value(i64 1, !1571, !DIExpression(), !1572)
  %118 = getelementptr inbounds nuw i8, ptr %44, i64 256, !dbg !1673
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %118, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1685
    #dbg_value(i64 2, !1571, !DIExpression(), !1572)
  %119 = getelementptr inbounds nuw i8, ptr %44, i64 544, !dbg !1679
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %119, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1686
    #dbg_value(i64 3, !1570, !DIExpression(), !1572)
    #dbg_value(i64 0, !1571, !DIExpression(), !1572)
  %120 = getelementptr inbounds nuw i8, ptr %44, i64 288, !dbg !1673
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %120, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1687
    #dbg_value(i64 1, !1571, !DIExpression(), !1572)
  %121 = getelementptr inbounds nuw i8, ptr %44, i64 320, !dbg !1673
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %121, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1688
    #dbg_value(i64 2, !1571, !DIExpression(), !1572)
  %122 = getelementptr inbounds nuw i8, ptr %44, i64 576, !dbg !1679
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %122, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1689
    #dbg_value(i64 4, !1570, !DIExpression(), !1572)
    #dbg_value(i64 0, !1571, !DIExpression(), !1572)
  %123 = getelementptr inbounds nuw i8, ptr %44, i64 352, !dbg !1673
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %123, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1690
    #dbg_value(i64 1, !1571, !DIExpression(), !1572)
  %124 = getelementptr inbounds nuw i8, ptr %44, i64 384, !dbg !1673
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %124, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1691
    #dbg_value(i64 2, !1571, !DIExpression(), !1572)
  %125 = getelementptr inbounds nuw i8, ptr %44, i64 608, !dbg !1679
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %125, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1692
    #dbg_value(i64 5, !1570, !DIExpression(), !1572)
    #dbg_value(i64 0, !1571, !DIExpression(), !1572)
  %126 = getelementptr inbounds nuw i8, ptr %44, i64 416, !dbg !1673
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %126, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1693
    #dbg_value(i64 1, !1571, !DIExpression(), !1572)
  %127 = getelementptr inbounds nuw i8, ptr %44, i64 448, !dbg !1673
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %127, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1694
    #dbg_value(i64 2, !1571, !DIExpression(), !1572)
  %128 = getelementptr inbounds nuw i8, ptr %44, i64 640, !dbg !1679
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %128, ptr noundef nonnull align 16 dereferenceable(16) %70, i64 16, i1 false), !dbg !1695
    #dbg_value(i64 6, !1570, !DIExpression(), !1572)
  %129 = load i32, ptr %64, align 16, !dbg !1696
  %130 = and i32 %129, 4096, !dbg !1698
  %131 = icmp eq i32 %130, 0, !dbg !1699
  br i1 %131, label %133, label %132, !dbg !1700

132:                                              ; preds = %110
  tail call void @EftBlastObj_UpdateModel(ptr noundef nonnull %0) #13, !dbg !1701
  br label %133, !dbg !1701

133:                                              ; preds = %132, %110
  %134 = load i32, ptr %71, align 16, !dbg !1702
  %135 = icmp eq i32 %134, 0, !dbg !1704
  br i1 %135, label %139, label %136, !dbg !1705

136:                                              ; preds = %133
  %137 = load i32, ptr %64, align 16, !dbg !1706
  %138 = or i32 %137, 2, !dbg !1707
  store i32 %138, ptr %64, align 16, !dbg !1708
  br label %139, !dbg !1709

139:                                              ; preds = %136, %133
  %140 = load i32, ptr %63, align 4, !dbg !1710
  %141 = getelementptr inbounds nuw i8, ptr %44, i64 48, !dbg !1711
  %142 = load ptr addrspace(271), ptr %141, align 16, !dbg !1711
  %143 = addrspacecast ptr addrspace(271) %142 to ptr, !dbg !1712
  tail call void @EftBlastObj_UpdateParts(i32 noundef %140, ptr noundef nonnull %0, ptr noundef %143, i32 noundef 0) #13, !dbg !1713
  %144 = load i32, ptr %71, align 16, !dbg !1714
  %145 = icmp eq i32 %144, 0, !dbg !1716
  br i1 %145, label %147, label %146, !dbg !1717

146:                                              ; preds = %139
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !1718
  br label %270, !dbg !1720

147:                                              ; preds = %139
  %148 = load ptr addrspace(271), ptr %141, align 16, !dbg !1721
  %149 = addrspacecast ptr addrspace(271) %148 to ptr, !dbg !1722
  %150 = getelementptr inbounds nuw i8, ptr %44, i64 656, !dbg !1723
  tail call void @EftEmit_UpdateTrailWidth(ptr noundef %149, ptr noundef nonnull %150) #12, !dbg !1724
  tail call void @EftBlastObj_AddHit(ptr noundef nonnull %0) #13, !dbg !1725
  br label %270, !dbg !1726

151:                                              ; preds = %24
  %152 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %153 = load ptr addrspace(271), ptr %152, align 4, !dbg !1727
  br label %154, !dbg !1728

154:                                              ; preds = %151, %40
  %155 = phi ptr addrspace(271) [ %153, %151 ], [ %43, %40 ], !dbg !1727
    #dbg_value(ptr addrspace(271) %155, !1559, !DIExpression(), !1561)
  %156 = load ptr addrspace(271), ptr addrspace(271) %155, align 16, !dbg !1729
    #dbg_value(ptr addrspace(271) %156, !1560, !DIExpression(), !1561)
  %157 = load i32, ptr addrspace(271) %156, align 4, !dbg !1730
  %158 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %157) #12, !dbg !1732
  %159 = icmp eq i32 %158, 0, !dbg !1733
  br i1 %159, label %160, label %270, !dbg !1734

160:                                              ; preds = %154
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 1408, !dbg !1735
  %162 = load i32, ptr addrspace(271) %161, align 16, !dbg !1735
  %163 = and i32 %162, 8192, !dbg !1737
  %164 = icmp eq i32 %163, 0, !dbg !1738
  br i1 %164, label %172, label %165, !dbg !1739

165:                                              ; preds = %160
  %166 = load i32, ptr addrspace(271) %156, align 4, !dbg !1740
  %167 = tail call i32 @EftShot_TestBits(i32 noundef %166, i32 noundef 4) #12, !dbg !1741
  %168 = icmp eq i32 %167, 0, !dbg !1742
  br i1 %168, label %172, label %169, !dbg !1743

169:                                              ; preds = %165
  %170 = load i32, ptr addrspace(271) %161, align 16, !dbg !1744
  %171 = or i32 %170, 16384, !dbg !1746
  store i32 %171, ptr addrspace(271) %161, align 16, !dbg !1747
  br label %172, !dbg !1748

172:                                              ; preds = %169, %165, %160
  %173 = addrspacecast ptr addrspace(271) %156 to ptr, !dbg !1749
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 64, !dbg !1750
  %175 = addrspacecast ptr addrspace(271) %174 to ptr, !dbg !1751
  tail call void @EftEmit_UpdateNodesReq(ptr noundef %173, ptr noundef %175) #12, !dbg !1752
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 1424, !dbg !1753
  %177 = load float, ptr addrspace(271) %176, align 16, !dbg !1753
  %178 = fcmp ugt float %177, 0.000000e+00, !dbg !1755
  br i1 %178, label %220, label %179, !dbg !1756

179:                                              ; preds = %172
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 36, !dbg !1757
  %181 = load ptr addrspace(271), ptr addrspace(271) %180, align 4, !dbg !1757
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 60, !dbg !1758
  %183 = load i32, ptr addrspace(271) %182, align 4, !dbg !1758
  %184 = and i32 %183, 2, !dbg !1759
  %185 = icmp eq i32 %184, 0, !dbg !1760
  br i1 %185, label %186, label %218, !dbg !1761

186:                                              ; preds = %179
  %187 = load i32, ptr addrspace(271) %161, align 16, !dbg !1762
  %188 = and i32 %187, 96, !dbg !1765
  %189 = icmp eq i32 %188, 0, !dbg !1765
  br i1 %189, label %190, label %218, !dbg !1765

190:                                              ; preds = %186
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 1472, !dbg !1766
  %192 = addrspacecast ptr addrspace(271) %191 to ptr, !dbg !1770
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 1456, !dbg !1771
  %194 = addrspacecast ptr addrspace(271) %193 to ptr, !dbg !1772
  tail call void @Vec4_Copy(ptr noundef %192, ptr noundef %194) #12, !dbg !1773
  %195 = load i32, ptr addrspace(271) %161, align 16, !dbg !1774
  %196 = and i32 %195, 512, !dbg !1776
  %197 = icmp eq i32 %196, 0, !dbg !1777
  br i1 %197, label %201, label %198, !dbg !1778

198:                                              ; preds = %190
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 1392, !dbg !1779
  %200 = addrspacecast ptr addrspace(271) %199 to ptr, !dbg !1781
  tail call void @Vec4_Copy(ptr noundef %194, ptr noundef %200) #12, !dbg !1782
  br label %218, !dbg !1783

201:                                              ; preds = %190
  %202 = load ptr addrspace(271), ptr addrspace(271) %180, align 4, !dbg !1784
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 56, !dbg !1787
  %204 = load float, ptr addrspace(271) %203, align 4, !dbg !1787
  %205 = fcmp ogt float %204, 0.000000e+00, !dbg !1788
  br i1 %205, label %206, label %215, !dbg !1789

206:                                              ; preds = %201
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 1376, !dbg !1790
  %208 = addrspacecast ptr addrspace(271) %207 to ptr, !dbg !1792
  %209 = load i32, ptr addrspace(271) %156, align 4, !dbg !1793
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 28, !dbg !1794
  %211 = load float, ptr addrspace(271) %210, align 4, !dbg !1794
  tail call void @EftAim_Home(ptr noundef %208, ptr noundef %194, ptr noundef %208, i32 noundef %209, float noundef %211, float noundef %204) #12, !dbg !1795
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 1488, !dbg !1796
  %213 = addrspacecast ptr addrspace(271) %212 to ptr, !dbg !1797
  %214 = load float, ptr addrspace(271) %210, align 4, !dbg !1798
  tail call void @Vec3_Scale(ptr noundef %213, ptr noundef %208, float noundef %214) #12, !dbg !1799
  br label %215, !dbg !1800

215:                                              ; preds = %201, %206
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 1488, !dbg !1801
  %217 = addrspacecast ptr addrspace(271) %216 to ptr, !dbg !1802
  tail call void @Vec3_Add(ptr noundef %194, ptr noundef %194, ptr noundef %217) #12, !dbg !1803
  br label %218

218:                                              ; preds = %179, %215, %198, %186
  %219 = load float, ptr addrspace(271) %176, align 16, !dbg !1804
  br label %220, !dbg !1804

220:                                              ; preds = %218, %172
  %221 = phi float [ %219, %218 ], [ %177, %172 ], !dbg !1804
  %222 = fcmp ogt float %221, 0.000000e+00, !dbg !1806
  br i1 %222, label %223, label %225, !dbg !1807

223:                                              ; preds = %220
  %224 = fadd float %221, -1.000000e+00, !dbg !1808
  store float %224, ptr addrspace(271) %176, align 16, !dbg !1810
  br label %225, !dbg !1811

225:                                              ; preds = %223, %220
  %226 = load i32, ptr addrspace(271) %161, align 16, !dbg !1812
  %227 = and i32 %226, 1024, !dbg !1814
  %228 = icmp eq i32 %227, 0, !dbg !1815
  br i1 %228, label %236, label %229, !dbg !1816

229:                                              ; preds = %225
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 1416, !dbg !1817
  %231 = load float, ptr addrspace(271) %230, align 8, !dbg !1819
  %232 = fadd float %231, -1.000000e+00, !dbg !1820
  store float %232, ptr addrspace(271) %230, align 8, !dbg !1821
  %233 = fcmp ugt float %232, 0.000000e+00, !dbg !1822
  br i1 %233, label %236, label %234, !dbg !1824

234:                                              ; preds = %229
  %235 = or i32 %226, 2, !dbg !1825
  store i32 %235, ptr addrspace(271) %161, align 16, !dbg !1827
  br label %236, !dbg !1828

236:                                              ; preds = %229, %234, %225
  %237 = load i32, ptr addrspace(271) %156, align 4, !dbg !1829
  %238 = tail call i32 @EftShot_TestBits(i32 noundef %237, i32 noundef 1024) #12, !dbg !1831
  %239 = icmp eq i32 %238, 0, !dbg !1832
  %240 = load i32, ptr addrspace(271) %161, align 16, !dbg !1833
  br i1 %239, label %243, label %241, !dbg !1835

241:                                              ; preds = %236
  %242 = or i32 %240, 2, !dbg !1836
  store i32 %242, ptr addrspace(271) %161, align 16, !dbg !1838
  br label %243, !dbg !1839

243:                                              ; preds = %241, %236
  %244 = phi i32 [ %242, %241 ], [ %240, %236 ], !dbg !1833
  %245 = and i32 %244, 4096, !dbg !1840
  %246 = icmp eq i32 %245, 0, !dbg !1841
  br i1 %246, label %248, label %247, !dbg !1842

247:                                              ; preds = %243
  tail call void @EftBlastObj_UpdateModel(ptr noundef nonnull %0) #13, !dbg !1843
  br label %248, !dbg !1845

248:                                              ; preds = %247, %243
  %249 = load i32, ptr addrspace(271) %156, align 4, !dbg !1846
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 48, !dbg !1847
  %251 = load ptr addrspace(271), ptr addrspace(271) %250, align 16, !dbg !1847
  %252 = addrspacecast ptr addrspace(271) %251 to ptr, !dbg !1848
  tail call void @EftBlastObj_UpdateParts(i32 noundef %249, ptr noundef nonnull %0, ptr noundef %252, i32 noundef 0) #13, !dbg !1849
  %253 = load i32, ptr addrspace(271) %161, align 16, !dbg !1850
  %254 = and i32 %253, 4, !dbg !1852
  %255 = icmp eq i32 %254, 0, !dbg !1853
  br i1 %255, label %257, label %256, !dbg !1854

256:                                              ; preds = %248
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !1855
  br label %270, !dbg !1857

257:                                              ; preds = %248
  %258 = and i32 %253, 2, !dbg !1858
  %259 = icmp eq i32 %258, 0, !dbg !1860
  br i1 %259, label %262, label %260, !dbg !1861

260:                                              ; preds = %257
  %261 = or disjoint i32 %253, 4, !dbg !1862
  store i32 %261, ptr addrspace(271) %161, align 16, !dbg !1864
  br label %270, !dbg !1865

262:                                              ; preds = %257
  %263 = and i32 %253, 128, !dbg !1866
  %264 = icmp eq i32 %263, 0, !dbg !1868
  br i1 %264, label %265, label %270, !dbg !1869

265:                                              ; preds = %262
  %266 = load ptr addrspace(271), ptr addrspace(271) %250, align 16, !dbg !1870
  %267 = addrspacecast ptr addrspace(271) %266 to ptr, !dbg !1872
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 656, !dbg !1873
  %269 = addrspacecast ptr addrspace(271) %268 to ptr, !dbg !1874
  tail call void @EftEmit_UpdateTrailWidth(ptr noundef %267, ptr noundef %269) #12, !dbg !1875
  tail call void @EftBlastObj_AddHit(ptr noundef nonnull %0) #13, !dbg !1876
  br label %270, !dbg !1877

270:                                              ; preds = %147, %146, %54, %53, %154, %260, %265, %262, %256
  ret void, !dbg !1878
}

; Function Attrs: noimplicitfloat
declare !dbg !1879 dso_local i32 @BtlScene_IsCharStopped(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1880 dso_local i32 @EftShot_TestBits(i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1883 dso_local void @EftEmit_UpdateNodesReq(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1886 dso_local void @EftAim_Home(ptr noundef, ptr noundef, ptr noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1889 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1890 dso_local void @EftEmit_UpdateTrailWidth(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastObj_PostUpdate(ptr noundef %0) local_unnamed_addr #4 !dbg !1891 {
    #dbg_value(ptr %0, !1893, !DIExpression(), !1895)
    #dbg_value(ptr %0, !1896, !DIExpression(), !1901)
    #dbg_value(ptr %0, !311, !DIExpression(), !1904)
    #dbg_value(i32 0, !316, !DIExpression(), !1904)
  %2 = ptrtoint ptr %0 to i64
  %3 = trunc i64 %2 to i32
  br label %27, !dbg !1906

4:                                                ; preds = %27
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1904)
  %5 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1907
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 144, !dbg !1907
  %7 = load i32, ptr %6, align 16, !dbg !1908
  %8 = icmp eq i32 %7, %3, !dbg !1909
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1904)
  br i1 %8, label %38, label %9, !dbg !1910

9:                                                ; preds = %4
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1904)
  %10 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1907
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 288, !dbg !1907
  %12 = load i32, ptr %11, align 16, !dbg !1908
  %13 = icmp eq i32 %12, %3, !dbg !1911
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1904)
  br i1 %13, label %36, label %14, !dbg !1912

14:                                               ; preds = %9
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1904)
  %15 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1907
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 432, !dbg !1907
  %17 = load i32, ptr %16, align 16, !dbg !1908
  %18 = icmp eq i32 %17, %3, !dbg !1913
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1904)
  br i1 %18, label %34, label %19, !dbg !1914

19:                                               ; preds = %14
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1904)
  %20 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1907
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 576, !dbg !1907
  %22 = load i32, ptr %21, align 16, !dbg !1908
  %23 = icmp eq i32 %22, %3, !dbg !1915
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !1904)
  br i1 %23, label %32, label %24, !dbg !1916

24:                                               ; preds = %19
  %25 = add nuw nsw i64 %28, 5, !dbg !1917
    #dbg_value(i64 %25, !316, !DIExpression(), !1904)
  %26 = icmp eq i64 %25, 60, !dbg !1918
  br i1 %26, label %70, label %27, !dbg !1919, !llvm.loop !1920

27:                                               ; preds = %24, %1
  %28 = phi i64 [ 0, %1 ], [ %25, %24 ]
    #dbg_value(i64 %28, !316, !DIExpression(), !1904)
  %29 = getelementptr inbounds nuw %struct.PortBigShot, ptr @sBigShot, i64 %28, !dbg !1907
  %30 = load i32, ptr %29, align 16, !dbg !1908
  %31 = icmp eq i32 %30, %3, !dbg !1923
    #dbg_value(i64 %28, !316, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1904)
  br i1 %31, label %40, label %4, !dbg !1924

32:                                               ; preds = %19
  %33 = getelementptr inbounds nuw i8, ptr %20, i64 576
  br label %40, !dbg !1925

34:                                               ; preds = %14
  %35 = getelementptr inbounds nuw i8, ptr %15, i64 432
  br label %40, !dbg !1925

36:                                               ; preds = %9
  %37 = getelementptr inbounds nuw i8, ptr %10, i64 288
  br label %40, !dbg !1925

38:                                               ; preds = %4
  %39 = getelementptr inbounds nuw i8, ptr %5, i64 144
  br label %40, !dbg !1925

40:                                               ; preds = %27, %38, %36, %34, %32
  %41 = phi ptr [ %39, %38 ], [ %37, %36 ], [ %35, %34 ], [ %33, %32 ], [ %29, %27 ], !dbg !1907
    #dbg_value(ptr %41, !1899, !DIExpression(), !1901)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1925
  %43 = load ptr addrspace(271), ptr %42, align 4, !dbg !1926
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !1927
    #dbg_value(ptr %44, !1900, !DIExpression(), !1901)
  %45 = getelementptr inbounds nuw i8, ptr %41, i64 16, !dbg !1928
  %46 = load i32, ptr %45, align 16, !dbg !1928
  %47 = icmp eq i32 %46, 0, !dbg !1930
  br i1 %47, label %73, label %48, !dbg !1931

48:                                               ; preds = %40
  %49 = load ptr addrspace(271), ptr %44, align 16, !dbg !1932
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !1934
  %51 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %50) #12, !dbg !1935
  %52 = icmp eq i32 %51, 0, !dbg !1936
  br i1 %52, label %53, label %108, !dbg !1937

53:                                               ; preds = %48
  %54 = getelementptr inbounds nuw i8, ptr %44, i64 48, !dbg !1938
  %55 = load ptr addrspace(271), ptr %54, align 16, !dbg !1938
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !1940
  %57 = getelementptr inbounds nuw i8, ptr %44, i64 656, !dbg !1941
  %58 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %56, ptr noundef nonnull %57) #12, !dbg !1942
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1943
  %60 = load i16, ptr %59, align 4, !dbg !1943
  %61 = and i16 %60, 4, !dbg !1945
  %62 = icmp eq i16 %61, 0, !dbg !1946
  br i1 %62, label %63, label %68, !dbg !1947

63:                                               ; preds = %53
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1948
  %65 = load i32, ptr %64, align 4, !dbg !1948
  %66 = and i32 %65, 1, !dbg !1949
  %67 = icmp eq i32 %66, 0, !dbg !1950
  br i1 %67, label %108, label %68, !dbg !1951

68:                                               ; preds = %63, %53
  %69 = getelementptr inbounds nuw i8, ptr %41, i64 32, !dbg !1952
  store i32 1, ptr %69, align 16, !dbg !1953
  br label %108, !dbg !1954

70:                                               ; preds = %24
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %72 = load ptr addrspace(271), ptr %71, align 4, !dbg !1955
  br label %73, !dbg !1956

73:                                               ; preds = %70, %40
  %74 = phi ptr addrspace(271) [ %72, %70 ], [ %43, %40 ], !dbg !1955
    #dbg_value(ptr addrspace(271) %74, !1894, !DIExpression(), !1895)
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 16, !dbg !1957
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1959
  %77 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %76) #12, !dbg !1960
  %78 = icmp eq i32 %77, 0, !dbg !1961
  br i1 %78, label %79, label %108, !dbg !1962

79:                                               ; preds = %73
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 48, !dbg !1963
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 16, !dbg !1963
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !1964
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 656, !dbg !1965
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !1966
  %85 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %82, ptr noundef %84) #12, !dbg !1967
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1968
  %87 = load i16, ptr %86, align 4, !dbg !1968
  %88 = and i16 %87, 1, !dbg !1970
  %89 = icmp eq i16 %88, 0, !dbg !1971
  br i1 %89, label %100, label %90, !dbg !1972

90:                                               ; preds = %79
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 1456, !dbg !1973
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !1975
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1976
  tail call void @Vec3_Copy(ptr noundef %92, ptr noundef nonnull %93) #12, !dbg !1977
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 1408, !dbg !1978
  %95 = load i32, ptr addrspace(271) %94, align 16, !dbg !1978
  %96 = and i32 %95, 32, !dbg !1980
  %97 = icmp eq i32 %96, 0, !dbg !1981
  br i1 %97, label %98, label %100, !dbg !1982

98:                                               ; preds = %90
  %99 = or disjoint i32 %95, 32, !dbg !1983
  store i32 %99, ptr addrspace(271) %94, align 16, !dbg !1985
  br label %100, !dbg !1986

100:                                              ; preds = %90, %98, %79
  %101 = load i16, ptr %86, align 4, !dbg !1987
  %102 = and i16 %101, 4, !dbg !1989
  %103 = icmp eq i16 %102, 0, !dbg !1990
  br i1 %103, label %108, label %104, !dbg !1991

104:                                              ; preds = %100
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 1408, !dbg !1992
  %106 = load i32, ptr addrspace(271) %105, align 16, !dbg !1994
  %107 = or i32 %106, 2, !dbg !1995
  store i32 %107, ptr addrspace(271) %105, align 16, !dbg !1996
  br label %108, !dbg !1997

108:                                              ; preds = %68, %63, %48, %73, %104, %100
  ret void, !dbg !1998
}

; Function Attrs: noimplicitfloat
declare !dbg !1999 dso_local i32 @EftEmit_UpdateAlive(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2002 dso_local void @Vec3_Copy(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastObj_Reset(ptr noundef %0) local_unnamed_addr #4 !dbg !2003 {
    #dbg_value(ptr %0, !2005, !DIExpression(), !2007)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2008
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2009
    #dbg_value(ptr addrspace(271) %3, !2006, !DIExpression(), !2007)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1408, !dbg !2010
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !2010
  %6 = and i32 %5, 16, !dbg !2012
  %7 = icmp eq i32 %6, 0, !dbg !2013
  br i1 %7, label %8, label %15, !dbg !2014

8:                                                ; preds = %1
  %9 = or disjoint i32 %5, 16, !dbg !2015
  store i32 %9, ptr addrspace(271) %4, align 16, !dbg !2017
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !2018
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 16, !dbg !2018
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2019
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 656, !dbg !2020
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2021
  tail call void @EftEmit_KillAll(ptr noundef %12, ptr noundef %14) #12, !dbg !2022
  br label %15, !dbg !2023

15:                                               ; preds = %8, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #12, !dbg !2024
  ret void, !dbg !2025
}

; Function Attrs: noimplicitfloat
declare !dbg !2026 dso_local void @EftEmit_KillAll(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBlastObj_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !2027 {
    #dbg_value(ptr %0, !2029, !DIExpression(), !2030)
  ret void, !dbg !2031
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastObjMgr_Init(ptr noundef %0) local_unnamed_addr #4 !dbg !2032 {
    #dbg_value(ptr %0, !2034, !DIExpression(), !2038)
  %2 = tail call ptr @BtlPool_GetCurrent() #12, !dbg !2039
    #dbg_value(ptr %2, !2036, !DIExpression(), !2040)
  %3 = tail call ptr @BtlPool_Alloc(ptr noundef %2, i32 noundef 4) #12, !dbg !2041
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2042
    #dbg_value(ptr addrspace(271) %4, !2035, !DIExpression(), !2038)
  store ptr addrspace(271) %4, ptr @gEftBlastObjMgr, align 4, !dbg !2043
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2044
  %5 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 60, i32 noundef 1568) #12, !dbg !2045
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2046
  store ptr addrspace(271) %6, ptr @gEftBlastObjList, align 4, !dbg !2047
  ret void, !dbg !2048
}

; Function Attrs: noimplicitfloat
declare !dbg !2049 dso_local ptr @BtlPool_GetCurrent() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2050 dso_local ptr @BtlPool_Alloc(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2053 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlastObjMgr_Term() local_unnamed_addr #4 !dbg !2056 {
  %1 = load ptr addrspace(271), ptr @gEftBlastObjMgr, align 4, !dbg !2061
    #dbg_value(ptr addrspace(271) %1, !2058, !DIExpression(), !2062)
  %2 = tail call ptr @BtlPool_GetCurrent() #12, !dbg !2063
    #dbg_value(ptr %2, !2060, !DIExpression(), !2062)
  %3 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2064
  tail call void @BtlPool_Free(ptr noundef %2, ptr noundef %3) #12, !dbg !2065
  store ptr addrspace(271) null, ptr @gEftBlastObjMgr, align 4, !dbg !2066
  ret void, !dbg !2067
}

; Function Attrs: noimplicitfloat
declare !dbg !2068 dso_local void @BtlPool_Free(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBlastObjMgr_Update() local_unnamed_addr #7 !dbg !2069 {
  ret void, !dbg !2070
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBlastObjMgr_Reset() local_unnamed_addr #7 !dbg !2071 {
  ret void, !dbg !2072
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftBlastObj_Create(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !2073 {
  %2 = alloca %struct.EftBlastObjArg, align 4, !DIAssignID !2080
    #dbg_assign(i1 poison, !2079, !DIExpression(), !2080, ptr %2, !DIExpression(), !2081)
    #dbg_value(ptr %0, !2078, !DIExpression(), !2081)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !2082
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(52) %2, ptr noundef nonnull align 4 dereferenceable(52) %0, i64 48, i1 false), !dbg !2083, !DIAssignID !2084
    #dbg_assign(i1 poison, !2079, !DIExpression(), !2084, ptr %2, !DIExpression(), !2081)
    #dbg_assign(i1 poison, !2079, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2085, ptr poison, !DIExpression(), !2081)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !2086
  store ptr addrspace(271) null, ptr %3, align 4, !dbg !2087, !DIAssignID !2088
    #dbg_assign(ptr addrspace(271) null, !2079, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2088, ptr %3, !DIExpression(), !2081)
  %4 = load ptr addrspace(271), ptr @gEftBlastObjList, align 4, !dbg !2089
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2089
  %6 = call ptr @BtlTaskList_AddTail(ptr noundef %5, ptr noundef nonnull @gEftBlastObjClass, ptr noundef nonnull %2) #12, !dbg !2090
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !2091
  ret ptr %6, !dbg !2092
}

; Function Attrs: noimplicitfloat
declare !dbg !2093 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftBlastObj_CreateWithModel(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #4 !dbg !2096 {
  %3 = alloca %struct.EftBlastObjArg, align 4, !DIAssignID !2103
    #dbg_assign(i1 poison, !2102, !DIExpression(), !2103, ptr %3, !DIExpression(), !2104)
    #dbg_value(ptr %0, !2100, !DIExpression(), !2104)
    #dbg_value(ptr %1, !2101, !DIExpression(), !2104)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !2105
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(52) %3, ptr noundef nonnull align 4 dereferenceable(52) %0, i64 48, i1 false), !dbg !2106, !DIAssignID !2107
    #dbg_assign(i1 poison, !2102, !DIExpression(), !2107, ptr %3, !DIExpression(), !2104)
    #dbg_assign(i1 poison, !2102, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2108, ptr poison, !DIExpression(), !2104)
  %4 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2109
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !2110
  store ptr addrspace(271) %4, ptr %5, align 4, !dbg !2111, !DIAssignID !2112
    #dbg_assign(ptr addrspace(271) %4, !2102, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2112, ptr %5, !DIExpression(), !2104)
  %6 = load ptr addrspace(271), ptr @gEftBlastObjList, align 4, !dbg !2113
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2113
  %8 = call ptr @BtlTaskList_AddTail(ptr noundef %7, ptr noundef nonnull @gEftBlastObjClass, ptr noundef nonnull %3) #12, !dbg !2114
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !2115
  ret ptr %8, !dbg !2116
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !2117 {
    #dbg_value(ptr %0, !2121, !DIExpression(), !2123)
  %2 = icmp eq ptr %0, null, !dbg !2124
  br i1 %2, label %17, label %3, !dbg !2126

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2127
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2127
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2129
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2130
  br i1 %7, label %8, label %17, !dbg !2131

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2132
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2133
    #dbg_value(ptr addrspace(271) %10, !2122, !DIExpression(), !2123)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1408, !dbg !2134
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !2134
  %13 = and i32 %12, 1, !dbg !2136
  %14 = icmp eq i32 %13, 0, !dbg !2137
  br i1 %14, label %17, label %15, !dbg !2138

15:                                               ; preds = %8
  %16 = or i32 %12, 2, !dbg !2139
  store i32 %16, ptr addrspace(271) %11, align 16, !dbg !2140
  br label %17, !dbg !2141

17:                                               ; preds = %8, %3, %1, %15
  %18 = phi i32 [ 0, %3 ], [ 0, %1 ], [ 1, %15 ], [ 0, %8 ], !dbg !2123
  ret i32 %18, !dbg !2142
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #4 !dbg !2143 {
    #dbg_value(ptr %0, !2145, !DIExpression(), !2147)
  %2 = icmp eq ptr %0, null, !dbg !2148
  br i1 %2, label %26, label %3, !dbg !2150

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2151
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2151
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2153
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2154
  br i1 %7, label %8, label %26, !dbg !2155

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2156
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2157
    #dbg_value(ptr addrspace(271) %10, !2146, !DIExpression(), !2147)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1408, !dbg !2158
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !2158
  %13 = and i32 %12, 1, !dbg !2160
  %14 = icmp eq i32 %13, 0, !dbg !2161
  br i1 %14, label %26, label %15, !dbg !2162

15:                                               ; preds = %8
  %16 = or i32 %12, 4, !dbg !2163
  store i32 %16, ptr addrspace(271) %11, align 16, !dbg !2164
  %17 = and i32 %12, 16, !dbg !2165
  %18 = icmp eq i32 %17, 0, !dbg !2167
  br i1 %18, label %19, label %26, !dbg !2168

19:                                               ; preds = %15
  %20 = or i32 %12, 20, !dbg !2169
  store i32 %20, ptr addrspace(271) %11, align 16, !dbg !2171
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !2172
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 16, !dbg !2172
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !2173
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 656, !dbg !2174
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !2175
  tail call void @EftEmit_KillAll(ptr noundef %23, ptr noundef %25) #12, !dbg !2176
  br label %26, !dbg !2177

26:                                               ; preds = %15, %19, %8, %3, %1
  %27 = phi i32 [ 0, %3 ], [ 0, %1 ], [ 0, %8 ], [ 1, %19 ], [ 1, %15 ], !dbg !2147
  ret i32 %27, !dbg !2178
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 !dbg !2179 {
    #dbg_value(ptr %0, !2181, !DIExpression(), !2182)
  %2 = icmp eq ptr %0, null, !dbg !2183
  br i1 %2, label %14, label %3, !dbg !2185

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2186
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2186
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2188
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2189
  br i1 %7, label %8, label %14, !dbg !2190

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2191
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2191
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1408, !dbg !2193
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !2193
  %13 = and i32 %12, 1, !dbg !2194
  br label %14, !dbg !2182

14:                                               ; preds = %8, %3, %1
  %15 = phi i32 [ 0, %3 ], [ 0, %1 ], [ %13, %8 ], !dbg !2182
  ret i32 %15, !dbg !2195
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_IsDying(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 !dbg !2196 {
    #dbg_value(ptr %0, !2198, !DIExpression(), !2200)
  %2 = icmp eq ptr %0, null, !dbg !2201
  br i1 %2, label %18, label %3, !dbg !2203

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2204
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2204
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2206
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2207
  br i1 %7, label %8, label %18, !dbg !2208

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2209
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2210
    #dbg_value(ptr addrspace(271) %10, !2199, !DIExpression(), !2200)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1408, !dbg !2211
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !2211
  %13 = and i32 %12, 1, !dbg !2213
  %14 = icmp eq i32 %13, 0, !dbg !2214
  br i1 %14, label %18, label %15, !dbg !2215

15:                                               ; preds = %8
  %16 = lshr i32 %12, 2, !dbg !2200
  %17 = and i32 %16, 1, !dbg !2200
  br label %18, !dbg !2200

18:                                               ; preds = %15, %8, %3, %1
  %19 = phi i32 [ 0, %3 ], [ 0, %1 ], [ %17, %15 ], [ 0, %8 ], !dbg !2200
  ret i32 %19, !dbg !2216
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_SetSel(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #8 !dbg !2217 {
    #dbg_value(ptr %0, !2221, !DIExpression(), !2226)
    #dbg_value(i32 %1, !2222, !DIExpression(), !2226)
    #dbg_value(i32 %2, !2223, !DIExpression(), !2226)
    #dbg_value(i32 %3, !2224, !DIExpression(), !2226)
  %5 = icmp eq ptr %0, null, !dbg !2227
  br i1 %5, label %27, label %6, !dbg !2229

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2230
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2230
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2232
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2233
  br i1 %10, label %11, label %27, !dbg !2234

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2235
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !2236
    #dbg_value(ptr addrspace(271) %13, !2225, !DIExpression(), !2226)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1408, !dbg !2237
  %15 = load i32, ptr addrspace(271) %14, align 16, !dbg !2237
  %16 = and i32 %15, 1, !dbg !2239
  %17 = icmp eq i32 %16, 0, !dbg !2240
  br i1 %17, label %27, label %18, !dbg !2241

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32, !dbg !2242
  %20 = getelementptr inbounds %struct.EftBlastObjSel, ptr addrspace(271) %19, i32 %1, !dbg !2243
  store i32 %2, ptr addrspace(271) %20, align 8, !dbg !2244
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !2245
  store i32 %3, ptr addrspace(271) %21, align 4, !dbg !2246
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1412, !dbg !2247
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2247
  %24 = icmp slt i32 %1, %23, !dbg !2249
  br i1 %24, label %27, label %25, !dbg !2250

25:                                               ; preds = %18
  %26 = add nsw i32 %23, 1, !dbg !2251
  store i32 %26, ptr addrspace(271) %22, align 4, !dbg !2253
  br label %27, !dbg !2254

27:                                               ; preds = %18, %25, %11, %6, %4
  %28 = phi i32 [ 0, %6 ], [ 0, %4 ], [ 0, %11 ], [ 1, %25 ], [ 1, %18 ], !dbg !2226
  ret i32 %28, !dbg !2255
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftBlastObj_GetPose(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 !dbg !2256 {
    #dbg_value(ptr %0, !2261, !DIExpression(), !2263)
  %2 = icmp eq ptr %0, null, !dbg !2264
  br i1 %2, label %18, label %3, !dbg !2266

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2267
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2267
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2269
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2270
  br i1 %7, label %8, label %18, !dbg !2271

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2272
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2273
    #dbg_value(ptr addrspace(271) %10, !2262, !DIExpression(), !2263)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1408, !dbg !2274
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !2274
  %13 = and i32 %12, 1, !dbg !2276
  %14 = icmp eq i32 %13, 0, !dbg !2277
  br i1 %14, label %18, label %15, !dbg !2278

15:                                               ; preds = %8
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1440, !dbg !2279
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2280
  br label %18, !dbg !2281

18:                                               ; preds = %8, %3, %1, %15
  %19 = phi ptr [ null, %3 ], [ null, %1 ], [ %17, %15 ], [ null, %8 ], !dbg !2263
  ret ptr %19, !dbg !2282
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_SetTarget(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #4 !dbg !2283 {
    #dbg_value(ptr %0, !2288, !DIExpression(), !2292)
    #dbg_value(i32 %1, !2289, !DIExpression(), !2292)
    #dbg_value(ptr %2, !2290, !DIExpression(), !2292)
  %4 = icmp eq ptr %0, null, !dbg !2293
  br i1 %4, label %25, label %5, !dbg !2295

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2296
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !2296
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2298
  %9 = icmp eq ptr addrspace(271) %8, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2299
  br i1 %9, label %10, label %25, !dbg !2300

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2301
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !2302
    #dbg_value(ptr addrspace(271) %12, !2291, !DIExpression(), !2292)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1408, !dbg !2303
  %14 = load i32, ptr addrspace(271) %13, align 16, !dbg !2303
  %15 = and i32 %14, 1, !dbg !2305
  %16 = icmp eq i32 %15, 0, !dbg !2306
  br i1 %16, label %25, label %17, !dbg !2307

17:                                               ; preds = %10
  %18 = icmp eq i32 %1, 0, !dbg !2308
  br i1 %18, label %23, label %19, !dbg !2310

19:                                               ; preds = %17
  %20 = or i32 %14, 512, !dbg !2311
  store i32 %20, ptr addrspace(271) %13, align 16, !dbg !2313
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1392, !dbg !2314
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2315
  tail call void @Vec4_Copy(ptr noundef %22, ptr noundef %2) #12, !dbg !2316
  br label %25, !dbg !2317

23:                                               ; preds = %17
  %24 = and i32 %14, -513, !dbg !2318
  store i32 %24, ptr addrspace(271) %13, align 16, !dbg !2320
  br label %25

25:                                               ; preds = %19, %23, %10, %5, %3
  %26 = phi i32 [ 0, %5 ], [ 0, %3 ], [ 0, %10 ], [ 1, %23 ], [ 1, %19 ], !dbg !2292
  ret i32 %26, !dbg !2321
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_SetPrevPos(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #4 !dbg !2322 {
    #dbg_value(ptr %0, !2326, !DIExpression(), !2329)
    #dbg_value(ptr %1, !2327, !DIExpression(), !2329)
  %3 = icmp eq ptr %0, null, !dbg !2330
  br i1 %3, label %19, label %4, !dbg !2332

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2333
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2333
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2335
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2336
  br i1 %8, label %9, label %19, !dbg !2337

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2338
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2339
    #dbg_value(ptr addrspace(271) %11, !2328, !DIExpression(), !2329)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1408, !dbg !2340
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2340
  %14 = and i32 %13, 1, !dbg !2342
  %15 = icmp eq i32 %14, 0, !dbg !2343
  br i1 %15, label %19, label %16, !dbg !2344

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1472, !dbg !2345
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2346
  tail call void @Vec4_Copy(ptr noundef %18, ptr noundef %1) #12, !dbg !2347
  br label %19, !dbg !2348

19:                                               ; preds = %9, %4, %2, %16
  %20 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2329
  ret i32 %20, !dbg !2349
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_SetDir(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #4 !dbg !2350 {
    #dbg_value(ptr %0, !2352, !DIExpression(), !2355)
    #dbg_value(ptr %1, !2353, !DIExpression(), !2355)
  %3 = icmp eq ptr %0, null, !dbg !2356
  br i1 %3, label %19, label %4, !dbg !2358

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2359
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2359
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2361
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2362
  br i1 %8, label %9, label %19, !dbg !2363

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2364
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2365
    #dbg_value(ptr addrspace(271) %11, !2354, !DIExpression(), !2355)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1408, !dbg !2366
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2366
  %14 = and i32 %13, 1, !dbg !2368
  %15 = icmp eq i32 %14, 0, !dbg !2369
  br i1 %15, label %19, label %16, !dbg !2370

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1376, !dbg !2371
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2372
  tail call void @Vec4_Copy(ptr noundef %18, ptr noundef %1) #12, !dbg !2373
  br label %19, !dbg !2374

19:                                               ; preds = %9, %4, %2, %16
  %20 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2355
  ret i32 %20, !dbg !2375
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_SetFrozen(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !2376 {
    #dbg_value(ptr %0, !2380, !DIExpression(), !2383)
    #dbg_value(i32 %1, !2381, !DIExpression(), !2383)
  %3 = icmp eq ptr %0, null, !dbg !2384
  br i1 %3, label %21, label %4, !dbg !2386

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2387
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2387
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2389
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2390
  br i1 %8, label %9, label %21, !dbg !2391

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2392
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2393
    #dbg_value(ptr addrspace(271) %11, !2382, !DIExpression(), !2383)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1408, !dbg !2394
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2394
  %14 = and i32 %13, 1, !dbg !2396
  %15 = icmp eq i32 %14, 0, !dbg !2397
  br i1 %15, label %21, label %16, !dbg !2398

16:                                               ; preds = %9
  %17 = icmp eq i32 %1, 0, !dbg !2399
  %18 = and i32 %13, -65, !dbg !2401
  %19 = select i1 %17, i32 0, i32 64, !dbg !2401
  %20 = or disjoint i32 %18, %19, !dbg !2401
  store i32 %20, ptr addrspace(271) %12, align 16, !dbg !2402
  br label %21, !dbg !2403

21:                                               ; preds = %9, %4, %2, %16
  %22 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2383
  ret i32 %22, !dbg !2404
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_SetNoHit(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !2405 {
    #dbg_value(ptr %0, !2407, !DIExpression(), !2410)
    #dbg_value(i32 %1, !2408, !DIExpression(), !2410)
  %3 = icmp eq ptr %0, null, !dbg !2411
  br i1 %3, label %21, label %4, !dbg !2413

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2414
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2414
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2416
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2417
  br i1 %8, label %9, label %21, !dbg !2418

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2419
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2420
    #dbg_value(ptr addrspace(271) %11, !2409, !DIExpression(), !2410)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1408, !dbg !2421
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2421
  %14 = and i32 %13, 1, !dbg !2423
  %15 = icmp eq i32 %14, 0, !dbg !2424
  br i1 %15, label %21, label %16, !dbg !2425

16:                                               ; preds = %9
  %17 = icmp eq i32 %1, 0, !dbg !2426
  %18 = and i32 %13, -129, !dbg !2428
  %19 = select i1 %17, i32 0, i32 128, !dbg !2428
  %20 = or disjoint i32 %18, %19, !dbg !2428
  store i32 %20, ptr addrspace(271) %12, align 16, !dbg !2429
  br label %21, !dbg !2430

21:                                               ; preds = %9, %4, %2, %16
  %22 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2410
  ret i32 %22, !dbg !2431
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_SetHeld(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !2432 {
    #dbg_value(ptr %0, !2434, !DIExpression(), !2437)
    #dbg_value(i32 %1, !2435, !DIExpression(), !2437)
  %3 = icmp eq ptr %0, null, !dbg !2438
  br i1 %3, label %21, label %4, !dbg !2440

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2441
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2441
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2443
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2444
  br i1 %8, label %9, label %21, !dbg !2445

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2446
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2447
    #dbg_value(ptr addrspace(271) %11, !2436, !DIExpression(), !2437)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1408, !dbg !2448
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2448
  %14 = and i32 %13, 1, !dbg !2450
  %15 = icmp eq i32 %14, 0, !dbg !2451
  br i1 %15, label %21, label %16, !dbg !2452

16:                                               ; preds = %9
  %17 = icmp eq i32 %1, 0, !dbg !2453
  %18 = and i32 %13, -257, !dbg !2455
  %19 = select i1 %17, i32 0, i32 256, !dbg !2455
  %20 = or disjoint i32 %18, %19, !dbg !2455
  store i32 %20, ptr addrspace(271) %12, align 16, !dbg !2456
  br label %21, !dbg !2457

21:                                               ; preds = %9, %4, %2, %16
  %22 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2437
  ret i32 %22, !dbg !2458
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_SetModelAnim(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !2459 {
    #dbg_value(ptr %0, !2461, !DIExpression(), !2464)
    #dbg_value(i32 %1, !2462, !DIExpression(), !2464)
  %3 = icmp eq ptr %0, null, !dbg !2465
  br i1 %3, label %21, label %4, !dbg !2467

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2468
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2468
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2470
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2471
  br i1 %8, label %9, label %21, !dbg !2472

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2473
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2474
    #dbg_value(ptr addrspace(271) %11, !2463, !DIExpression(), !2464)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1408, !dbg !2475
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2475
  %14 = and i32 %13, 1, !dbg !2477
  %15 = icmp eq i32 %14, 0, !dbg !2478
  br i1 %15, label %21, label %16, !dbg !2479

16:                                               ; preds = %9
  %17 = icmp eq i32 %1, 0, !dbg !2480
  %18 = and i32 %13, -8193, !dbg !2482
  %19 = select i1 %17, i32 0, i32 8192, !dbg !2482
  %20 = or disjoint i32 %18, %19, !dbg !2482
  store i32 %20, ptr addrspace(271) %12, align 16, !dbg !2483
  br label %21, !dbg !2484

21:                                               ; preds = %9, %4, %2, %16
  %22 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2464
  ret i32 %22, !dbg !2485
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_MarkLast(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !2486 {
    #dbg_value(ptr %0, !2488, !DIExpression(), !2490)
  %2 = icmp eq ptr %0, null, !dbg !2491
  br i1 %2, label %17, label %3, !dbg !2493

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2494
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2494
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2496
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2497
  br i1 %7, label %8, label %17, !dbg !2498

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2499
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2500
    #dbg_value(ptr addrspace(271) %10, !2489, !DIExpression(), !2490)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1408, !dbg !2501
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !2501
  %13 = and i32 %12, 1, !dbg !2503
  %14 = icmp eq i32 %13, 0, !dbg !2504
  br i1 %14, label %17, label %15, !dbg !2505

15:                                               ; preds = %8
  %16 = or i32 %12, 2048, !dbg !2506
  store i32 %16, ptr addrspace(271) %11, align 16, !dbg !2507
  br label %17, !dbg !2508

17:                                               ; preds = %8, %3, %1, %15
  %18 = phi i32 [ 0, %3 ], [ 0, %1 ], [ 1, %15 ], [ 0, %8 ], !dbg !2490
  ret i32 %18, !dbg !2509
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBlastObj_SetDelay(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #8 !dbg !2510 {
    #dbg_value(ptr %0, !2514, !DIExpression(), !2517)
    #dbg_value(float %1, !2515, !DIExpression(), !2517)
  %3 = icmp eq ptr %0, null, !dbg !2518
  br i1 %3, label %18, label %4, !dbg !2520

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2521
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2521
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2523
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBlastObj_Update to ptr addrspace(271)), !dbg !2524
  br i1 %8, label %9, label %18, !dbg !2525

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2526
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2527
    #dbg_value(ptr addrspace(271) %11, !2516, !DIExpression(), !2517)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1408, !dbg !2528
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2528
  %14 = and i32 %13, 1, !dbg !2530
  %15 = icmp eq i32 %14, 0, !dbg !2531
  br i1 %15, label %18, label %16, !dbg !2532

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1424, !dbg !2533
  store float %1, ptr addrspace(271) %17, align 16, !dbg !2534
  br label %18, !dbg !2535

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2517
  ret i32 %19, !dbg !2536
}

; Function Attrs: noimplicitfloat
declare !dbg !2537 dso_local i32 @Port_BloodReviewEnabled(i32 noundef) local_unnamed_addr #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #10

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nounwind }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!228, !229, !230, !231, !232, !233, !234}
!llvm.ident = !{!235}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sBigShot", scope: !2, file: !201, line: 9, type: !208, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !198, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/eft_o_b.c", directory: "/src")
!4 = !{!5, !8, !11, !12, !48, !7, !195, !197}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !10)
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOSrc", file: !14, line: 257, baseType: !15)
!14 = !DIFile(filename: "include/battle/eft_o.h", directory: "/src")
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOSrc", file: !14, line: 253, size: 320, elements: !16)
!16 = !{!17, !18, !24}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !15, file: !14, line: 254, baseType: !9, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !15, file: !14, line: 255, baseType: !19, size: 256, offset: 32)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 256, elements: !22)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !21)
!21 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 32)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !15, file: !14, line: 256, baseType: !25, size: 32, offset: 288)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftODef", file: !14, line: 250, baseType: !27)
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftODef", file: !14, line: 242, size: 512, elements: !28)
!28 = !{!29, !32, !33, !37, !40, !44, !47}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !27, file: !14, line: 243, baseType: !30, size: 16)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !31)
!31 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !27, file: !14, line: 244, baseType: !30, size: 16, offset: 16)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !27, file: !14, line: 245, baseType: !34, size: 32, offset: 32)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 32, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 4)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "shape", scope: !27, file: !14, line: 246, baseType: !38, size: 8, offset: 64)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !6, line: 13, baseType: !39)
!39 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !27, file: !14, line: 247, baseType: !41, size: 376, offset: 72)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 376, elements: !42)
!42 = !{!43}
!43 = !DISubrange(count: 47)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "homing", scope: !27, file: !14, line: 248, baseType: !45, size: 32, offset: 448)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !46)
!46 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !27, file: !14, line: 249, baseType: !9, size: 32, offset: 480)
!48 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBlastObj", file: !14, line: 399, baseType: !50)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBlastObj", file: !14, line: 374, size: 12544, elements: !51)
!51 = !{!52, !54, !64, !65, !66, !67, !68, !69, !70, !79, !127, !131, !152, !156, !157, !165, !166, !167, !168, !169, !170, !171, !172, !180}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !50, file: !14, line: 375, baseType: !53, size: 32)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "posArg", scope: !50, file: !14, line: 376, baseType: !55, size: 32, offset: 32)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !57, line: 13, baseType: !58)
!57 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !57, line: 8, size: 128, elements: !59)
!59 = !{!60, !61, !62, !63}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !58, file: !57, line: 9, baseType: !46, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !58, file: !57, line: 10, baseType: !46, size: 32, offset: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !58, file: !57, line: 11, baseType: !46, size: 32, offset: 64)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !58, file: !57, line: 12, baseType: !46, size: 32, offset: 96)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "dirArg", scope: !50, file: !14, line: 377, baseType: !55, size: 32, offset: 64)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !50, file: !14, line: 378, baseType: !9, size: 32, offset: 96)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !50, file: !14, line: 379, baseType: !9, size: 32, offset: 128)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !50, file: !14, line: 380, baseType: !45, size: 32, offset: 160)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "scaleArg", scope: !50, file: !14, line: 381, baseType: !45, size: 32, offset: 192)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !50, file: !14, line: 382, baseType: !45, size: 32, offset: 224)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "sel", scope: !50, file: !14, line: 383, baseType: !71, size: 128, offset: 256)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !72, size: 128, elements: !77)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBlastObjSel", file: !14, line: 309, baseType: !73)
!73 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBlastObjSel", file: !14, line: 306, size: 64, elements: !74)
!74 = !{!75, !76}
!75 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !73, file: !14, line: 307, baseType: !9, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !73, file: !14, line: 308, baseType: !9, size: 32, offset: 32)
!77 = !{!78}
!78 = !DISubrange(count: 2)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !50, file: !14, line: 384, baseType: !80, size: 32, offset: 384)
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOSet", file: !14, line: 303, baseType: !82)
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOSet", file: !14, line: 297, size: 6400, elements: !83)
!83 = !{!84, !86, !87, !103, !123}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !82, file: !14, line: 298, baseType: !85, size: 32)
!85 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !82, file: !14, line: 299, baseType: !9, size: 32, offset: 32)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !82, file: !14, line: 300, baseType: !88, size: 32, offset: 64)
!88 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 32)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOPart", file: !14, line: 282, baseType: !90)
!90 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOPart", file: !14, line: 276, size: 512, elements: !91)
!91 = !{!92, !96, !97, !98, !99}
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !90, file: !14, line: 277, baseType: !93, size: 64)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 64, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 8)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !90, file: !14, line: 278, baseType: !20, size: 8, offset: 64)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !90, file: !14, line: 279, baseType: !20, size: 8, offset: 72)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !90, file: !14, line: 280, baseType: !20, size: 8, offset: 80)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unkB", scope: !90, file: !14, line: 281, baseType: !100, size: 424, offset: 88)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 424, elements: !101)
!101 = !{!102}
!102 = !DISubrange(count: 53)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "grp", scope: !82, file: !14, line: 301, baseType: !104, size: 2432, offset: 96)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !105, size: 2432, elements: !121)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOGroup", file: !14, line: 294, baseType: !106)
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOGroup", file: !14, line: 289, size: 128, elements: !107)
!107 = !{!108, !115, !116, !117}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !106, file: !14, line: 290, baseType: !109, size: 32)
!109 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 32)
!110 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOGroupDef", file: !14, line: 287, baseType: !111)
!111 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOGroupDef", file: !14, line: 284, size: 16, elements: !112)
!112 = !{!113, !114}
!113 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !111, file: !14, line: 285, baseType: !20, size: 8)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !111, file: !14, line: 286, baseType: !20, size: 8, offset: 8)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !106, file: !14, line: 291, baseType: !9, size: 32, offset: 32)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !106, file: !14, line: 292, baseType: !20, size: 8, offset: 64)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !106, file: !14, line: 293, baseType: !118, size: 56, offset: 72)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 56, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 7)
!121 = !{!122}
!122 = !DISubrange(count: 19)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "unk13C", scope: !82, file: !14, line: 302, baseType: !124, size: 3872, offset: 2528)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 3872, elements: !125)
!125 = !{!126}
!126 = !DISubrange(count: 484)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !50, file: !14, line: 385, baseType: !128, size: 96, offset: 416)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 96, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 3)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !50, file: !14, line: 386, baseType: !132, size: 4736, align: 64, offset: 512)
!132 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOEmitNodes", file: !14, line: 273, baseType: !133)
!133 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOEmitNodes", file: !14, line: 266, size: 4736, align: 64, elements: !134)
!134 = !{!135, !136, !137, !138, !139, !149}
!135 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !133, file: !14, line: 267, baseType: !5, size: 32)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "flagsC", scope: !133, file: !14, line: 268, baseType: !5, size: 32, offset: 32)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "fixed", scope: !133, file: !14, line: 269, baseType: !5, size: 32, offset: 64)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !133, file: !14, line: 270, baseType: !9, size: 32, offset: 96)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !133, file: !14, line: 271, baseType: !140, size: 3072, offset: 128)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !141, size: 3072, elements: !147)
!141 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOEmitNode", file: !14, line: 263, baseType: !142)
!142 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOEmitNode", file: !14, line: 259, size: 256, elements: !143)
!143 = !{!144, !145, !146}
!144 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !142, file: !14, line: 260, baseType: !9, size: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !142, file: !14, line: 261, baseType: !128, size: 96, offset: 32)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !142, file: !14, line: 262, baseType: !56, size: 128, offset: 128)
!147 = !{!148, !78}
!148 = !DISubrange(count: 6)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !133, file: !14, line: 272, baseType: !150, size: 1536, offset: 3200)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !141, size: 1536, elements: !151)
!151 = !{!148}
!152 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !50, file: !14, line: 387, baseType: !153, size: 5728, offset: 5248)
!153 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 5728, elements: !154)
!154 = !{!155}
!155 = !DISubrange(count: 716)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "unk55C", scope: !50, file: !14, line: 388, baseType: !9, size: 32, offset: 10976)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !50, file: !14, line: 389, baseType: !158, size: 128, align: 128, offset: 11008)
!158 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOVec", file: !14, line: 33, baseType: !159)
!159 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOVec", file: !14, line: 28, size: 128, align: 128, elements: !160)
!160 = !{!161, !162, !163, !164}
!161 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !159, file: !14, line: 29, baseType: !45, size: 32)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !159, file: !14, line: 30, baseType: !45, size: 32, offset: 32)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !159, file: !14, line: 31, baseType: !45, size: 32, offset: 64)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !159, file: !14, line: 32, baseType: !45, size: 32, offset: 96)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !50, file: !14, line: 390, baseType: !158, size: 128, align: 128, offset: 11136)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !50, file: !14, line: 391, baseType: !9, size: 32, offset: 11264)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "selCount", scope: !50, file: !14, line: 392, baseType: !9, size: 32, offset: 11296)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "lifeLeft", scope: !50, file: !14, line: 393, baseType: !45, size: 32, offset: 11328)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !50, file: !14, line: 394, baseType: !45, size: 32, offset: 11360)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !50, file: !14, line: 395, baseType: !45, size: 32, offset: 11392)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "unk594", scope: !50, file: !14, line: 396, baseType: !128, size: 96, offset: 11424)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !50, file: !14, line: 397, baseType: !173, size: 512, align: 64, offset: 11520)
!173 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOHitPose", file: !14, line: 334, baseType: !174)
!174 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOHitPose", file: !14, line: 329, size: 512, align: 64, elements: !175)
!175 = !{!176, !177, !178, !179}
!176 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !174, file: !14, line: 330, baseType: !56, size: 128)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !174, file: !14, line: 331, baseType: !56, size: 128, offset: 128)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !174, file: !14, line: 332, baseType: !56, size: 128, offset: 256)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !174, file: !14, line: 333, baseType: !56, size: 128, offset: 384)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !50, file: !14, line: 398, baseType: !181, size: 512, offset: 12032)
!181 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBlastObjModel", file: !14, line: 355, baseType: !182)
!182 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBlastObjModel", file: !14, line: 347, size: 512, elements: !183)
!183 = !{!184, !186, !190, !191, !192, !193, !194}
!184 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !182, file: !14, line: 348, baseType: !185, size: 32)
!185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !182, file: !14, line: 349, baseType: !187, size: 392, offset: 32)
!187 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 392, elements: !188)
!188 = !{!189}
!189 = !DISubrange(count: 49)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !182, file: !14, line: 350, baseType: !38, size: 8, offset: 424)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !182, file: !14, line: 351, baseType: !38, size: 8, offset: 432)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "unk37", scope: !182, file: !14, line: 352, baseType: !20, size: 8, offset: 440)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !182, file: !14, line: 353, baseType: !45, size: 32, offset: 448)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !182, file: !14, line: 354, baseType: !9, size: 32, offset: 480)
!195 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !196)
!196 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!198 = !{!199, !0, !206}
!199 = !DIGlobalVariableExpression(var: !200, expr: !DIExpression())
!200 = distinct !DIGlobalVariable(scope: null, file: !201, line: 52, type: !202, isLocal: true, isDefinition: true)
!201 = !DIFile(filename: "port/include/mod_big_shot.inc", directory: "/src")
!202 = !DICompositeType(tag: DW_TAG_array_type, baseType: !203, size: 360, elements: !204)
!203 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!204 = !{!205}
!205 = !DISubrange(count: 45)
!206 = !DIGlobalVariableExpression(var: !207, expr: !DIExpression())
!207 = distinct !DIGlobalVariable(name: "sBigShotEpoch", scope: !2, file: !201, line: 10, type: !5, isLocal: true, isDefinition: true)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !209, size: 69120, elements: !226)
!209 = !DIDerivedType(tag: DW_TAG_typedef, name: "PortBigShot", file: !201, line: 8, baseType: !210)
!210 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PortBigShot", file: !201, line: 3, size: 1152, elements: !211)
!211 = !{!212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222}
!212 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !210, file: !201, line: 4, baseType: !5, size: 32)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !210, file: !201, line: 4, baseType: !5, size: 32, offset: 32)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "original", scope: !210, file: !201, line: 4, baseType: !5, size: 32, offset: 64)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "epoch", scope: !210, file: !201, line: 4, baseType: !5, size: 32, offset: 96)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "redirected", scope: !210, file: !201, line: 5, baseType: !10, size: 32, offset: 128)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "tier", scope: !210, file: !201, line: 5, baseType: !10, size: 32, offset: 160)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !210, file: !201, line: 5, baseType: !10, size: 32, offset: 192)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "limit", scope: !210, file: !201, line: 5, baseType: !10, size: 32, offset: 224)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "ending", scope: !210, file: !201, line: 5, baseType: !10, size: 32, offset: 256)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !210, file: !201, line: 6, baseType: !56, size: 128, offset: 288)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "source", scope: !210, file: !201, line: 7, baseType: !223, size: 640, align: 128, offset: 512)
!223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 640, elements: !224)
!224 = !{!225}
!225 = !DISubrange(count: 80)
!226 = !{!227}
!227 = !DISubrange(count: 60)
!228 = !{i32 7, !"Dwarf Version", i32 4}
!229 = !{i32 2, !"Debug Info Version", i32 3}
!230 = !{i32 1, !"wchar_size", i32 2}
!231 = !{i32 8, !"PIC Level", i32 2}
!232 = !{i32 7, !"uwtable", i32 2}
!233 = !{i32 1, !"MaxTLSAlign", i32 65536}
!234 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!235 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!236 = distinct !DISubprogram(name: "Port_BigShotSource", scope: !201, file: !201, line: 11, type: !237, scopeLine: 11, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !240, keyInstructions: true)
!237 = !DISubroutineType(types: !238)
!238 = !{!10, !239}
!239 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!240 = !{!241, !242}
!241 = !DILocalVariable(name: "src", arg: 1, scope: !236, file: !201, line: 11, type: !239)
!242 = !DILocalVariable(name: "i", scope: !236, file: !201, line: 11, type: !10)
!243 = !DILocation(line: 0, scope: !236)
!244 = !DILocation(line: 11, column: 41, scope: !236, atomGroup: 73, atomRank: 1)
!245 = !DILocation(line: 11, column: 61, scope: !246)
!246 = distinct !DILexicalBlock(scope: !247, file: !201, line: 11, column: 61)
!247 = distinct !DILexicalBlock(scope: !236, file: !201, line: 11, column: 41)
!248 = !DILocation(line: 11, column: 73, scope: !246)
!249 = !DILocation(line: 11, column: 61, scope: !246, atomGroup: 4, atomRank: 2)
!250 = !DILocation(line: 11, column: 77, scope: !246, atomGroup: 4, atomRank: 1)
!251 = !DILocation(line: 11, column: 91, scope: !246)
!252 = !DILocation(line: 11, column: 96, scope: !246, atomGroup: 5, atomRank: 2)
!253 = !DILocation(line: 11, column: 111, scope: !246, atomGroup: 5, atomRank: 1)
!254 = !DILocation(line: 11, column: 125, scope: !246)
!255 = !DILocation(line: 11, column: 113, scope: !246, atomGroup: 6, atomRank: 2)
!256 = !DILocation(line: 11, column: 135, scope: !246, atomGroup: 6, atomRank: 1)
!257 = !DILocation(line: 11, column: 61, scope: !246, atomGroup: 222, atomRank: 2)
!258 = !DILocation(line: 11, column: 77, scope: !246, atomGroup: 222, atomRank: 1)
!259 = !DILocation(line: 11, column: 96, scope: !246, atomGroup: 223, atomRank: 2)
!260 = !DILocation(line: 11, column: 111, scope: !246, atomGroup: 223, atomRank: 1)
!261 = !DILocation(line: 11, column: 113, scope: !246, atomGroup: 224, atomRank: 2)
!262 = !DILocation(line: 11, column: 135, scope: !246, atomGroup: 224, atomRank: 1)
!263 = !DILocation(line: 11, column: 55, scope: !247, atomGroup: 225, atomRank: 2)
!264 = !DILocation(line: 11, column: 50, scope: !247, atomGroup: 226, atomRank: 1)
!265 = !DILocation(line: 11, column: 41, scope: !236, atomGroup: 227, atomRank: 1)
!266 = distinct !{!266, !267, !268}
!267 = !DILocation(line: 11, column: 41, scope: !236)
!268 = !DILocation(line: 11, column: 168, scope: !236)
!269 = !DILocation(line: 11, scope: !236, atomGroup: 8, atomRank: 1)
!270 = !DILocation(line: 11, column: 179, scope: !236, atomGroup: 12, atomRank: 1)
!271 = distinct !DISubprogram(name: "Port_BigShotReset", scope: !201, file: !201, line: 12, type: !272, scopeLine: 12, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!272 = !DISubroutineType(types: !273)
!273 = !{null}
!274 = !DILocation(line: 12, column: 33, scope: !275)
!275 = distinct !DILexicalBlock(scope: !271, file: !201, line: 12, column: 33)
!276 = !DILocation(line: 12, column: 33, scope: !275, atomGroup: 1, atomRank: 2)
!277 = !DILocation(line: 12, column: 48, scope: !275, atomGroup: 2, atomRank: 1)
!278 = !DILocation(line: 12, scope: !275, atomGroup: 2, atomRank: 1)
!279 = !DILocation(line: 12, column: 68, scope: !271, atomGroup: 4, atomRank: 1)
!280 = distinct !DISubprogram(name: "Port_BigShotReady", scope: !201, file: !201, line: 20, type: !237, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !281, keyInstructions: true)
!281 = !{!282, !283, !285, !307, !309}
!282 = !DILocalVariable(name: "ptr", arg: 1, scope: !280, file: !201, line: 20, type: !239)
!283 = !DILocalVariable(name: "b", scope: !280, file: !201, line: 21, type: !284)
!284 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !209, size: 64)
!285 = !DILocalVariable(name: "task", scope: !280, file: !201, line: 21, type: !286)
!286 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !287, size: 64)
!287 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOTask", file: !14, line: 49, baseType: !288)
!288 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOTask", file: !14, line: 36, size: 512, elements: !289)
!289 = !{!290, !291, !293, !294, !295, !297, !298, !299, !301, !305, !306}
!290 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !288, file: !14, line: 37, baseType: !20, size: 8)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !288, file: !14, line: 38, baseType: !292, size: 24, offset: 8)
!292 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 24, elements: !129)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !288, file: !14, line: 39, baseType: !9, size: 32, offset: 32)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !288, file: !14, line: 40, baseType: !195, size: 16, offset: 64)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !288, file: !14, line: 42, baseType: !296, size: 48, offset: 80)
!296 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 48, elements: !151)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !288, file: !14, line: 43, baseType: !56, size: 128, offset: 128)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !288, file: !14, line: 44, baseType: !93, size: 64, offset: 256)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !288, file: !14, line: 45, baseType: !300, size: 32, offset: 320)
!300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !197, size: 32)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !288, file: !14, line: 46, baseType: !302, size: 96, offset: 352)
!302 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 96, elements: !303)
!303 = !{!304}
!304 = !DISubrange(count: 12)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !288, file: !14, line: 47, baseType: !197, size: 32, offset: 448)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !288, file: !14, line: 48, baseType: !9, size: 32, offset: 480)
!307 = !DILocalVariable(name: "w", scope: !280, file: !201, line: 21, type: !308)
!308 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 64)
!309 = !DILocalVariable(name: "slot", scope: !280, file: !201, line: 21, type: !10)
!310 = !DILocation(line: 0, scope: !280)
!311 = !DILocalVariable(name: "ptr", arg: 1, scope: !312, file: !201, line: 13, type: !239)
!312 = distinct !DISubprogram(name: "big_shot_find", scope: !201, file: !201, line: 13, type: !313, scopeLine: 13, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !315, keyInstructions: true)
!313 = !DISubroutineType(types: !314)
!314 = !{!284, !239}
!315 = !{!311, !316}
!316 = !DILocalVariable(name: "i", scope: !312, file: !201, line: 13, type: !10)
!317 = !DILocation(line: 0, scope: !312, inlinedAt: !318)
!318 = distinct !DILocation(line: 21, column: 20, scope: !280)
!319 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !318, atomGroup: 75, atomRank: 1)
!320 = !DILocation(line: 13, column: 72, scope: !321, inlinedAt: !318)
!321 = distinct !DILexicalBlock(scope: !322, file: !201, line: 13, column: 72)
!322 = distinct !DILexicalBlock(scope: !312, file: !201, line: 13, column: 52)
!323 = !DILocation(line: 13, column: 84, scope: !321, inlinedAt: !318)
!324 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !318, atomGroup: 228, atomRank: 2)
!325 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !318, atomGroup: 228, atomRank: 1)
!326 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !318, atomGroup: 232, atomRank: 2)
!327 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !318, atomGroup: 232, atomRank: 1)
!328 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !318, atomGroup: 236, atomRank: 2)
!329 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !318, atomGroup: 236, atomRank: 1)
!330 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !318, atomGroup: 240, atomRank: 2)
!331 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !318, atomGroup: 240, atomRank: 1)
!332 = !DILocation(line: 13, column: 66, scope: !322, inlinedAt: !318, atomGroup: 241, atomRank: 2)
!333 = !DILocation(line: 13, column: 61, scope: !322, inlinedAt: !318, atomGroup: 242, atomRank: 1)
!334 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !318, atomGroup: 243, atomRank: 1)
!335 = distinct !{!335, !336, !337}
!336 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !318)
!337 = !DILocation(line: 13, column: 117, scope: !312, inlinedAt: !318)
!338 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !318, atomGroup: 4, atomRank: 2)
!339 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !318, atomGroup: 4, atomRank: 1)
!340 = !DILocation(line: 22, column: 10, scope: !341, atomGroup: 3, atomRank: 1)
!341 = distinct !DILexicalBlock(scope: !280, file: !201, line: 22, column: 8)
!342 = !DILocation(line: 22, column: 22, scope: !341)
!343 = !DILocation(line: 22, column: 19, scope: !341, atomGroup: 5, atomRank: 2)
!344 = !DILocation(line: 22, column: 32, scope: !341, atomGroup: 5, atomRank: 1)
!345 = !DILocation(line: 22, column: 37, scope: !341)
!346 = !DILocation(line: 22, column: 44, scope: !341)
!347 = !DILocation(line: 22, column: 42, scope: !341, atomGroup: 6, atomRank: 2)
!348 = !DILocation(line: 22, column: 57, scope: !341, atomGroup: 6, atomRank: 1)
!349 = !DILocation(line: 22, column: 62, scope: !341)
!350 = !DILocation(line: 22, column: 79, scope: !341)
!351 = !DILocation(line: 22, column: 68, scope: !341)
!352 = !DILocation(line: 22, column: 66, scope: !341, atomGroup: 7, atomRank: 2)
!353 = !DILocation(line: 22, column: 57, scope: !341, atomGroup: 7, atomRank: 1)
!354 = !DILocation(line: 23, column: 7, scope: !280, atomGroup: 9, atomRank: 2)
!355 = !DILocation(line: 23, column: 25, scope: !356)
!356 = distinct !DILexicalBlock(scope: !280, file: !201, line: 23, column: 21)
!357 = !DILocation(line: 23, column: 22, scope: !356, atomGroup: 10, atomRank: 2)
!358 = !DILocation(line: 23, column: 28, scope: !356, atomGroup: 10, atomRank: 1)
!359 = !DILocation(line: 23, column: 30, scope: !356)
!360 = !DILocation(line: 23, column: 46, scope: !356)
!361 = !DILocation(line: 23, column: 41, scope: !356, atomGroup: 11, atomRank: 2)
!362 = !DILocation(line: 23, column: 28, scope: !356, atomGroup: 11, atomRank: 1)
!363 = !DILocation(line: 24, column: 10, scope: !280)
!364 = !DILocation(line: 24, column: 10, scope: !280, atomGroup: 13, atomRank: 2)
!365 = !DILocation(line: 25, column: 16, scope: !280)
!366 = !DILocation(line: 25, column: 29, scope: !280, atomGroup: 15, atomRank: 1)
!367 = !DILocation(line: 26, column: 12, scope: !280)
!368 = !DILocation(line: 26, column: 17, scope: !280, atomGroup: 17, atomRank: 2)
!369 = !DILocation(line: 26, column: 20, scope: !280, atomGroup: 17, atomRank: 1)
!370 = !DILocation(line: 26, column: 25, scope: !280)
!371 = !DILocation(line: 26, column: 30, scope: !280, atomGroup: 18, atomRank: 2)
!372 = !DILocation(line: 26, column: 44, scope: !280, atomGroup: 18, atomRank: 1)
!373 = !DILocation(line: 26, column: 54, scope: !280, atomGroup: 19, atomRank: 2)
!374 = !DILocation(line: 26, column: 68, scope: !280, atomGroup: 19, atomRank: 1)
!375 = !DILocation(line: 26, column: 83, scope: !280)
!376 = !DILocation(line: 26, column: 77, scope: !280, atomGroup: 14, atomRank: 2)
!377 = !DILocation(line: 27, column: 1, scope: !280, atomGroup: 21, atomRank: 1)
!378 = distinct !DISubprogram(name: "Port_BigShotTry", scope: !201, file: !201, line: 28, type: !379, scopeLine: 28, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !383, keyInstructions: true)
!379 = !DISubroutineType(types: !380)
!380 = !{!10, !239, !10, !239, !381}
!381 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !382, size: 64)
!382 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!383 = !{!384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394, !395, !396, !397, !398}
!384 = !DILocalVariable(name: "ptr", arg: 1, scope: !378, file: !201, line: 28, type: !239)
!385 = !DILocalVariable(name: "defender", arg: 2, scope: !378, file: !201, line: 28, type: !10)
!386 = !DILocalVariable(name: "hit", arg: 3, scope: !378, file: !201, line: 28, type: !239)
!387 = !DILocalVariable(name: "point", arg: 4, scope: !378, file: !201, line: 28, type: !381)
!388 = !DILocalVariable(name: "task", scope: !378, file: !201, line: 31, type: !286)
!389 = !DILocalVariable(name: "b", scope: !378, file: !201, line: 31, type: !284)
!390 = !DILocalVariable(name: "w", scope: !378, file: !201, line: 31, type: !308)
!391 = !DILocalVariable(name: "src", scope: !378, file: !201, line: 31, type: !12)
!392 = !DILocalVariable(name: "dir", scope: !378, file: !201, line: 31, type: !56)
!393 = !DILocalVariable(name: "target", scope: !378, file: !201, line: 31, type: !56)
!394 = !DILocalVariable(name: "len", scope: !378, file: !201, line: 31, type: !46)
!395 = !DILocalVariable(name: "owner", scope: !378, file: !201, line: 31, type: !10)
!396 = !DILocalVariable(name: "tier", scope: !378, file: !201, line: 31, type: !10)
!397 = !DILocalVariable(name: "j", scope: !378, file: !201, line: 31, type: !10)
!398 = !DILocalVariable(name: "p", scope: !378, file: !201, line: 32, type: !399)
!399 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !400, size: 64)
!400 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !56)
!401 = distinct !DIAssignID()
!402 = !DILocation(line: 0, scope: !378)
!403 = distinct !DIAssignID()
!404 = !DILocation(line: 31, column: 67, scope: !378)
!405 = !DILocation(line: 0, scope: !280, inlinedAt: !406)
!406 = distinct !DILocation(line: 33, column: 9, scope: !407)
!407 = distinct !DILexicalBlock(scope: !378, file: !201, line: 33, column: 8)
!408 = !DILocation(line: 0, scope: !312, inlinedAt: !409)
!409 = distinct !DILocation(line: 21, column: 20, scope: !280, inlinedAt: !406)
!410 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !409, atomGroup: 75, atomRank: 1)
!411 = !DILocation(line: 13, column: 72, scope: !321, inlinedAt: !409)
!412 = !DILocation(line: 13, column: 84, scope: !321, inlinedAt: !409)
!413 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !409, atomGroup: 244, atomRank: 2)
!414 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !409, atomGroup: 244, atomRank: 1)
!415 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !409, atomGroup: 248, atomRank: 2)
!416 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !409, atomGroup: 248, atomRank: 1)
!417 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !409, atomGroup: 252, atomRank: 2)
!418 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !409, atomGroup: 252, atomRank: 1)
!419 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !409, atomGroup: 256, atomRank: 2)
!420 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !409, atomGroup: 256, atomRank: 1)
!421 = !DILocation(line: 13, column: 66, scope: !322, inlinedAt: !409, atomGroup: 257, atomRank: 2)
!422 = !DILocation(line: 13, column: 61, scope: !322, inlinedAt: !409, atomGroup: 258, atomRank: 1)
!423 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !409, atomGroup: 259, atomRank: 1)
!424 = distinct !{!424, !425, !426}
!425 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !409)
!426 = !DILocation(line: 13, column: 117, scope: !312, inlinedAt: !409)
!427 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !409, atomGroup: 4, atomRank: 2)
!428 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !409, atomGroup: 4, atomRank: 1)
!429 = !DILocation(line: 22, column: 10, scope: !341, inlinedAt: !406, atomGroup: 3, atomRank: 1)
!430 = !DILocation(line: 22, column: 22, scope: !341, inlinedAt: !406)
!431 = !DILocation(line: 22, column: 19, scope: !341, inlinedAt: !406, atomGroup: 5, atomRank: 2)
!432 = !DILocation(line: 22, column: 32, scope: !341, inlinedAt: !406, atomGroup: 5, atomRank: 1)
!433 = !DILocation(line: 22, column: 37, scope: !341, inlinedAt: !406)
!434 = !DILocation(line: 22, column: 44, scope: !341, inlinedAt: !406)
!435 = !DILocation(line: 22, column: 42, scope: !341, inlinedAt: !406, atomGroup: 6, atomRank: 2)
!436 = !DILocation(line: 22, column: 57, scope: !341, inlinedAt: !406, atomGroup: 6, atomRank: 1)
!437 = !DILocation(line: 22, column: 62, scope: !341, inlinedAt: !406)
!438 = !DILocation(line: 22, column: 79, scope: !341, inlinedAt: !406)
!439 = !DILocation(line: 22, column: 68, scope: !341, inlinedAt: !406)
!440 = !DILocation(line: 22, column: 66, scope: !341, inlinedAt: !406, atomGroup: 7, atomRank: 2)
!441 = !DILocation(line: 22, column: 57, scope: !341, inlinedAt: !406, atomGroup: 7, atomRank: 1)
!442 = !DILocation(line: 23, column: 7, scope: !280, inlinedAt: !406, atomGroup: 9, atomRank: 2)
!443 = !DILocation(line: 23, column: 25, scope: !356, inlinedAt: !406)
!444 = !DILocation(line: 23, column: 22, scope: !356, inlinedAt: !406, atomGroup: 10, atomRank: 2)
!445 = !DILocation(line: 23, column: 28, scope: !356, inlinedAt: !406, atomGroup: 10, atomRank: 1)
!446 = !DILocation(line: 23, column: 30, scope: !356, inlinedAt: !406)
!447 = !DILocation(line: 23, column: 46, scope: !356, inlinedAt: !406)
!448 = !DILocation(line: 23, column: 41, scope: !356, inlinedAt: !406, atomGroup: 11, atomRank: 2)
!449 = !DILocation(line: 23, column: 28, scope: !356, inlinedAt: !406, atomGroup: 11, atomRank: 1)
!450 = !DILocation(line: 24, column: 10, scope: !280, inlinedAt: !406)
!451 = !DILocation(line: 24, column: 10, scope: !280, inlinedAt: !406, atomGroup: 13, atomRank: 2)
!452 = !DILocation(line: 25, column: 16, scope: !280, inlinedAt: !406)
!453 = !DILocation(line: 25, column: 29, scope: !280, inlinedAt: !406, atomGroup: 15, atomRank: 1)
!454 = !DILocation(line: 26, column: 12, scope: !280, inlinedAt: !406)
!455 = !DILocation(line: 26, column: 17, scope: !280, inlinedAt: !406, atomGroup: 17, atomRank: 2)
!456 = !DILocation(line: 26, column: 20, scope: !280, inlinedAt: !406, atomGroup: 17, atomRank: 1)
!457 = !DILocation(line: 26, column: 25, scope: !280, inlinedAt: !406)
!458 = !DILocation(line: 26, column: 30, scope: !280, inlinedAt: !406, atomGroup: 18, atomRank: 2)
!459 = !DILocation(line: 26, column: 44, scope: !280, inlinedAt: !406, atomGroup: 18, atomRank: 1)
!460 = !DILocation(line: 26, column: 54, scope: !280, inlinedAt: !406, atomGroup: 19, atomRank: 2)
!461 = !DILocation(line: 26, column: 68, scope: !280, inlinedAt: !406, atomGroup: 19, atomRank: 1)
!462 = !DILocation(line: 26, column: 83, scope: !280, inlinedAt: !406)
!463 = !DILocation(line: 33, column: 31, scope: !407, atomGroup: 3, atomRank: 1)
!464 = !DILocation(line: 34, column: 13, scope: !465)
!465 = distinct !DILexicalBlock(scope: !378, file: !201, line: 34, column: 8)
!466 = !DILocation(line: 34, column: 24, scope: !465, atomGroup: 8, atomRank: 1)
!467 = !DILocation(line: 34, column: 44, scope: !465)
!468 = !DILocation(line: 34, column: 55, scope: !465, atomGroup: 10, atomRank: 1)
!469 = !DILocation(line: 34, column: 75, scope: !465)
!470 = !DILocation(line: 34, column: 86, scope: !465, atomGroup: 12, atomRank: 1)
!471 = !DILocation(line: 0, scope: !312, inlinedAt: !472)
!472 = distinct !DILocation(line: 35, column: 7, scope: !378)
!473 = !DILocation(line: 13, column: 72, scope: !321, inlinedAt: !472)
!474 = !DILocation(line: 13, column: 84, scope: !321, inlinedAt: !472)
!475 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !472, atomGroup: 260, atomRank: 2)
!476 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !472, atomGroup: 260, atomRank: 1)
!477 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !472, atomGroup: 264, atomRank: 2)
!478 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !472, atomGroup: 264, atomRank: 1)
!479 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !472, atomGroup: 268, atomRank: 2)
!480 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !472, atomGroup: 268, atomRank: 1)
!481 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !472, atomGroup: 272, atomRank: 2)
!482 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !472, atomGroup: 272, atomRank: 1)
!483 = !DILocation(line: 13, column: 66, scope: !322, inlinedAt: !472, atomGroup: 273, atomRank: 2)
!484 = !DILocation(line: 13, column: 61, scope: !322, inlinedAt: !472, atomGroup: 274, atomRank: 1)
!485 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !472, atomGroup: 275, atomRank: 1)
!486 = distinct !{!486, !487, !488}
!487 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !472)
!488 = !DILocation(line: 13, column: 117, scope: !312, inlinedAt: !472)
!489 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !472, atomGroup: 4, atomRank: 2)
!490 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !472, atomGroup: 4, atomRank: 1)
!491 = !DILocation(line: 35, column: 62, scope: !378, atomGroup: 18, atomRank: 2)
!492 = !DILocation(line: 13, scope: !312, inlinedAt: !472, atomGroup: 5, atomRank: 1)
!493 = !DILocation(line: 36, column: 15, scope: !494, atomGroup: 19, atomRank: 1)
!494 = distinct !DILexicalBlock(scope: !378, file: !201, line: 36, column: 8)
!495 = !DILocation(line: 37, column: 10, scope: !378)
!496 = !DILocation(line: 37, column: 10, scope: !378, atomGroup: 24, atomRank: 2)
!497 = !DILocation(line: 37, column: 10, scope: !378, atomGroup: 24, atomRank: 1)
!498 = !DILocation(line: 37, column: 47, scope: !378)
!499 = !DILocation(line: 37, scope: !378)
!500 = !DILocation(line: 37, column: 10, scope: !378, atomGroup: 23, atomRank: 2)
!501 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 30, atomRank: 2)
!502 = distinct !DILexicalBlock(scope: !378, file: !201, line: 39, column: 5)
!503 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 30, atomRank: 1)
!504 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 83, atomRank: 2)
!505 = !DILocation(line: 39, column: 26, scope: !502)
!506 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 83, atomRank: 1)
!507 = !DILocation(line: 39, column: 47, scope: !502)
!508 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 87, atomRank: 2)
!509 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 87, atomRank: 1)
!510 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 91, atomRank: 2)
!511 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 91, atomRank: 1)
!512 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 95, atomRank: 2)
!513 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 95, atomRank: 1)
!514 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 99, atomRank: 2)
!515 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 99, atomRank: 1)
!516 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 103, atomRank: 2)
!517 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 103, atomRank: 1)
!518 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 107, atomRank: 2)
!519 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 107, atomRank: 1)
!520 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 111, atomRank: 2)
!521 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 111, atomRank: 1)
!522 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 115, atomRank: 2)
!523 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 115, atomRank: 1)
!524 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 119, atomRank: 2)
!525 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 119, atomRank: 1)
!526 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 123, atomRank: 2)
!527 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 123, atomRank: 1)
!528 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 127, atomRank: 2)
!529 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 127, atomRank: 1)
!530 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 131, atomRank: 2)
!531 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 131, atomRank: 1)
!532 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 135, atomRank: 2)
!533 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 135, atomRank: 1)
!534 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 139, atomRank: 2)
!535 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 139, atomRank: 1)
!536 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 143, atomRank: 2)
!537 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 143, atomRank: 1)
!538 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 147, atomRank: 2)
!539 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 147, atomRank: 1)
!540 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 151, atomRank: 2)
!541 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 151, atomRank: 1)
!542 = !DILocation(line: 39, column: 47, scope: !502, atomGroup: 155, atomRank: 2)
!543 = !DILocation(line: 39, column: 46, scope: !502, atomGroup: 155, atomRank: 1)
!544 = !DILocation(line: 40, column: 12, scope: !378, atomGroup: 33, atomRank: 2)
!545 = !DILocation(line: 40, column: 11, scope: !378, atomGroup: 33, atomRank: 1)
!546 = !DILocation(line: 40, column: 45, scope: !378, atomGroup: 34, atomRank: 1)
!547 = !DILocation(line: 41, column: 5, scope: !378)
!548 = !DILocation(line: 42, column: 12, scope: !549, atomGroup: 35, atomRank: 1)
!549 = distinct !DILexicalBlock(scope: !378, file: !201, line: 42, column: 8)
!550 = !DILocation(line: 43, column: 24, scope: !378)
!551 = !DILocation(line: 43, column: 36, scope: !378)
!552 = !DILocation(line: 43, column: 48, scope: !378)
!553 = !DILocation(line: 42, column: 17, scope: !554)
!554 = distinct !DILexicalBlock(scope: !549, file: !201, line: 42, column: 16)
!555 = !DILocation(line: 42, column: 72, scope: !554)
!556 = !DILocation(line: 42, column: 77, scope: !554)
!557 = !DILocation(line: 42, column: 73, scope: !554, atomGroup: 36, atomRank: 2)
!558 = !DILocation(line: 42, column: 64, scope: !554, atomGroup: 36, atomRank: 1)
!559 = distinct !DIAssignID()
!560 = !DILocation(line: 42, column: 92, scope: !554)
!561 = !DILocation(line: 42, column: 97, scope: !554)
!562 = !DILocation(line: 42, column: 93, scope: !554, atomGroup: 37, atomRank: 2)
!563 = !DILocation(line: 42, column: 83, scope: !554)
!564 = !DILocation(line: 42, column: 84, scope: !554, atomGroup: 37, atomRank: 1)
!565 = distinct !DIAssignID()
!566 = !DILocation(line: 42, column: 112, scope: !554)
!567 = !DILocation(line: 42, column: 117, scope: !554)
!568 = !DILocation(line: 42, column: 113, scope: !554, atomGroup: 38, atomRank: 2)
!569 = !DILocation(line: 42, column: 103, scope: !554)
!570 = !DILocation(line: 42, column: 104, scope: !554, atomGroup: 38, atomRank: 1)
!571 = distinct !DIAssignID()
!572 = !DILocation(line: 42, column: 119, scope: !554)
!573 = !DILocation(line: 43, column: 25, scope: !378)
!574 = !DILocation(line: 43, column: 37, scope: !378)
!575 = !DILocation(line: 43, column: 31, scope: !378)
!576 = !DILocation(line: 43, column: 49, scope: !378)
!577 = !DILocation(line: 43, column: 43, scope: !378)
!578 = !DILocation(line: 43, column: 9, scope: !378, atomGroup: 39, atomRank: 2)
!579 = !DILocation(line: 44, column: 13, scope: !580, atomGroup: 40, atomRank: 2)
!580 = distinct !DILexicalBlock(scope: !378, file: !201, line: 44, column: 8)
!581 = !DILocation(line: 44, column: 8, scope: !580, atomGroup: 40, atomRank: 1)
!582 = !DILocation(line: 44, column: 40, scope: !583)
!583 = distinct !DILexicalBlock(scope: !580, file: !201, line: 44, column: 29)
!584 = !DILocation(line: 44, column: 44, scope: !583)
!585 = !DILocation(line: 44, column: 36, scope: !583, atomGroup: 41, atomRank: 2)
!586 = !DILocation(line: 44, column: 35, scope: !583, atomGroup: 41, atomRank: 1)
!587 = distinct !DIAssignID()
!588 = !DILocation(line: 44, column: 60, scope: !583)
!589 = !DILocation(line: 44, column: 52, scope: !583, atomGroup: 42, atomRank: 2)
!590 = !DILocation(line: 44, column: 51, scope: !583, atomGroup: 42, atomRank: 1)
!591 = distinct !DIAssignID()
!592 = !DILocation(line: 44, column: 76, scope: !583)
!593 = !DILocation(line: 44, column: 68, scope: !583, atomGroup: 43, atomRank: 2)
!594 = !DILocation(line: 44, column: 67, scope: !583, atomGroup: 43, atomRank: 1)
!595 = distinct !DIAssignID()
!596 = !DILocation(line: 44, column: 98, scope: !583)
!597 = !DILocation(line: 44, column: 110, scope: !583)
!598 = !DILocation(line: 44, column: 104, scope: !583)
!599 = !DILocation(line: 44, column: 122, scope: !583)
!600 = !DILocation(line: 44, column: 116, scope: !583)
!601 = !DILocation(line: 44, column: 82, scope: !583, atomGroup: 44, atomRank: 2)
!602 = !DILocation(line: 44, column: 130, scope: !583)
!603 = !DILocation(line: 45, column: 11, scope: !604, atomGroup: 45, atomRank: 2)
!604 = distinct !DILexicalBlock(scope: !378, file: !201, line: 45, column: 8)
!605 = !DILocation(line: 45, column: 11, scope: !604, atomGroup: 45, atomRank: 1)
!606 = !DILocation(line: 45, column: 32, scope: !607)
!607 = distinct !DILexicalBlock(scope: !604, file: !201, line: 45, column: 26)
!608 = !DILocation(line: 45, column: 32, scope: !607, atomGroup: 46, atomRank: 2)
!609 = distinct !DIAssignID()
!610 = !DILocation(line: 45, column: 43, scope: !607)
!611 = !DILocation(line: 45, column: 43, scope: !607, atomGroup: 47, atomRank: 2)
!612 = distinct !DIAssignID()
!613 = !DILocation(line: 45, column: 54, scope: !607)
!614 = !DILocation(line: 45, column: 54, scope: !607, atomGroup: 48, atomRank: 2)
!615 = distinct !DIAssignID()
!616 = !DILocation(line: 45, column: 60, scope: !607)
!617 = !DILocation(line: 45, scope: !604, atomGroup: 46, atomRank: 1)
!618 = !DILocation(line: 45, scope: !604, atomGroup: 47, atomRank: 1)
!619 = !DILocation(line: 45, scope: !604, atomGroup: 48, atomRank: 1)
!620 = !DILocation(line: 46, column: 9, scope: !378)
!621 = !DILocation(line: 46, column: 10, scope: !378, atomGroup: 52, atomRank: 1)
!622 = distinct !DIAssignID()
!623 = !DILocation(line: 46, column: 16, scope: !378)
!624 = !DILocation(line: 46, column: 20, scope: !378, atomGroup: 53, atomRank: 1)
!625 = !DILocation(line: 46, column: 38, scope: !378)
!626 = !DILocation(line: 46, column: 24, scope: !378)
!627 = !DILocation(line: 47, column: 8, scope: !378)
!628 = !DILocation(line: 47, column: 19, scope: !378, atomGroup: 54, atomRank: 1)
!629 = !DILocation(line: 47, column: 30, scope: !378)
!630 = !DILocation(line: 47, column: 34, scope: !378, atomGroup: 55, atomRank: 1)
!631 = !DILocation(line: 47, column: 45, scope: !378)
!632 = !DILocation(line: 47, column: 50, scope: !378, atomGroup: 56, atomRank: 1)
!633 = !DILocation(line: 47, column: 61, scope: !378, atomGroup: 57, atomRank: 1)
!634 = !DILocation(line: 48, column: 23, scope: !378)
!635 = !DILocation(line: 48, column: 28, scope: !378)
!636 = !DILocation(line: 48, column: 24, scope: !378, atomGroup: 58, atomRank: 2)
!637 = !DILocation(line: 48, column: 13, scope: !378)
!638 = !DILocation(line: 48, column: 18, scope: !378, atomGroup: 58, atomRank: 1)
!639 = !DILocation(line: 48, column: 52, scope: !378)
!640 = !DILocation(line: 48, column: 53, scope: !378, atomGroup: 59, atomRank: 2)
!641 = !DILocation(line: 48, column: 46, scope: !378)
!642 = !DILocation(line: 48, column: 47, scope: !378, atomGroup: 59, atomRank: 1)
!643 = !DILocation(line: 48, column: 81, scope: !378)
!644 = !DILocation(line: 48, column: 82, scope: !378, atomGroup: 60, atomRank: 2)
!645 = !DILocation(line: 48, column: 75, scope: !378)
!646 = !DILocation(line: 48, column: 76, scope: !378, atomGroup: 60, atomRank: 1)
!647 = !DILocation(line: 48, column: 104, scope: !378)
!648 = !DILocation(line: 48, column: 105, scope: !378, atomGroup: 61, atomRank: 1)
!649 = !DILocation(line: 49, column: 8, scope: !378)
!650 = !DILocation(line: 49, column: 18, scope: !378, atomGroup: 62, atomRank: 1)
!651 = !DILocation(line: 49, column: 24, scope: !378)
!652 = !DILocation(line: 49, column: 28, scope: !378, atomGroup: 63, atomRank: 1)
!653 = !DILocation(line: 49, column: 44, scope: !378)
!654 = !DILocation(line: 49, column: 50, scope: !378, atomGroup: 65, atomRank: 1)
!655 = !DILocation(line: 49, column: 37, scope: !378)
!656 = !DILocation(line: 49, column: 40, scope: !378, atomGroup: 64, atomRank: 1)
!657 = !DILocation(line: 50, column: 17, scope: !378)
!658 = !DILocation(line: 50, column: 21, scope: !378, atomGroup: 67, atomRank: 2)
!659 = !DILocation(line: 50, column: 14, scope: !378, atomGroup: 67, atomRank: 1)
!660 = !DILocation(line: 50, column: 8, scope: !378)
!661 = !DILocation(line: 50, column: 50, scope: !662, atomGroup: 68, atomRank: 1)
!662 = distinct !DILexicalBlock(scope: !378, file: !201, line: 50, column: 42)
!663 = !DILocation(line: 50, scope: !378, atomGroup: 66, atomRank: 1)
!664 = !DILocation(line: 51, column: 5, scope: !378)
!665 = !DILocation(line: 52, column: 87, scope: !378)
!666 = !DILocation(line: 52, column: 92, scope: !378)
!667 = !DILocation(line: 52, column: 82, scope: !378)
!668 = !DILocation(line: 52, column: 5, scope: !378)
!669 = !DILocation(line: 53, column: 5, scope: !378, atomGroup: 70, atomRank: 1)
!670 = !DILocation(line: 54, column: 1, scope: !378)
!671 = !DILocation(line: 54, column: 1, scope: !378, atomGroup: 71, atomRank: 1)
!672 = !DISubprogram(name: "Port_BigBeamAccept", scope: !201, file: !201, line: 29, type: !673, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!673 = !DISubroutineType(types: !674)
!674 = !{!10, !10, !239, !10}
!675 = !DISubprogram(name: "BtlCharApi_GetDeflectDir", scope: !201, file: !201, line: 30, type: !676, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!676 = !DISubroutineType(types: !677)
!677 = !{null, !9, !239}
!678 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !679, file: !679, line: 108, type: !680, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!679 = !DIFile(filename: "src/battle/eft_o_b.c", directory: "/src")
!680 = !DISubroutineType(types: !681)
!681 = !{null, !9, !9, !239}
!682 = !DISubprogram(name: "Port_sqrtf", scope: !679, file: !679, line: 143, type: !683, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!683 = !DISubroutineType(types: !684)
!684 = !{!46, !45}
!685 = !DISubprogram(name: "Vec4_Copy", scope: !679, file: !679, line: 85, type: !686, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!686 = !DISubroutineType(types: !687)
!687 = !{null, !239, !239}
!688 = !DISubprogram(name: "Port_TargetHit", scope: !201, file: !201, line: 30, type: !689, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!689 = !DISubroutineType(types: !690)
!690 = !{null, !10, !10}
!691 = !DISubprogram(name: "Port_Dbg3", scope: !201, file: !201, line: 30, type: !692, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!692 = !DISubroutineType(types: !693)
!693 = !{null, !694, !10, !10, !10, !10}
!694 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !695, size: 64)
!695 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !203)
!696 = distinct !DISubprogram(name: "EftBlastObj_AddHit", scope: !679, file: !679, line: 148, type: !697, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !699, keyInstructions: true)
!697 = !DISubroutineType(types: !698)
!698 = !{null, !286}
!699 = !{!700, !701, !702, !717, !718, !719, !722, !723, !725}
!700 = !DILocalVariable(name: "task", arg: 1, scope: !696, file: !679, line: 148, type: !286)
!701 = !DILocalVariable(name: "w", scope: !696, file: !679, line: 149, type: !48)
!702 = !DILocalVariable(name: "rec", scope: !696, file: !679, line: 150, type: !703)
!703 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !704, size: 32)
!704 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOHitRec", file: !14, line: 344, baseType: !705)
!705 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOHitRec", file: !14, line: 337, size: 832, elements: !706)
!706 = !{!707, !711, !712, !713, !714, !716}
!707 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !705, file: !14, line: 338, baseType: !708, size: 128)
!708 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 128, elements: !709)
!709 = !{!710}
!710 = !DISubrange(count: 16)
!711 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !705, file: !14, line: 339, baseType: !173, size: 512, align: 64, offset: 128)
!712 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !705, file: !14, line: 340, baseType: !9, size: 32, offset: 640)
!713 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !705, file: !14, line: 341, baseType: !302, size: 96, offset: 672)
!714 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !705, file: !14, line: 342, baseType: !715, size: 32, offset: 768)
!715 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !287, size: 32)
!716 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !705, file: !14, line: 343, baseType: !53, size: 32, offset: 800)
!717 = !DILocalVariable(name: "src", scope: !696, file: !679, line: 151, type: !53)
!718 = !DILocalVariable(name: "r", scope: !696, file: !679, line: 152, type: !45)
!719 = !DILocalVariable(name: "a", scope: !720, file: !679, line: 166, type: !197)
!720 = distinct !DILexicalBlock(scope: !721, file: !679, line: 165, column: 13)
!721 = distinct !DILexicalBlock(scope: !696, file: !679, line: 164, column: 30)
!722 = !DILocalVariable(name: "b", scope: !720, file: !679, line: 167, type: !197)
!723 = !DILocalVariable(name: "a", scope: !724, file: !679, line: 175, type: !197)
!724 = distinct !DILexicalBlock(scope: !721, file: !679, line: 174, column: 13)
!725 = !DILocalVariable(name: "b", scope: !724, file: !679, line: 176, type: !197)
!726 = !DILocation(line: 0, scope: !696)
!727 = !DILocation(line: 149, column: 44, scope: !696)
!728 = !DILocation(line: 149, column: 44, scope: !696, atomGroup: 1, atomRank: 2)
!729 = !DILocation(line: 150, column: 39, scope: !696, atomGroup: 2, atomRank: 3)
!730 = !DILocation(line: 150, column: 39, scope: !696, atomGroup: 2, atomRank: 2)
!731 = !DILocation(line: 151, column: 39, scope: !696, atomGroup: 3, atomRank: 2)
!732 = !DILocation(line: 154, column: 12, scope: !696)
!733 = !DILocation(line: 154, column: 45, scope: !696)
!734 = !DILocation(line: 154, column: 42, scope: !696)
!735 = !DILocation(line: 154, column: 20, scope: !696)
!736 = !DILocation(line: 154, column: 18, scope: !696, atomGroup: 4, atomRank: 2)
!737 = !DILocation(line: 155, column: 10, scope: !696)
!738 = !DILocation(line: 155, column: 20, scope: !696)
!739 = !DILocation(line: 155, column: 20, scope: !696, atomGroup: 5, atomRank: 1)
!740 = !DILocation(line: 156, column: 17, scope: !696, atomGroup: 6, atomRank: 2)
!741 = !DILocation(line: 156, column: 10, scope: !696)
!742 = !DILocation(line: 156, column: 15, scope: !696, atomGroup: 6, atomRank: 1)
!743 = !DILocation(line: 157, column: 10, scope: !696)
!744 = !DILocation(line: 157, column: 14, scope: !696, atomGroup: 7, atomRank: 1)
!745 = !DILocation(line: 158, column: 12, scope: !746)
!746 = distinct !DILexicalBlock(scope: !696, file: !679, line: 158, column: 9)
!747 = !DILocation(line: 158, column: 18, scope: !746)
!748 = !DILocation(line: 158, column: 18, scope: !746, atomGroup: 8, atomRank: 2)
!749 = !DILocation(line: 158, column: 18, scope: !746, atomGroup: 8, atomRank: 1)
!750 = !DILocation(line: 159, column: 14, scope: !751)
!751 = distinct !DILexicalBlock(scope: !746, file: !679, line: 158, column: 28)
!752 = !DILocation(line: 159, column: 20, scope: !751)
!753 = !DILocation(line: 159, column: 20, scope: !751, atomGroup: 9, atomRank: 2)
!754 = !DILocation(line: 159, column: 20, scope: !751, atomGroup: 9, atomRank: 1)
!755 = !DILocation(line: 161, column: 12, scope: !756)
!756 = distinct !DILexicalBlock(scope: !696, file: !679, line: 161, column: 9)
!757 = !DILocation(line: 160, column: 5, scope: !751)
!758 = !DILocation(line: 161, column: 18, scope: !756)
!759 = !DILocation(line: 161, column: 18, scope: !756, atomGroup: 10, atomRank: 2)
!760 = !DILocation(line: 161, column: 18, scope: !756, atomGroup: 10, atomRank: 1)
!761 = !DILocation(line: 162, column: 14, scope: !762)
!762 = distinct !DILexicalBlock(scope: !756, file: !679, line: 161, column: 28)
!763 = !DILocation(line: 162, column: 20, scope: !762)
!764 = !DILocation(line: 162, column: 20, scope: !762, atomGroup: 11, atomRank: 2)
!765 = !DILocation(line: 162, column: 20, scope: !762, atomGroup: 11, atomRank: 1)
!766 = !DILocation(line: 163, column: 5, scope: !762)
!767 = !DILocation(line: 164, column: 18, scope: !696)
!768 = !DILocation(line: 164, column: 23, scope: !696)
!769 = !DILocation(line: 164, column: 23, scope: !696, atomGroup: 12, atomRank: 3)
!770 = !DILocation(line: 164, column: 5, scope: !696, atomGroup: 12, atomRank: 1)
!771 = !DILocation(line: 166, column: 35, scope: !720, atomGroup: 13, atomRank: 3)
!772 = !DILocation(line: 0, scope: !720)
!773 = !DILocation(line: 167, column: 35, scope: !720, atomGroup: 14, atomRank: 3)
!774 = !DILocation(line: 169, column: 27, scope: !720)
!775 = !DILocation(line: 169, column: 52, scope: !720)
!776 = !DILocation(line: 169, column: 43, scope: !720)
!777 = !DILocation(line: 169, column: 9, scope: !720)
!778 = !DILocation(line: 170, column: 52, scope: !720)
!779 = !DILocation(line: 170, column: 43, scope: !720)
!780 = !DILocation(line: 170, column: 9, scope: !720)
!781 = !DILocation(line: 171, column: 9, scope: !720)
!782 = !DILocation(line: 175, column: 35, scope: !724, atomGroup: 16, atomRank: 3)
!783 = !DILocation(line: 0, scope: !724)
!784 = !DILocation(line: 176, column: 35, scope: !724, atomGroup: 17, atomRank: 3)
!785 = !DILocation(line: 178, column: 35, scope: !724)
!786 = !DILocation(line: 178, column: 26, scope: !724)
!787 = !DILocation(line: 178, column: 9, scope: !724)
!788 = !DILocation(line: 179, column: 35, scope: !724)
!789 = !DILocation(line: 179, column: 26, scope: !724)
!790 = !DILocation(line: 179, column: 9, scope: !724)
!791 = !DILocation(line: 180, column: 9, scope: !724)
!792 = !DILocation(line: 186, column: 5, scope: !696)
!793 = !DILocation(line: 187, column: 1, scope: !696)
!794 = !DILocation(line: 187, column: 1, scope: !696, atomGroup: 20, atomRank: 1)
!795 = !DISubprogram(name: "EftHit_GetNew", scope: !679, file: !679, line: 110, type: !796, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!796 = !DISubroutineType(types: !797)
!797 = !{!798}
!798 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !704, size: 64)
!799 = !DISubprogram(name: "EftEmit_GetTrailWidth", scope: !679, file: !679, line: 131, type: !800, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!800 = !DISubroutineType(types: !801)
!801 = !{!45, !239}
!802 = !DISubprogram(name: "EftHitArena_AllocBox", scope: !679, file: !679, line: 113, type: !803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!803 = !DISubroutineType(types: !804)
!804 = !{!239}
!805 = !DISubprogram(name: "ColCapsule_Set", scope: !679, file: !679, line: 116, type: !806, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!806 = !DISubroutineType(types: !807)
!807 = !{null, !239, !239, !239, !45}
!808 = !DISubprogram(name: "EftHit_SetShapeBoxes", scope: !679, file: !679, line: 115, type: !809, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!809 = !DISubroutineType(types: !810)
!810 = !{null, !798, !239, !239}
!811 = !DISubprogram(name: "EftHitArena_AllocSphere", scope: !679, file: !679, line: 112, type: !803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!812 = !DISubprogram(name: "ColSphere_Set", scope: !679, file: !679, line: 117, type: !813, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!813 = !DISubroutineType(types: !814)
!814 = !{null, !239, !239, !45}
!815 = !DISubprogram(name: "EftHit_SetShapeSpheres", scope: !679, file: !679, line: 114, type: !809, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!816 = !DISubprogram(name: "EftHit_Add", scope: !679, file: !679, line: 111, type: !817, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!817 = !DISubroutineType(types: !818)
!818 = !{null, !798}
!819 = distinct !DISubprogram(name: "EftBlastObj_InitModel", scope: !679, file: !679, line: 190, type: !697, scopeLine: 190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !820, keyInstructions: true)
!820 = !{!821, !822}
!821 = !DILocalVariable(name: "task", arg: 1, scope: !819, file: !679, line: 190, type: !286)
!822 = !DILocalVariable(name: "m", scope: !819, file: !679, line: 191, type: !823)
!823 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !181, size: 32)
!824 = !DILocation(line: 0, scope: !819)
!825 = !DILocation(line: 191, column: 82, scope: !819)
!826 = !DILocation(line: 191, column: 89, scope: !819, atomGroup: 1, atomRank: 2)
!827 = !DILocation(line: 193, column: 31, scope: !819)
!828 = !DILocation(line: 193, column: 28, scope: !819)
!829 = !DILocation(line: 193, column: 39, scope: !819)
!830 = !DILocation(line: 193, column: 36, scope: !819)
!831 = !DILocation(line: 193, column: 14, scope: !819, atomGroup: 2, atomRank: 3)
!832 = !DILocation(line: 193, column: 14, scope: !819, atomGroup: 2, atomRank: 2)
!833 = !DILocation(line: 193, column: 8, scope: !819)
!834 = !DILocation(line: 193, column: 12, scope: !819, atomGroup: 2, atomRank: 1)
!835 = !DILocation(line: 194, column: 8, scope: !819)
!836 = !DILocation(line: 194, column: 13, scope: !819, atomGroup: 3, atomRank: 1)
!837 = !DILocation(line: 195, column: 23, scope: !819)
!838 = !DILocation(line: 195, column: 5, scope: !819)
!839 = !DILocation(line: 196, column: 19, scope: !819)
!840 = !DILocation(line: 196, column: 16, scope: !819)
!841 = !DILocation(line: 196, column: 5, scope: !819)
!842 = !DILocation(line: 197, column: 1, scope: !819, atomGroup: 4, atomRank: 1)
!843 = !DISubprogram(name: "EftObj_Create", scope: !679, file: !679, line: 133, type: !844, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!844 = !DISubroutineType(types: !845)
!845 = !{!9, !239, !8}
!846 = !DISubprogram(name: "EftObj_SetVisible", scope: !679, file: !679, line: 138, type: !847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!847 = !DISubroutineType(types: !848)
!848 = !{null, !9, !9}
!849 = !DISubprogram(name: "EftObj_Nop", scope: !679, file: !679, line: 139, type: !847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!850 = distinct !DISubprogram(name: "EftBlastObj_UpdateModel", scope: !679, file: !679, line: 203, type: !697, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !851, keyInstructions: true)
!851 = !{!852, !853, !860, !861, !862, !863, !864, !865, !866, !867, !868, !874, !876, !877, !879, !880, !881, !884, !887, !888}
!852 = !DILocalVariable(name: "task", arg: 1, scope: !850, file: !679, line: 203, type: !286)
!853 = !DILocalVariable(name: "mtx", scope: !850, file: !679, line: 204, type: !854)
!854 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !57, line: 27, baseType: !855)
!855 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !57, line: 25, size: 512, elements: !856)
!856 = !{!857}
!857 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !855, file: !57, line: 26, baseType: !858, size: 512)
!858 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 512, elements: !859)
!859 = !{!36, !36}
!860 = !DILocalVariable(name: "dir", scope: !850, file: !679, line: 205, type: !56)
!861 = !DILocalVariable(name: "pos", scope: !850, file: !679, line: 206, type: !56)
!862 = !DILocalVariable(name: "change", scope: !850, file: !679, line: 207, type: !9)
!863 = !DILocalVariable(name: "mode", scope: !850, file: !679, line: 208, type: !9)
!864 = !DILocalVariable(name: "w", scope: !850, file: !679, line: 209, type: !48)
!865 = !DILocalVariable(name: "m", scope: !850, file: !679, line: 210, type: !823)
!866 = !DILocalVariable(name: "pitch", scope: !850, file: !679, line: 211, type: !45)
!867 = !DILocalVariable(name: "yaw", scope: !850, file: !679, line: 212, type: !45)
!868 = !DILocalVariable(name: "__r2l1", scope: !869, file: !679, line: 257, type: !45)
!869 = distinct !DILexicalBlock(scope: !870, file: !679, line: 257, column: 14)
!870 = distinct !DILexicalBlock(scope: !871, file: !679, line: 256, column: 35)
!871 = distinct !DILexicalBlock(scope: !872, file: !679, line: 256, column: 13)
!872 = distinct !DILexicalBlock(scope: !873, file: !679, line: 217, column: 28)
!873 = distinct !DILexicalBlock(scope: !850, file: !679, line: 217, column: 9)
!874 = !DILocalVariable(name: "__r2l2", scope: !869, file: !679, line: 257, type: !875)
!875 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !854, size: 64)
!876 = !DILocalVariable(name: "__r2l3", scope: !869, file: !679, line: 257, type: !875)
!877 = !DILocalVariable(name: "__r2l4", scope: !878, file: !679, line: 259, type: !45)
!878 = distinct !DILexicalBlock(scope: !872, file: !679, line: 259, column: 10)
!879 = !DILocalVariable(name: "__r2l5", scope: !878, file: !679, line: 259, type: !875)
!880 = !DILocalVariable(name: "__r2l6", scope: !878, file: !679, line: 259, type: !875)
!881 = !DILocalVariable(name: "ofs", scope: !882, file: !679, line: 262, type: !158)
!882 = distinct !DILexicalBlock(scope: !883, file: !679, line: 261, column: 35)
!883 = distinct !DILexicalBlock(scope: !872, file: !679, line: 261, column: 13)
!884 = !DILocalVariable(name: "__r2l7", scope: !885, file: !679, line: 278, type: !45)
!885 = distinct !DILexicalBlock(scope: !886, file: !679, line: 278, column: 10)
!886 = distinct !DILexicalBlock(scope: !873, file: !679, line: 273, column: 12)
!887 = !DILocalVariable(name: "__r2l8", scope: !885, file: !679, line: 278, type: !875)
!888 = !DILocalVariable(name: "__r2l9", scope: !885, file: !679, line: 278, type: !875)
!889 = distinct !DIAssignID()
!890 = !DILocation(line: 0, scope: !850)
!891 = distinct !DIAssignID()
!892 = distinct !DIAssignID()
!893 = distinct !DIAssignID()
!894 = !DILocation(line: 0, scope: !882)
!895 = !DILocation(line: 204, column: 5, scope: !850)
!896 = !DILocation(line: 205, column: 5, scope: !850)
!897 = !DILocation(line: 206, column: 5, scope: !850)
!898 = !DILocation(line: 209, column: 44, scope: !850)
!899 = !DILocation(line: 209, column: 44, scope: !850, atomGroup: 3, atomRank: 2)
!900 = !DILocation(line: 214, column: 5, scope: !850)
!901 = !DILocation(line: 215, column: 41, scope: !850)
!902 = !DILocation(line: 215, column: 5, scope: !850)
!903 = !DILocation(line: 217, column: 12, scope: !873)
!904 = !DILocation(line: 217, column: 18, scope: !873)
!905 = !DILocation(line: 217, column: 18, scope: !873, atomGroup: 5, atomRank: 2)
!906 = !DILocation(line: 217, column: 18, scope: !873, atomGroup: 5, atomRank: 1)
!907 = !DILocation(line: 218, column: 16, scope: !908)
!908 = distinct !DILexicalBlock(scope: !872, file: !679, line: 218, column: 13)
!909 = !DILocation(line: 218, column: 21, scope: !908, atomGroup: 6, atomRank: 2)
!910 = !DILocation(line: 218, column: 21, scope: !908, atomGroup: 6, atomRank: 1)
!911 = !DILocation(line: 219, column: 20, scope: !912)
!912 = distinct !DILexicalBlock(scope: !913, file: !679, line: 219, column: 17)
!913 = distinct !DILexicalBlock(scope: !908, file: !679, line: 218, column: 26)
!914 = !DILocation(line: 219, column: 25, scope: !912, atomGroup: 7, atomRank: 2)
!915 = !DILocation(line: 219, column: 25, scope: !912, atomGroup: 7, atomRank: 1)
!916 = !DILocation(line: 221, column: 24, scope: !917, atomGroup: 9, atomRank: 2)
!917 = distinct !DILexicalBlock(scope: !912, file: !679, line: 219, column: 36)
!918 = !DILocation(line: 221, column: 24, scope: !917, atomGroup: 9, atomRank: 1)
!919 = !DILocation(line: 222, column: 13, scope: !917)
!920 = !DILocation(line: 223, column: 28, scope: !921, atomGroup: 10, atomRank: 1)
!921 = distinct !DILexicalBlock(scope: !908, file: !679, line: 223, column: 20)
!922 = !DILocation(line: 224, column: 42, scope: !923)
!923 = distinct !DILexicalBlock(scope: !924, file: !679, line: 224, column: 17)
!924 = distinct !DILexicalBlock(scope: !921, file: !679, line: 223, column: 33)
!925 = !DILocation(line: 224, column: 39, scope: !923)
!926 = !DILocation(line: 224, column: 18, scope: !923)
!927 = !DILocation(line: 224, column: 18, scope: !923, atomGroup: 11, atomRank: 2)
!928 = !DILocation(line: 224, column: 17, scope: !923, atomGroup: 11, atomRank: 1)
!929 = !DILocation(line: 226, column: 20, scope: !930)
!930 = distinct !DILexicalBlock(scope: !923, file: !679, line: 224, column: 48)
!931 = !DILocation(line: 226, column: 25, scope: !930, atomGroup: 13, atomRank: 1)
!932 = !DILocation(line: 228, column: 24, scope: !930)
!933 = !DILocation(line: 228, column: 24, scope: !930, atomGroup: 15, atomRank: 2)
!934 = !DILocation(line: 228, column: 24, scope: !930, atomGroup: 15, atomRank: 1)
!935 = !DILocation(line: 229, column: 13, scope: !930)
!936 = !DILocation(line: 231, column: 26, scope: !937)
!937 = distinct !DILexicalBlock(scope: !938, file: !679, line: 231, column: 17)
!938 = distinct !DILexicalBlock(scope: !939, file: !679, line: 230, column: 33)
!939 = distinct !DILexicalBlock(scope: !921, file: !679, line: 230, column: 20)
!940 = !DILocation(line: 231, column: 26, scope: !937, atomGroup: 17, atomRank: 2)
!941 = !DILocation(line: 231, column: 26, scope: !937, atomGroup: 17, atomRank: 1)
!942 = !DILocation(line: 232, column: 20, scope: !943)
!943 = distinct !DILexicalBlock(scope: !937, file: !679, line: 231, column: 36)
!944 = !DILocation(line: 232, column: 25, scope: !943, atomGroup: 18, atomRank: 1)
!945 = !DILocation(line: 233, column: 24, scope: !943, atomGroup: 19, atomRank: 1)
!946 = !DILocation(line: 235, column: 26, scope: !943, atomGroup: 21, atomRank: 2)
!947 = !DILocation(line: 235, column: 26, scope: !943, atomGroup: 21, atomRank: 1)
!948 = !DILocation(line: 236, column: 13, scope: !943)
!949 = !DILocation(line: 238, column: 42, scope: !950)
!950 = distinct !DILexicalBlock(scope: !951, file: !679, line: 238, column: 17)
!951 = distinct !DILexicalBlock(scope: !952, file: !679, line: 237, column: 33)
!952 = distinct !DILexicalBlock(scope: !939, file: !679, line: 237, column: 20)
!953 = !DILocation(line: 238, column: 39, scope: !950)
!954 = !DILocation(line: 238, column: 18, scope: !950)
!955 = !DILocation(line: 238, column: 18, scope: !950, atomGroup: 23, atomRank: 2)
!956 = !DILocation(line: 238, column: 17, scope: !950, atomGroup: 23, atomRank: 1)
!957 = !DILocation(line: 239, column: 24, scope: !958)
!958 = distinct !DILexicalBlock(scope: !950, file: !679, line: 238, column: 48)
!959 = !DILocation(line: 239, column: 24, scope: !958, atomGroup: 24, atomRank: 2)
!960 = !DILocation(line: 239, column: 24, scope: !958, atomGroup: 24, atomRank: 1)
!961 = !DILocation(line: 240, column: 20, scope: !958)
!962 = !DILocation(line: 240, column: 25, scope: !958, atomGroup: 25, atomRank: 1)
!963 = !DILocation(line: 242, column: 26, scope: !958)
!964 = !DILocation(line: 242, column: 26, scope: !958, atomGroup: 27, atomRank: 2)
!965 = !DILocation(line: 242, column: 26, scope: !958, atomGroup: 27, atomRank: 1)
!966 = !DILocation(line: 243, column: 13, scope: !958)
!967 = !DILocation(line: 244, column: 28, scope: !968, atomGroup: 28, atomRank: 2)
!968 = distinct !DILexicalBlock(scope: !952, file: !679, line: 244, column: 20)
!969 = !DILocation(line: 244, column: 28, scope: !968, atomGroup: 28, atomRank: 1)
!970 = !DILocation(line: 245, column: 42, scope: !971)
!971 = distinct !DILexicalBlock(scope: !972, file: !679, line: 245, column: 17)
!972 = distinct !DILexicalBlock(scope: !968, file: !679, line: 244, column: 33)
!973 = !DILocation(line: 245, column: 39, scope: !971)
!974 = !DILocation(line: 245, column: 18, scope: !971)
!975 = !DILocation(line: 245, column: 18, scope: !971, atomGroup: 29, atomRank: 2)
!976 = !DILocation(line: 245, column: 17, scope: !971, atomGroup: 29, atomRank: 1)
!977 = !DILocation(line: 247, column: 20, scope: !978)
!978 = distinct !DILexicalBlock(scope: !971, file: !679, line: 245, column: 48)
!979 = !DILocation(line: 247, column: 25, scope: !978, atomGroup: 31, atomRank: 1)
!980 = !DILocation(line: 249, column: 24, scope: !978)
!981 = !DILocation(line: 249, column: 24, scope: !978, atomGroup: 33, atomRank: 2)
!982 = !DILocation(line: 249, column: 24, scope: !978, atomGroup: 33, atomRank: 1)
!983 = !DILocation(line: 250, column: 13, scope: !978)
!984 = !DILocation(line: 253, column: 40, scope: !985)
!985 = distinct !DILexicalBlock(scope: !986, file: !679, line: 252, column: 21)
!986 = distinct !DILexicalBlock(scope: !872, file: !679, line: 252, column: 13)
!987 = !DILocation(line: 253, column: 32, scope: !985)
!988 = !DILocation(line: 253, column: 29, scope: !985)
!989 = !DILocation(line: 253, column: 37, scope: !985)
!990 = !DILocation(line: 253, column: 13, scope: !985)
!991 = !DILocation(line: 254, column: 9, scope: !985)
!992 = !DILocation(line: 255, column: 30, scope: !872)
!993 = !DILocation(line: 255, column: 26, scope: !872)
!994 = !DILocation(line: 255, column: 9, scope: !872)
!995 = !DILocation(line: 256, column: 18, scope: !871)
!996 = !DILocation(line: 256, column: 24, scope: !871)
!997 = !DILocation(line: 256, column: 24, scope: !871, atomGroup: 35, atomRank: 2)
!998 = !DILocation(line: 256, column: 13, scope: !871, atomGroup: 35, atomRank: 1)
!999 = !DILocation(line: 257, column: 71, scope: !869)
!1000 = !DILocation(line: 257, column: 56, scope: !869)
!1001 = !DILocation(line: 257, column: 38, scope: !869, atomGroup: 36, atomRank: 2)
!1002 = !DILocation(line: 0, scope: !869)
!1003 = !DILocation(line: 257, column: 135, scope: !869)
!1004 = !DILocation(line: 258, column: 9, scope: !870)
!1005 = !DILocation(line: 259, column: 68, scope: !878)
!1006 = !DILocation(line: 259, column: 75, scope: !878)
!1007 = !DILocation(line: 259, column: 52, scope: !878)
!1008 = !DILocation(line: 259, column: 78, scope: !878)
!1009 = !DILocation(line: 259, column: 34, scope: !878, atomGroup: 39, atomRank: 2)
!1010 = !DILocation(line: 0, scope: !878)
!1011 = !DILocation(line: 259, column: 155, scope: !878)
!1012 = !DILocation(line: 260, column: 34, scope: !872)
!1013 = !DILocation(line: 260, column: 25, scope: !872)
!1014 = !DILocation(line: 260, column: 9, scope: !872)
!1015 = !DILocation(line: 261, column: 18, scope: !883)
!1016 = !DILocation(line: 261, column: 24, scope: !883)
!1017 = !DILocation(line: 261, column: 24, scope: !883, atomGroup: 42, atomRank: 2)
!1018 = !DILocation(line: 261, column: 13, scope: !883, atomGroup: 42, atomRank: 1)
!1019 = !DILocation(line: 262, column: 13, scope: !882)
!1020 = !DILocation(line: 262, column: 21, scope: !882, atomGroup: 43, atomRank: 1)
!1021 = distinct !DIAssignID()
!1022 = !DILocation(line: 264, column: 20, scope: !1023)
!1023 = distinct !DILexicalBlock(scope: !882, file: !679, line: 264, column: 17)
!1024 = !DILocation(line: 264, column: 25, scope: !1023)
!1025 = !DILocation(line: 264, column: 30, scope: !1023)
!1026 = !DILocation(line: 264, column: 33, scope: !1023, atomGroup: 44, atomRank: 1)
!1027 = distinct !DIAssignID()
!1028 = !DILocation(line: 268, column: 13, scope: !1029)
!1029 = distinct !DILexicalBlock(scope: !1030, file: !679, line: 266, column: 50)
!1030 = distinct !DILexicalBlock(scope: !1023, file: !679, line: 266, column: 24)
!1031 = !DILocation(line: 0, scope: !1023)
!1032 = !DILocation(line: 269, column: 13, scope: !882)
!1033 = !DILocation(line: 270, column: 13, scope: !882)
!1034 = !DILocation(line: 271, column: 9, scope: !883)
!1035 = !DILocation(line: 271, column: 9, scope: !882)
!1036 = !DILocation(line: 274, column: 30, scope: !886)
!1037 = !DILocation(line: 274, column: 26, scope: !886)
!1038 = !DILocation(line: 274, column: 9, scope: !886)
!1039 = !DILocation(line: 275, column: 32, scope: !886)
!1040 = !DILocation(line: 275, column: 17, scope: !886, atomGroup: 48, atomRank: 2)
!1041 = !DILocation(line: 276, column: 31, scope: !886)
!1042 = !DILocation(line: 276, column: 38, scope: !886)
!1043 = !DILocation(line: 276, column: 15, scope: !886)
!1044 = !DILocation(line: 276, column: 41, scope: !886, atomGroup: 49, atomRank: 2)
!1045 = !DILocation(line: 277, column: 17, scope: !886, atomGroup: 50, atomRank: 2)
!1046 = !DILocation(line: 278, column: 34, scope: !885, atomGroup: 51, atomRank: 2)
!1047 = !DILocation(line: 0, scope: !885)
!1048 = !DILocation(line: 278, column: 117, scope: !885)
!1049 = !DILocation(line: 279, column: 9, scope: !886)
!1050 = !DILocation(line: 280, column: 44, scope: !886)
!1051 = !DILocation(line: 280, column: 35, scope: !886)
!1052 = !DILocation(line: 0, scope: !873)
!1053 = !DILocation(line: 282, column: 22, scope: !850)
!1054 = !DILocation(line: 282, column: 19, scope: !850)
!1055 = !DILocation(line: 282, column: 5, scope: !850)
!1056 = !DILocation(line: 283, column: 26, scope: !850)
!1057 = !DILocation(line: 283, column: 23, scope: !850)
!1058 = !DILocation(line: 283, column: 5, scope: !850)
!1059 = !DILocation(line: 284, column: 8, scope: !850)
!1060 = !DILocation(line: 284, column: 13, scope: !850)
!1061 = !DILocation(line: 284, column: 13, scope: !850, atomGroup: 54, atomRank: 2)
!1062 = !DILocation(line: 284, column: 13, scope: !850, atomGroup: 54, atomRank: 1)
!1063 = !DILocation(line: 285, column: 1, scope: !850)
!1064 = !DILocation(line: 285, column: 1, scope: !850, atomGroup: 55, atomRank: 1)
!1065 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !679, file: !679, line: 88, type: !1066, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1066 = !DISubroutineType(types: !1067)
!1067 = !{null, !875}
!1068 = !DISubprogram(name: "Mtx_ScaleDiagUniform", scope: !679, file: !679, line: 93, type: !1069, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1069 = !DISubroutineType(types: !1070)
!1070 = !{null, !875, !875, !45}
!1071 = !DISubprogram(name: "EftObj_IsAnimPlaying", scope: !679, file: !679, line: 136, type: !1072, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1072 = !DISubroutineType(types: !1073)
!1073 = !{!9, !9}
!1074 = !DISubprogram(name: "EftObj_PlayAnim", scope: !679, file: !679, line: 135, type: !1075, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1075 = !DISubroutineType(types: !1076)
!1076 = !{null, !9, !9, !9}
!1077 = !DISubprogram(name: "Vec3_Clamp", scope: !679, file: !679, line: 95, type: !1078, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1078 = !DISubroutineType(types: !1079)
!1079 = !{null, !239, !239, !45, !45}
!1080 = !DISubprogram(name: "EftMath_WrapAngle", scope: !679, file: !679, line: 96, type: !1081, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1081 = !DISubroutineType(types: !1082)
!1082 = !{!45, !45}
!1083 = !DISubprogram(name: "Mathf_Asin", scope: !679, file: !679, line: 83, type: !1081, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1084 = !DISubprogram(name: "Mtx_RotateX", scope: !679, file: !679, line: 91, type: !1069, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1085 = !DISubprogram(name: "Port_atan2f", scope: !679, file: !679, line: 82, type: !1086, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1086 = !DISubroutineType(types: !1087)
!1087 = !{!46, !45, !45}
!1088 = !DISubprogram(name: "Mtx_RotateY", scope: !679, file: !679, line: 92, type: !1069, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1089 = !DISubprogram(name: "Mtx_MulVec4", scope: !679, file: !679, line: 89, type: !1090, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1090 = !DISubroutineType(types: !1091)
!1091 = !{null, !239, !875, !239}
!1092 = !DISubprogram(name: "Vec3_Add", scope: !679, file: !679, line: 86, type: !1093, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1093 = !DISubroutineType(types: !1094)
!1094 = !{null, !239, !239, !239}
!1095 = !DISubprogram(name: "Mtx_Translate", scope: !679, file: !679, line: 90, type: !1096, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1096 = !DISubroutineType(types: !1097)
!1097 = !{null, !875, !875, !239}
!1098 = !DISubprogram(name: "EftObj_SetMtx", scope: !679, file: !679, line: 137, type: !1099, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1099 = !DISubroutineType(types: !1100)
!1100 = !{null, !9, !875}
!1101 = distinct !DISubprogram(name: "EftBlastObj_TermModel", scope: !679, file: !679, line: 288, type: !697, scopeLine: 288, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1102, keyInstructions: true)
!1102 = !{!1103}
!1103 = !DILocalVariable(name: "task", arg: 1, scope: !1101, file: !679, line: 288, type: !286)
!1104 = !DILocation(line: 0, scope: !1101)
!1105 = !DILocation(line: 289, column: 58, scope: !1101)
!1106 = !DILocation(line: 289, column: 71, scope: !1101)
!1107 = !DILocation(line: 289, column: 20, scope: !1101)
!1108 = !DILocation(line: 289, column: 5, scope: !1101)
!1109 = !DILocation(line: 290, column: 1, scope: !1101, atomGroup: 1, atomRank: 1)
!1110 = !DISubprogram(name: "EftObj_Destroy", scope: !679, file: !679, line: 134, type: !1111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1111 = !DISubroutineType(types: !1112)
!1112 = !{null, !9}
!1113 = distinct !DISubprogram(name: "EftBlastObj_UpdateParts", scope: !679, file: !679, line: 297, type: !1114, scopeLine: 297, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1117, keyInstructions: true)
!1114 = !DISubroutineType(types: !1115)
!1115 = !{null, !9, !286, !1116, !9}
!1116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 64)
!1117 = !{!1118, !1119, !1120, !1121, !1122, !1123, !1124, !1125, !1130, !1133, !1134, !1135}
!1118 = !DILocalVariable(name: "objId", arg: 1, scope: !1113, file: !679, line: 297, type: !9)
!1119 = !DILocalVariable(name: "task", arg: 2, scope: !1113, file: !679, line: 297, type: !286)
!1120 = !DILocalVariable(name: "set", arg: 3, scope: !1113, file: !679, line: 297, type: !1116)
!1121 = !DILocalVariable(name: "reset", arg: 4, scope: !1113, file: !679, line: 297, type: !9)
!1122 = !DILocalVariable(name: "w", scope: !1113, file: !679, line: 298, type: !48)
!1123 = !DILocalVariable(name: "g", scope: !1113, file: !679, line: 299, type: !9)
!1124 = !DILocalVariable(name: "p", scope: !1113, file: !679, line: 300, type: !9)
!1125 = !DILocalVariable(name: "gd", scope: !1126, file: !679, line: 304, type: !109)
!1126 = distinct !DILexicalBlock(scope: !1127, file: !679, line: 303, column: 36)
!1127 = distinct !DILexicalBlock(scope: !1128, file: !679, line: 303, column: 13)
!1128 = distinct !DILexicalBlock(scope: !1129, file: !679, line: 302, column: 30)
!1129 = distinct !DILexicalBlock(scope: !1113, file: !679, line: 302, column: 5)
!1130 = !DILocalVariable(name: "idx", scope: !1131, file: !679, line: 307, type: !9)
!1131 = distinct !DILexicalBlock(scope: !1132, file: !679, line: 306, column: 45)
!1132 = distinct !DILexicalBlock(scope: !1126, file: !679, line: 306, column: 13)
!1133 = !DILocalVariable(name: "skip", scope: !1131, file: !679, line: 308, type: !9)
!1134 = !DILocalVariable(name: "i", scope: !1131, file: !679, line: 309, type: !9)
!1135 = !DILocalVariable(name: "f", scope: !1131, file: !679, line: 310, type: !9)
!1136 = !DILocation(line: 0, scope: !1113)
!1137 = !DILocation(line: 298, column: 44, scope: !1113)
!1138 = !DILocation(line: 298, column: 44, scope: !1113, atomGroup: 1, atomRank: 2)
!1139 = !DILocation(line: 302, column: 5, scope: !1113, atomGroup: 164, atomRank: 1)
!1140 = !DILocation(line: 303, column: 19, scope: !1127)
!1141 = !DILocation(line: 303, column: 13, scope: !1127)
!1142 = !DILocation(line: 303, column: 29, scope: !1127)
!1143 = !DILocation(line: 303, column: 24, scope: !1127)
!1144 = !DILocation(line: 303, column: 24, scope: !1127, atomGroup: 5, atomRank: 2)
!1145 = !DILocation(line: 303, column: 24, scope: !1127, atomGroup: 5, atomRank: 1)
!1146 = !DILocation(line: 304, column: 48, scope: !1126)
!1147 = !DILocation(line: 304, column: 60, scope: !1126, atomGroup: 6, atomRank: 2)
!1148 = !DILocation(line: 0, scope: !1126)
!1149 = !DILocation(line: 306, column: 33, scope: !1132)
!1150 = !DILocation(line: 306, column: 27, scope: !1132, atomGroup: 161, atomRank: 1)
!1151 = !DILocation(line: 306, column: 13, scope: !1126, atomGroup: 162, atomRank: 1)
!1152 = !DILocation(line: 0, scope: !1131)
!1153 = !DILocation(line: 312, column: 31, scope: !1154, atomGroup: 159, atomRank: 1)
!1154 = distinct !DILexicalBlock(scope: !1131, file: !679, line: 312, column: 17)
!1155 = !DILocation(line: 312, column: 17, scope: !1131, atomGroup: 160, atomRank: 1)
!1156 = !DILocation(line: 307, column: 39, scope: !1131)
!1157 = !DILocation(line: 307, column: 27, scope: !1131)
!1158 = !DILocation(line: 313, column: 49, scope: !1159)
!1159 = distinct !DILexicalBlock(scope: !1160, file: !679, line: 313, column: 25)
!1160 = distinct !DILexicalBlock(scope: !1154, file: !679, line: 312, column: 51)
!1161 = !DILocation(line: 313, column: 59, scope: !1159)
!1162 = !DILocation(line: 313, column: 46, scope: !1159, atomGroup: 15, atomRank: 2)
!1163 = !DILocation(line: 313, column: 46, scope: !1159, atomGroup: 15, atomRank: 1)
!1164 = !DILocation(line: 316, column: 41, scope: !1165)
!1165 = distinct !DILexicalBlock(scope: !1160, file: !679, line: 316, column: 25)
!1166 = !DILocation(line: 316, column: 25, scope: !1165)
!1167 = !DILocation(line: 316, column: 59, scope: !1165)
!1168 = !DILocation(line: 316, column: 46, scope: !1165, atomGroup: 17, atomRank: 2)
!1169 = !DILocation(line: 316, column: 46, scope: !1165, atomGroup: 17, atomRank: 1)
!1170 = !DILocation(line: 312, column: 47, scope: !1154, atomGroup: 23, atomRank: 2)
!1171 = !DILocation(line: 312, column: 31, scope: !1154, atomGroup: 13, atomRank: 1)
!1172 = !DILocation(line: 312, column: 17, scope: !1131, atomGroup: 14, atomRank: 1)
!1173 = distinct !{!1173, !1174, !1175}
!1174 = !DILocation(line: 312, column: 17, scope: !1131)
!1175 = !DILocation(line: 324, column: 17, scope: !1131)
!1176 = !DILocation(line: 328, column: 27, scope: !1177, atomGroup: 27, atomRank: 1)
!1177 = distinct !DILexicalBlock(scope: !1131, file: !679, line: 328, column: 21)
!1178 = !DILocation(line: 329, column: 80, scope: !1179)
!1179 = distinct !DILexicalBlock(scope: !1177, file: !679, line: 328, column: 33)
!1180 = !DILocation(line: 329, column: 86, scope: !1179)
!1181 = !DILocation(line: 330, column: 58, scope: !1179)
!1182 = !DILocation(line: 329, column: 25, scope: !1179, atomGroup: 28, atomRank: 2)
!1183 = !DILocation(line: 331, column: 17, scope: !1179)
!1184 = !DILocation(line: 332, column: 25, scope: !1185, atomGroup: 29, atomRank: 2)
!1185 = distinct !DILexicalBlock(scope: !1177, file: !679, line: 331, column: 24)
!1186 = !DILocation(line: 0, scope: !1177)
!1187 = !DILocation(line: 334, column: 23, scope: !1188, atomGroup: 30, atomRank: 2)
!1188 = distinct !DILexicalBlock(scope: !1131, file: !679, line: 334, column: 21)
!1189 = !DILocation(line: 334, column: 23, scope: !1188, atomGroup: 30, atomRank: 1)
!1190 = !DILocation(line: 335, column: 99, scope: !1191)
!1191 = distinct !DILexicalBlock(scope: !1188, file: !679, line: 334, column: 29)
!1192 = !DILocation(line: 335, column: 21, scope: !1191)
!1193 = !DILocation(line: 336, column: 17, scope: !1191)
!1194 = !DILocation(line: 306, column: 41, scope: !1132, atomGroup: 31, atomRank: 2)
!1195 = !DILocation(line: 306, column: 29, scope: !1132)
!1196 = !DILocation(line: 306, column: 27, scope: !1132, atomGroup: 8, atomRank: 1)
!1197 = !DILocation(line: 306, column: 13, scope: !1126, atomGroup: 9, atomRank: 1)
!1198 = distinct !{!1198, !1199, !1200}
!1199 = !DILocation(line: 306, column: 13, scope: !1126)
!1200 = !DILocation(line: 337, column: 13, scope: !1126)
!1201 = !DILocation(line: 302, column: 26, scope: !1129, atomGroup: 33, atomRank: 2)
!1202 = !DILocation(line: 302, column: 19, scope: !1129, atomGroup: 3, atomRank: 1)
!1203 = !DILocation(line: 302, column: 5, scope: !1113, atomGroup: 4, atomRank: 1)
!1204 = distinct !{!1204, !1205, !1206}
!1205 = !DILocation(line: 302, column: 5, scope: !1113)
!1206 = !DILocation(line: 339, column: 5, scope: !1113)
!1207 = !DILocation(line: 340, column: 1, scope: !1113, atomGroup: 35, atomRank: 1)
!1208 = !DISubprogram(name: "EftEmit_GetFlagsFromReq", scope: !679, file: !679, line: 123, type: !1209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1209 = !DISubroutineType(types: !1210)
!1210 = !{!9, !1116, !239, !9, !9, !9, !9, !9}
!1211 = !DISubprogram(name: "EftEmit_GetResetFlags", scope: !679, file: !679, line: 124, type: !1212, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1212 = !DISubroutineType(types: !1213)
!1213 = !{!9, !1116, !239, !9, !9}
!1214 = !DISubprogram(name: "EftEmit_SpawnOwn", scope: !679, file: !679, line: 125, type: !1215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1215 = !DISubroutineType(types: !1216)
!1216 = !{null, !1116, !239, !1217, !239, !239, !9, !9, !9, !45}
!1217 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 64)
!1218 = distinct !DISubprogram(name: "EftBlastObj_Init", scope: !679, file: !679, line: 357, type: !1219, scopeLine: 357, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1239, keyInstructions: true)
!1219 = !DISubroutineType(types: !1220)
!1220 = !{null, !286, !1221}
!1221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1222, size: 32)
!1222 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBlastObjArg", file: !14, line: 326, baseType: !1223)
!1223 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBlastObjArg", file: !14, line: 312, size: 416, elements: !1224)
!1224 = !{!1225, !1226, !1227, !1229, !1230, !1231, !1232, !1233, !1234, !1235, !1236, !1237, !1238}
!1225 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !1223, file: !14, line: 313, baseType: !53, size: 32)
!1226 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1223, file: !14, line: 314, baseType: !80, size: 32, offset: 32)
!1227 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !1223, file: !14, line: 315, baseType: !1228, size: 32, offset: 64)
!1228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 32)
!1229 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1223, file: !14, line: 316, baseType: !55, size: 32, offset: 96)
!1230 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !1223, file: !14, line: 317, baseType: !55, size: 32, offset: 128)
!1231 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !1223, file: !14, line: 318, baseType: !9, size: 32, offset: 160)
!1232 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1223, file: !14, line: 319, baseType: !9, size: 32, offset: 192)
!1233 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !1223, file: !14, line: 320, baseType: !9, size: 32, offset: 224)
!1234 = !DIDerivedType(tag: DW_TAG_member, name: "evtIdx", scope: !1223, file: !14, line: 321, baseType: !9, size: 32, offset: 256)
!1235 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !1223, file: !14, line: 322, baseType: !45, size: 32, offset: 288)
!1236 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !1223, file: !14, line: 323, baseType: !45, size: 32, offset: 320)
!1237 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !1223, file: !14, line: 324, baseType: !45, size: 32, offset: 352)
!1238 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !1223, file: !14, line: 325, baseType: !185, size: 32, offset: 384)
!1239 = !{!1240, !1241, !1242, !1243, !1244, !1245, !1248, !1250}
!1240 = !DILocalVariable(name: "task", arg: 1, scope: !1218, file: !679, line: 357, type: !286)
!1241 = !DILocalVariable(name: "arg", arg: 2, scope: !1218, file: !679, line: 357, type: !1221)
!1242 = !DILocalVariable(name: "w", scope: !1218, file: !679, line: 358, type: !48)
!1243 = !DILocalVariable(name: "src", scope: !1218, file: !679, line: 359, type: !53)
!1244 = !DILocalVariable(name: "slot", scope: !1218, file: !679, line: 360, type: !9)
!1245 = !DILocalVariable(name: "slots", scope: !1246, file: !679, line: 377, type: !1247)
!1246 = distinct !DILexicalBlock(scope: !1218, file: !679, line: 376, column: 5)
!1247 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 224, elements: !119)
!1248 = !DILocalVariable(name: "bits", scope: !1246, file: !679, line: 378, type: !1249)
!1249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, elements: !151)
!1250 = !DILocalVariable(name: "node", scope: !1251, file: !679, line: 383, type: !9)
!1251 = distinct !DILexicalBlock(scope: !1252, file: !679, line: 382, column: 24)
!1252 = distinct !DILexicalBlock(scope: !1246, file: !679, line: 382, column: 13)
!1253 = !DILocation(line: 0, scope: !1218)
!1254 = !DILocation(line: 358, column: 44, scope: !1218)
!1255 = !DILocation(line: 358, column: 44, scope: !1218, atomGroup: 1, atomRank: 2)
!1256 = !DILocation(line: 363, column: 12, scope: !1218)
!1257 = !DILocation(line: 363, column: 5, scope: !1218)
!1258 = !DILocation(line: 364, column: 19, scope: !1218)
!1259 = !DILocation(line: 364, column: 19, scope: !1218, atomGroup: 2, atomRank: 2)
!1260 = !DILocation(line: 364, column: 8, scope: !1218)
!1261 = !DILocation(line: 364, column: 12, scope: !1218, atomGroup: 2, atomRank: 1)
!1262 = !DILocation(line: 365, column: 25, scope: !1218, atomGroup: 3, atomRank: 2)
!1263 = !DILocation(line: 365, column: 12, scope: !1218, atomGroup: 3, atomRank: 1)
!1264 = !DILocation(line: 366, column: 22, scope: !1218)
!1265 = !DILocation(line: 366, column: 22, scope: !1218, atomGroup: 5, atomRank: 2)
!1266 = !DILocation(line: 366, column: 8, scope: !1218)
!1267 = !DILocation(line: 366, column: 15, scope: !1218, atomGroup: 5, atomRank: 1)
!1268 = !DILocation(line: 367, column: 22, scope: !1218)
!1269 = !DILocation(line: 367, column: 22, scope: !1218, atomGroup: 6, atomRank: 2)
!1270 = !DILocation(line: 367, column: 8, scope: !1218)
!1271 = !DILocation(line: 367, column: 15, scope: !1218, atomGroup: 6, atomRank: 1)
!1272 = !DILocation(line: 368, column: 21, scope: !1218)
!1273 = !DILocation(line: 368, column: 21, scope: !1218, atomGroup: 7, atomRank: 2)
!1274 = !DILocation(line: 368, column: 8, scope: !1218)
!1275 = !DILocation(line: 368, column: 14, scope: !1218, atomGroup: 7, atomRank: 1)
!1276 = !DILocation(line: 369, column: 21, scope: !1218)
!1277 = !DILocation(line: 369, column: 21, scope: !1218, atomGroup: 8, atomRank: 2)
!1278 = !DILocation(line: 369, column: 8, scope: !1218)
!1279 = !DILocation(line: 369, column: 14, scope: !1218, atomGroup: 8, atomRank: 1)
!1280 = !DILocation(line: 370, column: 20, scope: !1218)
!1281 = !DILocation(line: 370, column: 20, scope: !1218, atomGroup: 9, atomRank: 2)
!1282 = !DILocation(line: 370, column: 8, scope: !1218)
!1283 = !DILocation(line: 370, column: 13, scope: !1218, atomGroup: 9, atomRank: 1)
!1284 = !DILocation(line: 371, column: 24, scope: !1218)
!1285 = !DILocation(line: 371, column: 24, scope: !1218, atomGroup: 10, atomRank: 2)
!1286 = !DILocation(line: 371, column: 8, scope: !1218)
!1287 = !DILocation(line: 371, column: 17, scope: !1218, atomGroup: 10, atomRank: 1)
!1288 = !DILocation(line: 372, column: 21, scope: !1218)
!1289 = !DILocation(line: 372, column: 21, scope: !1218, atomGroup: 11, atomRank: 2)
!1290 = !DILocation(line: 372, column: 8, scope: !1218)
!1291 = !DILocation(line: 372, column: 14, scope: !1218, atomGroup: 11, atomRank: 1)
!1292 = !DILocation(line: 373, column: 27, scope: !1218)
!1293 = !DILocation(line: 373, column: 27, scope: !1218, atomGroup: 12, atomRank: 2)
!1294 = !DILocation(line: 373, column: 8, scope: !1218)
!1295 = !DILocation(line: 373, column: 20, scope: !1218, atomGroup: 12, atomRank: 1)
!1296 = !DILocation(line: 374, column: 27, scope: !1218)
!1297 = !DILocation(line: 374, column: 27, scope: !1218, atomGroup: 13, atomRank: 2)
!1298 = !DILocation(line: 374, column: 15, scope: !1218)
!1299 = !DILocation(line: 374, column: 20, scope: !1218, atomGroup: 13, atomRank: 1)
!1300 = !DILocation(line: 375, column: 8, scope: !1218)
!1301 = !DILocation(line: 375, column: 17, scope: !1218, atomGroup: 14, atomRank: 1)
!1302 = !DILocation(line: 380, column: 16, scope: !1246)
!1303 = !DILocation(line: 380, column: 16, scope: !1246, atomGroup: 17, atomRank: 2)
!1304 = !DILocation(line: 381, column: 12, scope: !1246)
!1305 = !DILocation(line: 381, column: 26, scope: !1246)
!1306 = !DILocation(line: 381, column: 20, scope: !1246, atomGroup: 18, atomRank: 1)
!1307 = !DILocation(line: 382, column: 18, scope: !1252, atomGroup: 19, atomRank: 2)
!1308 = !DILocation(line: 382, column: 18, scope: !1252, atomGroup: 19, atomRank: 1)
!1309 = !DILocation(line: 383, column: 49, scope: !1251)
!1310 = !DILocation(line: 383, column: 56, scope: !1251)
!1311 = !DILocation(line: 383, column: 24, scope: !1251, atomGroup: 20, atomRank: 2)
!1312 = !DILocation(line: 0, scope: !1251)
!1313 = !DILocation(line: 385, column: 22, scope: !1251)
!1314 = !DILocation(line: 385, column: 13, scope: !1251)
!1315 = !DILocation(line: 385, column: 36, scope: !1251, atomGroup: 21, atomRank: 1)
!1316 = !DILocation(line: 386, column: 40, scope: !1251)
!1317 = !DILocation(line: 386, column: 74, scope: !1251)
!1318 = !DILocation(line: 386, column: 53, scope: !1251)
!1319 = !DILocation(line: 386, column: 13, scope: !1251)
!1320 = !DILocation(line: 390, column: 12, scope: !1321)
!1321 = distinct !DILexicalBlock(scope: !1218, file: !679, line: 390, column: 9)
!1322 = !DILocation(line: 387, column: 9, scope: !1251)
!1323 = !DILocation(line: 389, column: 8, scope: !1218)
!1324 = !DILocation(line: 389, column: 14, scope: !1218)
!1325 = !DILocation(line: 389, column: 14, scope: !1218, atomGroup: 22, atomRank: 2)
!1326 = !DILocation(line: 389, column: 14, scope: !1218, atomGroup: 22, atomRank: 1)
!1327 = !DILocation(line: 390, column: 17, scope: !1321, atomGroup: 23, atomRank: 2)
!1328 = !DILocation(line: 390, column: 17, scope: !1321, atomGroup: 23, atomRank: 1)
!1329 = !DILocation(line: 391, column: 18, scope: !1330, atomGroup: 24, atomRank: 2)
!1330 = distinct !DILexicalBlock(scope: !1321, file: !679, line: 390, column: 27)
!1331 = !DILocation(line: 391, column: 18, scope: !1330, atomGroup: 24, atomRank: 1)
!1332 = !DILocation(line: 392, column: 31, scope: !1330, atomGroup: 25, atomRank: 2)
!1333 = !DILocation(line: 392, column: 12, scope: !1330)
!1334 = !DILocation(line: 392, column: 21, scope: !1330, atomGroup: 25, atomRank: 1)
!1335 = !DILocation(line: 393, column: 5, scope: !1330)
!1336 = !DILocation(line: 394, column: 19, scope: !1218, atomGroup: 26, atomRank: 2)
!1337 = !DILocation(line: 394, column: 8, scope: !1218)
!1338 = !DILocation(line: 394, column: 14, scope: !1218, atomGroup: 26, atomRank: 1)
!1339 = !DILocation(line: 395, column: 19, scope: !1218)
!1340 = !DILocation(line: 395, column: 15, scope: !1218)
!1341 = !DILocation(line: 395, column: 34, scope: !1218)
!1342 = !DILocation(line: 395, column: 31, scope: !1218)
!1343 = !DILocation(line: 395, column: 5, scope: !1218)
!1344 = !DILocation(line: 396, column: 24, scope: !1218)
!1345 = !DILocation(line: 396, column: 15, scope: !1218)
!1346 = !DILocation(line: 396, column: 5, scope: !1218)
!1347 = !DILocation(line: 397, column: 19, scope: !1218)
!1348 = !DILocation(line: 397, column: 15, scope: !1218)
!1349 = !DILocation(line: 397, column: 27, scope: !1218)
!1350 = !DILocation(line: 397, column: 24, scope: !1218)
!1351 = !DILocation(line: 397, column: 5, scope: !1218)
!1352 = !DILocation(line: 398, column: 32, scope: !1218)
!1353 = !DILocation(line: 398, column: 54, scope: !1218)
!1354 = !DILocation(line: 398, column: 45, scope: !1218)
!1355 = !DILocation(line: 398, column: 5, scope: !1218)
!1356 = !DILocation(line: 399, column: 25, scope: !1218)
!1357 = !DILocation(line: 399, column: 16, scope: !1218)
!1358 = !DILocation(line: 399, column: 42, scope: !1218)
!1359 = !DILocation(line: 399, column: 5, scope: !1218)
!1360 = !DILocation(line: 400, column: 8, scope: !1218)
!1361 = !DILocation(line: 400, column: 14, scope: !1218, atomGroup: 27, atomRank: 1)
!1362 = !DILocation(line: 401, column: 26, scope: !1218)
!1363 = !DILocation(line: 401, column: 23, scope: !1218)
!1364 = !DILocation(line: 401, column: 34, scope: !1218)
!1365 = !DILocation(line: 401, column: 31, scope: !1218)
!1366 = !DILocation(line: 401, column: 5, scope: !1218)
!1367 = !DILocation(line: 402, column: 14, scope: !1368)
!1368 = distinct !DILexicalBlock(scope: !1218, file: !679, line: 402, column: 9)
!1369 = !DILocation(line: 402, column: 20, scope: !1368, atomGroup: 28, atomRank: 2)
!1370 = !DILocation(line: 402, column: 20, scope: !1368, atomGroup: 28, atomRank: 1)
!1371 = !DILocation(line: 403, column: 18, scope: !1372)
!1372 = distinct !DILexicalBlock(scope: !1368, file: !679, line: 402, column: 26)
!1373 = !DILocation(line: 403, column: 18, scope: !1372, atomGroup: 29, atomRank: 2)
!1374 = !DILocation(line: 403, column: 18, scope: !1372, atomGroup: 29, atomRank: 1)
!1375 = !DILocation(line: 404, column: 30, scope: !1372, atomGroup: 30, atomRank: 2)
!1376 = !DILocation(line: 404, column: 12, scope: !1372)
!1377 = !DILocation(line: 404, column: 23, scope: !1372, atomGroup: 30, atomRank: 1)
!1378 = !DILocation(line: 0, scope: !819, inlinedAt: !1379)
!1379 = distinct !DILocation(line: 405, column: 9, scope: !1372)
!1380 = !DILocation(line: 191, column: 82, scope: !819, inlinedAt: !1379)
!1381 = !DILocation(line: 191, column: 89, scope: !819, inlinedAt: !1379, atomGroup: 1, atomRank: 2)
!1382 = !DILocation(line: 193, column: 31, scope: !819, inlinedAt: !1379)
!1383 = !DILocation(line: 193, column: 28, scope: !819, inlinedAt: !1379)
!1384 = !DILocation(line: 193, column: 39, scope: !819, inlinedAt: !1379)
!1385 = !DILocation(line: 193, column: 36, scope: !819, inlinedAt: !1379)
!1386 = !DILocation(line: 193, column: 14, scope: !819, inlinedAt: !1379, atomGroup: 2, atomRank: 3)
!1387 = !DILocation(line: 193, column: 14, scope: !819, inlinedAt: !1379, atomGroup: 2, atomRank: 2)
!1388 = !DILocation(line: 193, column: 8, scope: !819, inlinedAt: !1379)
!1389 = !DILocation(line: 193, column: 12, scope: !819, inlinedAt: !1379, atomGroup: 2, atomRank: 1)
!1390 = !DILocation(line: 194, column: 8, scope: !819, inlinedAt: !1379)
!1391 = !DILocation(line: 194, column: 13, scope: !819, inlinedAt: !1379, atomGroup: 3, atomRank: 1)
!1392 = !DILocation(line: 195, column: 23, scope: !819, inlinedAt: !1379)
!1393 = !DILocation(line: 195, column: 5, scope: !819, inlinedAt: !1379)
!1394 = !DILocation(line: 196, column: 19, scope: !819, inlinedAt: !1379)
!1395 = !DILocation(line: 196, column: 16, scope: !819, inlinedAt: !1379)
!1396 = !DILocation(line: 196, column: 5, scope: !819, inlinedAt: !1379)
!1397 = !DILocation(line: 406, column: 5, scope: !1372)
!1398 = !DILocation(line: 407, column: 38, scope: !1218)
!1399 = !DILocation(line: 407, column: 44, scope: !1218, atomGroup: 31, atomRank: 2)
!1400 = !DILocation(line: 407, column: 32, scope: !1218, atomGroup: 31, atomRank: 1)
!1401 = !DILocation(line: 407, column: 82, scope: !1218)
!1402 = !DILocation(line: 407, column: 84, scope: !1218, atomGroup: 32, atomRank: 2)
!1403 = !DILocation(line: 407, column: 59, scope: !1218, atomGroup: 32, atomRank: 1)
!1404 = !DILocation(line: 407, column: 118, scope: !1218)
!1405 = !DILocation(line: 407, column: 59, scope: !1218)
!1406 = !DILocation(line: 407, column: 32, scope: !1218)
!1407 = !DILocation(line: 407, column: 5, scope: !1218)
!1408 = !DILocalVariable(name: "task", arg: 1, scope: !1409, file: !201, line: 14, type: !286)
!1409 = distinct !DISubprogram(name: "big_shot_register", scope: !201, file: !201, line: 14, type: !697, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1410, keyInstructions: true)
!1410 = !{!1408, !1411, !1412, !1413}
!1411 = !DILocalVariable(name: "i", scope: !1409, file: !201, line: 15, type: !10)
!1412 = !DILocalVariable(name: "b", scope: !1409, file: !201, line: 15, type: !284)
!1413 = !DILocalVariable(name: "w", scope: !1409, file: !201, line: 15, type: !308)
!1414 = !DILocation(line: 0, scope: !1409, inlinedAt: !1415)
!1415 = distinct !DILocation(line: 409, column: 5, scope: !1218)
!1416 = !DILocation(line: 15, column: 87, scope: !1409, inlinedAt: !1415, atomGroup: 1, atomRank: 3)
!1417 = !DILocation(line: 15, column: 81, scope: !1409, inlinedAt: !1415, atomGroup: 1, atomRank: 2)
!1418 = !DILocation(line: 16, column: 9, scope: !1419, inlinedAt: !1415)
!1419 = distinct !DILexicalBlock(scope: !1409, file: !201, line: 16, column: 8)
!1420 = !DILocation(line: 16, column: 9, scope: !1419, inlinedAt: !1415, atomGroup: 2, atomRank: 2)
!1421 = !DILocation(line: 16, column: 8, scope: !1419, inlinedAt: !1415, atomGroup: 2, atomRank: 1)
!1422 = !DILocation(line: 0, scope: !312, inlinedAt: !1423)
!1423 = distinct !DILocation(line: 17, column: 7, scope: !1409, inlinedAt: !1415)
!1424 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !1423, atomGroup: 75, atomRank: 1)
!1425 = !DILocation(line: 13, column: 72, scope: !321, inlinedAt: !1423)
!1426 = !DILocation(line: 13, column: 84, scope: !321, inlinedAt: !1423)
!1427 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1423, atomGroup: 276, atomRank: 2)
!1428 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1423, atomGroup: 276, atomRank: 1)
!1429 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1423, atomGroup: 280, atomRank: 2)
!1430 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1423, atomGroup: 280, atomRank: 1)
!1431 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1423, atomGroup: 284, atomRank: 2)
!1432 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1423, atomGroup: 284, atomRank: 1)
!1433 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1423, atomGroup: 288, atomRank: 2)
!1434 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1423, atomGroup: 288, atomRank: 1)
!1435 = !DILocation(line: 13, column: 66, scope: !322, inlinedAt: !1423, atomGroup: 289, atomRank: 2)
!1436 = !DILocation(line: 13, column: 61, scope: !322, inlinedAt: !1423, atomGroup: 290, atomRank: 1)
!1437 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !1423, atomGroup: 291, atomRank: 1)
!1438 = distinct !{!1438, !1439, !1440}
!1439 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !1423)
!1440 = !DILocation(line: 13, column: 117, scope: !312, inlinedAt: !1423)
!1441 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1423, atomGroup: 4, atomRank: 2)
!1442 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1423, atomGroup: 4, atomRank: 1)
!1443 = !DILocation(line: 17, column: 48, scope: !1444, inlinedAt: !1415)
!1444 = distinct !DILexicalBlock(scope: !1445, file: !201, line: 17, column: 34)
!1445 = distinct !DILexicalBlock(scope: !1446, file: !201, line: 17, column: 33)
!1446 = distinct !DILexicalBlock(scope: !1409, file: !201, line: 17, column: 30)
!1447 = !DILocation(line: 17, column: 60, scope: !1444, inlinedAt: !1415)
!1448 = !DILocation(line: 17, column: 46, scope: !1444, inlinedAt: !1415)
!1449 = !DILocation(line: 17, column: 34, scope: !1445, inlinedAt: !1415, atomGroup: 8, atomRank: 1)
!1450 = !DILocation(line: 17, column: 66, scope: !1444, inlinedAt: !1415, atomGroup: 9, atomRank: 2)
!1451 = !DILocation(line: 17, column: 34, scope: !1445, inlinedAt: !1415, atomGroup: 292, atomRank: 1)
!1452 = !DILocation(line: 17, column: 66, scope: !1444, inlinedAt: !1415, atomGroup: 293, atomRank: 2)
!1453 = !DILocation(line: 17, column: 34, scope: !1445, inlinedAt: !1415, atomGroup: 295, atomRank: 1)
!1454 = !DILocation(line: 17, column: 66, scope: !1444, inlinedAt: !1415, atomGroup: 296, atomRank: 2)
!1455 = !DILocation(line: 17, column: 34, scope: !1445, inlinedAt: !1415, atomGroup: 298, atomRank: 1)
!1456 = !DILocation(line: 17, column: 66, scope: !1444, inlinedAt: !1415, atomGroup: 299, atomRank: 2)
!1457 = !DILocation(line: 17, column: 34, scope: !1445, inlinedAt: !1415, atomGroup: 301, atomRank: 1)
!1458 = !DILocation(line: 17, column: 66, scope: !1444, inlinedAt: !1415, atomGroup: 302, atomRank: 2)
!1459 = !DILocation(line: 17, column: 43, scope: !1444, inlinedAt: !1415, atomGroup: 303, atomRank: 2)
!1460 = !DILocation(line: 17, column: 46, scope: !1444, inlinedAt: !1415, atomGroup: 303, atomRank: 1)
!1461 = distinct !{!1461, !1462, !1463}
!1462 = !DILocation(line: 17, column: 34, scope: !1445, inlinedAt: !1415)
!1463 = !DILocation(line: 17, column: 69, scope: !1445, inlinedAt: !1415)
!1464 = !DILocation(line: 17, column: 89, scope: !1445, inlinedAt: !1415)
!1465 = !DILocation(line: 17, column: 89, scope: !1445, inlinedAt: !1415, atomGroup: 13, atomRank: 2)
!1466 = !DILocation(line: 17, column: 101, scope: !1445, inlinedAt: !1415)
!1467 = !DILocation(line: 18, column: 5, scope: !1409, inlinedAt: !1415)
!1468 = !DILocation(line: 17, scope: !1409, inlinedAt: !1415, atomGroup: 4, atomRank: 1)
!1469 = !DILocation(line: 18, column: 35, scope: !1409, inlinedAt: !1415, atomGroup: 14, atomRank: 1)
!1470 = !DILocation(line: 18, column: 54, scope: !1409, inlinedAt: !1415, atomGroup: 15, atomRank: 2)
!1471 = !DILocation(line: 18, column: 49, scope: !1409, inlinedAt: !1415)
!1472 = !DILocation(line: 18, column: 53, scope: !1409, inlinedAt: !1415, atomGroup: 15, atomRank: 1)
!1473 = !DILocation(line: 18, column: 81, scope: !1409, inlinedAt: !1415, atomGroup: 16, atomRank: 3)
!1474 = !DILocation(line: 18, column: 73, scope: !1409, inlinedAt: !1415, atomGroup: 16, atomRank: 2)
!1475 = !DILocation(line: 18, column: 64, scope: !1409, inlinedAt: !1415)
!1476 = !DILocation(line: 18, column: 72, scope: !1409, inlinedAt: !1415, atomGroup: 16, atomRank: 1)
!1477 = !DILocation(line: 18, column: 94, scope: !1409, inlinedAt: !1415, atomGroup: 17, atomRank: 2)
!1478 = !DILocation(line: 18, column: 88, scope: !1409, inlinedAt: !1415)
!1479 = !DILocation(line: 18, column: 93, scope: !1409, inlinedAt: !1415, atomGroup: 17, atomRank: 1)
!1480 = !DILocation(line: 19, column: 1, scope: !1409, inlinedAt: !1415)
!1481 = !DILocation(line: 411, column: 1, scope: !1218, atomGroup: 33, atomRank: 1)
!1482 = !DISubprogram(name: "memset", scope: !679, file: !679, line: 81, type: !1483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1483 = !DISubroutineType(types: !1484)
!1484 = !{!239, !239, !9, !5}
!1485 = !DISubprogram(name: "EftShot_GetAttrKind", scope: !679, file: !679, line: 120, type: !1486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1486 = !DISubroutineType(types: !1487)
!1487 = !{!9, !9, !1488}
!1488 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !1489)
!1489 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!1490 = !DISubprogram(name: "Vec3_Scale", scope: !679, file: !679, line: 87, type: !813, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1491 = !DISubprogram(name: "EftEmit_InitState", scope: !679, file: !679, line: 121, type: !1492, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1492 = !DISubroutineType(types: !1493)
!1493 = !{null, !1116, !239}
!1494 = !DISubprogram(name: "BtlTask_SetOwnerTag", scope: !679, file: !679, line: 106, type: !1495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1495 = !DISubroutineType(types: !1496)
!1496 = !{null, !286, !9}
!1497 = distinct !DISubprogram(name: "EftBlastObj_Term", scope: !679, file: !679, line: 414, type: !697, scopeLine: 414, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1498, keyInstructions: true)
!1498 = !{!1499, !1500}
!1499 = !DILocalVariable(name: "task", arg: 1, scope: !1497, file: !679, line: 414, type: !286)
!1500 = !DILocalVariable(name: "w", scope: !1497, file: !679, line: 418, type: !48)
!1501 = !DILocation(line: 0, scope: !1497)
!1502 = !DILocalVariable(name: "task", arg: 1, scope: !1503, file: !201, line: 88, type: !239)
!1503 = distinct !DISubprogram(name: "big_shot_forget", scope: !201, file: !201, line: 88, type: !1504, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1506, keyInstructions: true)
!1504 = !DISubroutineType(types: !1505)
!1505 = !{null, !239}
!1506 = !{!1502, !1507}
!1507 = !DILocalVariable(name: "b", scope: !1503, file: !201, line: 88, type: !284)
!1508 = !DILocation(line: 0, scope: !1503, inlinedAt: !1509)
!1509 = distinct !DILocation(line: 416, column: 5, scope: !1497)
!1510 = !DILocation(line: 0, scope: !312, inlinedAt: !1511)
!1511 = distinct !DILocation(line: 88, column: 56, scope: !1503, inlinedAt: !1509)
!1512 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !1511, atomGroup: 75, atomRank: 1)
!1513 = !DILocation(line: 13, column: 72, scope: !321, inlinedAt: !1511)
!1514 = !DILocation(line: 13, column: 84, scope: !321, inlinedAt: !1511)
!1515 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1511, atomGroup: 304, atomRank: 2)
!1516 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1511, atomGroup: 304, atomRank: 1)
!1517 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1511, atomGroup: 308, atomRank: 2)
!1518 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1511, atomGroup: 308, atomRank: 1)
!1519 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1511, atomGroup: 312, atomRank: 2)
!1520 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1511, atomGroup: 312, atomRank: 1)
!1521 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1511, atomGroup: 316, atomRank: 2)
!1522 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1511, atomGroup: 316, atomRank: 1)
!1523 = !DILocation(line: 13, column: 66, scope: !322, inlinedAt: !1511, atomGroup: 317, atomRank: 2)
!1524 = !DILocation(line: 13, column: 61, scope: !322, inlinedAt: !1511, atomGroup: 318, atomRank: 1)
!1525 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !1511, atomGroup: 319, atomRank: 1)
!1526 = distinct !{!1526, !1527, !1528}
!1527 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !1511)
!1528 = !DILocation(line: 13, column: 117, scope: !312, inlinedAt: !1511)
!1529 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1511, atomGroup: 4, atomRank: 2)
!1530 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1511, atomGroup: 4, atomRank: 1)
!1531 = !DILocation(line: 88, column: 88, scope: !1532, inlinedAt: !1509, atomGroup: 3, atomRank: 1)
!1532 = distinct !DILexicalBlock(scope: !1503, file: !201, line: 88, column: 79)
!1533 = !DILocation(line: 88, column: 81, scope: !1532, inlinedAt: !1509)
!1534 = !DILocation(line: 418, column: 44, scope: !1497)
!1535 = !DILocation(line: 418, column: 44, scope: !1497, atomGroup: 1, atomRank: 2)
!1536 = !DILocation(line: 420, column: 12, scope: !1537)
!1537 = distinct !DILexicalBlock(scope: !1497, file: !679, line: 420, column: 9)
!1538 = !DILocation(line: 420, column: 18, scope: !1537)
!1539 = !DILocation(line: 420, column: 18, scope: !1537, atomGroup: 2, atomRank: 2)
!1540 = !DILocation(line: 420, column: 18, scope: !1537, atomGroup: 2, atomRank: 1)
!1541 = !DILocation(line: 0, scope: !1101, inlinedAt: !1542)
!1542 = distinct !DILocation(line: 421, column: 9, scope: !1543)
!1543 = distinct !DILexicalBlock(scope: !1537, file: !679, line: 420, column: 28)
!1544 = !DILocation(line: 289, column: 71, scope: !1101, inlinedAt: !1542)
!1545 = !DILocation(line: 289, column: 20, scope: !1101, inlinedAt: !1542)
!1546 = !DILocation(line: 289, column: 5, scope: !1101, inlinedAt: !1542)
!1547 = !DILocation(line: 422, column: 5, scope: !1543)
!1548 = !DILocation(line: 423, column: 26, scope: !1497)
!1549 = !DILocation(line: 423, column: 23, scope: !1497)
!1550 = !DILocation(line: 423, column: 34, scope: !1497)
!1551 = !DILocation(line: 423, column: 31, scope: !1497)
!1552 = !DILocation(line: 423, column: 5, scope: !1497)
!1553 = !DILocation(line: 424, column: 14, scope: !1497, atomGroup: 3, atomRank: 1)
!1554 = !DILocation(line: 425, column: 1, scope: !1497, atomGroup: 4, atomRank: 1)
!1555 = !DISubprogram(name: "EftEmit_TermState", scope: !679, file: !679, line: 122, type: !1492, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1556 = distinct !DISubprogram(name: "EftBlastObj_Update", scope: !679, file: !679, line: 428, type: !697, scopeLine: 428, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1557, keyInstructions: true)
!1557 = !{!1558, !1559, !1560}
!1558 = !DILocalVariable(name: "task", arg: 1, scope: !1556, file: !679, line: 428, type: !286)
!1559 = !DILocalVariable(name: "w", scope: !1556, file: !679, line: 432, type: !48)
!1560 = !DILocalVariable(name: "src", scope: !1556, file: !679, line: 433, type: !53)
!1561 = !DILocation(line: 0, scope: !1556)
!1562 = !DILocalVariable(name: "task", arg: 1, scope: !1563, file: !201, line: 55, type: !286)
!1563 = distinct !DISubprogram(name: "big_shot_step", scope: !201, file: !201, line: 55, type: !1564, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1566, keyInstructions: true)
!1564 = !DISubroutineType(types: !1565)
!1565 = !{!10, !286}
!1566 = !{!1562, !1567, !1568, !1569, !1570, !1571}
!1567 = !DILocalVariable(name: "b", scope: !1563, file: !201, line: 56, type: !284)
!1568 = !DILocalVariable(name: "w", scope: !1563, file: !201, line: 56, type: !308)
!1569 = !DILocalVariable(name: "original", scope: !1563, file: !201, line: 56, type: !12)
!1570 = !DILocalVariable(name: "i", scope: !1563, file: !201, line: 56, type: !10)
!1571 = !DILocalVariable(name: "j", scope: !1563, file: !201, line: 56, type: !10)
!1572 = !DILocation(line: 0, scope: !1563, inlinedAt: !1573)
!1573 = distinct !DILocation(line: 430, column: 8, scope: !1574)
!1574 = distinct !DILexicalBlock(scope: !1556, file: !679, line: 430, column: 8)
!1575 = !DILocation(line: 0, scope: !312, inlinedAt: !1576)
!1576 = distinct !DILocation(line: 56, column: 20, scope: !1563, inlinedAt: !1573)
!1577 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !1576, atomGroup: 75, atomRank: 1)
!1578 = !DILocation(line: 13, column: 72, scope: !321, inlinedAt: !1576)
!1579 = !DILocation(line: 13, column: 84, scope: !321, inlinedAt: !1576)
!1580 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1576, atomGroup: 320, atomRank: 2)
!1581 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1576, atomGroup: 320, atomRank: 1)
!1582 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1576, atomGroup: 324, atomRank: 2)
!1583 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1576, atomGroup: 324, atomRank: 1)
!1584 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1576, atomGroup: 328, atomRank: 2)
!1585 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1576, atomGroup: 328, atomRank: 1)
!1586 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1576, atomGroup: 332, atomRank: 2)
!1587 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1576, atomGroup: 332, atomRank: 1)
!1588 = !DILocation(line: 13, column: 66, scope: !322, inlinedAt: !1576, atomGroup: 333, atomRank: 2)
!1589 = !DILocation(line: 13, column: 61, scope: !322, inlinedAt: !1576, atomGroup: 334, atomRank: 1)
!1590 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !1576, atomGroup: 335, atomRank: 1)
!1591 = distinct !{!1591, !1592, !1593}
!1592 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !1576)
!1593 = !DILocation(line: 13, column: 117, scope: !312, inlinedAt: !1576)
!1594 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1576, atomGroup: 4, atomRank: 2)
!1595 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1576, atomGroup: 4, atomRank: 1)
!1596 = !DILocation(line: 56, column: 61, scope: !1563, inlinedAt: !1573)
!1597 = !DILocation(line: 56, column: 61, scope: !1563, inlinedAt: !1573, atomGroup: 2, atomRank: 3)
!1598 = !DILocation(line: 56, column: 55, scope: !1563, inlinedAt: !1573, atomGroup: 2, atomRank: 2)
!1599 = !DILocation(line: 57, column: 16, scope: !1600, inlinedAt: !1573)
!1600 = distinct !DILexicalBlock(scope: !1563, file: !201, line: 57, column: 8)
!1601 = !DILocation(line: 57, column: 13, scope: !1600, inlinedAt: !1573, atomGroup: 4, atomRank: 2)
!1602 = !DILocation(line: 57, column: 10, scope: !1600, inlinedAt: !1573, atomGroup: 4, atomRank: 1)
!1603 = !DILocation(line: 58, column: 11, scope: !1604, inlinedAt: !1573)
!1604 = distinct !DILexicalBlock(scope: !1563, file: !201, line: 58, column: 8)
!1605 = !DILocation(line: 58, column: 18, scope: !1604, inlinedAt: !1573)
!1606 = !DILocation(line: 58, column: 16, scope: !1604, inlinedAt: !1573, atomGroup: 6, atomRank: 2)
!1607 = !DILocation(line: 58, column: 16, scope: !1604, inlinedAt: !1573, atomGroup: 6, atomRank: 1)
!1608 = !DILocation(line: 58, column: 33, scope: !1609, inlinedAt: !1573)
!1609 = distinct !DILexicalBlock(scope: !1604, file: !201, line: 58, column: 32)
!1610 = !DILocation(line: 58, column: 55, scope: !1609, inlinedAt: !1573, atomGroup: 7, atomRank: 1)
!1611 = !DILocation(line: 59, column: 34, scope: !1612, inlinedAt: !1573)
!1612 = distinct !DILexicalBlock(scope: !1563, file: !201, line: 59, column: 8)
!1613 = !DILocation(line: 59, column: 39, scope: !1612, inlinedAt: !1573)
!1614 = !DILocation(line: 59, column: 8, scope: !1612, inlinedAt: !1573)
!1615 = !DILocation(line: 59, column: 8, scope: !1612, inlinedAt: !1573, atomGroup: 8, atomRank: 2)
!1616 = !DILocation(line: 59, column: 8, scope: !1612, inlinedAt: !1573, atomGroup: 8, atomRank: 1)
!1617 = !DILocation(line: 60, column: 27, scope: !1563, inlinedAt: !1573)
!1618 = !DILocation(line: 60, column: 27, scope: !1563, inlinedAt: !1573, atomGroup: 10, atomRank: 4)
!1619 = !DILocation(line: 60, column: 14, scope: !1563, inlinedAt: !1573, atomGroup: 10, atomRank: 3)
!1620 = !DILocation(line: 60, column: 14, scope: !1563, inlinedAt: !1573, atomGroup: 10, atomRank: 2)
!1621 = !DILocation(line: 63, column: 8, scope: !1563, inlinedAt: !1573)
!1622 = !DILocation(line: 63, column: 13, scope: !1563, inlinedAt: !1573)
!1623 = !DILocation(line: 63, column: 13, scope: !1563, inlinedAt: !1573, atomGroup: 11, atomRank: 2)
!1624 = !DILocation(line: 63, column: 13, scope: !1563, inlinedAt: !1573, atomGroup: 11, atomRank: 1)
!1625 = !DILocation(line: 64, column: 19, scope: !1563, inlinedAt: !1573)
!1626 = !DILocation(line: 64, column: 27, scope: !1563, inlinedAt: !1573)
!1627 = !DILocation(line: 64, column: 5, scope: !1563, inlinedAt: !1573)
!1628 = !DILocation(line: 64, column: 40, scope: !1563, inlinedAt: !1573)
!1629 = !DILocation(line: 64, column: 53, scope: !1563, inlinedAt: !1573)
!1630 = !DILocation(line: 64, column: 53, scope: !1563, inlinedAt: !1573, atomGroup: 12, atomRank: 1)
!1631 = !DILocation(line: 65, column: 12, scope: !1632, inlinedAt: !1573)
!1632 = distinct !DILexicalBlock(scope: !1563, file: !201, line: 65, column: 8)
!1633 = !DILocation(line: 65, column: 9, scope: !1632, inlinedAt: !1573, atomGroup: 13, atomRank: 2)
!1634 = !DILocation(line: 65, column: 8, scope: !1632, inlinedAt: !1573, atomGroup: 13, atomRank: 1)
!1635 = !DILocation(line: 66, column: 15, scope: !1636, inlinedAt: !1573)
!1636 = distinct !DILexicalBlock(scope: !1637, file: !201, line: 66, column: 12)
!1637 = distinct !DILexicalBlock(scope: !1632, file: !201, line: 65, column: 19)
!1638 = !DILocation(line: 66, column: 19, scope: !1636, inlinedAt: !1573, atomGroup: 14, atomRank: 2)
!1639 = !DILocation(line: 66, column: 19, scope: !1636, inlinedAt: !1573, atomGroup: 14, atomRank: 1)
!1640 = !DILocation(line: 66, column: 67, scope: !1636, inlinedAt: !1573)
!1641 = !DILocation(line: 66, column: 72, scope: !1636, inlinedAt: !1573)
!1642 = !DILocation(line: 66, column: 81, scope: !1636, inlinedAt: !1573)
!1643 = !DILocation(line: 66, column: 95, scope: !1636, inlinedAt: !1573)
!1644 = !DILocation(line: 66, column: 100, scope: !1636, inlinedAt: !1573)
!1645 = !DILocation(line: 66, column: 106, scope: !1636, inlinedAt: !1573, atomGroup: 15, atomRank: 2)
!1646 = !DILocation(line: 66, column: 87, scope: !1636, inlinedAt: !1573, atomGroup: 15, atomRank: 1)
!1647 = !DILocation(line: 66, column: 23, scope: !1636, inlinedAt: !1573)
!1648 = !DILocation(line: 67, column: 9, scope: !1637, inlinedAt: !1573)
!1649 = !DILocation(line: 68, column: 30, scope: !1637, inlinedAt: !1573)
!1650 = !DILocation(line: 68, column: 35, scope: !1637, inlinedAt: !1573)
!1651 = !DILocation(line: 68, column: 31, scope: !1637, inlinedAt: !1573, atomGroup: 16, atomRank: 2)
!1652 = !DILocation(line: 68, column: 17, scope: !1637, inlinedAt: !1573)
!1653 = !DILocation(line: 68, column: 22, scope: !1637, inlinedAt: !1573, atomGroup: 16, atomRank: 1)
!1654 = !DILocation(line: 68, column: 62, scope: !1637, inlinedAt: !1573)
!1655 = !DILocation(line: 68, column: 63, scope: !1637, inlinedAt: !1573, atomGroup: 17, atomRank: 2)
!1656 = !DILocation(line: 68, column: 53, scope: !1637, inlinedAt: !1573)
!1657 = !DILocation(line: 68, column: 54, scope: !1637, inlinedAt: !1573, atomGroup: 17, atomRank: 1)
!1658 = !DILocation(line: 68, column: 94, scope: !1637, inlinedAt: !1573)
!1659 = !DILocation(line: 68, column: 95, scope: !1637, inlinedAt: !1573, atomGroup: 18, atomRank: 2)
!1660 = !DILocation(line: 68, column: 85, scope: !1637, inlinedAt: !1573)
!1661 = !DILocation(line: 68, column: 86, scope: !1637, inlinedAt: !1573, atomGroup: 18, atomRank: 1)
!1662 = !DILocation(line: 69, column: 9, scope: !1637, inlinedAt: !1573)
!1663 = !DILocation(line: 70, column: 17, scope: !1664, inlinedAt: !1573)
!1664 = distinct !DILexicalBlock(scope: !1637, file: !201, line: 70, column: 12)
!1665 = !DILocation(line: 70, column: 12, scope: !1664, inlinedAt: !1573)
!1666 = !DILocation(line: 70, column: 12, scope: !1664, inlinedAt: !1573, atomGroup: 19, atomRank: 2)
!1667 = !DILocation(line: 70, column: 12, scope: !1664, inlinedAt: !1573, atomGroup: 19, atomRank: 1)
!1668 = !DILocation(line: 70, column: 25, scope: !1664, inlinedAt: !1573)
!1669 = !DILocation(line: 70, column: 20, scope: !1664, inlinedAt: !1573, atomGroup: 20, atomRank: 2)
!1670 = !DILocation(line: 70, column: 20, scope: !1664, inlinedAt: !1573, atomGroup: 20, atomRank: 1)
!1671 = !DILocation(line: 70, column: 40, scope: !1664, inlinedAt: !1573, atomGroup: 21, atomRank: 1)
!1672 = !DILocation(line: 70, column: 31, scope: !1664, inlinedAt: !1573)
!1673 = !DILocation(line: 72, column: 55, scope: !1674, inlinedAt: !1573)
!1674 = distinct !DILexicalBlock(scope: !1675, file: !201, line: 72, column: 22)
!1675 = distinct !DILexicalBlock(scope: !1676, file: !201, line: 72, column: 21)
!1676 = distinct !DILexicalBlock(scope: !1563, file: !201, line: 72, column: 5)
!1677 = !DILocation(line: 72, column: 67, scope: !1674, inlinedAt: !1573, atomGroup: 28, atomRank: 1)
!1678 = !DILocation(line: 72, column: 67, scope: !1674, inlinedAt: !1573, atomGroup: 178, atomRank: 1)
!1679 = !DILocation(line: 72, column: 85, scope: !1675, inlinedAt: !1573)
!1680 = !DILocation(line: 72, column: 97, scope: !1675, inlinedAt: !1573, atomGroup: 31, atomRank: 1)
!1681 = !DILocation(line: 72, column: 67, scope: !1674, inlinedAt: !1573, atomGroup: 183, atomRank: 1)
!1682 = !DILocation(line: 72, column: 67, scope: !1674, inlinedAt: !1573, atomGroup: 184, atomRank: 1)
!1683 = !DILocation(line: 72, column: 97, scope: !1675, inlinedAt: !1573, atomGroup: 185, atomRank: 1)
!1684 = !DILocation(line: 72, column: 67, scope: !1674, inlinedAt: !1573, atomGroup: 190, atomRank: 1)
!1685 = !DILocation(line: 72, column: 67, scope: !1674, inlinedAt: !1573, atomGroup: 191, atomRank: 1)
!1686 = !DILocation(line: 72, column: 97, scope: !1675, inlinedAt: !1573, atomGroup: 192, atomRank: 1)
!1687 = !DILocation(line: 72, column: 67, scope: !1674, inlinedAt: !1573, atomGroup: 197, atomRank: 1)
!1688 = !DILocation(line: 72, column: 67, scope: !1674, inlinedAt: !1573, atomGroup: 198, atomRank: 1)
!1689 = !DILocation(line: 72, column: 97, scope: !1675, inlinedAt: !1573, atomGroup: 199, atomRank: 1)
!1690 = !DILocation(line: 72, column: 67, scope: !1674, inlinedAt: !1573, atomGroup: 204, atomRank: 1)
!1691 = !DILocation(line: 72, column: 67, scope: !1674, inlinedAt: !1573, atomGroup: 205, atomRank: 1)
!1692 = !DILocation(line: 72, column: 97, scope: !1675, inlinedAt: !1573, atomGroup: 206, atomRank: 1)
!1693 = !DILocation(line: 72, column: 67, scope: !1674, inlinedAt: !1573, atomGroup: 211, atomRank: 1)
!1694 = !DILocation(line: 72, column: 67, scope: !1674, inlinedAt: !1573, atomGroup: 212, atomRank: 1)
!1695 = !DILocation(line: 72, column: 97, scope: !1675, inlinedAt: !1573, atomGroup: 213, atomRank: 1)
!1696 = !DILocation(line: 73, column: 11, scope: !1697, inlinedAt: !1573)
!1697 = distinct !DILexicalBlock(scope: !1563, file: !201, line: 73, column: 8)
!1698 = !DILocation(line: 73, column: 16, scope: !1697, inlinedAt: !1573)
!1699 = !DILocation(line: 73, column: 16, scope: !1697, inlinedAt: !1573, atomGroup: 34, atomRank: 2)
!1700 = !DILocation(line: 73, column: 16, scope: !1697, inlinedAt: !1573, atomGroup: 34, atomRank: 1)
!1701 = !DILocation(line: 73, column: 24, scope: !1697, inlinedAt: !1573)
!1702 = !DILocation(line: 74, column: 11, scope: !1703, inlinedAt: !1573)
!1703 = distinct !DILexicalBlock(scope: !1563, file: !201, line: 74, column: 8)
!1704 = !DILocation(line: 74, column: 8, scope: !1703, inlinedAt: !1573, atomGroup: 35, atomRank: 2)
!1705 = !DILocation(line: 74, column: 8, scope: !1703, inlinedAt: !1573, atomGroup: 35, atomRank: 1)
!1706 = !DILocation(line: 74, column: 26, scope: !1703, inlinedAt: !1573)
!1707 = !DILocation(line: 74, column: 26, scope: !1703, inlinedAt: !1573, atomGroup: 36, atomRank: 2)
!1708 = !DILocation(line: 74, column: 26, scope: !1703, inlinedAt: !1573, atomGroup: 36, atomRank: 1)
!1709 = !DILocation(line: 74, column: 18, scope: !1703, inlinedAt: !1573)
!1710 = !DILocation(line: 75, column: 39, scope: !1563, inlinedAt: !1573)
!1711 = !DILocation(line: 75, column: 53, scope: !1563, inlinedAt: !1573)
!1712 = !DILocation(line: 75, column: 50, scope: !1563, inlinedAt: !1573)
!1713 = !DILocation(line: 75, column: 5, scope: !1563, inlinedAt: !1573)
!1714 = !DILocation(line: 76, column: 11, scope: !1715, inlinedAt: !1573)
!1715 = distinct !DILexicalBlock(scope: !1563, file: !201, line: 76, column: 8)
!1716 = !DILocation(line: 76, column: 8, scope: !1715, inlinedAt: !1573, atomGroup: 37, atomRank: 2)
!1717 = !DILocation(line: 76, column: 8, scope: !1715, inlinedAt: !1573, atomGroup: 37, atomRank: 1)
!1718 = !DILocation(line: 76, column: 19, scope: !1719, inlinedAt: !1573)
!1719 = distinct !DILexicalBlock(scope: !1715, file: !201, line: 76, column: 18)
!1720 = !DILocation(line: 76, column: 41, scope: !1719, inlinedAt: !1573, atomGroup: 38, atomRank: 1)
!1721 = !DILocation(line: 77, column: 33, scope: !1563, inlinedAt: !1573)
!1722 = !DILocation(line: 77, column: 30, scope: !1563, inlinedAt: !1573)
!1723 = !DILocation(line: 77, column: 40, scope: !1563, inlinedAt: !1573)
!1724 = !DILocation(line: 77, column: 5, scope: !1563, inlinedAt: !1573)
!1725 = !DILocation(line: 77, column: 47, scope: !1563, inlinedAt: !1573)
!1726 = !DILocation(line: 77, column: 72, scope: !1563, inlinedAt: !1573, atomGroup: 39, atomRank: 1)
!1727 = !DILocation(line: 432, column: 44, scope: !1556, atomGroup: 3, atomRank: 2)
!1728 = !DILocation(line: 432, column: 44, scope: !1556)
!1729 = !DILocation(line: 433, column: 39, scope: !1556, atomGroup: 4, atomRank: 2)
!1730 = !DILocation(line: 435, column: 37, scope: !1731)
!1731 = distinct !DILexicalBlock(scope: !1556, file: !679, line: 435, column: 9)
!1732 = !DILocation(line: 435, column: 9, scope: !1731)
!1733 = !DILocation(line: 435, column: 9, scope: !1731, atomGroup: 5, atomRank: 2)
!1734 = !DILocation(line: 435, column: 9, scope: !1731, atomGroup: 5, atomRank: 1)
!1735 = !DILocation(line: 438, column: 13, scope: !1736)
!1736 = distinct !DILexicalBlock(scope: !1556, file: !679, line: 438, column: 9)
!1737 = !DILocation(line: 438, column: 19, scope: !1736)
!1738 = !DILocation(line: 438, column: 19, scope: !1736, atomGroup: 7, atomRank: 2)
!1739 = !DILocation(line: 438, column: 29, scope: !1736, atomGroup: 7, atomRank: 1)
!1740 = !DILocation(line: 438, column: 54, scope: !1736)
!1741 = !DILocation(line: 438, column: 32, scope: !1736)
!1742 = !DILocation(line: 438, column: 32, scope: !1736, atomGroup: 8, atomRank: 2)
!1743 = !DILocation(line: 438, column: 29, scope: !1736, atomGroup: 8, atomRank: 1)
!1744 = !DILocation(line: 439, column: 18, scope: !1745)
!1745 = distinct !DILexicalBlock(scope: !1736, file: !679, line: 438, column: 65)
!1746 = !DILocation(line: 439, column: 18, scope: !1745, atomGroup: 9, atomRank: 2)
!1747 = !DILocation(line: 439, column: 18, scope: !1745, atomGroup: 9, atomRank: 1)
!1748 = !DILocation(line: 440, column: 5, scope: !1745)
!1749 = !DILocation(line: 441, column: 28, scope: !1556)
!1750 = !DILocation(line: 441, column: 37, scope: !1556)
!1751 = !DILocation(line: 441, column: 33, scope: !1556)
!1752 = !DILocation(line: 441, column: 5, scope: !1556)
!1753 = !DILocation(line: 442, column: 12, scope: !1754)
!1754 = distinct !DILexicalBlock(scope: !1556, file: !679, line: 442, column: 9)
!1755 = !DILocation(line: 442, column: 18, scope: !1754, atomGroup: 10, atomRank: 2)
!1756 = !DILocation(line: 442, column: 28, scope: !1754, atomGroup: 10, atomRank: 1)
!1757 = !DILocation(line: 442, column: 38, scope: !1754)
!1758 = !DILocation(line: 442, column: 43, scope: !1754)
!1759 = !DILocation(line: 442, column: 49, scope: !1754)
!1760 = !DILocation(line: 442, column: 49, scope: !1754, atomGroup: 11, atomRank: 2)
!1761 = !DILocation(line: 442, column: 28, scope: !1754, atomGroup: 11, atomRank: 1)
!1762 = !DILocation(line: 443, column: 18, scope: !1763)
!1763 = distinct !DILexicalBlock(scope: !1764, file: !679, line: 443, column: 13)
!1764 = distinct !DILexicalBlock(scope: !1754, file: !679, line: 442, column: 55)
!1765 = !DILocation(line: 443, column: 13, scope: !1763, atomGroup: 12, atomRank: 1)
!1766 = !DILocation(line: 445, column: 36, scope: !1767)
!1767 = distinct !DILexicalBlock(scope: !1768, file: !679, line: 444, column: 39)
!1768 = distinct !DILexicalBlock(scope: !1769, file: !679, line: 444, column: 17)
!1769 = distinct !DILexicalBlock(scope: !1763, file: !679, line: 443, column: 35)
!1770 = !DILocation(line: 445, column: 27, scope: !1767)
!1771 = !DILocation(line: 445, column: 51, scope: !1767)
!1772 = !DILocation(line: 445, column: 42, scope: !1767)
!1773 = !DILocation(line: 445, column: 17, scope: !1767)
!1774 = !DILocation(line: 446, column: 24, scope: !1775)
!1775 = distinct !DILexicalBlock(scope: !1767, file: !679, line: 446, column: 21)
!1776 = !DILocation(line: 446, column: 30, scope: !1775)
!1777 = !DILocation(line: 446, column: 30, scope: !1775, atomGroup: 14, atomRank: 2)
!1778 = !DILocation(line: 446, column: 30, scope: !1775, atomGroup: 14, atomRank: 1)
!1779 = !DILocation(line: 447, column: 49, scope: !1780)
!1780 = distinct !DILexicalBlock(scope: !1775, file: !679, line: 446, column: 40)
!1781 = !DILocation(line: 447, column: 45, scope: !1780)
!1782 = !DILocation(line: 447, column: 21, scope: !1780)
!1783 = !DILocation(line: 448, column: 17, scope: !1780)
!1784 = !DILocation(line: 449, column: 39, scope: !1785)
!1785 = distinct !DILexicalBlock(scope: !1786, file: !679, line: 449, column: 25)
!1786 = distinct !DILexicalBlock(scope: !1775, file: !679, line: 448, column: 24)
!1787 = !DILocation(line: 449, column: 44, scope: !1785)
!1788 = !DILocation(line: 449, column: 32, scope: !1785, atomGroup: 15, atomRank: 2)
!1789 = !DILocation(line: 449, column: 32, scope: !1785, atomGroup: 15, atomRank: 1)
!1790 = !DILocation(line: 450, column: 41, scope: !1791)
!1791 = distinct !DILexicalBlock(scope: !1785, file: !679, line: 449, column: 52)
!1792 = !DILocation(line: 450, column: 37, scope: !1791)
!1793 = !DILocation(line: 450, column: 74, scope: !1791)
!1794 = !DILocation(line: 450, column: 84, scope: !1791)
!1795 = !DILocation(line: 450, column: 25, scope: !1791)
!1796 = !DILocation(line: 451, column: 45, scope: !1791)
!1797 = !DILocation(line: 451, column: 36, scope: !1791)
!1798 = !DILocation(line: 451, column: 62, scope: !1791)
!1799 = !DILocation(line: 451, column: 25, scope: !1791)
!1800 = !DILocation(line: 452, column: 21, scope: !1791)
!1801 = !DILocation(line: 453, column: 67, scope: !1786)
!1802 = !DILocation(line: 453, column: 58, scope: !1786)
!1803 = !DILocation(line: 453, column: 21, scope: !1786)
!1804 = !DILocation(line: 458, column: 21, scope: !1805)
!1805 = distinct !DILexicalBlock(scope: !1556, file: !679, line: 458, column: 9)
!1806 = !DILocation(line: 458, column: 16, scope: !1805, atomGroup: 16, atomRank: 2)
!1807 = !DILocation(line: 458, column: 16, scope: !1805, atomGroup: 16, atomRank: 1)
!1808 = !DILocation(line: 459, column: 18, scope: !1809, atomGroup: 17, atomRank: 2)
!1809 = distinct !DILexicalBlock(scope: !1805, file: !679, line: 458, column: 28)
!1810 = !DILocation(line: 459, column: 18, scope: !1809, atomGroup: 17, atomRank: 1)
!1811 = !DILocation(line: 460, column: 5, scope: !1809)
!1812 = !DILocation(line: 461, column: 12, scope: !1813)
!1813 = distinct !DILexicalBlock(scope: !1556, file: !679, line: 461, column: 9)
!1814 = !DILocation(line: 461, column: 18, scope: !1813)
!1815 = !DILocation(line: 461, column: 18, scope: !1813, atomGroup: 18, atomRank: 2)
!1816 = !DILocation(line: 461, column: 18, scope: !1813, atomGroup: 18, atomRank: 1)
!1817 = !DILocation(line: 462, column: 12, scope: !1818)
!1818 = distinct !DILexicalBlock(scope: !1813, file: !679, line: 461, column: 28)
!1819 = !DILocation(line: 462, column: 21, scope: !1818)
!1820 = !DILocation(line: 462, column: 21, scope: !1818, atomGroup: 19, atomRank: 2)
!1821 = !DILocation(line: 462, column: 21, scope: !1818, atomGroup: 19, atomRank: 1)
!1822 = !DILocation(line: 463, column: 25, scope: !1823, atomGroup: 20, atomRank: 2)
!1823 = distinct !DILexicalBlock(scope: !1818, file: !679, line: 463, column: 13)
!1824 = !DILocation(line: 463, column: 25, scope: !1823, atomGroup: 20, atomRank: 1)
!1825 = !DILocation(line: 464, column: 22, scope: !1826, atomGroup: 21, atomRank: 2)
!1826 = distinct !DILexicalBlock(scope: !1823, file: !679, line: 463, column: 36)
!1827 = !DILocation(line: 464, column: 22, scope: !1826, atomGroup: 21, atomRank: 1)
!1828 = !DILocation(line: 465, column: 9, scope: !1826)
!1829 = !DILocation(line: 467, column: 31, scope: !1830)
!1830 = distinct !DILexicalBlock(scope: !1556, file: !679, line: 467, column: 9)
!1831 = !DILocation(line: 467, column: 9, scope: !1830)
!1832 = !DILocation(line: 467, column: 9, scope: !1830, atomGroup: 22, atomRank: 2)
!1833 = !DILocation(line: 470, column: 12, scope: !1834)
!1834 = distinct !DILexicalBlock(scope: !1556, file: !679, line: 470, column: 9)
!1835 = !DILocation(line: 467, column: 9, scope: !1830, atomGroup: 22, atomRank: 1)
!1836 = !DILocation(line: 468, column: 18, scope: !1837, atomGroup: 23, atomRank: 2)
!1837 = distinct !DILexicalBlock(scope: !1830, file: !679, line: 467, column: 46)
!1838 = !DILocation(line: 468, column: 18, scope: !1837, atomGroup: 23, atomRank: 1)
!1839 = !DILocation(line: 469, column: 5, scope: !1837)
!1840 = !DILocation(line: 470, column: 18, scope: !1834)
!1841 = !DILocation(line: 470, column: 18, scope: !1834, atomGroup: 24, atomRank: 2)
!1842 = !DILocation(line: 470, column: 18, scope: !1834, atomGroup: 24, atomRank: 1)
!1843 = !DILocation(line: 471, column: 9, scope: !1844)
!1844 = distinct !DILexicalBlock(scope: !1834, file: !679, line: 470, column: 28)
!1845 = !DILocation(line: 472, column: 5, scope: !1844)
!1846 = !DILocation(line: 473, column: 34, scope: !1556)
!1847 = !DILocation(line: 473, column: 50, scope: !1556)
!1848 = !DILocation(line: 473, column: 47, scope: !1556)
!1849 = !DILocation(line: 473, column: 5, scope: !1556)
!1850 = !DILocation(line: 474, column: 12, scope: !1851)
!1851 = distinct !DILexicalBlock(scope: !1556, file: !679, line: 474, column: 9)
!1852 = !DILocation(line: 474, column: 18, scope: !1851)
!1853 = !DILocation(line: 474, column: 18, scope: !1851, atomGroup: 25, atomRank: 2)
!1854 = !DILocation(line: 474, column: 18, scope: !1851, atomGroup: 25, atomRank: 1)
!1855 = !DILocation(line: 475, column: 9, scope: !1856)
!1856 = distinct !DILexicalBlock(scope: !1851, file: !679, line: 474, column: 28)
!1857 = !DILocation(line: 476, column: 5, scope: !1856)
!1858 = !DILocation(line: 476, column: 25, scope: !1859)
!1859 = distinct !DILexicalBlock(scope: !1851, file: !679, line: 476, column: 16)
!1860 = !DILocation(line: 476, column: 25, scope: !1859, atomGroup: 26, atomRank: 2)
!1861 = !DILocation(line: 476, column: 25, scope: !1859, atomGroup: 26, atomRank: 1)
!1862 = !DILocation(line: 477, column: 18, scope: !1863, atomGroup: 27, atomRank: 2)
!1863 = distinct !DILexicalBlock(scope: !1859, file: !679, line: 476, column: 35)
!1864 = !DILocation(line: 477, column: 18, scope: !1863, atomGroup: 27, atomRank: 1)
!1865 = !DILocation(line: 478, column: 5, scope: !1863)
!1866 = !DILocation(line: 478, column: 27, scope: !1867)
!1867 = distinct !DILexicalBlock(scope: !1859, file: !679, line: 478, column: 16)
!1868 = !DILocation(line: 478, column: 27, scope: !1867, atomGroup: 28, atomRank: 2)
!1869 = !DILocation(line: 478, column: 16, scope: !1867, atomGroup: 28, atomRank: 1)
!1870 = !DILocation(line: 479, column: 37, scope: !1871)
!1871 = distinct !DILexicalBlock(scope: !1867, file: !679, line: 478, column: 38)
!1872 = !DILocation(line: 479, column: 34, scope: !1871)
!1873 = !DILocation(line: 479, column: 45, scope: !1871)
!1874 = !DILocation(line: 479, column: 42, scope: !1871)
!1875 = !DILocation(line: 479, column: 9, scope: !1871)
!1876 = !DILocation(line: 480, column: 9, scope: !1871)
!1877 = !DILocation(line: 481, column: 5, scope: !1871)
!1878 = !DILocation(line: 482, column: 1, scope: !1556, atomGroup: 29, atomRank: 1)
!1879 = !DISubprogram(name: "BtlScene_IsCharStopped", scope: !679, file: !679, line: 102, type: !1072, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1880 = !DISubprogram(name: "EftShot_TestBits", scope: !679, file: !679, line: 119, type: !1881, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1881 = !DISubroutineType(types: !1882)
!1882 = !{!9, !9, !9}
!1883 = !DISubprogram(name: "EftEmit_UpdateNodesReq", scope: !679, file: !679, line: 129, type: !1884, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1884 = !DISubroutineType(types: !1885)
!1885 = !{null, !12, !1217}
!1886 = !DISubprogram(name: "EftAim_Home", scope: !679, file: !679, line: 97, type: !1887, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1887 = !DISubroutineType(types: !1888)
!1888 = !{null, !239, !239, !239, !9, !45, !45}
!1889 = !DISubprogram(name: "BtlTask_SetDead", scope: !679, file: !679, line: 105, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1890 = !DISubprogram(name: "EftEmit_UpdateTrailWidth", scope: !679, file: !679, line: 130, type: !1492, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1891 = distinct !DISubprogram(name: "EftBlastObj_PostUpdate", scope: !679, file: !679, line: 485, type: !697, scopeLine: 485, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1892, keyInstructions: true)
!1892 = !{!1893, !1894}
!1893 = !DILocalVariable(name: "task", arg: 1, scope: !1891, file: !679, line: 485, type: !286)
!1894 = !DILocalVariable(name: "w", scope: !1891, file: !679, line: 489, type: !48)
!1895 = !DILocation(line: 0, scope: !1891)
!1896 = !DILocalVariable(name: "task", arg: 1, scope: !1897, file: !201, line: 79, type: !286)
!1897 = distinct !DISubprogram(name: "big_shot_post", scope: !201, file: !201, line: 79, type: !1564, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1898, keyInstructions: true)
!1898 = !{!1896, !1899, !1900}
!1899 = !DILocalVariable(name: "b", scope: !1897, file: !201, line: 80, type: !284)
!1900 = !DILocalVariable(name: "w", scope: !1897, file: !201, line: 80, type: !308)
!1901 = !DILocation(line: 0, scope: !1897, inlinedAt: !1902)
!1902 = distinct !DILocation(line: 487, column: 8, scope: !1903)
!1903 = distinct !DILexicalBlock(scope: !1891, file: !679, line: 487, column: 8)
!1904 = !DILocation(line: 0, scope: !312, inlinedAt: !1905)
!1905 = distinct !DILocation(line: 80, column: 20, scope: !1897, inlinedAt: !1902)
!1906 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !1905, atomGroup: 75, atomRank: 1)
!1907 = !DILocation(line: 13, column: 72, scope: !321, inlinedAt: !1905)
!1908 = !DILocation(line: 13, column: 84, scope: !321, inlinedAt: !1905)
!1909 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1905, atomGroup: 336, atomRank: 2)
!1910 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1905, atomGroup: 336, atomRank: 1)
!1911 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1905, atomGroup: 340, atomRank: 2)
!1912 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1905, atomGroup: 340, atomRank: 1)
!1913 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1905, atomGroup: 344, atomRank: 2)
!1914 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1905, atomGroup: 344, atomRank: 1)
!1915 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1905, atomGroup: 348, atomRank: 2)
!1916 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1905, atomGroup: 348, atomRank: 1)
!1917 = !DILocation(line: 13, column: 66, scope: !322, inlinedAt: !1905, atomGroup: 349, atomRank: 2)
!1918 = !DILocation(line: 13, column: 61, scope: !322, inlinedAt: !1905, atomGroup: 350, atomRank: 1)
!1919 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !1905, atomGroup: 351, atomRank: 1)
!1920 = distinct !{!1920, !1921, !1922}
!1921 = !DILocation(line: 13, column: 52, scope: !312, inlinedAt: !1905)
!1922 = !DILocation(line: 13, column: 117, scope: !312, inlinedAt: !1905)
!1923 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1905, atomGroup: 4, atomRank: 2)
!1924 = !DILocation(line: 13, column: 88, scope: !321, inlinedAt: !1905, atomGroup: 4, atomRank: 1)
!1925 = !DILocation(line: 80, column: 61, scope: !1897, inlinedAt: !1902)
!1926 = !DILocation(line: 80, column: 61, scope: !1897, inlinedAt: !1902, atomGroup: 2, atomRank: 3)
!1927 = !DILocation(line: 80, column: 55, scope: !1897, inlinedAt: !1902, atomGroup: 2, atomRank: 2)
!1928 = !DILocation(line: 81, column: 16, scope: !1929, inlinedAt: !1902)
!1929 = distinct !DILexicalBlock(scope: !1897, file: !201, line: 81, column: 8)
!1930 = !DILocation(line: 81, column: 13, scope: !1929, inlinedAt: !1902, atomGroup: 4, atomRank: 2)
!1931 = !DILocation(line: 81, column: 10, scope: !1929, inlinedAt: !1902, atomGroup: 4, atomRank: 1)
!1932 = !DILocation(line: 82, column: 35, scope: !1933, inlinedAt: !1902)
!1933 = distinct !DILexicalBlock(scope: !1897, file: !201, line: 82, column: 8)
!1934 = !DILocation(line: 82, column: 40, scope: !1933, inlinedAt: !1902)
!1935 = !DILocation(line: 82, column: 9, scope: !1933, inlinedAt: !1902)
!1936 = !DILocation(line: 82, column: 9, scope: !1933, inlinedAt: !1902, atomGroup: 6, atomRank: 2)
!1937 = !DILocation(line: 82, column: 8, scope: !1933, inlinedAt: !1902, atomGroup: 6, atomRank: 1)
!1938 = !DILocation(line: 83, column: 32, scope: !1939, inlinedAt: !1902)
!1939 = distinct !DILexicalBlock(scope: !1933, file: !201, line: 82, column: 47)
!1940 = !DILocation(line: 83, column: 29, scope: !1939, inlinedAt: !1902)
!1941 = !DILocation(line: 83, column: 39, scope: !1939, inlinedAt: !1902)
!1942 = !DILocation(line: 83, column: 9, scope: !1939, inlinedAt: !1902)
!1943 = !DILocation(line: 84, column: 19, scope: !1944, inlinedAt: !1902)
!1944 = distinct !DILexicalBlock(scope: !1939, file: !201, line: 84, column: 12)
!1945 = !DILocation(line: 84, column: 25, scope: !1944, inlinedAt: !1902)
!1946 = !DILocation(line: 84, column: 25, scope: !1944, inlinedAt: !1902, atomGroup: 7, atomRank: 2)
!1947 = !DILocation(line: 84, column: 28, scope: !1944, inlinedAt: !1902, atomGroup: 7, atomRank: 1)
!1948 = !DILocation(line: 84, column: 37, scope: !1944, inlinedAt: !1902)
!1949 = !DILocation(line: 84, column: 42, scope: !1944, inlinedAt: !1902)
!1950 = !DILocation(line: 84, column: 42, scope: !1944, inlinedAt: !1902, atomGroup: 8, atomRank: 2)
!1951 = !DILocation(line: 84, column: 28, scope: !1944, inlinedAt: !1902, atomGroup: 8, atomRank: 1)
!1952 = !DILocation(line: 84, column: 49, scope: !1944, inlinedAt: !1902)
!1953 = !DILocation(line: 84, column: 55, scope: !1944, inlinedAt: !1902, atomGroup: 9, atomRank: 1)
!1954 = !DILocation(line: 84, column: 46, scope: !1944, inlinedAt: !1902)
!1955 = !DILocation(line: 489, column: 44, scope: !1891, atomGroup: 3, atomRank: 2)
!1956 = !DILocation(line: 489, column: 44, scope: !1891)
!1957 = !DILocation(line: 491, column: 35, scope: !1958)
!1958 = distinct !DILexicalBlock(scope: !1891, file: !679, line: 491, column: 9)
!1959 = !DILocation(line: 491, column: 40, scope: !1958)
!1960 = !DILocation(line: 491, column: 9, scope: !1958)
!1961 = !DILocation(line: 491, column: 9, scope: !1958, atomGroup: 4, atomRank: 2)
!1962 = !DILocation(line: 491, column: 9, scope: !1958, atomGroup: 4, atomRank: 1)
!1963 = !DILocation(line: 494, column: 28, scope: !1891)
!1964 = !DILocation(line: 494, column: 25, scope: !1891)
!1965 = !DILocation(line: 494, column: 36, scope: !1891)
!1966 = !DILocation(line: 494, column: 33, scope: !1891)
!1967 = !DILocation(line: 494, column: 5, scope: !1891)
!1968 = !DILocation(line: 495, column: 21, scope: !1969)
!1969 = distinct !DILexicalBlock(scope: !1891, file: !679, line: 495, column: 9)
!1970 = !DILocation(line: 495, column: 28, scope: !1969)
!1971 = !DILocation(line: 495, column: 9, scope: !1969, atomGroup: 6, atomRank: 2)
!1972 = !DILocation(line: 495, column: 9, scope: !1969, atomGroup: 6, atomRank: 1)
!1973 = !DILocation(line: 496, column: 28, scope: !1974)
!1974 = distinct !DILexicalBlock(scope: !1969, file: !679, line: 495, column: 34)
!1975 = !DILocation(line: 496, column: 19, scope: !1974)
!1976 = !DILocation(line: 496, column: 40, scope: !1974)
!1977 = !DILocation(line: 496, column: 9, scope: !1974)
!1978 = !DILocation(line: 497, column: 18, scope: !1979)
!1979 = distinct !DILexicalBlock(scope: !1974, file: !679, line: 497, column: 13)
!1980 = !DILocation(line: 497, column: 24, scope: !1979)
!1981 = !DILocation(line: 497, column: 24, scope: !1979, atomGroup: 7, atomRank: 2)
!1982 = !DILocation(line: 497, column: 13, scope: !1979, atomGroup: 7, atomRank: 1)
!1983 = !DILocation(line: 498, column: 22, scope: !1984, atomGroup: 8, atomRank: 2)
!1984 = distinct !DILexicalBlock(scope: !1979, file: !679, line: 497, column: 35)
!1985 = !DILocation(line: 498, column: 22, scope: !1984, atomGroup: 8, atomRank: 1)
!1986 = !DILocation(line: 499, column: 9, scope: !1984)
!1987 = !DILocation(line: 501, column: 15, scope: !1988)
!1988 = distinct !DILexicalBlock(scope: !1891, file: !679, line: 501, column: 9)
!1989 = !DILocation(line: 501, column: 22, scope: !1988)
!1990 = !DILocation(line: 501, column: 22, scope: !1988, atomGroup: 9, atomRank: 2)
!1991 = !DILocation(line: 501, column: 22, scope: !1988, atomGroup: 9, atomRank: 1)
!1992 = !DILocation(line: 502, column: 12, scope: !1993)
!1993 = distinct !DILexicalBlock(scope: !1988, file: !679, line: 501, column: 27)
!1994 = !DILocation(line: 502, column: 18, scope: !1993)
!1995 = !DILocation(line: 502, column: 18, scope: !1993, atomGroup: 10, atomRank: 2)
!1996 = !DILocation(line: 502, column: 18, scope: !1993, atomGroup: 10, atomRank: 1)
!1997 = !DILocation(line: 503, column: 5, scope: !1993)
!1998 = !DILocation(line: 504, column: 1, scope: !1891, atomGroup: 11, atomRank: 1)
!1999 = !DISubprogram(name: "EftEmit_UpdateAlive", scope: !679, file: !679, line: 128, type: !2000, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2000 = !DISubroutineType(types: !2001)
!2001 = !{!9, !1116, !239}
!2002 = !DISubprogram(name: "Vec3_Copy", scope: !679, file: !679, line: 94, type: !686, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2003 = distinct !DISubprogram(name: "EftBlastObj_Reset", scope: !679, file: !679, line: 507, type: !697, scopeLine: 507, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2004, keyInstructions: true)
!2004 = !{!2005, !2006}
!2005 = !DILocalVariable(name: "task", arg: 1, scope: !2003, file: !679, line: 507, type: !286)
!2006 = !DILocalVariable(name: "w", scope: !2003, file: !679, line: 508, type: !48)
!2007 = !DILocation(line: 0, scope: !2003)
!2008 = !DILocation(line: 508, column: 44, scope: !2003)
!2009 = !DILocation(line: 508, column: 44, scope: !2003, atomGroup: 1, atomRank: 2)
!2010 = !DILocation(line: 510, column: 14, scope: !2011)
!2011 = distinct !DILexicalBlock(scope: !2003, file: !679, line: 510, column: 9)
!2012 = !DILocation(line: 510, column: 20, scope: !2011)
!2013 = !DILocation(line: 510, column: 20, scope: !2011, atomGroup: 2, atomRank: 2)
!2014 = !DILocation(line: 510, column: 9, scope: !2011, atomGroup: 2, atomRank: 1)
!2015 = !DILocation(line: 511, column: 18, scope: !2016, atomGroup: 3, atomRank: 2)
!2016 = distinct !DILexicalBlock(scope: !2011, file: !679, line: 510, column: 31)
!2017 = !DILocation(line: 511, column: 18, scope: !2016, atomGroup: 3, atomRank: 1)
!2018 = !DILocation(line: 512, column: 28, scope: !2016)
!2019 = !DILocation(line: 512, column: 25, scope: !2016)
!2020 = !DILocation(line: 512, column: 36, scope: !2016)
!2021 = !DILocation(line: 512, column: 33, scope: !2016)
!2022 = !DILocation(line: 512, column: 9, scope: !2016)
!2023 = !DILocation(line: 513, column: 5, scope: !2016)
!2024 = !DILocation(line: 514, column: 5, scope: !2003)
!2025 = !DILocation(line: 515, column: 1, scope: !2003, atomGroup: 4, atomRank: 1)
!2026 = !DISubprogram(name: "EftEmit_KillAll", scope: !679, file: !679, line: 127, type: !1492, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2027 = distinct !DISubprogram(name: "EftBlastObj_Draw", scope: !679, file: !679, line: 518, type: !697, scopeLine: 518, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2028, keyInstructions: true)
!2028 = !{!2029}
!2029 = !DILocalVariable(name: "task", arg: 1, scope: !2027, file: !679, line: 518, type: !286)
!2030 = !DILocation(line: 0, scope: !2027)
!2031 = !DILocation(line: 519, column: 1, scope: !2027, atomGroup: 1, atomRank: 1)
!2032 = distinct !DISubprogram(name: "EftBlastObjMgr_Init", scope: !679, file: !679, line: 522, type: !697, scopeLine: 522, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2033, keyInstructions: true)
!2033 = !{!2034, !2035, !2036}
!2034 = !DILocalVariable(name: "task", arg: 1, scope: !2032, file: !679, line: 522, type: !286)
!2035 = !DILocalVariable(name: "mgr", scope: !2032, file: !679, line: 523, type: !185)
!2036 = !DILocalVariable(name: "__r2l10", scope: !2037, file: !679, line: 523, type: !239)
!2037 = distinct !DILexicalBlock(scope: !2032, file: !679, line: 523, column: 33)
!2038 = !DILocation(line: 0, scope: !2032)
!2039 = !DILocation(line: 523, column: 58, scope: !2037, atomGroup: 2, atomRank: 2)
!2040 = !DILocation(line: 0, scope: !2037)
!2041 = !DILocation(line: 523, column: 81, scope: !2037, atomGroup: 1, atomRank: 2)
!2042 = !DILocation(line: 523, column: 32, scope: !2032, atomGroup: 1, atomRank: 2)
!2043 = !DILocation(line: 525, column: 21, scope: !2032, atomGroup: 3, atomRank: 1)
!2044 = !DILocation(line: 526, column: 10, scope: !2032, atomGroup: 4, atomRank: 1)
!2045 = !DILocation(line: 527, column: 24, scope: !2032, atomGroup: 5, atomRank: 3)
!2046 = !DILocation(line: 527, column: 24, scope: !2032, atomGroup: 5, atomRank: 2)
!2047 = !DILocation(line: 527, column: 22, scope: !2032, atomGroup: 5, atomRank: 1)
!2048 = !DILocation(line: 528, column: 1, scope: !2032, atomGroup: 6, atomRank: 1)
!2049 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !679, file: !679, line: 99, type: !803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2050 = !DISubprogram(name: "BtlPool_Alloc", scope: !679, file: !679, line: 100, type: !2051, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2051 = !DISubroutineType(types: !2052)
!2052 = !{!239, !239, !9}
!2053 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !679, file: !679, line: 103, type: !2054, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2054 = !DISubroutineType(types: !2055)
!2055 = !{!239, !286, !9, !9}
!2056 = distinct !DISubprogram(name: "EftBlastObjMgr_Term", scope: !679, file: !679, line: 531, type: !272, scopeLine: 531, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2057, keyInstructions: true)
!2057 = !{!2058, !2060}
!2058 = !DILocalVariable(name: "__r2l11", scope: !2059, file: !679, line: 532, type: !185)
!2059 = distinct !DILexicalBlock(scope: !2056, file: !679, line: 532, column: 6)
!2060 = !DILocalVariable(name: "__r2l12", scope: !2059, file: !679, line: 532, type: !239)
!2061 = !DILocation(line: 532, column: 31, scope: !2059, atomGroup: 1, atomRank: 2)
!2062 = !DILocation(line: 0, scope: !2059)
!2063 = !DILocation(line: 532, column: 72, scope: !2059, atomGroup: 2, atomRank: 2)
!2064 = !DILocation(line: 532, column: 117, scope: !2059)
!2065 = !DILocation(line: 532, column: 95, scope: !2059)
!2066 = !DILocation(line: 533, column: 21, scope: !2056, atomGroup: 3, atomRank: 1)
!2067 = !DILocation(line: 534, column: 1, scope: !2056, atomGroup: 4, atomRank: 1)
!2068 = !DISubprogram(name: "BtlPool_Free", scope: !679, file: !679, line: 101, type: !686, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2069 = distinct !DISubprogram(name: "EftBlastObjMgr_Update", scope: !679, file: !679, line: 537, type: !272, scopeLine: 537, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2070 = !DILocation(line: 538, column: 1, scope: !2069, atomGroup: 1, atomRank: 1)
!2071 = distinct !DISubprogram(name: "EftBlastObjMgr_Reset", scope: !679, file: !679, line: 541, type: !272, scopeLine: 541, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2072 = !DILocation(line: 542, column: 1, scope: !2071, atomGroup: 1, atomRank: 1)
!2073 = distinct !DISubprogram(name: "EftBlastObj_Create", scope: !679, file: !679, line: 545, type: !2074, scopeLine: 545, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2077, keyInstructions: true)
!2074 = !DISubroutineType(types: !2075)
!2075 = !{!239, !2076}
!2076 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1222, size: 64)
!2077 = !{!2078, !2079}
!2078 = !DILocalVariable(name: "arg", arg: 1, scope: !2073, file: !679, line: 545, type: !2076)
!2079 = !DILocalVariable(name: "a", scope: !2073, file: !679, line: 546, type: !1222)
!2080 = distinct !DIAssignID()
!2081 = !DILocation(line: 0, scope: !2073)
!2082 = !DILocation(line: 546, column: 5, scope: !2073)
!2083 = !DILocation(line: 546, column: 24, scope: !2073, atomGroup: 1, atomRank: 1)
!2084 = distinct !DIAssignID()
!2085 = distinct !DIAssignID()
!2086 = !DILocation(line: 548, column: 7, scope: !2073)
!2087 = !DILocation(line: 548, column: 13, scope: !2073, atomGroup: 2, atomRank: 1)
!2088 = distinct !DIAssignID()
!2089 = !DILocation(line: 549, column: 32, scope: !2073)
!2090 = !DILocation(line: 549, column: 12, scope: !2073, atomGroup: 4, atomRank: 2)
!2091 = !DILocation(line: 550, column: 1, scope: !2073)
!2092 = !DILocation(line: 549, column: 5, scope: !2073, atomGroup: 4, atomRank: 1)
!2093 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !679, file: !679, line: 104, type: !2094, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2094 = !DISubroutineType(types: !2095)
!2095 = !{!286, !239, !239, !239}
!2096 = distinct !DISubprogram(name: "EftBlastObj_CreateWithModel", scope: !679, file: !679, line: 553, type: !2097, scopeLine: 553, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2099, keyInstructions: true)
!2097 = !DISubroutineType(types: !2098)
!2098 = !{!239, !2076, !8}
!2099 = !{!2100, !2101, !2102}
!2100 = !DILocalVariable(name: "arg", arg: 1, scope: !2096, file: !679, line: 553, type: !2076)
!2101 = !DILocalVariable(name: "model", arg: 2, scope: !2096, file: !679, line: 553, type: !8)
!2102 = !DILocalVariable(name: "a", scope: !2096, file: !679, line: 554, type: !1222)
!2103 = distinct !DIAssignID()
!2104 = !DILocation(line: 0, scope: !2096)
!2105 = !DILocation(line: 554, column: 5, scope: !2096)
!2106 = !DILocation(line: 554, column: 24, scope: !2096, atomGroup: 1, atomRank: 1)
!2107 = distinct !DIAssignID()
!2108 = distinct !DIAssignID()
!2109 = !DILocation(line: 556, column: 15, scope: !2096, atomGroup: 2, atomRank: 2)
!2110 = !DILocation(line: 556, column: 7, scope: !2096)
!2111 = !DILocation(line: 556, column: 13, scope: !2096, atomGroup: 2, atomRank: 1)
!2112 = distinct !DIAssignID()
!2113 = !DILocation(line: 557, column: 32, scope: !2096)
!2114 = !DILocation(line: 557, column: 12, scope: !2096, atomGroup: 4, atomRank: 2)
!2115 = !DILocation(line: 558, column: 1, scope: !2096)
!2116 = !DILocation(line: 557, column: 5, scope: !2096, atomGroup: 4, atomRank: 1)
!2117 = distinct !DISubprogram(name: "EftBlastObj_Stop", scope: !679, file: !679, line: 561, type: !2118, scopeLine: 561, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2120, keyInstructions: true)
!2118 = !DISubroutineType(types: !2119)
!2119 = !{!9, !286}
!2120 = !{!2121, !2122}
!2121 = !DILocalVariable(name: "task", arg: 1, scope: !2117, file: !679, line: 561, type: !286)
!2122 = !DILocalVariable(name: "w", scope: !2117, file: !679, line: 562, type: !48)
!2123 = !DILocation(line: 0, scope: !2117)
!2124 = !DILocation(line: 564, column: 14, scope: !2125, atomGroup: 1, atomRank: 2)
!2125 = distinct !DILexicalBlock(scope: !2117, file: !679, line: 564, column: 9)
!2126 = !DILocation(line: 564, column: 14, scope: !2125, atomGroup: 1, atomRank: 1)
!2127 = !DILocation(line: 567, column: 15, scope: !2128)
!2128 = distinct !DILexicalBlock(scope: !2117, file: !679, line: 567, column: 9)
!2129 = !DILocation(line: 567, column: 9, scope: !2128)
!2130 = !DILocation(line: 567, column: 22, scope: !2128, atomGroup: 3, atomRank: 2)
!2131 = !DILocation(line: 567, column: 22, scope: !2128, atomGroup: 3, atomRank: 1)
!2132 = !DILocation(line: 570, column: 15, scope: !2117)
!2133 = !DILocation(line: 570, column: 15, scope: !2117, atomGroup: 5, atomRank: 2)
!2134 = !DILocation(line: 571, column: 14, scope: !2135)
!2135 = distinct !DILexicalBlock(scope: !2117, file: !679, line: 571, column: 9)
!2136 = !DILocation(line: 571, column: 20, scope: !2135)
!2137 = !DILocation(line: 571, column: 20, scope: !2135, atomGroup: 6, atomRank: 2)
!2138 = !DILocation(line: 571, column: 9, scope: !2135, atomGroup: 6, atomRank: 1)
!2139 = !DILocation(line: 574, column: 14, scope: !2117, atomGroup: 8, atomRank: 2)
!2140 = !DILocation(line: 574, column: 14, scope: !2117, atomGroup: 8, atomRank: 1)
!2141 = !DILocation(line: 575, column: 5, scope: !2117, atomGroup: 9, atomRank: 1)
!2142 = !DILocation(line: 576, column: 1, scope: !2117, atomGroup: 10, atomRank: 1)
!2143 = distinct !DISubprogram(name: "EftBlastObj_Kill", scope: !679, file: !679, line: 579, type: !2118, scopeLine: 579, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2144, keyInstructions: true)
!2144 = !{!2145, !2146}
!2145 = !DILocalVariable(name: "task", arg: 1, scope: !2143, file: !679, line: 579, type: !286)
!2146 = !DILocalVariable(name: "w", scope: !2143, file: !679, line: 580, type: !48)
!2147 = !DILocation(line: 0, scope: !2143)
!2148 = !DILocation(line: 582, column: 14, scope: !2149, atomGroup: 1, atomRank: 2)
!2149 = distinct !DILexicalBlock(scope: !2143, file: !679, line: 582, column: 9)
!2150 = !DILocation(line: 582, column: 14, scope: !2149, atomGroup: 1, atomRank: 1)
!2151 = !DILocation(line: 585, column: 15, scope: !2152)
!2152 = distinct !DILexicalBlock(scope: !2143, file: !679, line: 585, column: 9)
!2153 = !DILocation(line: 585, column: 9, scope: !2152)
!2154 = !DILocation(line: 585, column: 22, scope: !2152, atomGroup: 3, atomRank: 2)
!2155 = !DILocation(line: 585, column: 22, scope: !2152, atomGroup: 3, atomRank: 1)
!2156 = !DILocation(line: 588, column: 15, scope: !2143)
!2157 = !DILocation(line: 588, column: 15, scope: !2143, atomGroup: 5, atomRank: 2)
!2158 = !DILocation(line: 589, column: 14, scope: !2159)
!2159 = distinct !DILexicalBlock(scope: !2143, file: !679, line: 589, column: 9)
!2160 = !DILocation(line: 589, column: 20, scope: !2159)
!2161 = !DILocation(line: 589, column: 20, scope: !2159, atomGroup: 6, atomRank: 2)
!2162 = !DILocation(line: 589, column: 9, scope: !2159, atomGroup: 6, atomRank: 1)
!2163 = !DILocation(line: 592, column: 14, scope: !2143, atomGroup: 8, atomRank: 2)
!2164 = !DILocation(line: 592, column: 14, scope: !2143, atomGroup: 8, atomRank: 1)
!2165 = !DILocation(line: 593, column: 20, scope: !2166)
!2166 = distinct !DILexicalBlock(scope: !2143, file: !679, line: 593, column: 9)
!2167 = !DILocation(line: 593, column: 20, scope: !2166, atomGroup: 9, atomRank: 2)
!2168 = !DILocation(line: 593, column: 9, scope: !2166, atomGroup: 9, atomRank: 1)
!2169 = !DILocation(line: 594, column: 18, scope: !2170, atomGroup: 10, atomRank: 2)
!2170 = distinct !DILexicalBlock(scope: !2166, file: !679, line: 593, column: 31)
!2171 = !DILocation(line: 594, column: 18, scope: !2170, atomGroup: 10, atomRank: 1)
!2172 = !DILocation(line: 595, column: 28, scope: !2170)
!2173 = !DILocation(line: 595, column: 25, scope: !2170)
!2174 = !DILocation(line: 595, column: 36, scope: !2170)
!2175 = !DILocation(line: 595, column: 33, scope: !2170)
!2176 = !DILocation(line: 595, column: 9, scope: !2170)
!2177 = !DILocation(line: 596, column: 5, scope: !2170)
!2178 = !DILocation(line: 598, column: 1, scope: !2143, atomGroup: 12, atomRank: 1)
!2179 = distinct !DISubprogram(name: "EftBlastObj_IsAlive", scope: !679, file: !679, line: 601, type: !2118, scopeLine: 601, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2180, keyInstructions: true)
!2180 = !{!2181}
!2181 = !DILocalVariable(name: "task", arg: 1, scope: !2179, file: !679, line: 601, type: !286)
!2182 = !DILocation(line: 0, scope: !2179)
!2183 = !DILocation(line: 602, column: 14, scope: !2184, atomGroup: 1, atomRank: 2)
!2184 = distinct !DILexicalBlock(scope: !2179, file: !679, line: 602, column: 9)
!2185 = !DILocation(line: 602, column: 14, scope: !2184, atomGroup: 1, atomRank: 1)
!2186 = !DILocation(line: 605, column: 15, scope: !2187)
!2187 = distinct !DILexicalBlock(scope: !2179, file: !679, line: 605, column: 9)
!2188 = !DILocation(line: 605, column: 9, scope: !2187)
!2189 = !DILocation(line: 605, column: 22, scope: !2187, atomGroup: 3, atomRank: 2)
!2190 = !DILocation(line: 605, column: 22, scope: !2187, atomGroup: 3, atomRank: 1)
!2191 = !DILocation(line: 608, column: 47, scope: !2192)
!2192 = distinct !DILexicalBlock(scope: !2179, file: !679, line: 608, column: 9)
!2193 = !DILocation(line: 608, column: 54, scope: !2192)
!2194 = !DILocation(line: 608, column: 60, scope: !2192)
!2195 = !DILocation(line: 612, column: 1, scope: !2179, atomGroup: 8, atomRank: 1)
!2196 = distinct !DISubprogram(name: "EftBlastObj_IsDying", scope: !679, file: !679, line: 615, type: !2118, scopeLine: 615, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2197, keyInstructions: true)
!2197 = !{!2198, !2199}
!2198 = !DILocalVariable(name: "task", arg: 1, scope: !2196, file: !679, line: 615, type: !286)
!2199 = !DILocalVariable(name: "w", scope: !2196, file: !679, line: 616, type: !48)
!2200 = !DILocation(line: 0, scope: !2196)
!2201 = !DILocation(line: 618, column: 14, scope: !2202, atomGroup: 1, atomRank: 2)
!2202 = distinct !DILexicalBlock(scope: !2196, file: !679, line: 618, column: 9)
!2203 = !DILocation(line: 618, column: 14, scope: !2202, atomGroup: 1, atomRank: 1)
!2204 = !DILocation(line: 621, column: 15, scope: !2205)
!2205 = distinct !DILexicalBlock(scope: !2196, file: !679, line: 621, column: 9)
!2206 = !DILocation(line: 621, column: 9, scope: !2205)
!2207 = !DILocation(line: 621, column: 22, scope: !2205, atomGroup: 3, atomRank: 2)
!2208 = !DILocation(line: 621, column: 22, scope: !2205, atomGroup: 3, atomRank: 1)
!2209 = !DILocation(line: 624, column: 15, scope: !2196)
!2210 = !DILocation(line: 624, column: 15, scope: !2196, atomGroup: 5, atomRank: 2)
!2211 = !DILocation(line: 625, column: 14, scope: !2212)
!2212 = distinct !DILexicalBlock(scope: !2196, file: !679, line: 625, column: 9)
!2213 = !DILocation(line: 625, column: 20, scope: !2212)
!2214 = !DILocation(line: 625, column: 20, scope: !2212, atomGroup: 6, atomRank: 2)
!2215 = !DILocation(line: 625, column: 9, scope: !2212, atomGroup: 6, atomRank: 1)
!2216 = !DILocation(line: 632, column: 1, scope: !2196, atomGroup: 11, atomRank: 1)
!2217 = distinct !DISubprogram(name: "EftBlastObj_SetSel", scope: !679, file: !679, line: 635, type: !2218, scopeLine: 635, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2220, keyInstructions: true)
!2218 = !DISubroutineType(types: !2219)
!2219 = !{!9, !286, !9, !9, !9}
!2220 = !{!2221, !2222, !2223, !2224, !2225}
!2221 = !DILocalVariable(name: "task", arg: 1, scope: !2217, file: !679, line: 635, type: !286)
!2222 = !DILocalVariable(name: "n", arg: 2, scope: !2217, file: !679, line: 635, type: !9)
!2223 = !DILocalVariable(name: "kind", arg: 3, scope: !2217, file: !679, line: 635, type: !9)
!2224 = !DILocalVariable(name: "node", arg: 4, scope: !2217, file: !679, line: 635, type: !9)
!2225 = !DILocalVariable(name: "w", scope: !2217, file: !679, line: 636, type: !48)
!2226 = !DILocation(line: 0, scope: !2217)
!2227 = !DILocation(line: 638, column: 14, scope: !2228, atomGroup: 1, atomRank: 2)
!2228 = distinct !DILexicalBlock(scope: !2217, file: !679, line: 638, column: 9)
!2229 = !DILocation(line: 638, column: 14, scope: !2228, atomGroup: 1, atomRank: 1)
!2230 = !DILocation(line: 641, column: 15, scope: !2231)
!2231 = distinct !DILexicalBlock(scope: !2217, file: !679, line: 641, column: 9)
!2232 = !DILocation(line: 641, column: 9, scope: !2231)
!2233 = !DILocation(line: 641, column: 22, scope: !2231, atomGroup: 3, atomRank: 2)
!2234 = !DILocation(line: 641, column: 22, scope: !2231, atomGroup: 3, atomRank: 1)
!2235 = !DILocation(line: 644, column: 15, scope: !2217)
!2236 = !DILocation(line: 644, column: 15, scope: !2217, atomGroup: 5, atomRank: 2)
!2237 = !DILocation(line: 645, column: 14, scope: !2238)
!2238 = distinct !DILexicalBlock(scope: !2217, file: !679, line: 645, column: 9)
!2239 = !DILocation(line: 645, column: 20, scope: !2238)
!2240 = !DILocation(line: 645, column: 20, scope: !2238, atomGroup: 6, atomRank: 2)
!2241 = !DILocation(line: 645, column: 9, scope: !2238, atomGroup: 6, atomRank: 1)
!2242 = !DILocation(line: 648, column: 8, scope: !2217)
!2243 = !DILocation(line: 648, column: 5, scope: !2217)
!2244 = !DILocation(line: 648, column: 20, scope: !2217, atomGroup: 8, atomRank: 1)
!2245 = !DILocation(line: 649, column: 15, scope: !2217)
!2246 = !DILocation(line: 649, column: 20, scope: !2217, atomGroup: 9, atomRank: 1)
!2247 = !DILocation(line: 650, column: 18, scope: !2248)
!2248 = distinct !DILexicalBlock(scope: !2217, file: !679, line: 650, column: 9)
!2249 = !DILocation(line: 650, column: 13, scope: !2248, atomGroup: 10, atomRank: 2)
!2250 = !DILocation(line: 650, column: 9, scope: !2248, atomGroup: 10, atomRank: 1)
!2251 = !DILocation(line: 651, column: 20, scope: !2252, atomGroup: 11, atomRank: 2)
!2252 = distinct !DILexicalBlock(scope: !2248, file: !679, line: 650, column: 29)
!2253 = !DILocation(line: 651, column: 20, scope: !2252, atomGroup: 11, atomRank: 1)
!2254 = !DILocation(line: 652, column: 5, scope: !2252)
!2255 = !DILocation(line: 654, column: 1, scope: !2217, atomGroup: 13, atomRank: 1)
!2256 = distinct !DISubprogram(name: "EftBlastObj_GetPose", scope: !679, file: !679, line: 657, type: !2257, scopeLine: 657, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2260, keyInstructions: true)
!2257 = !DISubroutineType(types: !2258)
!2258 = !{!2259, !286}
!2259 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !173, size: 64)
!2260 = !{!2261, !2262}
!2261 = !DILocalVariable(name: "task", arg: 1, scope: !2256, file: !679, line: 657, type: !286)
!2262 = !DILocalVariable(name: "w", scope: !2256, file: !679, line: 658, type: !48)
!2263 = !DILocation(line: 0, scope: !2256)
!2264 = !DILocation(line: 660, column: 14, scope: !2265, atomGroup: 1, atomRank: 2)
!2265 = distinct !DILexicalBlock(scope: !2256, file: !679, line: 660, column: 9)
!2266 = !DILocation(line: 660, column: 14, scope: !2265, atomGroup: 1, atomRank: 1)
!2267 = !DILocation(line: 663, column: 15, scope: !2268)
!2268 = distinct !DILexicalBlock(scope: !2256, file: !679, line: 663, column: 9)
!2269 = !DILocation(line: 663, column: 9, scope: !2268)
!2270 = !DILocation(line: 663, column: 22, scope: !2268, atomGroup: 3, atomRank: 2)
!2271 = !DILocation(line: 663, column: 22, scope: !2268, atomGroup: 3, atomRank: 1)
!2272 = !DILocation(line: 666, column: 15, scope: !2256)
!2273 = !DILocation(line: 666, column: 15, scope: !2256, atomGroup: 5, atomRank: 2)
!2274 = !DILocation(line: 667, column: 14, scope: !2275)
!2275 = distinct !DILexicalBlock(scope: !2256, file: !679, line: 667, column: 9)
!2276 = !DILocation(line: 667, column: 20, scope: !2275)
!2277 = !DILocation(line: 667, column: 20, scope: !2275, atomGroup: 6, atomRank: 2)
!2278 = !DILocation(line: 667, column: 9, scope: !2275, atomGroup: 6, atomRank: 1)
!2279 = !DILocation(line: 670, column: 16, scope: !2256, atomGroup: 8, atomRank: 3)
!2280 = !DILocation(line: 670, column: 12, scope: !2256, atomGroup: 8, atomRank: 2)
!2281 = !DILocation(line: 670, column: 5, scope: !2256, atomGroup: 8, atomRank: 1)
!2282 = !DILocation(line: 671, column: 1, scope: !2256, atomGroup: 9, atomRank: 1)
!2283 = distinct !DISubprogram(name: "EftBlastObj_SetTarget", scope: !679, file: !679, line: 675, type: !2284, scopeLine: 675, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2287, keyInstructions: true)
!2284 = !DISubroutineType(types: !2285)
!2285 = !{!9, !286, !9, !2286}
!2286 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 64)
!2287 = !{!2288, !2289, !2290, !2291}
!2288 = !DILocalVariable(name: "task", arg: 1, scope: !2283, file: !679, line: 675, type: !286)
!2289 = !DILocalVariable(name: "on", arg: 2, scope: !2283, file: !679, line: 675, type: !9)
!2290 = !DILocalVariable(name: "pos", arg: 3, scope: !2283, file: !679, line: 675, type: !2286)
!2291 = !DILocalVariable(name: "w", scope: !2283, file: !679, line: 676, type: !48)
!2292 = !DILocation(line: 0, scope: !2283)
!2293 = !DILocation(line: 678, column: 14, scope: !2294, atomGroup: 1, atomRank: 2)
!2294 = distinct !DILexicalBlock(scope: !2283, file: !679, line: 678, column: 9)
!2295 = !DILocation(line: 678, column: 14, scope: !2294, atomGroup: 1, atomRank: 1)
!2296 = !DILocation(line: 681, column: 15, scope: !2297)
!2297 = distinct !DILexicalBlock(scope: !2283, file: !679, line: 681, column: 9)
!2298 = !DILocation(line: 681, column: 9, scope: !2297)
!2299 = !DILocation(line: 681, column: 22, scope: !2297, atomGroup: 3, atomRank: 2)
!2300 = !DILocation(line: 681, column: 22, scope: !2297, atomGroup: 3, atomRank: 1)
!2301 = !DILocation(line: 684, column: 15, scope: !2283)
!2302 = !DILocation(line: 684, column: 15, scope: !2283, atomGroup: 5, atomRank: 2)
!2303 = !DILocation(line: 685, column: 14, scope: !2304)
!2304 = distinct !DILexicalBlock(scope: !2283, file: !679, line: 685, column: 9)
!2305 = !DILocation(line: 685, column: 20, scope: !2304)
!2306 = !DILocation(line: 685, column: 20, scope: !2304, atomGroup: 6, atomRank: 2)
!2307 = !DILocation(line: 685, column: 9, scope: !2304, atomGroup: 6, atomRank: 1)
!2308 = !DILocation(line: 688, column: 9, scope: !2309, atomGroup: 8, atomRank: 2)
!2309 = distinct !DILexicalBlock(scope: !2283, file: !679, line: 688, column: 9)
!2310 = !DILocation(line: 688, column: 9, scope: !2309, atomGroup: 8, atomRank: 1)
!2311 = !DILocation(line: 689, column: 18, scope: !2312, atomGroup: 9, atomRank: 2)
!2312 = distinct !DILexicalBlock(scope: !2309, file: !679, line: 688, column: 13)
!2313 = !DILocation(line: 689, column: 18, scope: !2312, atomGroup: 9, atomRank: 1)
!2314 = !DILocation(line: 690, column: 23, scope: !2312)
!2315 = !DILocation(line: 690, column: 19, scope: !2312)
!2316 = !DILocation(line: 690, column: 9, scope: !2312)
!2317 = !DILocation(line: 691, column: 5, scope: !2312)
!2318 = !DILocation(line: 692, column: 18, scope: !2319, atomGroup: 10, atomRank: 2)
!2319 = distinct !DILexicalBlock(scope: !2309, file: !679, line: 691, column: 12)
!2320 = !DILocation(line: 692, column: 18, scope: !2319, atomGroup: 10, atomRank: 1)
!2321 = !DILocation(line: 695, column: 1, scope: !2283, atomGroup: 12, atomRank: 1)
!2322 = distinct !DISubprogram(name: "EftBlastObj_SetPrevPos", scope: !679, file: !679, line: 698, type: !2323, scopeLine: 698, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2325, keyInstructions: true)
!2323 = !DISubroutineType(types: !2324)
!2324 = !{!9, !286, !2286}
!2325 = !{!2326, !2327, !2328}
!2326 = !DILocalVariable(name: "task", arg: 1, scope: !2322, file: !679, line: 698, type: !286)
!2327 = !DILocalVariable(name: "pos", arg: 2, scope: !2322, file: !679, line: 698, type: !2286)
!2328 = !DILocalVariable(name: "w", scope: !2322, file: !679, line: 699, type: !48)
!2329 = !DILocation(line: 0, scope: !2322)
!2330 = !DILocation(line: 701, column: 14, scope: !2331, atomGroup: 1, atomRank: 2)
!2331 = distinct !DILexicalBlock(scope: !2322, file: !679, line: 701, column: 9)
!2332 = !DILocation(line: 701, column: 14, scope: !2331, atomGroup: 1, atomRank: 1)
!2333 = !DILocation(line: 704, column: 15, scope: !2334)
!2334 = distinct !DILexicalBlock(scope: !2322, file: !679, line: 704, column: 9)
!2335 = !DILocation(line: 704, column: 9, scope: !2334)
!2336 = !DILocation(line: 704, column: 22, scope: !2334, atomGroup: 3, atomRank: 2)
!2337 = !DILocation(line: 704, column: 22, scope: !2334, atomGroup: 3, atomRank: 1)
!2338 = !DILocation(line: 707, column: 15, scope: !2322)
!2339 = !DILocation(line: 707, column: 15, scope: !2322, atomGroup: 5, atomRank: 2)
!2340 = !DILocation(line: 708, column: 14, scope: !2341)
!2341 = distinct !DILexicalBlock(scope: !2322, file: !679, line: 708, column: 9)
!2342 = !DILocation(line: 708, column: 20, scope: !2341)
!2343 = !DILocation(line: 708, column: 20, scope: !2341, atomGroup: 6, atomRank: 2)
!2344 = !DILocation(line: 708, column: 9, scope: !2341, atomGroup: 6, atomRank: 1)
!2345 = !DILocation(line: 711, column: 24, scope: !2322)
!2346 = !DILocation(line: 711, column: 15, scope: !2322)
!2347 = !DILocation(line: 711, column: 5, scope: !2322)
!2348 = !DILocation(line: 712, column: 5, scope: !2322, atomGroup: 8, atomRank: 1)
!2349 = !DILocation(line: 713, column: 1, scope: !2322, atomGroup: 9, atomRank: 1)
!2350 = distinct !DISubprogram(name: "EftBlastObj_SetDir", scope: !679, file: !679, line: 716, type: !2323, scopeLine: 716, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2351, keyInstructions: true)
!2351 = !{!2352, !2353, !2354}
!2352 = !DILocalVariable(name: "task", arg: 1, scope: !2350, file: !679, line: 716, type: !286)
!2353 = !DILocalVariable(name: "dir", arg: 2, scope: !2350, file: !679, line: 716, type: !2286)
!2354 = !DILocalVariable(name: "w", scope: !2350, file: !679, line: 717, type: !48)
!2355 = !DILocation(line: 0, scope: !2350)
!2356 = !DILocation(line: 719, column: 14, scope: !2357, atomGroup: 1, atomRank: 2)
!2357 = distinct !DILexicalBlock(scope: !2350, file: !679, line: 719, column: 9)
!2358 = !DILocation(line: 719, column: 14, scope: !2357, atomGroup: 1, atomRank: 1)
!2359 = !DILocation(line: 722, column: 15, scope: !2360)
!2360 = distinct !DILexicalBlock(scope: !2350, file: !679, line: 722, column: 9)
!2361 = !DILocation(line: 722, column: 9, scope: !2360)
!2362 = !DILocation(line: 722, column: 22, scope: !2360, atomGroup: 3, atomRank: 2)
!2363 = !DILocation(line: 722, column: 22, scope: !2360, atomGroup: 3, atomRank: 1)
!2364 = !DILocation(line: 725, column: 15, scope: !2350)
!2365 = !DILocation(line: 725, column: 15, scope: !2350, atomGroup: 5, atomRank: 2)
!2366 = !DILocation(line: 726, column: 14, scope: !2367)
!2367 = distinct !DILexicalBlock(scope: !2350, file: !679, line: 726, column: 9)
!2368 = !DILocation(line: 726, column: 20, scope: !2367)
!2369 = !DILocation(line: 726, column: 20, scope: !2367, atomGroup: 6, atomRank: 2)
!2370 = !DILocation(line: 726, column: 9, scope: !2367, atomGroup: 6, atomRank: 1)
!2371 = !DILocation(line: 729, column: 19, scope: !2350)
!2372 = !DILocation(line: 729, column: 15, scope: !2350)
!2373 = !DILocation(line: 729, column: 5, scope: !2350)
!2374 = !DILocation(line: 730, column: 5, scope: !2350, atomGroup: 8, atomRank: 1)
!2375 = !DILocation(line: 731, column: 1, scope: !2350, atomGroup: 9, atomRank: 1)
!2376 = distinct !DISubprogram(name: "EftBlastObj_SetFrozen", scope: !679, file: !679, line: 734, type: !2377, scopeLine: 734, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2379, keyInstructions: true)
!2377 = !DISubroutineType(types: !2378)
!2378 = !{!9, !286, !9}
!2379 = !{!2380, !2381, !2382}
!2380 = !DILocalVariable(name: "task", arg: 1, scope: !2376, file: !679, line: 734, type: !286)
!2381 = !DILocalVariable(name: "on", arg: 2, scope: !2376, file: !679, line: 734, type: !9)
!2382 = !DILocalVariable(name: "w", scope: !2376, file: !679, line: 735, type: !48)
!2383 = !DILocation(line: 0, scope: !2376)
!2384 = !DILocation(line: 737, column: 14, scope: !2385, atomGroup: 1, atomRank: 2)
!2385 = distinct !DILexicalBlock(scope: !2376, file: !679, line: 737, column: 9)
!2386 = !DILocation(line: 737, column: 14, scope: !2385, atomGroup: 1, atomRank: 1)
!2387 = !DILocation(line: 740, column: 15, scope: !2388)
!2388 = distinct !DILexicalBlock(scope: !2376, file: !679, line: 740, column: 9)
!2389 = !DILocation(line: 740, column: 9, scope: !2388)
!2390 = !DILocation(line: 740, column: 22, scope: !2388, atomGroup: 3, atomRank: 2)
!2391 = !DILocation(line: 740, column: 22, scope: !2388, atomGroup: 3, atomRank: 1)
!2392 = !DILocation(line: 743, column: 15, scope: !2376)
!2393 = !DILocation(line: 743, column: 15, scope: !2376, atomGroup: 5, atomRank: 2)
!2394 = !DILocation(line: 744, column: 14, scope: !2395)
!2395 = distinct !DILexicalBlock(scope: !2376, file: !679, line: 744, column: 9)
!2396 = !DILocation(line: 744, column: 20, scope: !2395)
!2397 = !DILocation(line: 744, column: 20, scope: !2395, atomGroup: 6, atomRank: 2)
!2398 = !DILocation(line: 744, column: 9, scope: !2395, atomGroup: 6, atomRank: 1)
!2399 = !DILocation(line: 747, column: 9, scope: !2400, atomGroup: 8, atomRank: 2)
!2400 = distinct !DILexicalBlock(scope: !2376, file: !679, line: 747, column: 9)
!2401 = !DILocation(line: 747, column: 9, scope: !2400, atomGroup: 8, atomRank: 1)
!2402 = !DILocation(line: 0, scope: !2400)
!2403 = !DILocation(line: 752, column: 5, scope: !2376, atomGroup: 11, atomRank: 1)
!2404 = !DILocation(line: 753, column: 1, scope: !2376, atomGroup: 12, atomRank: 1)
!2405 = distinct !DISubprogram(name: "EftBlastObj_SetNoHit", scope: !679, file: !679, line: 756, type: !2377, scopeLine: 756, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2406, keyInstructions: true)
!2406 = !{!2407, !2408, !2409}
!2407 = !DILocalVariable(name: "task", arg: 1, scope: !2405, file: !679, line: 756, type: !286)
!2408 = !DILocalVariable(name: "on", arg: 2, scope: !2405, file: !679, line: 756, type: !9)
!2409 = !DILocalVariable(name: "w", scope: !2405, file: !679, line: 757, type: !48)
!2410 = !DILocation(line: 0, scope: !2405)
!2411 = !DILocation(line: 759, column: 14, scope: !2412, atomGroup: 1, atomRank: 2)
!2412 = distinct !DILexicalBlock(scope: !2405, file: !679, line: 759, column: 9)
!2413 = !DILocation(line: 759, column: 14, scope: !2412, atomGroup: 1, atomRank: 1)
!2414 = !DILocation(line: 762, column: 15, scope: !2415)
!2415 = distinct !DILexicalBlock(scope: !2405, file: !679, line: 762, column: 9)
!2416 = !DILocation(line: 762, column: 9, scope: !2415)
!2417 = !DILocation(line: 762, column: 22, scope: !2415, atomGroup: 3, atomRank: 2)
!2418 = !DILocation(line: 762, column: 22, scope: !2415, atomGroup: 3, atomRank: 1)
!2419 = !DILocation(line: 765, column: 15, scope: !2405)
!2420 = !DILocation(line: 765, column: 15, scope: !2405, atomGroup: 5, atomRank: 2)
!2421 = !DILocation(line: 766, column: 14, scope: !2422)
!2422 = distinct !DILexicalBlock(scope: !2405, file: !679, line: 766, column: 9)
!2423 = !DILocation(line: 766, column: 20, scope: !2422)
!2424 = !DILocation(line: 766, column: 20, scope: !2422, atomGroup: 6, atomRank: 2)
!2425 = !DILocation(line: 766, column: 9, scope: !2422, atomGroup: 6, atomRank: 1)
!2426 = !DILocation(line: 769, column: 9, scope: !2427, atomGroup: 8, atomRank: 2)
!2427 = distinct !DILexicalBlock(scope: !2405, file: !679, line: 769, column: 9)
!2428 = !DILocation(line: 769, column: 9, scope: !2427, atomGroup: 8, atomRank: 1)
!2429 = !DILocation(line: 0, scope: !2427)
!2430 = !DILocation(line: 774, column: 5, scope: !2405, atomGroup: 11, atomRank: 1)
!2431 = !DILocation(line: 775, column: 1, scope: !2405, atomGroup: 12, atomRank: 1)
!2432 = distinct !DISubprogram(name: "EftBlastObj_SetHeld", scope: !679, file: !679, line: 778, type: !2377, scopeLine: 778, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2433, keyInstructions: true)
!2433 = !{!2434, !2435, !2436}
!2434 = !DILocalVariable(name: "task", arg: 1, scope: !2432, file: !679, line: 778, type: !286)
!2435 = !DILocalVariable(name: "on", arg: 2, scope: !2432, file: !679, line: 778, type: !9)
!2436 = !DILocalVariable(name: "w", scope: !2432, file: !679, line: 779, type: !48)
!2437 = !DILocation(line: 0, scope: !2432)
!2438 = !DILocation(line: 781, column: 14, scope: !2439, atomGroup: 1, atomRank: 2)
!2439 = distinct !DILexicalBlock(scope: !2432, file: !679, line: 781, column: 9)
!2440 = !DILocation(line: 781, column: 14, scope: !2439, atomGroup: 1, atomRank: 1)
!2441 = !DILocation(line: 784, column: 15, scope: !2442)
!2442 = distinct !DILexicalBlock(scope: !2432, file: !679, line: 784, column: 9)
!2443 = !DILocation(line: 784, column: 9, scope: !2442)
!2444 = !DILocation(line: 784, column: 22, scope: !2442, atomGroup: 3, atomRank: 2)
!2445 = !DILocation(line: 784, column: 22, scope: !2442, atomGroup: 3, atomRank: 1)
!2446 = !DILocation(line: 787, column: 15, scope: !2432)
!2447 = !DILocation(line: 787, column: 15, scope: !2432, atomGroup: 5, atomRank: 2)
!2448 = !DILocation(line: 788, column: 14, scope: !2449)
!2449 = distinct !DILexicalBlock(scope: !2432, file: !679, line: 788, column: 9)
!2450 = !DILocation(line: 788, column: 20, scope: !2449)
!2451 = !DILocation(line: 788, column: 20, scope: !2449, atomGroup: 6, atomRank: 2)
!2452 = !DILocation(line: 788, column: 9, scope: !2449, atomGroup: 6, atomRank: 1)
!2453 = !DILocation(line: 791, column: 9, scope: !2454, atomGroup: 8, atomRank: 2)
!2454 = distinct !DILexicalBlock(scope: !2432, file: !679, line: 791, column: 9)
!2455 = !DILocation(line: 791, column: 9, scope: !2454, atomGroup: 8, atomRank: 1)
!2456 = !DILocation(line: 0, scope: !2454)
!2457 = !DILocation(line: 796, column: 5, scope: !2432, atomGroup: 11, atomRank: 1)
!2458 = !DILocation(line: 797, column: 1, scope: !2432, atomGroup: 12, atomRank: 1)
!2459 = distinct !DISubprogram(name: "EftBlastObj_SetModelAnim", scope: !679, file: !679, line: 800, type: !2377, scopeLine: 800, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2460, keyInstructions: true)
!2460 = !{!2461, !2462, !2463}
!2461 = !DILocalVariable(name: "task", arg: 1, scope: !2459, file: !679, line: 800, type: !286)
!2462 = !DILocalVariable(name: "on", arg: 2, scope: !2459, file: !679, line: 800, type: !9)
!2463 = !DILocalVariable(name: "w", scope: !2459, file: !679, line: 801, type: !48)
!2464 = !DILocation(line: 0, scope: !2459)
!2465 = !DILocation(line: 803, column: 14, scope: !2466, atomGroup: 1, atomRank: 2)
!2466 = distinct !DILexicalBlock(scope: !2459, file: !679, line: 803, column: 9)
!2467 = !DILocation(line: 803, column: 14, scope: !2466, atomGroup: 1, atomRank: 1)
!2468 = !DILocation(line: 806, column: 15, scope: !2469)
!2469 = distinct !DILexicalBlock(scope: !2459, file: !679, line: 806, column: 9)
!2470 = !DILocation(line: 806, column: 9, scope: !2469)
!2471 = !DILocation(line: 806, column: 22, scope: !2469, atomGroup: 3, atomRank: 2)
!2472 = !DILocation(line: 806, column: 22, scope: !2469, atomGroup: 3, atomRank: 1)
!2473 = !DILocation(line: 809, column: 15, scope: !2459)
!2474 = !DILocation(line: 809, column: 15, scope: !2459, atomGroup: 5, atomRank: 2)
!2475 = !DILocation(line: 810, column: 14, scope: !2476)
!2476 = distinct !DILexicalBlock(scope: !2459, file: !679, line: 810, column: 9)
!2477 = !DILocation(line: 810, column: 20, scope: !2476)
!2478 = !DILocation(line: 810, column: 20, scope: !2476, atomGroup: 6, atomRank: 2)
!2479 = !DILocation(line: 810, column: 9, scope: !2476, atomGroup: 6, atomRank: 1)
!2480 = !DILocation(line: 813, column: 9, scope: !2481, atomGroup: 8, atomRank: 2)
!2481 = distinct !DILexicalBlock(scope: !2459, file: !679, line: 813, column: 9)
!2482 = !DILocation(line: 813, column: 9, scope: !2481, atomGroup: 8, atomRank: 1)
!2483 = !DILocation(line: 0, scope: !2481)
!2484 = !DILocation(line: 818, column: 5, scope: !2459, atomGroup: 11, atomRank: 1)
!2485 = !DILocation(line: 819, column: 1, scope: !2459, atomGroup: 12, atomRank: 1)
!2486 = distinct !DISubprogram(name: "EftBlastObj_MarkLast", scope: !679, file: !679, line: 822, type: !2118, scopeLine: 822, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2487, keyInstructions: true)
!2487 = !{!2488, !2489}
!2488 = !DILocalVariable(name: "task", arg: 1, scope: !2486, file: !679, line: 822, type: !286)
!2489 = !DILocalVariable(name: "w", scope: !2486, file: !679, line: 823, type: !48)
!2490 = !DILocation(line: 0, scope: !2486)
!2491 = !DILocation(line: 825, column: 14, scope: !2492, atomGroup: 1, atomRank: 2)
!2492 = distinct !DILexicalBlock(scope: !2486, file: !679, line: 825, column: 9)
!2493 = !DILocation(line: 825, column: 14, scope: !2492, atomGroup: 1, atomRank: 1)
!2494 = !DILocation(line: 828, column: 15, scope: !2495)
!2495 = distinct !DILexicalBlock(scope: !2486, file: !679, line: 828, column: 9)
!2496 = !DILocation(line: 828, column: 9, scope: !2495)
!2497 = !DILocation(line: 828, column: 22, scope: !2495, atomGroup: 3, atomRank: 2)
!2498 = !DILocation(line: 828, column: 22, scope: !2495, atomGroup: 3, atomRank: 1)
!2499 = !DILocation(line: 831, column: 15, scope: !2486)
!2500 = !DILocation(line: 831, column: 15, scope: !2486, atomGroup: 5, atomRank: 2)
!2501 = !DILocation(line: 832, column: 14, scope: !2502)
!2502 = distinct !DILexicalBlock(scope: !2486, file: !679, line: 832, column: 9)
!2503 = !DILocation(line: 832, column: 20, scope: !2502)
!2504 = !DILocation(line: 832, column: 20, scope: !2502, atomGroup: 6, atomRank: 2)
!2505 = !DILocation(line: 832, column: 9, scope: !2502, atomGroup: 6, atomRank: 1)
!2506 = !DILocation(line: 835, column: 14, scope: !2486, atomGroup: 8, atomRank: 2)
!2507 = !DILocation(line: 835, column: 14, scope: !2486, atomGroup: 8, atomRank: 1)
!2508 = !DILocation(line: 836, column: 5, scope: !2486, atomGroup: 9, atomRank: 1)
!2509 = !DILocation(line: 837, column: 1, scope: !2486, atomGroup: 10, atomRank: 1)
!2510 = distinct !DISubprogram(name: "EftBlastObj_SetDelay", scope: !679, file: !679, line: 840, type: !2511, scopeLine: 840, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2513, keyInstructions: true)
!2511 = !DISubroutineType(types: !2512)
!2512 = !{!9, !286, !45}
!2513 = !{!2514, !2515, !2516}
!2514 = !DILocalVariable(name: "task", arg: 1, scope: !2510, file: !679, line: 840, type: !286)
!2515 = !DILocalVariable(name: "frames", arg: 2, scope: !2510, file: !679, line: 840, type: !45)
!2516 = !DILocalVariable(name: "w", scope: !2510, file: !679, line: 841, type: !48)
!2517 = !DILocation(line: 0, scope: !2510)
!2518 = !DILocation(line: 843, column: 14, scope: !2519, atomGroup: 1, atomRank: 2)
!2519 = distinct !DILexicalBlock(scope: !2510, file: !679, line: 843, column: 9)
!2520 = !DILocation(line: 843, column: 14, scope: !2519, atomGroup: 1, atomRank: 1)
!2521 = !DILocation(line: 846, column: 15, scope: !2522)
!2522 = distinct !DILexicalBlock(scope: !2510, file: !679, line: 846, column: 9)
!2523 = !DILocation(line: 846, column: 9, scope: !2522)
!2524 = !DILocation(line: 846, column: 22, scope: !2522, atomGroup: 3, atomRank: 2)
!2525 = !DILocation(line: 846, column: 22, scope: !2522, atomGroup: 3, atomRank: 1)
!2526 = !DILocation(line: 849, column: 15, scope: !2510)
!2527 = !DILocation(line: 849, column: 15, scope: !2510, atomGroup: 5, atomRank: 2)
!2528 = !DILocation(line: 850, column: 14, scope: !2529)
!2529 = distinct !DILexicalBlock(scope: !2510, file: !679, line: 850, column: 9)
!2530 = !DILocation(line: 850, column: 20, scope: !2529)
!2531 = !DILocation(line: 850, column: 20, scope: !2529, atomGroup: 6, atomRank: 2)
!2532 = !DILocation(line: 850, column: 9, scope: !2529, atomGroup: 6, atomRank: 1)
!2533 = !DILocation(line: 853, column: 8, scope: !2510)
!2534 = !DILocation(line: 853, column: 14, scope: !2510, atomGroup: 8, atomRank: 1)
!2535 = !DILocation(line: 854, column: 5, scope: !2510, atomGroup: 9, atomRank: 1)
!2536 = !DILocation(line: 855, column: 1, scope: !2510, atomGroup: 10, atomRank: 1)
!2537 = !DISubprogram(name: "Port_BloodReviewEnabled", scope: !201, file: !201, line: 15, type: !2538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2538 = !DISubroutineType(types: !2539)
!2539 = !{!10, !10}
